import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { ChevronLeft } from 'lucide-react';

export default function Ranking() {
  const navigate = useNavigate();
  const [activeTab, setActiveTab] = useState('累计排名');

  const tabs = ['累计排名', '年度排名', '本月排名'];
  const towns = ['所有', '城关镇', '尚村镇', '河北留善寺镇', '窝北镇', '付佐镇', '邵庄乡'];

  const rankings = [
    { rank: 1, name: '何卫国', points: 1576, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=1' },
    { rank: 2, name: '高毅', points: 1316, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=2' },
    { rank: 3, name: '骆建新', points: 781, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=3' },
    { rank: 4, name: '马红莲', points: 771, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=4' },
    { rank: 5, name: '焦盼营', points: 728, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=5' },
    { rank: 6, name: '宋建普', points: 728, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=6' },
    { rank: 7, name: '崔宗水', points: 690, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=7' },
    { rank: 8, name: '梁岗志', points: 681, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=8' },
    { rank: 9, name: '齐托', points: 679, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=9' },
    { rank: 10, name: '姜金霞', points: 678, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=10' },
    { rank: 11, name: '邸满红', points: 675, avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=11' },
  ];

  return (
    <div className="min-h-screen bg-blue-100 flex flex-col">
      <div className="bg-white px-4 py-3 flex items-center">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">积分排名</h1>
      </div>

      <div className="px-4 py-3 flex justify-between">
        {tabs.map(tab => (
          <button
            key={tab}
            className={`flex-1 py-2 text-sm font-medium rounded-t-lg mx-1 ${
              activeTab === tab ? 'bg-blue-500 text-white' : 'bg-white text-blue-500'
            }`}
            onClick={() => setActiveTab(tab)}
          >
            {tab}
          </button>
        ))}
      </div>

      <div className="flex-1 bg-white rounded-t-xl mx-4 p-4 overflow-hidden flex flex-col">
        <div className="flex overflow-x-auto space-x-4 text-sm whitespace-nowrap border-b border-gray-100 pb-3 mb-3 hide-scrollbar">
          {towns.map((town, idx) => (
            <span key={idx} className={idx === 0 ? "text-blue-500 border-b border-blue-500 pb-1" : "text-gray-600"}>
              {town}
            </span>
          ))}
        </div>

        <div className="text-gray-500 text-sm mb-4">总排名</div>

        <div className="flex-1 overflow-y-auto space-y-4">
          {rankings.map((item) => (
            <div key={item.rank} className="flex items-center">
              <div className={`w-6 text-center font-bold mr-3 ${
                item.rank === 1 ? 'text-yellow-500' : 
                item.rank === 2 ? 'text-gray-400' : 
                item.rank === 3 ? 'text-amber-600' : 'text-gray-800'
              }`}>
                {item.rank}
              </div>
              <img src={item.avatar} alt={item.name} className="w-10 h-10 rounded-full bg-gray-100 mr-3" />
              <div className="flex-1 text-gray-800 font-medium">{item.name}</div>
              <div className="text-red-500 font-medium">{item.points}</div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
