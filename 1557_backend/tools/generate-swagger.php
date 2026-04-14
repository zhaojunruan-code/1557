<?php

/**
 * Template Swagger generator for FastAdmin/ThinkPHP API projects.
 *
 * Usage:
 * php tools/generate-swagger.php
 *
 * Output:
 * swagger.json in the project root.
 *
 * Scope:
 * - Shared API controllers from the PHP template
 * - Common success envelope and token security scheme
 * - Route overrides for template-level special cases such as captcha and upload
 *
 * Note:
 * Business modules added by downstream projects should extend this generator
 * with their own component schemas and route mappings instead of modifying
 * the template baseline directly.
 */

define('APP_PATH', dirname(__DIR__) . '/application/');
require dirname(__DIR__) . '/thinkphp/base.php';
\think\App::initCommon();

use app\admin\command\Api\library\Builder;

function classes()
{
    $list = [];
    $it = new RecursiveIteratorIterator(new RecursiveDirectoryIterator(APP_PATH . 'api/controller'));
    foreach ($it as $file) {
        if ($file->isDir() || $file->getExtension() !== 'php') {
            continue;
        }
        $src = file_get_contents($file->getRealPath());
        if (preg_match('/namespace\s+([^;]+);/', $src, $ns) && preg_match('/class\s+(\w+)/', $src, $cn)) {
            $list[] = $ns[1] . '\\' . $cn[1];
        }
    }
    sort($list);
    return $list;
}

function cref($name)
{
    return ['$ref' => '#/components/schemas/' . $name];
}

function route_path($route)
{
    return '/' . ltrim((string)$route, '/');
}

function route_key($route)
{
    return trim((string)$route, '/');
}

function op_id($method, $route)
{
    $value = strtolower($method) . '_' . trim(str_replace(['/', '{', '}', '.', '-'], ['_', '', '', '_', '_'], $route), '/');
    return trim((string)preg_replace('/_+/', '_', $value), '_');
}

function safe_text($value)
{
    $value = (string)$value;
    if ($value === '') {
        return '';
    }

    if (function_exists('mb_check_encoding') && !mb_check_encoding($value, 'UTF-8')) {
        $converted = @mb_convert_encoding($value, 'UTF-8', 'UTF-8,GB18030,GBK,GB2312,BIG5');
        if (is_string($converted) && $converted !== '') {
            $value = $converted;
        }
    }

    if (function_exists('iconv')) {
        $converted = @iconv('UTF-8', 'UTF-8//IGNORE', $value);
        if ($converted !== false) {
            $value = $converted;
        }
    }

    return preg_replace('/[\x00-\x08\x0B\x0C\x0E-\x1F]/', '', $value);
}

function sanitize_value($value)
{
    if (is_array($value)) {
        foreach ($value as $key => $item) {
            $value[$key] = sanitize_value($item);
        }
        return $value;
    }

    if (is_object($value)) {
        if ($value instanceof stdClass) {
            foreach ($value as $key => $item) {
                $value->{$key} = sanitize_value($item);
            }
        }
        return $value;
    }

    if (is_string($value)) {
        return safe_text($value);
    }

    return $value;
}

function ex($type)
{
    switch (strtolower((string)$type)) {
        case 'integer':
        case 'number':
            return 1;
        case 'boolean':
            return true;
        case 'array':
            return [];
        case 'object':
            return new stdClass();
        case 'file':
            return 'binary-file';
        default:
            return 'string';
    }
}

function pschema(array $param)
{
    $type = strtolower((string)($param['type'] ?? 'string'));
    $schema = [
        'description' => (string)($param['description'] ?? 'Parameter.'),
        'example' => ex($type),
    ];
    if ($type === 'integer' || $type === 'number') {
        $schema['type'] = 'integer';
    } elseif ($type === 'boolean') {
        $schema['type'] = 'boolean';
    } elseif ($type === 'array') {
        $schema['type'] = 'array';
        $schema['items'] = ['type' => 'string'];
    } elseif ($type === 'object') {
        $schema['type'] = 'object';
        $schema['additionalProperties'] = true;
    } elseif ($type === 'file') {
        $schema['type'] = 'string';
        $schema['format'] = 'binary';
    } else {
        $schema['type'] = 'string';
    }
    return $schema;
}

