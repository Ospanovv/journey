import React from 'react';
import { User, Settings, Bell, Shield, Info, LogOut, ChevronRight } from 'lucide-react';
import { useNavigate } from 'react-router';

export function Profile() {
  const navigate = useNavigate();

  const handleLogout = () => {
    navigate('/login');
  };

  return (
    <div className="flex flex-col h-full bg-gray-50 animate-in fade-in duration-300">
      
      <div className="bg-white px-5 pt-12 pb-8 rounded-b-[40px] shadow-sm relative z-10 flex flex-col items-center text-center">
        <div className="w-24 h-24 rounded-full overflow-hidden border-4 border-emerald-100 mb-4 relative">
          <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200" className="w-full h-full object-cover" alt="Profile" />
        </div>
        <h1 className="text-2xl font-bold text-gray-900 mb-1">Traveler Profile</h1>
        <p className="text-gray-500 text-sm">demo@zhambyljourney.kz</p>
        
        <div className="flex items-center space-x-6 mt-6 pt-6 border-t border-gray-100 w-full justify-center">
          <div className="text-center">
            <h3 className="text-xl font-black text-gray-900">12</h3>
            <p className="text-xs text-gray-500 uppercase tracking-wider font-semibold">Visited</p>
          </div>
          <div className="w-px h-8 bg-gray-200"></div>
          <div className="text-center">
            <h3 className="text-xl font-black text-gray-900">3</h3>
            <p className="text-xs text-gray-500 uppercase tracking-wider font-semibold">Saved</p>
          </div>
          <div className="w-px h-8 bg-gray-200"></div>
          <div className="text-center">
            <h3 className="text-xl font-black text-gray-900">5</h3>
            <p className="text-xs text-gray-500 uppercase tracking-wider font-semibold">Reviews</p>
          </div>
        </div>
      </div>

      <div className="px-5 pt-6 pb-24 flex-1 space-y-6">
        
        <div className="bg-white rounded-3xl border border-gray-100 shadow-sm overflow-hidden">
          {[
            { icon: <User size={20} />, label: 'Account Settings' },
            { icon: <Bell size={20} />, label: 'Notifications' },
            { icon: <Shield size={20} />, label: 'Privacy & Security' },
          ].map((item, i) => (
            <div key={i} className={`flex items-center justify-between p-4 cursor-pointer hover:bg-gray-50 transition-colors ${i !== 2 ? 'border-b border-gray-50' : ''}`}>
              <div className="flex items-center space-x-4 text-gray-700">
                <div className="w-10 h-10 bg-gray-50 rounded-xl flex items-center justify-center text-emerald-600">
                  {item.icon}
                </div>
                <span className="font-medium text-[15px]">{item.label}</span>
              </div>
              <ChevronRight size={20} className="text-gray-400" />
            </div>
          ))}
        </div>

        <div className="bg-white rounded-3xl border border-gray-100 shadow-sm overflow-hidden">
          {[
            { icon: <Info size={20} />, label: 'About Zhambyl Journey', desc: 'App Info & Team' },
          ].map((item, i) => (
            <div key={i} className="flex items-center justify-between p-4 cursor-pointer hover:bg-gray-50 transition-colors">
              <div className="flex items-center space-x-4 text-gray-700">
                <div className="w-10 h-10 bg-gray-50 rounded-xl flex items-center justify-center text-blue-600">
                  {item.icon}
                </div>
                <div>
                  <span className="font-medium text-[15px] block">{item.label}</span>
                  <span className="text-xs text-gray-400">{item.desc}</span>
                </div>
              </div>
              <ChevronRight size={20} className="text-gray-400" />
            </div>
          ))}
        </div>

        <button 
          onClick={handleLogout}
          className="w-full bg-red-50 text-red-600 font-bold py-4 rounded-2xl flex justify-center items-center space-x-2 hover:bg-red-100 transition-colors"
        >
          <LogOut size={20} />
          <span>Log Out</span>
        </button>
      </div>
    </div>
  );
}
