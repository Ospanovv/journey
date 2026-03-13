import React from 'react';
import { Link } from 'react-router';
import { placesData } from '../data';
import { Heart, MapPin, Star } from 'lucide-react';

export function Saved() {
  const savedPlaces = [placesData[0], placesData[8], placesData[14]];

  return (
    <div className="flex flex-col h-full bg-gray-50 animate-in fade-in duration-300">
      <div className="px-5 pt-12 pb-6 bg-white sticky top-0 z-20 shadow-sm rounded-b-3xl">
        <h1 className="text-2xl font-bold text-gray-900 mb-1">Saved Places</h1>
        <p className="text-gray-500 text-sm">You have {savedPlaces.length} places saved.</p>
      </div>

      <div className="px-5 pt-6 pb-20 flex-1 space-y-4">
        {savedPlaces.map(place => (
          <Link to={`/place/${place.id}`} key={place.id} className="block group">
            <div className="bg-white rounded-2xl overflow-hidden shadow-sm border border-gray-100 flex items-center p-3 relative hover:shadow-md transition-shadow">
              <div className="w-24 h-24 rounded-xl overflow-hidden shrink-0">
                <img src={place.images[0]} alt={place.name} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" />
              </div>
              
              <div className="pl-4 pr-2 py-1 flex-1">
                <div className="flex justify-between items-start mb-1">
                  <h3 className="font-bold text-gray-900 text-[15px] leading-tight line-clamp-1">{place.name}</h3>
                  <button className="text-emerald-500 hover:scale-110 transition-transform">
                    <Heart size={18} className="fill-emerald-500" />
                  </button>
                </div>
                
                <div className="flex items-center text-gray-500 text-xs mb-2">
                  <MapPin size={12} className="mr-1 text-emerald-500" />
                  <span className="truncate">{place.address}</span>
                </div>
                
                <div className="flex items-center space-x-2">
                  <span className="bg-gray-100 text-gray-600 text-[10px] font-bold px-2 py-0.5 rounded-md uppercase tracking-wider">
                    {place.category}
                  </span>
                  <div className="flex items-center text-yellow-500 text-xs font-bold">
                    <Star size={10} className="mr-1 fill-yellow-500" />
                    {place.rating.toFixed(1)}
                  </div>
                </div>
              </div>
            </div>
          </Link>
        ))}

        {savedPlaces.length === 0 && (
          <div className="flex flex-col items-center justify-center py-20 text-center">
            <div className="w-20 h-20 bg-gray-100 rounded-full flex items-center justify-center mb-4">
              <Heart size={32} className="text-gray-400" />
            </div>
            <h3 className="text-lg font-bold text-gray-900 mb-2">No saved places yet</h3>
            <p className="text-gray-500 text-sm max-w-[200px]">Find places you love and tap the heart icon to save them here.</p>
            <Link to="/app/explore" className="mt-6 bg-emerald-600 text-white px-6 py-2.5 rounded-full font-bold text-sm">
              Explore Places
            </Link>
          </div>
        )}
      </div>
    </div>
  );
}
