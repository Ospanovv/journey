import React from 'react';
import { Outlet, Link, useLocation } from 'react-router';
import { Home, Compass, CalendarDays, Heart, User } from 'lucide-react';

export function Root() {
  const location = useLocation();
  const path = location.pathname;

  const tabs = [
    { name: 'Home', path: '/app', icon: Home },
    { name: 'Explore', path: '/app/explore', icon: Compass },
    { name: 'Planner', path: '/app/planner', icon: CalendarDays },
    { name: 'Saved', path: '/app/saved', icon: Heart },
    { name: 'Profile', path: '/app/profile', icon: User },
  ];

  return (
    <div className="flex flex-col h-screen w-full bg-gray-50 text-gray-900 mx-auto max-w-md shadow-2xl overflow-hidden relative border-x border-gray-200">
      
      {/* Main Content Area */}
      <main className="flex-1 overflow-y-auto [&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none] pb-24 bg-gray-50">
        <Outlet />
      </main>

      {/* Bottom Tab Bar */}
      <footer className="absolute bottom-0 w-full bg-white border-t border-gray-100 flex justify-around py-3 px-2 z-40 pb-safe shadow-[0_-5px_20px_rgba(0,0,0,0.03)] rounded-t-3xl">
        {tabs.map((tab) => {
          const Icon = tab.icon;
          const isActive = path === tab.path || (tab.path !== '/app' && path.startsWith(tab.path));
          
          return (
            <Link 
              key={tab.name}
              to={tab.path} 
              className="flex flex-col items-center justify-center w-16 group relative"
            >
              <div className={`p-1.5 rounded-xl transition-all duration-300 ${isActive ? 'bg-emerald-50 text-emerald-600 scale-110' : 'text-gray-400 group-hover:text-emerald-500'}`}>
                <Icon size={22} strokeWidth={isActive ? 2.5 : 2} className={isActive && tab.name === 'Saved' ? 'fill-emerald-600' : ''} />
              </div>
              <span className={`text-[10px] font-medium mt-1 transition-colors ${isActive ? 'text-emerald-600' : 'text-gray-400'}`}>
                {tab.name}
              </span>
            </Link>
          );
        })}
      </footer>
    </div>
  );
}