function env_schema($data, $desc = 'Success response envelope.')
{
    return [
        'type' => 'object',
        'required' => ['code', 'msg', 'time', 'data'],
        'description' => $desc,
        'properties' => [
            'code' => ['type' => 'integer', 'description' => 'Business status code returned by the API.', 'example' => 200],
            'msg' => ['type' => 'string', 'description' => 'Human-readable message returned by the API.', 'example' => 'success'],
            'time' => ['type' => 'integer', 'description' => 'Unix timestamp returned by the API.', 'example' => 1710000000],
            'data' => $data,
        ],
    ];
}

function arr_of_cref($name, $description = 'Array payload.', $example = null)
{
    $schema = [
        'type' => 'array',
        'description' => $description,
        'items' => cref($name),
    ];
    if ($example !== null) {
        $schema['example'] = $example;
    }
    return $schema;
}

function components()
{
    return [
        'ApiErrorEnvelope' => [
            'type' => 'object',
            'required' => ['code', 'msg', 'time', 'data'],
            'description' => 'Actual error envelope used by this project. Many business failures still use HTTP 200 with a non-200 body code.',
            'properties' => [
                'code' => ['type' => 'integer', 'description' => 'Business status code.', 'example' => 101],
                'msg' => ['type' => 'string', 'description' => 'Error message.', 'example' => 'Validation failed'],
                'time' => ['type' => 'integer', 'description' => 'Unix timestamp.', 'example' => 1710000000],
                'data' => ['nullable' => true, 'description' => 'Optional payload.', 'example' => null],
            ],
        ],
        'GenericObject' => [
            'type' => 'object',
            'description' => 'Generic object payload.',
            'additionalProperties' => true,
            'example' => new stdClass(),
        ],
        'UserInfo' => [
            'type' => 'object',
            'description' => 'User object returned by runtime.',
            'additionalProperties' => true,
            'example' => ['id' => 1, 'username' => 'demo'],
        ],
        'UploadData' => [
            'type' => 'object',
            'required' => ['url', 'fullurl'],
            'description' => 'Upload result.',
            'properties' => [
                'url' => ['type' => 'string', 'description' => 'Relative file URL.', 'example' => '/uploads/20260408/example.png'],
                'fullurl' => ['type' => 'string', 'description' => 'Absolute file URL.', 'example' => 'https://example.com/uploads/20260408/example.png'],
            ],
        ],
        'CommonInitData' => [
            'type' => 'object',
            'required' => ['citydata', 'versiondata', 'uploaddata', 'coverdata'],
            'description' => 'Initialization payload.',
            'properties' => [
                'citydata' => ['type' => 'object', 'description' => 'City info from lng/lat.', 'additionalProperties' => true, 'example' => ['province' => 'Shanghai', 'city' => 'Shanghai']],
                'versiondata' => ['type' => 'object', 'description' => 'Version check result.', 'additionalProperties' => true, 'example' => ['version' => '1.0.0', 'upgrade' => 0]],
                'uploaddata' => ['type' => 'object', 'description' => 'Upload configuration.', 'additionalProperties' => true, 'example' => ['uploadurl' => '/api/common/upload']],
                'coverdata' => ['type' => 'object', 'description' => 'Cover config.', 'additionalProperties' => true, 'example' => new stdClass()],
            ],
        ],
        'WelcomeData' => [
            'type' => 'object',
            'required' => ['welcome'],
            'description' => 'Welcome payload.',
            'properties' => [
                'welcome' => ['type' => 'string', 'description' => 'Current user nickname.', 'example' => 'demo'],
            ],
        ],
        'UserAuthData' => [
            'type' => 'object',
            'required' => ['userinfo'],
            'description' => 'Authentication result.',
            'properties' => [
                'userinfo' => ['allOf' => [cref('UserInfo')], 'description' => 'Logged-in user info.'],
            ],
        ],
        'TokenData' => [
            'type' => 'object',
            'required' => ['token', 'expires_in'],
            'description' => 'Token payload.',
            'properties' => [
                'token' => ['type' => 'string', 'description' => 'Access token.', 'example' => 'uuid-token'],
                'expires_in' => ['type' => 'integer', 'description' => 'Expiration in seconds.', 'example' => 2592000],
            ],
        ],
        'ImageListItem' => [
            'type' => 'object',
            'description' => 'Simple image record used by banner, train, style, and honor list endpoints.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'Record ID.', 'example' => 1],
                'image' => ['type' => 'string', 'description' => 'Absolute image URL.', 'example' => 'https://example.com/uploads/20260408/example.jpg'],
            ],
        ],
        'ImageListData' => arr_of_cref('ImageListItem', 'Image list payload.', [
            ['id' => 1, 'image' => 'https://example.com/uploads/20260408/example.jpg'],
        ]),
        'GroupListItem' => [
            'type' => 'object',
            'description' => 'Community police list item.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'Group ID.', 'example' => 1],
                'title' => ['type' => 'string', 'description' => 'Group title.', 'example' => 'XX社区义警队'],
                'leader_name' => ['type' => 'string', 'description' => 'Leader name.', 'example' => '张三'],
            ],
        ],
        'GroupListData' => arr_of_cref('GroupListItem', 'Community police list payload.', [
            ['id' => 1, 'title' => 'XX社区义警队', 'leader_name' => '张三'],
        ]),
        'GroupInfoData' => [
            'type' => 'object',
            'description' => 'Current user group information returned by user info endpoint.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'Group ID.', 'example' => 1],
                'images' => ['type' => 'string', 'description' => 'Group banner images string from database.', 'example' => '/uploads/group-cover.jpg'],
                'title' => ['type' => 'string', 'description' => 'Group title.', 'example' => 'XX社区义警队'],
                'leader_name' => ['type' => 'string', 'description' => 'Leader name.', 'example' => '张三'],
                'leader_mobile' => ['type' => 'string', 'description' => 'Leader mobile number.', 'example' => '13800138000'],
                'user_ids' => ['type' => 'string', 'description' => 'Joined user IDs separated by commas.', 'example' => '1,2,3'],
                'weigh' => ['type' => 'integer', 'description' => 'Sort weight.', 'example' => 100],
                'status' => ['type' => 'string', 'description' => 'Record status.', 'example' => 'normal'],
                'createtime' => ['type' => 'integer', 'description' => 'Create timestamp.', 'example' => 1710000000],
                'updatetime' => ['type' => 'integer', 'description' => 'Update timestamp.', 'example' => 1710003600],
            ],
        ],
        'GroupMemberUserItem' => [
            'type' => 'object',
            'description' => 'Volunteer user item returned in community police detail.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'User ID.', 'example' => 5],
                'group_id' => ['type' => 'integer', 'description' => 'User group ID.', 'example' => 1],
                'username' => ['type' => 'string', 'description' => 'Real name.', 'example' => 'Zhang San'],
                'nickname' => ['type' => 'string', 'description' => 'Nickname.', 'example' => 'volunteer001'],
                'email' => ['type' => 'string', 'description' => 'Email address.', 'example' => 'demo@example.com'],
                'mobile' => ['type' => 'string', 'description' => 'Mobile number.', 'example' => '13800138000'],
                'avatar' => ['type' => 'string', 'description' => 'Avatar URL.', 'example' => 'https://example.com/uploads/avatar.jpg'],
                'level' => ['type' => 'integer', 'description' => 'User level.', 'example' => 1],
                'gender' => ['type' => 'integer', 'description' => 'Gender: 0=unknown, 1=male, 2=female.', 'example' => 1],
                'birthday' => ['type' => 'string', 'description' => 'Birthday.', 'example' => '1990-01-01'],
                'bio' => ['type' => 'string', 'description' => 'User bio.', 'example' => 'Serve the community.'],
                'money' => ['type' => 'number', 'description' => 'Account balance.', 'example' => 0],
                'score' => ['type' => 'integer', 'description' => 'User score.', 'example' => 120],
                'successions' => ['type' => 'integer', 'description' => 'Continuous login days.', 'example' => 3],
                'maxsuccessions' => ['type' => 'integer', 'description' => 'Max continuous login days.', 'example' => 7],
                'prevtime' => ['type' => 'integer', 'description' => 'Previous login timestamp.', 'example' => 1710000000],
                'logintime' => ['type' => 'integer', 'description' => 'Latest login timestamp.', 'example' => 1710003600],
                'loginip' => ['type' => 'string', 'description' => 'Latest login IP.', 'example' => '127.0.0.1'],
                'loginfailure' => ['type' => 'integer', 'description' => 'Login failure count.', 'example' => 0],
                'loginfailuretime' => ['type' => 'integer', 'description' => 'Latest login failure timestamp.', 'example' => 0],
                'joinip' => ['type' => 'string', 'description' => 'Join IP.', 'example' => '127.0.0.1'],
                'jointime' => ['type' => 'integer', 'description' => 'Join timestamp.', 'example' => 1710000000],
                'createtime' => ['type' => 'integer', 'description' => 'Create timestamp.', 'example' => 1710000000],
                'updatetime' => ['type' => 'integer', 'description' => 'Update timestamp.', 'example' => 1710003600],
                'status' => ['type' => 'string', 'description' => 'User status.', 'example' => 'normal'],
                'verification' => ['type' => 'object', 'description' => 'Verification info object.', 'additionalProperties' => true, 'example' => ['email' => 1, 'mobile' => 1]],
                'openid' => ['type' => 'string', 'description' => 'Mini program openid.', 'example' => 'openid-demo'],
                'type' => ['type' => 'string', 'description' => 'User type. Current project uses 0 for volunteer police.', 'example' => '0'],
                'groups_id' => ['type' => 'integer', 'description' => 'Community ID.', 'example' => 1],
                'idNo' => ['type' => 'string', 'description' => 'ID card number.', 'example' => '440101199001011234'],
                'job' => ['type' => 'string', 'description' => 'Job title.', 'example' => 'Teacher'],
                'is_real' => ['type' => 'string', 'description' => 'Real-name status: 0=not verified, 1=verified.', 'example' => '1'],
                'is_party' => ['type' => 'string', 'description' => 'Party member flag when present in runtime database.', 'example' => '0'],
            ],
        ],
        'GroupDetailData' => [
            'allOf' => [
                cref('GroupInfoData'),
                [
                    'type' => 'object',
                    'description' => 'Community police detail payload with all volunteer users in this community.',
                    'properties' => [
                        'user_list' => arr_of_cref('GroupMemberUserItem', 'All volunteer users under the current community.', [
                            ['id' => 5, 'username' => 'Zhang San', 'groups_id' => 1],
                        ]),
                    ],
                ],
            ],
        ],
        'TaskListItem' => [
            'type' => 'object',
            'description' => 'Task item returned by the public task list.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'Task ID.', 'example' => 1],
                'images' => ['type' => 'array', 'description' => 'Task image URL list.', 'items' => ['type' => 'string', 'description' => 'Image URL.', 'example' => 'https://example.com/uploads/task-1.jpg'], 'example' => ['https://example.com/uploads/task-1.jpg']],
                'images_text' => ['type' => 'array', 'description' => 'Task image URL list generated by model accessor.', 'items' => ['type' => 'string', 'description' => 'Image URL.', 'example' => 'https://example.com/uploads/task-1.jpg'], 'example' => ['https://example.com/uploads/task-1.jpg']],
                'title' => ['type' => 'string', 'description' => 'Task title.', 'example' => '治安巡逻活动'],
                'leader_name' => ['type' => 'string', 'description' => 'Leader name.', 'example' => '李四'],
                'leader_mobile' => ['type' => 'string', 'description' => 'Leader mobile number.', 'example' => '13800138000'],
                'starttime' => ['type' => 'integer', 'description' => 'Task start timestamp.', 'example' => 1710000000],
                'endtime' => ['type' => 'integer', 'description' => 'Task end timestamp.', 'example' => 1710007200],
                'address' => ['type' => 'string', 'description' => 'Task address.', 'example' => 'XX街道社区广场'],
                'detailcontent' => ['type' => 'string', 'description' => 'Rich text task detail content.', 'example' => '<p>活动详情</p>'],
                'score' => ['type' => 'integer', 'description' => 'Task score rewarded after completion.', 'example' => 10],
                'weigh' => ['type' => 'integer', 'description' => 'Sort weight.', 'example' => 100],
                'status' => ['type' => 'string', 'description' => 'Record status.', 'example' => 'normal'],
                'createtime' => ['type' => 'integer', 'description' => 'Create timestamp.', 'example' => 1710000000],
                'updatetime' => ['type' => 'integer', 'description' => 'Update timestamp.', 'example' => 1710003600],
                'type' => ['type' => 'string', 'description' => 'Task type from database: 0=全部, 1=待开始, 2=进行中, 3=已结束.', 'enum' => ['0', '1', '2', '3'], 'example' => '2'],
                'starttime_text' => ['type' => 'string', 'description' => 'Formatted start time.', 'example' => '2026-04-14 09:00:00'],
                'endtime_text' => ['type' => 'string', 'description' => 'Formatted end time.', 'example' => '2026-04-14 11:00:00'],
                'createtime_text' => ['type' => 'string', 'description' => 'Formatted create time.', 'example' => '2026-04-13 18:00:00'],
            ],
        ],
        'MyTaskListItem' => [
            'allOf' => [
                cref('TaskListItem'),
                [
                    'type' => 'object',
                    'description' => 'Joined task item returned when task list is queried with is_me=1.',
                    'properties' => [
                        'enroll_id' => ['type' => 'integer', 'description' => 'Enroll record ID.', 'example' => 10],
                        'enroll_task_id' => ['type' => 'integer', 'description' => 'Task ID in enroll record.', 'example' => 1],
                        'enroll_user_id' => ['type' => 'integer', 'description' => 'User ID in enroll record.', 'example' => 5],
                        'enroll_group_id' => ['type' => 'integer', 'description' => 'Group ID in enroll record.', 'example' => 2],
                        'flowstate' => ['type' => 'string', 'description' => 'Enroll flow state: joined=已报名, signed=已签到, signedout=已签退, cancel=已取消.', 'enum' => ['joined', 'signed', 'signedout', 'cancel'], 'example' => 'signed'],
                        'jointime' => ['type' => 'integer', 'description' => 'Join timestamp.', 'example' => 1710000000],
                        'signtime' => ['type' => 'integer', 'description' => 'Sign timestamp.', 'example' => 1710000600],
                        'signouttime' => ['type' => 'integer', 'description' => 'Sign-out timestamp.', 'example' => 1710007200],
                        'enroll_weigh' => ['type' => 'integer', 'description' => 'Enroll sort weight.', 'example' => 0],
                        'enroll_status' => ['type' => 'string', 'description' => 'Enroll record status.', 'example' => 'normal'],
                        'enroll_createtime' => ['type' => 'integer', 'description' => 'Enroll create timestamp.', 'example' => 1710000000],
                        'enroll_updatetime' => ['type' => 'integer', 'description' => 'Enroll update timestamp.', 'example' => 1710007200],
                    ],
                ],
            ],
        ],
        'TaskIndexData' => [
            'description' => 'Task list payload. Returns normal task rows when is_me=0 and joined task rows with enroll fields when is_me=1.',
            'oneOf' => [
                arr_of_cref('TaskListItem', 'Public task list when is_me=0.', [
                    ['id' => 1, 'title' => '治安巡逻活动', 'type' => '2'],
                ]),
                arr_of_cref('MyTaskListItem', 'Current user task list when is_me=1.', [
                    ['id' => 1, 'title' => '治安巡逻活动', 'flowstate' => 'signed'],
                ]),
            ],
        ],
        'TaskDetailData' => [
            'type' => 'object',
            'description' => 'Task detail payload with join and sign statistics.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'Task ID.', 'example' => 1],
                'images' => ['type' => 'array', 'description' => 'Task image URL list.', 'items' => ['type' => 'string', 'description' => 'Image URL.', 'example' => 'https://example.com/uploads/task-1.jpg'], 'example' => ['https://example.com/uploads/task-1.jpg']],
                'images_text' => ['type' => 'array', 'description' => 'Task image URL list generated by model accessor.', 'items' => ['type' => 'string', 'description' => 'Image URL.', 'example' => 'https://example.com/uploads/task-1.jpg'], 'example' => ['https://example.com/uploads/task-1.jpg']],
                'title' => ['type' => 'string', 'description' => 'Task title.', 'example' => '治安巡逻活动'],
                'leader_name' => ['type' => 'string', 'description' => 'Leader name.', 'example' => '李四'],
                'leader_mobile' => ['type' => 'string', 'description' => 'Leader mobile number.', 'example' => '13800138000'],
                'starttime' => ['type' => 'integer', 'description' => 'Task start timestamp.', 'example' => 1710000000],
                'endtime' => ['type' => 'integer', 'description' => 'Task end timestamp.', 'example' => 1710007200],
                'address' => ['type' => 'string', 'description' => 'Task address.', 'example' => 'XX街道社区广场'],
                'detailcontent' => ['type' => 'string', 'description' => 'Rich text task detail content.', 'example' => '<p>活动详情</p>'],
                'score' => ['type' => 'integer', 'description' => 'Task score rewarded after completion.', 'example' => 10],
                'createtime' => ['type' => 'integer', 'description' => 'Create timestamp.', 'example' => 1710000000],
                'starttime_text' => ['type' => 'string', 'description' => 'Formatted start time.', 'example' => '2026-04-14 09:00:00'],
                'endtime_text' => ['type' => 'string', 'description' => 'Formatted end time.', 'example' => '2026-04-14 11:00:00'],
                'createtime_text' => ['type' => 'string', 'description' => 'Formatted create time.', 'example' => '2026-04-13 18:00:00'],
                'join_num' => ['type' => 'integer', 'description' => 'Joined user count excluding cancelled enroll records.', 'example' => 20],
                'sign_num' => ['type' => 'integer', 'description' => 'Signed user count including signed and signedout states.', 'example' => 18],
                'signout_num' => ['type' => 'integer', 'description' => 'Signed-out user count.', 'example' => 15],
            ],
        ],
        'UserCenterData' => [
            'type' => 'object',
            'description' => 'Current user info payload.',
            'properties' => [
                'userinfo' => ['allOf' => [cref('UserInfo')], 'description' => 'Current token user information.'],
                'score' => ['type' => 'integer', 'description' => 'Current user score.', 'example' => 100],
                'group' => ['nullable' => true, 'description' => 'Current user group information. Null when not joined.', 'allOf' => [cref('GroupInfoData')]],
            ],
        ],
        'SystemInfoData' => [
            'type' => 'object',
            'description' => 'System overview payload.',
            'properties' => [
                'register_num' => ['type' => 'integer', 'description' => 'Registered volunteer police count. Calculated by type=0 and is_real=1.', 'example' => 128],
                'total_views' => ['type' => 'integer', 'description' => 'Total views of association introduction, train, task, style, honor, and group modules.', 'example' => 2048],
            ],
        ],
        'RichtextDetailData' => [
            'type' => 'object',
            'description' => 'Rich text detail payload.',
            'properties' => [
                'id' => ['type' => 'integer', 'description' => 'Rich text record ID.', 'example' => 1],
                'type' => ['type' => 'integer', 'description' => 'Rich text type: 1=用户协议, 2=隐私政策, 3=协会介绍.', 'enum' => [1, 2, 3], 'example' => 1],
                'name' => ['type' => 'string', 'description' => 'Rich text title.', 'example' => '用户协议'],
                'content' => ['type' => 'string', 'description' => 'Rich text HTML content.', 'example' => '<p>这里是富文本内容</p>'],
                'createtime' => ['type' => 'integer', 'description' => 'Create timestamp.', 'example' => 1710000000],
                'updatetime' => ['type' => 'integer', 'description' => 'Update timestamp.', 'example' => 1710003600],
            ],
        ],
    ];
}

