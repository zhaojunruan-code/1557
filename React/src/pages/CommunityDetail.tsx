import { useNavigate, useParams } from 'react-router-dom';
import { ChevronLeft, Share2, Heart } from 'lucide-react';
import { useAppContext } from '../AppContext';

export default function CommunityDetail() {
  const navigate = useNavigate();
  const { id } = useParams();
  const { joinedOrgs, joinOrg } = useAppContext();
  
  const orgName = id || '城关镇';
  const isJoined = joinedOrgs.includes(orgName);

  const members = [
    { name: 'qwe', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=qwe' },
    { name: '何卫国', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=he' },
    { name: '高毅', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=gao' },
    { name: '刘曼', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=liu' },
    { name: '马香苓', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=ma' },
    { name: '李雪芝', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=li' },
    { name: '倪佳宁', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=ni' },
    { name: '刘红凯', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=liuh' },
    { name: '方振强', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=fang' },
    { name: '王建芬', avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=wang' },
  ];

  return (
    <div className="min-h-screen bg-gray-50 flex flex-col">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex items-center border-b border-gray-100">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">{orgName}</h1>
      </div>

      <div className="flex-1 overflow-y-auto pb-16">
        <div className="w-full h-48 bg-gray-200 relative">
          <img 
            src="https://picsum.photos/seed/community/800/400" 
            alt="Banner" 
            className="w-full h-full object-cover"
          />
          <div className="absolute top-4 right-4 w-16 h-16 bg-white rounded-full flex items-center justify-center shadow-lg">
            <img src="https://api.dicebear.com/7.x/shapes/svg?seed=police" alt="Logo" className="w-10 h-10" />
          </div>
        </div>

        <div className="bg-white px-4 py-4 mb-2 flex justify-between items-center">
          <h2 className="text-xl font-medium">{orgName}</h2>
          <div className="text-gray-500 text-sm flex items-center">
            <Heart size={16} className="mr-1" /> 5人赞过
          </div>
        </div>

        <div className="bg-white px-4 py-4">
          <h3 className="text-base font-medium border-l-4 border-blue-600 pl-2 mb-4 leading-tight">组织信息</h3>
          
          <div className="mb-4">
            <div className="text-gray-500 text-sm mb-1">责任民辅警:</div>
            <div className="text-gray-800">边新盼</div>
          </div>

          <div>
            <div className="text-gray-500 text-sm mb-3">义警:</div>
            <div className="space-y-3">
              {members.map((member, idx) => (
                <div key={idx} className="flex items-center space-x-3">
                  <img src={member.avatar} alt={member.name} className="w-8 h-8 rounded-full bg-gray-100" />
                  <span className="text-gray-800">{member.name}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>

      <div className="fixed bottom-0 w-full bg-white border-t border-gray-200 px-4 py-2 flex items-center space-x-4 z-50">
        <Share2 className="text-gray-600" size={24} />
        <Heart className="text-gray-600" size={24} />
        <button 
          className={`flex-1 py-2.5 rounded-lg font-medium transition-colors ${
            isJoined ? 'bg-gray-300 text-gray-600 cursor-not-allowed' : 'bg-blue-500 text-white active:bg-blue-600'
          }`}
          onClick={() => {
            if (!isJoined) {
              joinOrg(orgName);
              alert('成功加入组织！');
            }
          }}
          disabled={isJoined}
        >
          {isJoined ? '已加入' : '加入'}
        </button>
      </div>
    </div>
  );
}
