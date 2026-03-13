import React, { useEffect } from 'react';
import { useNavigate } from 'react-router';
import { Compass } from 'lucide-react';

export function Splash() {
  const navigate = useNavigate();

  useEffect(() => {
    const timer = setTimeout(() => {
      navigate('/onboarding');
    }, 2500);
    return () => clearTimeout(timer);
  }, [navigate]);

  return (
    <div className="flex flex-col items-center justify-center h-screen w-full bg-emerald-600 text-white mx-auto max-w-md shadow-2xl overflow-hidden relative border-x border-gray-200">
      <div className="absolute inset-0 bg-[url('https://images.unsplash.com/photo-1542640244-7e672d6cef4e?auto=format&fit=crop&q=80&w=1000')] bg-cover opacity-10 mix-blend-overlay"></div>
      
      <div className="z-10 flex flex-col items-center animate-in zoom-in duration-700 fade-in">
        <div className="w-20 h-20 bg-white rounded-3xl flex items-center justify-center shadow-2xl shadow-emerald-900/50 mb-6 rotate-3">
          <Compass size={40} className="text-emerald-600 -rotate-3" strokeWidth={2.5} />
        </div>
        <h1 className="text-4xl font-extrabold tracking-tight mb-2 text-center">
          Zhambyl<br/>Journey
        </h1>
        <p className="text-emerald-100 font-medium tracking-wide text-sm uppercase">
          Taraz Travel Planner
        </p>
      </div>

      <div className="absolute bottom-12 z-10">
        <div className="w-8 h-8 rounded-full border-4 border-white border-t-transparent animate-spin opacity-80"></div>
      </div>
    </div>
  );
}
