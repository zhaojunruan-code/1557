import { useNavigate } from 'react-router-dom';
import { Bell, ChevronRight } from 'lucide-react';

export default function Home() {
  const navigate = useNavigate();

  const navItems = [
    { icon: '📝', label: '义警注册', path: '/register', color: 'bg-orange-100 text-orange-500' },
    { icon: '🏢', label: '协会介绍', path: '#', color: 'bg-blue-100 text-blue-500' },
    { icon: '👥', label: '教育培训', path: '/education', color: 'bg-green-100 text-green-500' },
    { icon: '🗺️', label: '任务管理', path: '/activities', color: 'bg-emerald-100 text-emerald-500' },
    { icon: '🏆', label: '积分排名', path: '/ranking', color: 'bg-yellow-100 text-yellow-500' },
    { icon: '🛡️', label: '义警风采', path: '/gallery', color: 'bg-cyan-100 text-cyan-500' },
    { icon: '🏅', label: '荣誉墙', path: '/honors', color: 'bg-amber-100 text-amber-500' },
    { icon: '🏘️', label: '1+N社区警务', path: '/community', color: 'bg-indigo-100 text-indigo-500' },
  ];

  return (
    <div className="min-h-full bg-gray-50 pb-6">
      {/* Header */}
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex justify-center items-center">
        <h1 className="text-lg font-medium">肃宁义警</h1>
      </div>

      {/* Carousel Placeholder */}
      <div className="w-full h-48 bg-gray-200 relative">
        <img 
          src="https://picsum.photos/seed/police1/800/400" 
          alt="Banner" 
          className="w-full h-full object-cover"
        />
      </div>

      {/* Notification */}
      <div className="bg-white px-4 py-3 flex items-center space-x-3 mb-2">
        <div className="text-blue-500 font-bold leading-tight border-r border-gray-200 pr-3">
          <div>通知</div>
          <div>通报</div>
        </div>
        <div className="text-sm text-gray-600 flex-1 truncate">
          关于开展2026年度义警招募的通知...
        </div>
      </div>

      {/* Navigation Grid */}
      <div className="bg-white grid grid-cols-4 gap-y-6 py-6 mb-2">
        {navItems.map((item, index) => (
          <div 
            key={index} 
            className="flex flex-col items-center space-y-2 cursor-pointer"
            onClick={() => item.path !== '#' && navigate(item.path)}
          >
            <div className={`w-12 h-12 rounded-2xl flex items-center justify-center text-2xl ${item.color}`}>
              {item.icon}
            </div>
            <span className="text-xs text-gray-700">{item.label}</span>
          </div>
        ))}
      </div>

      {/* 义警风采 */}
      <div className="bg-white mb-2 py-3">
        <div className="flex justify-between items-center px-4 mb-3">
          <h2 className="text-blue-600 font-medium text-lg border-l-4 border-blue-600 pl-2 leading-none">义警风采</h2>
          <span className="text-xs text-gray-500 flex items-center cursor-pointer" onClick={() => navigate('/gallery')}>查看所有 <ChevronRight size={14} /></span>
        </div>
        <div className="flex overflow-x-auto px-4 space-x-3 pb-2 hide-scrollbar">
          {[1, 2, 3].map((i) => (
            <div key={i} className="flex-none w-40 h-28 rounded-lg overflow-hidden relative">
              <img src={`https://picsum.photos/seed/style${i}/300/200`} alt="风采" className="w-full h-full object-cover" />
            </div>
          ))}
        </div>
      </div>

      {/* Stats */}
      <div className="flex px-4 space-x-3 mb-2">
        <div className="flex-1 bg-white rounded-lg p-4 flex flex-col justify-center relative overflow-hidden">
          <div className="text-sm text-gray-600 mb-1 relative z-10">义警志愿者总数</div>
          <div className="text-2xl font-bold text-blue-600 relative z-10">1,851</div>
          <div className="absolute right-2 bottom-2 opacity-20 text-4xl">👥</div>
        </div>
        <div className="flex-1 bg-white rounded-lg p-4 flex flex-col justify-center relative overflow-hidden">
          <div className="text-sm text-gray-600 mb-1 relative z-10">总浏览量</div>
          <div className="text-2xl font-bold text-blue-400 relative z-10">179,961</div>
          <div className="absolute right-2 bottom-2 opacity-20 text-4xl">👁️</div>
        </div>
      </div>

      {/* Tabs for Activities */}
      <div className="bg-white min-h-[300px]">
        <div className="flex border-b border-gray-100">
          <div className="flex-1 py-3 text-center font-medium text-blue-600 border-b-2 border-blue-600">公益活动</div>
        </div>
        
        {/* Town filters */}
        <div className="flex overflow-x-auto px-4 py-3 space-x-4 text-sm whitespace-nowrap border-b border-gray-50 hide-scrollbar">
          <span className="text-blue-600 border-b border-blue-600 pb-1">肃宁</span>
          <span className="text-gray-600">城关镇</span>
          <span className="text-gray-600">尚村镇</span>
          <span className="text-gray-600">河北留善寺镇</span>
          <span className="text-gray-600">窝北镇</span>
          <span className="text-gray-600">付佐镇</span>
        </div>

        {/* Activity List */}
        <div className="px-4 py-2">
          <ActivityCard 
            id="1"
            title="参加听证会" 
            status="已结束" 
            count="1/不限"
            time="09:00 - 11:00"
            date="2026年04月01日 - 04月01日"
            org="肃宁义警"
          />
          <ActivityCard 
            id="2"
            title="未成年嫌疑人李同学心理疏导" 
            status="已结束" 
            count="3/不限"
            time="12:10 - 17:00"
            date="2026年03月30日 - 03月30日"
            org="肃宁义警"
          />
        </div>
      </div>
    </div>
  );
}

function ActivityCard({ id, title, status, count, time, date, org }: any) {
  const navigate = useNavigate();
  return (
    <div 
      className="py-4 border-b border-gray-100 cursor-pointer"
      onClick={() => navigate(`/activity/${id}`)}
    >
      <h3 className="font-medium text-base mb-2">{title}</h3>
      <div className="flex items-center space-x-2 mb-3">
        <span className="px-2 py-0.5 bg-blue-50 text-blue-500 text-xs rounded">{status}</span>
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
