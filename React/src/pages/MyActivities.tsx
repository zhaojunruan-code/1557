import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { ChevronLeft } from 'lucide-react';
import { useAppContext } from '../AppContext';

export default function MyActivities() {
  const navigate = useNavigate();
  const { joinedActivities } = useAppContext();
  const [activeTab, setActiveTab] = useState('全部');
  const [signStatus, setSignStatus] = useState<Record<string, 'none' | 'signedIn' | 'signedOut'>>({});

  const tabs = ['全部', '待开始', '进行中', '已结束'];

  // Mock data for activities based on IDs
  const activityData: Record<string, any> = {
    '1': {
      title: "参加听证会",
      status: "已结束",
      time: "09:00 - 11:00",
      date: "2026年04月01日 - 04月01日",
      org: "肃宁义警"
    },
    '2': {
      title: "未成年嫌疑人李同学心理疏导",
      status: "进行中",
      time: "12:10 - 17:00",
      date: "2026年03月30日 - 03月30日",
      org: "肃宁义警"
    },
    '3': {
      title: "防校园欺凌宣传",
      status: "待开始",
      time: "10:00 - 12:00",
      date: "2026年04月15日 - 04月15日",
      org: "肃宁义警"
    }
  };

  const handleSignIn = (e: React.MouseEvent, id: string) => {
    e.stopPropagation();
    setSignStatus(prev => ({ ...prev, [id]: 'signedIn' }));
    alert('签到成功！');
  };

  const handleSignOut = (e: React.MouseEvent, id: string) => {
    e.stopPropagation();
    setSignStatus(prev => ({ ...prev, [id]: 'signedOut' }));
    alert('签退成功！');
  };

  const filteredActivities = joinedActivities.filter(id => {
    const activity = activityData[id] || { status: '进行中' };
    if (activeTab === '全部') return true;
    return activity.status === activeTab;
  });

  return (
    <div className="min-h-screen bg-gray-50 flex flex-col">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex items-center border-b border-gray-100">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">我的活动</h1>
      </div>

      <div className="bg-white mt-2 flex-1">
        <div className="flex border-b border-gray-100">
          {tabs.map(tab => (
            <div 
              key={tab}
              className={`flex-1 py-3 text-center text-sm cursor-pointer ${
                activeTab === tab ? 'font-medium text-blue-600 border-b-2 border-blue-600' : 'text-gray-500'
              }`}
              onClick={() => setActiveTab(tab)}
            >
              {tab}
            </div>
          ))}
        </div>

        <div className="px-4 py-2">
          {filteredActivities.length === 0 ? (
            <div className="text-center text-gray-500 py-10">
              暂无相关活动
            </div>
          ) : (
            filteredActivities.map(id => {
              const activity = activityData[id] || {
                title: `活动 ${id}`,
                status: "进行中",
                time: "未知",
                date: "未知",
                org: "未知"
              };
              
              const currentSignStatus = signStatus[id] || 'none';
              
              return (
                <div 
                  key={id}
                  className="py-4 border-b border-gray-100 cursor-pointer"
                  onClick={() => navigate(`/activity/${id}`)}
                >
                  <h3 className="font-medium text-base mb-2">{activity.title}</h3>
                  <div className="flex items-center justify-between mb-3">
                    <div className="flex items-center space-x-2">
                      <span className={`px-2 py-0.5 text-xs rounded ${
                        activity.status === '已结束' ? 'bg-gray-100 text-gray-500' :
                        activity.status === '待开始' ? 'bg-orange-50 text-orange-500' :
                        'bg-blue-50 text-blue-500'
                      }`}>
                        {activity.status}
                      </span>
                      <span className="text-green-500 text-xs bg-green-50 px-2 py-0.5 rounded">已报名</span>
                    </div>
                    
                    {/* 签到/签退按钮 */}
                    {activity.status === '进行中' && (
                      <div className="flex space-x-2">
                        <button 
                          className={`px-3 py-1 text-xs rounded-full border ${
                            currentSignStatus !== 'none' 
                              ? 'bg-gray-100 text-gray-400 border-gray-200 cursor-not-allowed' 
                              : 'bg-blue-50 text-blue-600 border-blue-200 active:bg-blue-100'
                          }`}
                          onClick={(e) => currentSignStatus === 'none' && handleSignIn(e, id)}
                          disabled={currentSignStatus !== 'none'}
                        >
                          {currentSignStatus !== 'none' ? '已签到' : '签到'}
                        </button>
                        <button 
                          className={`px-3 py-1 text-xs rounded-full border ${
                            currentSignStatus === 'signedOut'
                              ? 'bg-gray-100 text-gray-400 border-gray-200 cursor-not-allowed'
                              : currentSignStatus === 'signedIn'
                                ? 'bg-orange-50 text-orange-600 border-orange-200 active:bg-orange-100'
                                : 'bg-gray-50 text-gray-400 border-gray-200 cursor-not-allowed'
                          }`}
                          onClick={(e) => currentSignStatus === 'signedIn' && handleSignOut(e, id)}
                          disabled={currentSignStatus !== 'signedIn'}
                        >
                          {currentSignStatus === 'signedOut' ? '已签退' : '签退'}
                        </button>
                      </div>
                    )}
                  </div>
                  <div className="space-y-2 text-sm text-gray-600">
                    <div className="flex items-center space-x-2">
                      <span className="text-blue-500">⏱️</span>
                      <span className="w-20">任务时间</span>
                      <span>{activity.time}</span>
                    </div>
                    <div className="flex items-center space-x-2">
                      <span className="text-blue-500">📅</span>
                      <span className="w-20">任务日期</span>
                      <span>{activity.date}</span>
                    </div>
                    <div className="flex items-center space-x-2">
                      <span className="text-blue-500">🏢</span>
                      <span className="w-20">组织单位</span>
                      <span>{activity.org}</span>
                    </div>
                  </div>
                </div>
              );
            })
          )}
        </div>
      </div>
    </div>
  );
}