function data_schema($route)
{
    switch (route_key($route)) {
        case 'api/banner/index':
        case 'api/train/index':
        case 'api/style/index':
        case 'api/honor/index':
            return cref('ImageListData');
        case 'api/group/index':
            return cref('GroupListData');
        case 'api/group/detail':
            return cref('GroupDetailData');
        case 'api/task/index':
            return cref('TaskIndexData');
        case 'api/task/detail':
            return cref('TaskDetailData');
        case 'api/common/init':
            return cref('CommonInitData');
        case 'api/common/upload':
        case 'api/index/upload':
        case 'api/index/bosUpload':
        case 'api/index/cosUpload':
            return cref('UploadData');
        case 'api/user/index':
            return cref('WelcomeData');
        case 'api/user/login':
        case 'api/user/mobilelogin':
        case 'api/user/register':
        case 'api/mini/getWechatMobile':
            return cref('UserAuthData');
        case 'api/user/userInfo':
            return cref('UserCenterData');
        case 'api/token/check':
        case 'api/token/refresh':
            return cref('TokenData');
        case 'api/system/info':
            return cref('SystemInfoData');
        case 'api/richtext/detail':
            return cref('RichtextDetailData');
        case 'api/index/getWechatMobile':
            return ['type' => 'string', 'description' => 'Mobile phone number.', 'example' => '13800138000'];
        default:
            return ['nullable' => true, 'description' => 'No structured success payload.', 'example' => null];
    }
}

