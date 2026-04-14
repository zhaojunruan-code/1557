import { useNavigate, useParams } from 'react-router-dom';
import { ChevronLeft, Share2 } from 'lucide-react';
import { useAppContext } from '../AppContext';

export default function ActivityDetail() {
  const navigate = useNavigate();
  const { id } = useParams();
  const { joinedActivities, joinActivity } = useAppContext();
  
  const activityId = id || '1';
  const isJoined = joinedActivities.includes(activityId);

  return (
    <div className="min-h-screen bg-gray-50 flex flex-col">
      {/* Header */}
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex items-center border-b border-gray-100">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">活动详情</h1>
      </div>

      <div className="flex-1 overflow-y-auto pb-16">
        {/* Banner */}
        <div className="w-full h-48 bg-gray-200">
          <img 
            src="https://picsum.photos/seed/activity1/800/400" 
            alt="Activity Banner" 
            className="w-full h-full object-cover"
          />
        </div>

        {/* Title Section */}
        <div className="bg-white px-4 py-4 mb-2">
          <h2 className="text-xl font-medium border-l-4 border-blue-600 pl-2 mb-4 leading-tight">参加听证会</h2>
          
          <div className="flex items-center justify-between mb-4">
            <div className="flex items-center space-x-2">
              <a href="tel:1234567890" className="flex items-center space-x-2 text-gray-700 active:text-blue-600">
                <div className="w-8 h-8 bg-green-100 rounded-full flex items-center justify-center text-green-600">
                  📞
                </div>
                <span>联系负责人</span>
              </a>
              <span className="px-2 py-0.5 bg-blue-50 text-blue-500 text-xs rounded">进行中</span>
            </div>
          </div>

          <div className="space-y-3 text-sm text-gray-600">
            <div className="flex">
              <span className="w-20 text-gray-500">开始时间</span>
              <span>2026-04-01 09:00:00</span>
            </div>
            <div className="flex">
              <span className="w-20 text-gray-500">结束时间</span>
              <span>2026-04-01 11:00:00</span>
            </div>
            <div className="flex">
              <span className="w-20 text-gray-500">活动地点</span>
              <span>综治中心</span>
            </div>
            <div className="flex">
              <span className="w-20 text-gray-500">发起组织</span>
              <span>肃宁义警</span>
            </div>
          </div>

          <div className="mt-4 pt-4 border-t border-gray-100 space-y-3">
            <div className="flex justify-between items-center text-sm">
              <div className="flex -space-x-2">
                <img src="https://api.dicebear.com/7.x/avataaars/svg?seed=1" className="w-6 h-6 rounded-full bg-gray-200 border border-white" />
              </div>
              <span className="text-gray-500">{isJoined ? '2' : '1'}人参加</span>
            </div>
            <div className="flex justify-between items-center text-sm">
              <div className="flex -space-x-2">
                <img src="https://api.dicebear.com/7.x/avataaars/svg?seed=1" className="w-6 h-6 rounded-full bg-gray-200 border border-white" />
              </div>
              <span className="text-gray-500">1人签到</span>
            </div>
            <div className="flex justify-between items-center text-sm">
              <div className="flex -space-x-2">
                <img src="https://api.dicebear.com/7.x/avataaars/svg?seed=1" className="w-6 h-6 rounded-full bg-gray-200 border border-white" />
              </div>
              <span className="text-gray-500">1人签退</span>
            </div>
          </div>
        </div>

        {/* Details */}
        <div className="bg-white px-4 py-4 mb-2">
          <h3 className="text-base font-medium mb-3">活动详情</h3>
          <p className="text-gray-600 text-sm leading-relaxed">
            参加听证会，协助维持秩序，提供必要的指引服务。
          </p>
        </div>
      </div>

      {/* Bottom Action Bar */}
      <div className="fixed bottom-0 w-full bg-white border-t border-gray-200 px-4 py-2 flex items-center space-x-4 z-50">
        <Share2 className="text-gray-600" size={24} />
        <button 
          className={`flex-1 py-2.5 rounded-lg font-medium transition-colors ${
            isJoined ? 'bg-gray-300 text-gray-600 cursor-not-allowed' : 'bg-blue-500 text-white active:bg-blue-600'
          }`}
          onClick={() => {
            if (!isJoined) {
              joinActivity(activityId);
              alert('报名成功！');
            }
          }}
          disabled={isJoined}
        >
          {isJoined ? '已报名' : '报名'}
        </button>
      </div>
    </div>
  );
}
