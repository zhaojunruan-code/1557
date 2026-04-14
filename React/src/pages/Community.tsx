import { ChevronRight } from 'lucide-react';
import { useNavigate } from 'react-router-dom';

export default function Community() {
  const navigate = useNavigate();
  const towns = [
    { name: '城关镇', leader: '边新盼' },
    { name: '尚村镇', leader: '刘友征' },
    { name: '河北留善寺镇', leader: '王永超' },
    { name: '窝北镇', leader: '王红松' },
    { name: '付佐镇', leader: '王超' },
  ];

  return (
    <div className="min-h-full bg-gray-50 pb-6">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex justify-center items-center border-b border-gray-100">
        <h1 className="text-lg font-medium">肃宁义警</h1>
      </div>

      {/* Header Banner */}
      <div className="bg-blue-500 text-white py-8 flex flex-col items-center justify-center relative overflow-hidden">
        <div className="absolute inset-0 opacity-20 bg-[radial-gradient(circle_at_center,_var(--tw-gradient-stops))] from-white via-transparent to-transparent"></div>
        <div className="w-20 h-20 bg-white rounded-full flex items-center justify-center mb-3 relative z-10 shadow-lg">
          <img src="https://api.dicebear.com/7.x/shapes/svg?seed=police" alt="Logo" className="w-12 h-12" />
        </div>
        <h2 className="text-xl font-medium relative z-10 tracking-wider">肃宁义警</h2>
      </div>

      {/* List */}
      <div className="mt-2 space-y-2 px-3">
        {towns.map((town, index) => (
          <div 
            key={index} 
            className="bg-white rounded-lg p-4 flex items-center shadow-sm cursor-pointer active:bg-gray-50"
            onClick={() => navigate(`/community/${town.name}`)}
          >
            <div className="w-12 h-12 bg-blue-50 rounded-full flex items-center justify-center mr-4 flex-shrink-0">
              <img src="https://api.dicebear.com/7.x/shapes/svg?seed=police" alt="Logo" className="w-8 h-8" />
            </div>
            <div className="flex-1">
              <h3 className="text-blue-600 font-medium text-lg mb-1">{town.name}</h3>
              <p className="text-gray-500 text-sm">包联所长: {town.leader}</p>
            </div>
            <ChevronRight className="text-blue-200" size={20} />
          </div>
        ))}
      </div>
    </div>
  );
}