function extra_params($route)
{
    $upload = [
        ['name' => 'file', 'type' => 'file', 'required' => true, 'description' => 'File to upload.', 'in' => 'body'],
        ['name' => 'chunkid', 'type' => 'string', 'required' => false, 'description' => 'Chunk upload identifier.', 'in' => 'body'],
        ['name' => 'action', 'type' => 'string', 'required' => false, 'description' => 'Chunk action.', 'in' => 'body'],
        ['name' => 'chunkindex', 'type' => 'integer', 'required' => false, 'description' => 'Chunk index starting from 0.', 'in' => 'body'],
        ['name' => 'chunkcount', 'type' => 'integer', 'required' => false, 'description' => 'Total chunk count.', 'in' => 'body'],
        ['name' => 'filename', 'type' => 'string', 'required' => false, 'description' => 'Original filename.', 'in' => 'body'],
        ['name' => 'key', 'type' => 'string', 'required' => false, 'description' => 'Cloud object key.', 'in' => 'body'],
        ['name' => 'uploadId', 'type' => 'string', 'required' => false, 'description' => 'Multipart upload ID.', 'in' => 'body'],
    ];

    $map = [
        'api/common/captcha' => [['name' => 'id', 'type' => 'string', 'required' => false, 'description' => 'Captcha identifier.', 'in' => 'query']],
        'api/index/getToken' => [['name' => 'user_id', 'type' => 'integer', 'required' => false, 'description' => 'Debug user ID.', 'in' => 'query']],
        'api/index/wechatAuthLogin' => [['name' => 'code', 'type' => 'string', 'required' => true, 'description' => 'WeChat OAuth code.', 'in' => 'query']],
        'api/index/wechatLogin' => [
            ['name' => 'code', 'type' => 'string', 'required' => true, 'description' => 'Mini program login code.', 'in' => 'query'],
            ['name' => 'nick_name', 'type' => 'string', 'required' => false, 'description' => 'Nickname.', 'in' => 'query'],
            ['name' => 'avatar_url', 'type' => 'string', 'required' => false, 'description' => 'Avatar URL.', 'in' => 'query'],
        ],
        'api/index/getWechatMobile' => [
            ['name' => 'encryptedData', 'type' => 'string', 'required' => true, 'description' => 'Encrypted user phone payload.', 'in' => 'query'],
            ['name' => 'iv', 'type' => 'string', 'required' => true, 'description' => 'Initialization vector.', 'in' => 'query'],
            ['name' => 'code', 'type' => 'string', 'required' => true, 'description' => 'Mini program login code.', 'in' => 'query'],
            ['name' => 'name', 'type' => 'string', 'required' => false, 'description' => 'Name parameter.', 'in' => 'query'],
            ['name' => 'nick_name', 'type' => 'string', 'required' => false, 'description' => 'Nickname.', 'in' => 'query'],
            ['name' => 'avatar_url', 'type' => 'string', 'required' => false, 'description' => 'Avatar URL.', 'in' => 'query'],
        ],
        'api/mini/getWechatMobile' => [
            ['name' => 'encryptedData', 'type' => 'string', 'required' => true, 'description' => 'Encrypted user phone payload.', 'in' => 'query'],
            ['name' => 'iv', 'type' => 'string', 'required' => true, 'description' => 'Initialization vector.', 'in' => 'query'],
            ['name' => 'code', 'type' => 'string', 'required' => true, 'description' => 'Mini program login code.', 'in' => 'query'],
            ['name' => 'nick_name', 'type' => 'string', 'required' => false, 'description' => 'Nickname.', 'in' => 'query'],
            ['name' => 'avatar_url', 'type' => 'string', 'required' => false, 'description' => 'Avatar URL.', 'in' => 'query'],
        ],
        'api/mini/wechatLogin' => [
            ['name' => 'code', 'type' => 'string', 'required' => true, 'description' => 'Mini program login code.', 'in' => 'query'],
            ['name' => 'nick_name', 'type' => 'string', 'required' => false, 'description' => 'Nickname.', 'in' => 'query'],
            ['name' => 'avatar_url', 'type' => 'string', 'required' => false, 'description' => 'Avatar URL.', 'in' => 'query'],
        ],
        'api/index/upload' => $upload,
        'api/index/bosUpload' => $upload,
        'api/index/cosUpload' => $upload,
    ];

    return $map[route_key($route)] ?? [];
}

