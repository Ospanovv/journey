import React from 'react';
import { useNavigate } from 'react-router';
import { Map, Compass, Camera } from 'lucide-react';

export function Onboarding() {
  const navigate = useNavigate();

  return (
    <div className="flex flex-col h-screen w-full bg-white mx-auto max-w-md shadow-2xl overflow-hidden relative border-x border-gray-200">
      
      <div className="h-3/5 w-full relative rounded-b-[40px] overflow-hidden">
        <img 
          src="https://images.unsplash.com/photo-1565034946492-c4e9541a0279?auto=format&fit=crop&q=80&w=1000" 
          alt="Taraz Historical Site" 
          className="w-full h-full object-cover"
        />
        <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
        <div className="absolute bottom-8 left-6 right-6 flex justify-center space-x-2">
          <div className="w-8 h-1.5 bg-white rounded-full"></div>
          <div className="w-2 h-1.5 bg-white/50 rounded-full"></div>
          <div className="w-2 h-1.5 bg-white/50 rounded-full"></div>
        </div>
      </div>

      <div className="flex-1 flex flex-col justify-between p-8 text-center animate-in slide-in-from-bottom-8 duration-500">
        <div>
          <h2 className="text-3xl font-bold text-gray-900 mb-4 leading-tight">
            Discover the Hidden Gems of Taraz
          </h2>
          <p className="text-gray-500 text-[15px] leading-relaxed mb-6">
            Explore ancient historical sites, breathtaking natural parks, and the vibrant culture of the Jambyl Region.
          </p>
        </div>

        <button 
          onClick={() => navigate('/login')}
          className="w-full bg-emerald-600 text-white py-4 rounded-2xl font-bold text-lg shadow-lg shadow-emerald-200 hover:bg-emerald-700 transition-transform active:scale-[0.98]"
        >
          Get Started
        </button>
      </div>
    </div>
  );
}
