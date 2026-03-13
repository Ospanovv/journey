import React, { useEffect, useState } from 'react';
import { Link } from 'react-router';
import { api } from '../api';
import { Place, Category } from '../data';
import { MapPin, Star, Clock, Search, Filter } from 'lucide-react';

const CATEGORIES: Category[] = [
  'Historical',
  'Nature & Parks',
  'Restaurants & Food',
  'Entertainment',
  'Hotels',
  'Shopping',
  'Culture',
  'Family places'
];

export function Explore() {
  const [places, setPlaces] = useState<Place[]>([]);
  const [activeCategory, setActiveCategory] = useState<Category | 'All'>('All');
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function loadPlaces() {
      setLoading(true);
      try {
        const data = activeCategory === 'All' 
          ? await api.getPlaces() 
          : await api.getPlacesByCategory(activeCategory);
        setPlaces(data);
      } catch (error) {
        console.error("Error fetching places", error);
      } finally {
        setLoading(false);
      }
    }
    loadPlaces();
  }, [activeCategory]);

  return (
    <div className="flex flex-col h-full bg-gray-50 animate-in fade-in duration-300">
      
      {/* Sticky Header */}
      <div className="px-5 pt-12 bg-white sticky top-0 z-20 pb-4 shadow-sm rounded-b-3xl">
        <div className="flex justify-between items-center mb-5">
          <h1 className="text-2xl font-bold text-gray-900">Explore Places</h1>
          <div className="flex space-x-2">
            <button className="w-10 h-10 bg-gray-50 flex items-center justify-center rounded-full text-gray-600 border border-gray-100 hover:bg-gray-100 transition-colors">
              <Search size={18} />
            </button>
            <button className="w-10 h-10 bg-gray-50 flex items-center justify-center rounded-full text-gray-600 border border-gray-100 hover:bg-gray-100 transition-colors">
              <Filter size={18} />
            </button>
          </div>
        </div>
        
        {/* Categories Scroll (Hide Scrollbar natively) */}
        <div className="flex overflow-x-auto space-x-3 pb-2 -mx-5 px-5 [&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none]">
          <button
            onClick={() => setActiveCategory('All')}
            className={`whitespace-nowrap px-5 py-2.5 rounded-full text-sm font-semibold transition-all ${
              activeCategory === 'All' 
                ? 'bg-emerald-600 text-white shadow-md shadow-emerald-200' 
                : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
            }`}
          >
            All Places
          </button>
          {CATEGORIES.map(category => (
            <button
              key={category}
              onClick={() => setActiveCategory(category)}
              className={`whitespace-nowrap px-5 py-2.5 rounded-full text-sm font-semibold transition-all ${
                activeCategory === category 
                  ? 'bg-emerald-600 text-white shadow-md shadow-emerald-200' 
                  : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
              }`}
            >
              {category}
            </button>
          ))}
        </div>
      </div>

      {/* Places List Container */}
      <div className="px-5 pt-6 pb-20 flex-1">
        {loading ? (
          <div className="space-y-5 animate-pulse">
            {[1, 2, 3].map(i => (
              <div key={i} className="h-64 bg-gray-200 rounded-[24px] w-full border border-gray-100"></div>
            ))}
          </div>
        ) : (
          <div className="space-y-6">
            <p className="text-sm font-medium text-gray-500 mb-2">
              Showing {places.length} {places.length === 1 ? 'place' : 'places'}
            </p>
            {places.map(place => (
              <Link to={`/place/${place.id}`} key={place.id} className="block group">
                <div className="bg-white rounded-[24px] overflow-hidden shadow-sm hover:shadow-md transition-shadow duration-300 border border-gray-100 flex flex-col mb-2">
                  <div className="relative h-56 w-full">
                    <img 
                      src={place.images[0]} 
                      alt={place.name} 
                      className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                    />
                    <div className="absolute inset-0 bg-gradient-to-t from-black/50 via-transparent to-transparent"></div>
                    
                    <div className="absolute top-4 left-4 bg-white/95 backdrop-blur-md px-3 py-1.5 rounded-full text-xs font-bold text-gray-800 flex items-center shadow-sm">
                      <Star size={14} className="text-yellow-500 mr-1.5 fill-yellow-500" />
                      {place.rating.toFixed(1)}
                    </div>
                    
                    <div className="absolute bottom-4 left-4 bg-emerald-600/95 backdrop-blur-md text-white px-3 py-1.5 rounded-full text-[10px] font-bold tracking-wider uppercase shadow-sm">
                      {place.category}
                    </div>
                  </div>
                  
                  <div className="p-5">
                    <div className="flex justify-between items-start mb-2">
                      <h3 className="font-bold text-[19px] text-gray-900 leading-tight group-hover:text-emerald-600 transition-colors">
                        {place.name}
                      </h3>
                    </div>
                    
                    <div className="flex items-center text-gray-500 text-sm mb-3">
                      <MapPin size={16} className="mr-1.5 opacity-80 text-emerald-600" />
                      <span className="truncate">{place.address}</span>
                    </div>
                    
                    <p className="text-sm text-gray-600 line-clamp-2 leading-relaxed mb-4">
                      {place.shortDescription}
                    </p>

                    <div className="flex items-center text-xs text-gray-600 font-medium bg-gray-50 px-3 py-2 rounded-xl w-fit border border-gray-100">
                      <Clock size={14} className="mr-1.5 text-emerald-600" />
                      {place.recommendedTime}
                    </div>
                  </div>
                </div>
              </Link>
            ))}
            
            {places.length === 0 && (
              <div className="text-center py-16">
                <div className="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-4 text-gray-400">
                  <Filter size={24} />
                </div>
                <h3 className="text-lg font-bold text-gray-900 mb-1">No places found</h3>
                <p className="text-gray-500 text-sm">Try selecting a different category.</p>
              </div>
            )}
          </div>
        )}
      </div>
    </div>
  );
}
