import { useNavigate } from 'react-router-dom';
import { ChevronLeft } from 'lucide-react';

export default function Registration() {
  const navigate = useNavigate();

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="bg-white px-4 py-3 sticky top-0 z-10 flex items-center border-b border-gray-100">
        <ChevronLeft className="cursor-pointer" onClick={() => navigate(-1)} />
        <h1 className="flex-1 text-center text-lg font-medium mr-6">申请加入</h1>
      </div>

      <div className="p-4">
        <form className="space-y-4" onSubmit={(e) => e.preventDefault()}>
          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">真实姓名</label>
            <input type="text" placeholder="请输入真实姓名" className="flex-1 outline-none text-gray-800 placeholder-gray-400" />
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">性 别</label>
            <div className="flex space-x-6">
              <label className="flex items-center space-x-2">
                <input type="radio" name="gender" className="w-4 h-4 text-blue-600" />
                <span>男</span>
              </label>
              <label className="flex items-center space-x-2">
                <input type="radio" name="gender" className="w-4 h-4 text-blue-600" />
                <span>女</span>
              </label>
            </div>
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">类 别</label>
            <div className="flex space-x-6">
              <label className="flex items-center space-x-2">
                <input type="radio" name="category" className="w-4 h-4 text-blue-600" />
                <span>民警</span>
              </label>
              <label className="flex items-center space-x-2">
                <input type="radio" name="category" defaultChecked className="w-4 h-4 text-blue-600" />
                <span>义警</span>
              </label>
            </div>
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">联系方式</label>
            <input type="tel" placeholder="请输入联系方式" className="flex-1 outline-none text-gray-800 placeholder-gray-400" />
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">身份证号</label>
            <input type="text" placeholder="请输入身份证号" className="flex-1 outline-none text-gray-800 placeholder-gray-400" />
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">管辖单位</label>
            <div className="flex-1 flex space-x-2">
              <select className="flex-1 outline-none bg-transparent text-gray-600">
                <option>所属乡镇</option>
              </select>
              <select className="flex-1 outline-none bg-transparent text-gray-600">
                <option>所属街道</option>
              </select>
            </div>
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">职 业</label>
            <input type="text" placeholder="请输入职业" className="flex-1 outline-none text-gray-800 placeholder-gray-400" />
          </div>

          <div className="bg-white rounded-lg px-4 py-3 flex items-center">
            <label className="w-24 text-gray-700">是否党员</label>
            <div className="flex space-x-6">
              <label className="flex items-center space-x-2">
                <input type="radio" name="party" className="w-4 h-4 text-blue-600" />
                <span>是</span>
              </label>
              <label className="flex items-center space-x-2">
                <input type="radio" name="party" defaultChecked className="w-4 h-4 text-blue-600" />
                <span>否</span>
              </label>
            </div>
          </div>

          <button className="w-full bg-blue-500 text-white py-3 rounded-lg font-medium mt-6 active:bg-blue-600 transition-colors">
            提交申请
          </button>
          
          <p className="text-xs text-gray-500 text-center mt-3">
            在审核完成之前，您可以修改表单的内容再次提交。
          </p>
        </form>
      </div>
    </div>
  );
}
