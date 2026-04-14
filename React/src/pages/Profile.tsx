import { ChevronRight } from 'lucide-react';
import { useNavigate } from 'react-router-dom';

export default function Profile() {
  const navigate = useNavigate();

  return (
    <div className="min-h-full bg-gray-50 pb-6">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex justify-center items-center">
        <h1 className="text-lg font-medium">个人中心</h1>
      </div>

      {/* ID Card */}
      <div className="px-4 py-4">
        <div className="bg-blue-500 rounded-xl p-5 text-white relative overflow-hidden shadow-md">
          <div className="absolute top-0 right-0 w-32 h-32 bg-white opacity-10 rounded-full -mr-10 -mt-10"></div>
          <div className="absolute bottom-0 left-0 w-24 h-24 bg-white opacity-10 rounded-full -ml-10 -mb-10"></div>
          
          <div className="flex items-center space-x-3 mb-6 relative z-10">
            <div className="w-10 h-10 bg-white rounded-full flex items-center justify-center">
              <img src="https://api.dicebear.com/7.x/shapes/svg?seed=police" alt="Logo" className="w-6 h-6" />
            </div>
            <span className="text-lg font-medium">义警证</span>
          </div>

          <div className="flex justify-between items-end relative z-10">
            <div className="space-y-2 text-sm">
              <div>姓名: 未知</div>
              <div>编号: 未知</div>
              <div>积分: 未知</div>
            </div>
            <div className="w-16 h-16 bg-gray-200 rounded-lg overflow-hidden border-2 border-white/20">
              <img src="https://api.dicebear.com/7.x/avataaars/svg?seed=Felix" alt="Avatar" className="w-full h-full object-cover" />
            </div>
          </div>
        </div>
      </div>

      {/* Menu List */}
      <div className="bg-white mt-2">
        <MenuItem 
          icon={<div className="text-blue-500">📋</div>} 
          label="实名登记" 
          onClick={() => navigate('/register')} 
        />
        <MenuItem 
          icon={<div className="text-green-500">👥</div>} 
          label="我的组织" 
          onClick={() => navigate('/my-organizations')} 
        />
        <MenuItem 
          icon={<div className="text-yellow-500">📝</div>} 
          label="我的活动" 
          onClick={() => navigate('/my-activities')} 
          hasBorder={false}
        />
      </div>
    </div>
  );
}

function MenuItem({ icon, label, onClick, hasBorder = true }: any) {
  return (
    <div 
      className={`flex items-center px-4 py-4 cursor-pointer active:bg-gray-50 ${hasBorder ? 'border-b border-gray-100' : ''}`}
      onClick={onClick}
    >
      <div className="mr-3 text-xl">{icon}</div>
      <div className="flex-1 text-gray-800">{label}</div>
      <ChevronRight className="text-gray-300" size={20} />
    </div>
  );
}
