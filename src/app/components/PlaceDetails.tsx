import React, { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router';
import { api } from '../api';
import { Place } from '../data';
import { ChevronLeft, MapPin, Star, Clock, Heart, Navigation, Share2 } from 'lucide-react';

export function PlaceDetails() {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [place, setPlace] = useState<Place | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function loadPlace() {
      if (!id) return;
      setLoading(true);
      try {
        const data = await api.getPlaceById(id);
        if (data) setPlace(data);
      } catch (error) {
        console.error("Error fetching place details", error);
      } finally {
        setLoading(false);
      }
    }
    loadPlace();
  }, [id]);

  if (loading) {
    return (
      <div className="flex h-full items-center justify-center text-gray-400 animate-pulse bg-white flex-col space-y-4">
        <div className="w-16 h-16 rounded-full border-4 border-emerald-500 border-t-transparent animate-spin"></div>
        <p className="font-medium text-sm">Loading details...</p>
      </div>
    );
  }

  if (!place) {
    return (
      <div className="flex h-full flex-col items-center justify-center p-8 text-center bg-white">
        <div className="w-20 h-20 bg-gray-100 text-gray-400 rounded-full flex items-center justify-center mb-4">
          <MapPin size={32} />
        </div>
        <h2 className="text-xl font-bold text-gray-800 mb-2">Place not found</h2>
        <p className="text-gray-500 mb-6 text-sm leading-relaxed">The location you are looking for doesn't exist or has been removed from our database.</p>
        <button 
          onClick={() => navigate('/')}
          className="bg-emerald-600 text-white px-8 py-3 rounded-xl font-bold hover:bg-emerald-700 transition-colors shadow-lg shadow-emerald-200"
        >
          Go Back Home
        </button>
      </div>
    );
  }

  return (
    <div className="bg-white min-h-full animate-in slide-in-from-bottom-4 duration-300 pb-20">
      {/* Header Image & Actions */}
      <div className="relative h-72 w-full">
        <img 
          src={place.images[0]} 
          alt={place.name} 
          className="w-full h-full object-cover"
        />
        <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
        
        {/* Top bar with back button */}
        <div className="absolute top-0 left-0 right-0 p-5 flex justify-between items-center z-10">
          <button 
            onClick={() => navigate(-1)}
            className="w-10 h-10 bg-white/20 backdrop-blur-md flex items-center justify-center rounded-full text-white hover:bg-white/30 transition shadow-sm"
          >
            <ChevronLeft size={24} />
          </button>
          <div className="flex space-x-3">
            <button className="w-10 h-10 bg-white/20 backdrop-blur-md flex items-center justify-center rounded-full text-white hover:bg-white/30 transition shadow-sm">
              <Share2 size={20} />
            </button>
            <button className="w-10 h-10 bg-white/20 backdrop-blur-md flex items-center justify-center rounded-full text-white hover:bg-white/30 transition shadow-sm">
              <Heart size={20} />
            </button>
          </div>
        </div>

        {/* Title overlay */}
        <div className="absolute bottom-5 left-5 right-5">
          <div className="flex items-center space-x-2 mb-2">
            <span className="bg-emerald-500 text-white text-[10px] uppercase tracking-wider font-bold px-2 py-0.5 rounded-sm">
              {place.category}
            </span>
            <div className="flex items-center text-yellow-400 bg-black/40 backdrop-blur-md px-2 py-0.5 rounded-sm text-xs font-bold">
              <Star size={12} className="mr-1 fill-yellow-400" />
              {place.rating.toFixed(1)}
            </div>
          </div>
          <h1 className="text-3xl font-bold text-white leading-tight drop-shadow-md">
            {place.name}
          </h1>
        </div>
      </div>

      {/* Content Body */}
      <div className="px-5 pt-6 pb-20 space-y-8 bg-white relative -mt-4 rounded-t-2xl z-20">
        
        {/* Quick Info Grid */}
        <div className="grid grid-cols-2 gap-4">
          <div className="flex items-center space-x-3 bg-gray-50 p-4 rounded-2xl border border-gray-100">
            <div className="bg-emerald-100 text-emerald-600 p-2.5 rounded-xl">
              <Clock size={20} />
            </div>
            <div>
              <p className="text-xs text-gray-500 font-medium uppercase tracking-wide">Duration</p>
              <p className="text-sm font-bold text-gray-900">{place.recommendedTime}</p>
            </div>
          </div>
          
          <div className="flex items-center space-x-3 bg-gray-50 p-4 rounded-2xl border border-gray-100">
            <div className="bg-blue-100 text-blue-600 p-2.5 rounded-xl">
              <Navigation size={20} />
            </div>
            <div>
              <p className="text-xs text-gray-500 font-medium uppercase tracking-wide">Distance</p>
              <p className="text-sm font-bold text-gray-900">1.2 km</p>
            </div>
          </div>
        </div>

        {/* About Section */}
        <div className="space-y-3">
          <h3 className="text-xl font-bold text-gray-900 flex items-center">
            About this place
          </h3>
          <p className="text-gray-600 text-[15px] leading-relaxed">
            {place.shortDescription}
          </p>
          <div className="h-px w-full bg-gray-100 my-4" />
          <p className="text-gray-600 text-[15px] leading-relaxed">
            {place.history}
          </p>
        </div>

        {/* Location Map Placeholder Section */}
        <div className="space-y-3">
          <h3 className="text-xl font-bold text-gray-900 flex items-center">
            Location
          </h3>
          <div className="flex items-start bg-gray-50 p-4 rounded-2xl border border-gray-100">
            <MapPin size={20} className="text-gray-400 mr-3 mt-0.5 shrink-0" />
            <div>
              <p className="text-sm font-semibold text-gray-800 leading-snug">{place.address}</p>
              <p className="text-xs text-gray-500 mt-1 font-mono">
                {place.latitude.toFixed(4)}, {place.longitude.toFixed(4)}
              </p>
            </div>
          </div>
          
          {/* Faux Map Area */}
          <div className="h-40 bg-gray-200 rounded-2xl overflow-hidden relative group cursor-pointer border border-gray-100">
            <div className="absolute inset-0 bg-[url('https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&q=80&w=1000')] bg-cover opacity-60 mix-blend-luminosity group-hover:opacity-80 transition-opacity"></div>
            <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 text-white bg-emerald-600 w-10 h-10 flex items-center justify-center rounded-full shadow-lg shadow-emerald-500/50 scale-110">
              <MapPin size={20} className="fill-emerald-600 text-white" />
            </div>
            <div className="absolute bottom-3 right-3 bg-white/90 backdrop-blur-sm px-3 py-1.5 rounded-full text-xs font-bold text-gray-800 shadow-sm flex items-center">
              Open Map <ChevronLeft size={14} className="ml-1 rotate-180 opacity-50" />
            </div>
          </div>
        </div>
      </div>
      
      {/* Bottom Action */}
      <div className="sticky bottom-0 w-full p-5 bg-white border-t border-gray-100 z-30 pb-safe shadow-[0_-10px_40px_rgba(0,0,0,0.05)]">
        <button className="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-4 rounded-2xl shadow-lg shadow-emerald-200 transition-transform active:scale-[0.98] flex justify-center items-center text-lg tracking-wide">
          <Navigation size={18} className="mr-2" />
          Navigate Here
        </button>
      </div>
    </div>
  );
}
