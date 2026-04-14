import { useNavigate } from 'react-router-dom';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import { useAppContext } from '../AppContext';

export default function MyOrganizations() {
  const navigate = useNavigate();
  const { joinedOrgs } = useAppContext();

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex items-center border-b border-gray-100">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">我的组织</h1>
      </div>

      <div className="p-3 space-y-2">
        {joinedOrgs.length === 0 ? (
          <div className="text-center text-gray-500 py-10">
            暂未加入任何组织
          </div>
        ) : (
          joinedOrgs.map((org, index) => (
            <div 
              key={index} 
              className="bg-white rounded-lg p-4 flex items-center shadow-sm cursor-pointer active:bg-gray-50"
              onClick={() => navigate(`/community/${org}`)}
            >
              <div className="w-12 h-12 bg-blue-50 rounded-full flex items-center justify-center mr-4 flex-shrink-0">
                <img src="https://api.dicebear.com/7.x/shapes/svg?seed=police" alt="Logo" className="w-8 h-8" />
              </div>
              <div className="flex-1">
                <h3 className="text-blue-600 font-medium text-lg mb-1">{org}</h3>
                <p className="text-gray-500 text-sm">已加入</p>
              </div>
              <ChevronRight className="text-blue-200" size={20} />
            </div>
          ))
        )}
      </div>
    </div>
  );
}
