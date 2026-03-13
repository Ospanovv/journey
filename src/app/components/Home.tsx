import React from 'react';
import { Link } from 'react-router';
import { Search, MapPin, Bell, Compass, Calendar, Coffee, Hotel, ShoppingBag } from 'lucide-react';
import { placesData } from '../data';

export function Home() {
  const popularPlaces = placesData.slice(0, 5);
  
  const categoryIcons = [
    { name: 'Historical', icon: <Compass size={24} /> },
    { name: 'Nature', icon: <MapPin size={24} /> },
    { name: 'Food', icon: <Coffee size={24} /> },
    { name: 'Hotels', icon: <Hotel size={24} /> },
    { name: 'Shopping', icon: <ShoppingBag size={24} /> }
  ];

  return (
    <div className="flex flex-col h-full bg-gray-50 pb-20 animate-in fade-in duration-300">
      
      {/* Header */}
      <div className="bg-white px-5 pt-12 pb-6 rounded-b-[40px] shadow-sm relative z-10">
        <div className="flex justify-between items-center mb-6">
          <div className="flex items-center space-x-3">
            <div className="w-12 h-12 rounded-full overflow-hidden border-2 border-emerald-100 p-0.5">
              <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200" className="w-full h-full rounded-full object-cover" />
            </div>
            <div>
              <p className="text-gray-500 text-sm font-medium">Good Morning,</p>
              <h1 className="text-xl font-bold text-gray-900 leading-tight">Traveler!</h1>
            </div>
          </div>
          <button className="w-10 h-10 bg-gray-50 text-gray-600 rounded-full flex items-center justify-center relative">
            <Bell size={20} />
            <span className="absolute top-2 right-2.5 w-2 h-2 bg-red-500 rounded-full border-2 border-white"></span>
          </button>
        </div>

        {/* Search Bar */}
        <div className="flex items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-1 w-full text-left focus-within:ring-2 focus-within:ring-emerald-500/20 focus-within:border-emerald-500 transition-all">
          <Search size={20} className="mr-3 text-emerald-600" />
          <input 
            type="text"
            placeholder="Where do you want to go?"
            className="w-full bg-transparent border-none focus:outline-none text-sm font-medium py-3 text-gray-900 placeholder-gray-400"
          />
        </div>
      </div>

      <div className="px-5 mt-6">
        <h2 className="text-lg font-bold text-gray-900 mb-4">Categories</h2>
        <div className="flex justify-between">
          {categoryIcons.map((cat, i) => (
            <Link to="/app/explore" key={i} className="flex flex-col items-center group">
              <div className="w-14 h-14 bg-white border border-gray-100 rounded-2xl flex items-center justify-center text-emerald-600 shadow-sm group-hover:bg-emerald-600 group-hover:text-white transition-colors duration-300">
                {cat.icon}
              </div>
              <span className="text-[10px] font-semibold text-gray-600 mt-2">{cat.name}</span>
            </Link>
          ))}
        </div>
      </div>

      <div className="mt-8">
        <div className="px-5 flex justify-between items-center mb-4">
          <h2 className="text-lg font-bold text-gray-900">Popular Destinations</h2>
          <Link to="/app/explore" className="text-emerald-600 text-sm font-semibold hover:underline">See All</Link>
        </div>
        
        {/* Horizontal Scroll List */}
        <div className="flex overflow-x-auto space-x-4 px-5 pb-5 -mx-5 px-5 [&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none]">
          {popularPlaces.map(place => (
            <Link to={`/place/${place.id}`} key={place.id} className="w-64 shrink-0 block group">
              <div className="bg-white rounded-[24px] overflow-hidden shadow-sm border border-gray-100 flex flex-col h-full relative">
                <div className="h-40 w-full relative">
                  <img src={place.images[0]} alt={place.name} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" />
                  <div className="absolute top-3 right-3 bg-white/90 backdrop-blur-md px-2 py-1 rounded-full text-xs font-bold text-gray-800 flex items-center shadow-sm">
                    ⭐ {place.rating.toFixed(1)}
                  </div>
                </div>
                <div className="p-4">
                  <h3 className="font-bold text-[15px] text-gray-900 leading-tight mb-1 truncate">{place.name}</h3>
                  <div className="flex items-center text-gray-500 text-xs">
                    <MapPin size={12} className="mr-1 text-emerald-500" />
                    <span className="truncate">{place.address}</span>
                  </div>
                </div>
              </div>
            </Link>
          ))}
        </div>
      </div>

      {/* Mini Planner Card */}
      <div className="px-5 mt-2 mb-8">
        <div className="bg-emerald-600 rounded-3xl p-5 text-white shadow-lg shadow-emerald-200 relative overflow-hidden">
          <div className="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full blur-2xl -mr-10 -mt-10"></div>
          <h3 className="text-lg font-bold mb-1 relative z-10">Your Upcoming Trip</h3>
          <p className="text-emerald-100 text-sm mb-4 relative z-10">3 days left to prepare for Taraz.</p>
          <Link to="/app/planner" className="inline-flex items-center bg-white text-emerald-600 px-4 py-2 rounded-xl text-sm font-bold shadow-sm active:scale-95 transition-transform relative z-10">
            <Calendar size={16} className="mr-2" /> View Itinerary
          </Link>
        </div>
      </div>
      
    </div>
  );
}
