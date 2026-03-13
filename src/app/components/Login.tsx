import React from 'react';
import { useNavigate } from 'react-router';
import { Mail, Lock, Compass } from 'lucide-react';

export function Login() {
  const navigate = useNavigate();

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    navigate('/app');
  };

  return (
    <div className="flex flex-col h-screen w-full bg-white mx-auto max-w-md shadow-2xl overflow-hidden relative border-x border-gray-200">
      
      <div className="p-8 pt-20 flex-1 flex flex-col justify-center animate-in fade-in duration-500">
        <div className="w-16 h-16 bg-emerald-100 rounded-2xl flex items-center justify-center mb-8">
          <Compass size={32} className="text-emerald-600" />
        </div>
        
        <h1 className="text-3xl font-bold text-gray-900 mb-2">Welcome Back!</h1>
        <p className="text-gray-500 mb-10">Sign in to continue your Zhambyl journey.</p>

        <form onSubmit={handleLogin} className="space-y-5">
          <div>
            <label className="text-sm font-medium text-gray-700 mb-1.5 block">Email Address</label>
            <div className="relative">
              <div className="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                <Mail size={18} className="text-gray-400" />
              </div>
              <input 
                type="email" 
                className="w-full bg-gray-50 border border-gray-200 text-gray-900 rounded-2xl pl-11 pr-4 py-3.5 focus:outline-none focus:ring-2 focus:ring-emerald-500/20 focus:border-emerald-500 transition-all"
                placeholder="traveler@example.com"
                defaultValue="demo@zhambyljourney.kz"
                required
              />
            </div>
          </div>

          <div>
            <label className="text-sm font-medium text-gray-700 mb-1.5 block">Password</label>
            <div className="relative">
              <div className="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                <Lock size={18} className="text-gray-400" />
              </div>
              <input 
                type="password" 
                className="w-full bg-gray-50 border border-gray-200 text-gray-900 rounded-2xl pl-11 pr-4 py-3.5 focus:outline-none focus:ring-2 focus:ring-emerald-500/20 focus:border-emerald-500 transition-all"
                placeholder="••••••••"
                defaultValue="password123"
                required
              />
            </div>
            <div className="flex justify-end mt-2">
              <button type="button" className="text-xs font-medium text-emerald-600 hover:text-emerald-700">
                Forgot password?
              </button>
            </div>
          </div>

          <button 
            type="submit"
            className="w-full bg-emerald-600 text-white py-4 rounded-2xl font-bold text-[15px] shadow-lg shadow-emerald-200 hover:bg-emerald-700 transition-transform active:scale-[0.98] mt-4"
          >
            Sign In
          </button>
        </form>

        <div className="mt-10 text-center">
          <p className="text-sm text-gray-500">
            Don't have an account? <button type="button" className="text-emerald-600 font-bold hover:underline">Sign up</button>
          </p>
        </div>
      </div>
    </div>
  );
}
