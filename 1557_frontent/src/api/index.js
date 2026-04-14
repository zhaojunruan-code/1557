import { request } from "@/http";

/**
 * @typedef {object} ApiBannerIndexParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiBannerIndexResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - 对象
 * @property {number} data.id - Record ID.
 * @property {string} data.image - Absolute image URL.
 */
/**
 * 轮播图列表
 * @param {ApiBannerIndexParams} params 请求参数
 * @returns {Promise<ApiBannerIndexResponse>} 响应数据
 */
export function apiBannerIndex(params = {}) {
  return request({
    url: "/api/banner/index",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiGroupIndexParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiGroupIndexResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - 对象
 * @property {number} data.id - Group ID.
 * @property {string} data.title - Group title.
 * @property {string} data.leader_name - Leader name.
 */
/**
 * 社区警务列表
 * @param {ApiGroupIndexParams} params 请求参数
 * @returns {Promise<ApiGroupIndexResponse>} 响应数据
 */
export function apiGroupIndex(params = {}) {
  return request({
    url: "/api/group/index",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiHonorIndexParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiHonorIndexResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - 对象
 * @property {number} data.id - Record ID.
 * @property {string} data.image - Absolute image URL.
 */
/**
 * 荣誉墙列表
 * @param {ApiHonorIndexParams} params 请求参数
 * @returns {Promise<ApiHonorIndexResponse>} 响应数据
 */
export function apiHonorIndex(params = {}) {
  return request({
    url: "/api/honor/index",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiRichtextDetailParams
 * @property {number} type - 类型:1=用户协议,2=隐私政策,3=协会介绍
 */
/**
 * @typedef {object} ApiRichtextDetailResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - Rich text detail payload.
 */
/**
 * 富文本详情
 * @param {ApiRichtextDetailParams} params 请求参数
 * @returns {Promise<ApiRichtextDetailResponse>} 响应数据
 */
export function apiRichtextDetail(params = {}) {
  return request({
    url: "/api/richtext/detail",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiStyleIndexParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiStyleIndexResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - 对象
 * @property {number} data.id - Record ID.
 * @property {string} data.image - Absolute image URL.
 */
/**
 * 义警风采列表
 * @param {ApiStyleIndexParams} params 请求参数
 * @returns {Promise<ApiStyleIndexResponse>} 响应数据
 */
export function apiStyleIndex(params = {}) {
  return request({
    url: "/api/style/index",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiSystemInfoParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiSystemInfoResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - System overview payload.
 */
/**
 * 系统信息
 * @param {ApiSystemInfoParams} params 请求参数
 * @returns {Promise<ApiSystemInfoResponse>} 响应数据
 */
export function apiSystemInfo(params = {}) {
  return request({
    url: "/api/system/info",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiTaskDetailParams
 * @property {number} id - 任务ID
 */
/**
 * @typedef {object} ApiTaskDetailResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - Task detail payload with join and sign statistics.
 */
/**
 * 任务详情
 * @param {ApiTaskDetailParams} params 请求参数
 * @returns {Promise<ApiTaskDetailResponse>} 响应数据
 */
export function apiTaskDetail(params = {}) {
  return request({
    url: "/api/task/detail",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiTrainIndexParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiTrainIndexResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - 对象
 * @property {number} data.id - Record ID.
 * @property {string} data.image - Absolute image URL.
 */
/**
 * 教育培训列表
 * @param {ApiTrainIndexParams} params 请求参数
 * @returns {Promise<ApiTrainIndexResponse>} 响应数据
 */
export function apiTrainIndex(params = {}) {
  return request({
    url: "/api/train/index",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiGroupJoinParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiGroupJoinResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {string} data - No structured success payload.
 */
/**
 * 加入组织
 * @param {ApiGroupJoinParams} params 请求参数
 * @returns {Promise<ApiGroupJoinResponse>} 响应数据
 */
export function apiGroupJoin(params = {}) {
  return request({
    url: "/api/group/join",
    method: "post",
    data: params
  });
}

/**
 * @typedef {object} ApiTaskIndexParams
 * @property {number} type - 类型:0=全部,1=待开始,2=进行中,3=已结束
 * @property {number} is_me - 是否只看我自己的活动:0=否,1=是
 */
/**
 * @typedef {object} ApiTaskIndexResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {string} data - Task list payload. Returns normal task rows when is_me=0 and joined task rows with enroll fields when is_me=1.
 */
/**
 * 任务列表
 * @param {ApiTaskIndexParams} params 请求参数
 * @returns {Promise<ApiTaskIndexResponse>} 响应数据
 */
export function apiTaskIndex(params = {}) {
  return request({
    url: "/api/task/index",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiGroupDetailParams
 * @property {number} id - 社区警务ID
 */
/**
 * @typedef {object} ApiGroupDetailResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - Community police detail payload with all volunteer users in this community.
 */
/**
 * 社区警务详情
 * @param {ApiGroupDetailParams} params 请求参数
 * @returns {Promise<ApiGroupDetailResponse>} 响应数据
 */
export function apiGroupDetail(params = {}) {
  return request({
    url: "/api/group/detail",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiCommonUploadParams
 * @property {string} file - 文件流
 */
/**
 * @typedef {object} ApiCommonUploadResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - Upload result.
 */
/**
 * 上传文件
 * @param {ApiCommonUploadParams} params 请求参数
 * @returns {Promise<ApiCommonUploadResponse>} 响应数据
 */
export function apiCommonUpload(params = {}) {
  return request({
    url: "/api/common/upload",
    method: "post",
    data: params
  });
}

/**
 * @typedef {object} ApiTaskJoinParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiTaskJoinResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {string} data - No structured success payload.
 */
/**
 * 报名活动
 * @param {ApiTaskJoinParams} params 请求参数
 * @returns {Promise<ApiTaskJoinResponse>} 响应数据
 */
export function apiTaskJoin(params = {}) {
  return request({
    url: "/api/task/join",
    method: "post",
    data: params
  });
}

/**
 * @typedef {object} ApiTaskSignParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiTaskSignResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {string} data - No structured success payload.
 */
/**
 * 活动签到
 * @param {ApiTaskSignParams} params 请求参数
 * @returns {Promise<ApiTaskSignResponse>} 响应数据
 */
export function apiTaskSign(params = {}) {
  return request({
    url: "/api/task/sign",
    method: "post",
    data: params
  });
}

/**
 * @typedef {object} ApiTaskSignoutParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiTaskSignoutResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {string} data - No structured success payload.
 */
/**
 * 活动签退
 * @param {ApiTaskSignoutParams} params 请求参数
 * @returns {Promise<ApiTaskSignoutResponse>} 响应数据
 */
export function apiTaskSignout(params = {}) {
  return request({
    url: "/api/task/signout",
    method: "post",
    data: params
  });
}

/**
 * @typedef {object} ApiIndexWechatLoginParams
 * @property {string} code - Mini program login code.
 * @property {string} nick_name - Nickname.
 * @property {string} avatar_url - Avatar URL.
 */
/**
 * @typedef {object} ApiIndexWechatLoginResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {string} data - No structured success payload.
 */
/**
 * wechatLogin
 * @param {ApiIndexWechatLoginParams} params 请求参数
 * @returns {Promise<ApiIndexWechatLoginResponse>} 响应数据
 */
export function apiIndexWechatLogin(params = {}) {
  return request({
    url: "/api/index/wechatLogin",
    method: "get",
    data: params
  });
}

/**
 * @typedef {object} ApiUserUserInfoParams
 * @description 【请求参数】请补充字段说明
 */
/**
 * @typedef {object} ApiUserUserInfoResponse
 * @property {number} code - Business status code returned by the API.
 * @property {string} msg - Human-readable message returned by the API.
 * @property {number} time - Unix timestamp returned by the API.
 * @property {object} data - Current user info payload.
 */
/**
 * 用户信息
 * @param {ApiUserUserInfoParams} params 请求参数
 * @returns {Promise<ApiUserUserInfoResponse>} 响应数据
 */
export function apiUserUserInfo(params = {}) {
  return request({
    url: "/api/user/userInfo",
    method: "get",
    data: params
  });
}