function special_responses($route)
{
    $route = route_key($route);
    if ($route === 'api/common/captcha') {
        return ['200' => ['description' => 'Captcha image response.', 'content' => ['image/png' => ['schema' => ['type' => 'string', 'format' => 'binary', 'description' => 'Captcha image.', 'example' => 'binary-image']]]]];
    }
    if ($route === 'api/index/getToken') {
        return ['200' => ['description' => 'Plain text token returned in debug mode.', 'content' => ['text/plain' => ['schema' => ['type' => 'string', 'description' => 'Token string.', 'example' => 'uuid-token']]]]];
    }
    return [];
}

function build_op(array $doc)
{
    $route = (string)$doc['route'];
    $method = strtolower((string)$doc['method']);
    $path = route_path($route);
    preg_match_all('/\{([^}]+)\}/', $path, $m);
    $pathNames = $m[1] ?? [];
    $params = $doc['paramsList'] ?: extra_params($route);
    $headers = $doc['headersList'] ?: [];
    $parameters = [];
    $bodyProps = [];
    $bodyReq = [];
    $multipart = false;

    foreach ($params as $p) {
        $name = $p['name'] ?? '';
        if ($name === '') {
            continue;
        }
        $schema = pschema($p);
        $required = !empty($p['required']);
        $in = $p['in'] ?? null;
        if (in_array($name, $pathNames, true)) {
            $parameters[] = ['name' => $name, 'in' => 'path', 'required' => true, 'description' => $schema['description'], 'schema' => $schema];
        } elseif ($in === 'query' || ($method === 'get' && $in !== 'body')) {
            $parameters[] = ['name' => $name, 'in' => 'query', 'required' => $required, 'description' => $schema['description'], 'schema' => $schema];
        } else {
            if (($p['type'] ?? '') === 'file') {
                $multipart = true;
            }
            $bodyProps[$name] = $schema;
            if ($required) {
                $bodyReq[] = $name;
            }
        }
    }

    foreach ($headers as $h) {
        $name = $h['name'] ?? '';
        if ($name === '' || ($name === 'token' && !empty($doc['needLogin']))) {
            continue;
        }
        $parameters[] = [
            'name' => $name,
            'in' => 'header',
            'required' => !empty($h['required']),
            'description' => $h['description'] ?? 'Header parameter.',
            'schema' => pschema($h),
        ];
    }

    $op = [
        'tags' => [(string)$doc['section']],
        'summary' => trim((string)$doc['title']) ?: basename(str_replace('\\', '/', $route)),
        'description' => (trim((string)$doc['summary']) ?: trim((string)$doc['title']) ?: 'Operation.')
            . (!empty($doc['needRight']) ? "\n\nRequires login and permission node validation." : (!empty($doc['needLogin']) ? "\n\nRequires login." : "\n\nCan be called without login.")),
        'operationId' => op_id($method, $route),
        'responses' => special_responses($route) ?: [
            '200' => [
                'description' => 'Actual success envelope used by the project. Business errors may still return HTTP 200 with a non-200 body code.',
                'content' => ['application/json' => ['schema' => env_schema(data_schema($route))]],
            ],
        ],
    ];

    if ($parameters) {
        $op['parameters'] = $parameters;
    }
    if ($method !== 'get' && $bodyProps) {
        $schema = ['type' => 'object', 'properties' => $bodyProps];
        if ($bodyReq) {
            $schema['required'] = array_values(array_unique($bodyReq));
        }
        $op['requestBody'] = ['required' => !empty($bodyReq), 'content' => [($multipart ? 'multipart/form-data' : 'application/json') => ['schema' => $schema]]];
    }
    if (!empty($doc['needLogin'])) {
        $op['security'] = [['TokenAuth' => []]];
        $op['responses']['401'] = ['description' => 'Login required or token invalid.', 'content' => ['application/json' => ['schema' => cref('ApiErrorEnvelope')]]];
    }
    if (!empty($doc['needRight'])) {
        $op['responses']['403'] = ['description' => 'Permission denied.', 'content' => ['application/json' => ['schema' => cref('ApiErrorEnvelope')]]];
    }
    return [$path, $method, $op];
}

