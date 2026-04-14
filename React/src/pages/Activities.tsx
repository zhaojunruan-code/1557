import { useState } from 'react';
import { useNavigate } from 'react-router-dom';

export default function Activities() {
  const navigate = useNavigate();
  const [activeTab, setActiveTab] = useState('全部');

  const tabs = ['全部', '待开始', '进行中', '已结束'];

  const activities = [
    {
      id: "1",
      title: "参加听证会",
      status: "已结束",
      count: "1/不限",
      time: "09:00 - 11:00",
      date: "2026年04月01日 - 04月01日",
      org: "肃宁义警"
    },
    {
      id: "2",
      title: "未成年嫌疑人李同学心理疏导",
      status: "进行中",
      count: "3/不限",
      time: "12:10 - 17:00",
      date: "2026年04月10日 - 04月10日",
      org: "肃宁义警"
    },
    {
      id: "3",
      title: "防校园欺凌宣传",
      status: "待开始",
      count: "0/不限",
      time: "10:00 - 12:00",
      date: "2026年04月15日 - 04月15日",
      org: "肃宁义警"
    }
  ];

  const filteredActivities = activities.filter(activity => {
    if (activeTab === '全部') return true;
    return activity.status === activeTab;
  });

  return (
    <div className="min-h-full bg-gray-50 pb-6 flex flex-col">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex justify-center items-center border-b border-gray-100">
        <h1 className="text-lg font-medium">活动管理</h1>
      </div>
      
      <div className="bg-white mt-2 flex-1">
        <div className="flex border-b border-gray-100 sticky top-[49px] bg-white z-10">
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
            filteredActivities.map(activity => (
              <ActivityCard 
                key={activity.id}
                {...activity}
                navigate={navigate}
              />
            ))
          )}
        </div>
      </div>
    </div>
  );
}

function ActivityCard({ id, title, status, count, time, date, org, navigate }: any) {
  return (
    <div 
      className="py-4 border-b border-gray-100 cursor-pointer"
      onClick={() => navigate(`/activity/${id}`)}
    >
      <h3 className="font-medium text-base mb-2">{title}</h3>
      <div className="flex items-center space-x-2 mb-3">
        <span className={`px-2 py-0.5 text-xs rounded ${
          status === '已结束' ? 'bg-gray-100 text-gray-500' :
          status === '待开始' ? 'bg-orange-50 text-orange-500' :
          'bg-blue-50 text-blue-500'
        }`}>
          {status}
        </span>
        <span className="text-yellow-500 text-xs bg-yellow-50 px-2 py-0.5 rounded">{count}</span>
      </div>
      <div className="space-y-2 text-sm text-gray-600">
        <div className="flex items-center space-x-2">
          <span className="text-blue-500">⏱️</span>
          <span className="w-20">任务时间</span>
          <span>{time}</span>
        </div>
        <div className="flex items-center space-x-2">
          <span className="text-blue-500">📅</span>
          <span className="w-20">任务日期</span>
          <span>{date}</span>
        </div>
        <div className="flex items-center space-x-2">
          <span className="text-blue-500">🏢</span>
          <span className="w-20">组织单位</span>
          <span>{org}</span>
        </div>
      </div>
    </div>
  );
}