$builder = new Builder(classes());
$docsList = $builder->parse();
$paths = [];
$tags = [];
foreach ($docsList as $section => $methods) {
    $tags[] = ['name' => (string)$section, 'description' => (string)$section . ' API group.'];
    foreach ($methods as $doc) {
        if (!is_array($doc) || empty($doc['route']) || empty($doc['method'])) {
            continue;
        }
        [$path, $method, $op] = build_op($doc);
        $paths[$path][$method] = $op;
    }
}

ksort($paths);
$title = (string)config('site.name') ?: 'API Documentation';
$spec = [
    'openapi' => '3.0.3',
    'info' => ['title' => $title, 'version' => '1.0.0', 'description' => 'OpenAPI 3.0.3 document generated from the current FastAdmin/ThinkPHP project template.'],
    'servers' => [['url' => 'http://localhost', 'description' => 'Local development server.']],
    'tags' => array_values($tags),
    'paths' => $paths,
    'components' => [
        'securitySchemes' => ['TokenAuth' => ['type' => 'apiKey', 'in' => 'header', 'name' => 'token', 'description' => 'Token header used by the current project.']],
        'schemas' => components(),
    ],
];

$spec = sanitize_value($spec);
$file = dirname(__DIR__) . '/swagger.json';
$json = json_encode($spec, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_PRETTY_PRINT | JSON_INVALID_UTF8_SUBSTITUTE);
if ($json === false) {
    throw new RuntimeException('Failed to encode swagger spec: ' . json_last_error_msg());
}
file_put_contents($file, $json);
echo "Generated: {$file}\n";
