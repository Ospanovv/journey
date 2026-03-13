import React, { useState } from 'react';
import { Calendar, CheckSquare, DollarSign, Plus } from 'lucide-react';

export function Planner() {
  const [activeTab, setActiveTab] = useState<'Itinerary' | 'Packing' | 'Budget'>('Itinerary');

  return (
    <div className="flex flex-col h-full bg-gray-50 animate-in fade-in duration-300">
      
      {/* Header */}
      <div className="px-5 pt-12 pb-6 bg-white sticky top-0 z-20 shadow-sm rounded-b-3xl">
        <h1 className="text-2xl font-bold text-gray-900 mb-6">Trip Planner</h1>
        
        {/* Custom Tabs */}
        <div className="flex p-1 bg-gray-100 rounded-2xl">
          {['Itinerary', 'Packing', 'Budget'].map((tab) => (
            <button
              key={tab}
              onClick={() => setActiveTab(tab as any)}
              className={`flex-1 py-2.5 text-sm font-bold rounded-xl transition-all ${
                activeTab === tab 
                  ? 'bg-white text-emerald-600 shadow-sm' 
                  : 'text-gray-500 hover:text-gray-700'
              }`}
            >
              {tab}
            </button>
          ))}
        </div>
      </div>

      <div className="px-5 pt-6 pb-20 flex-1">
        {activeTab === 'Itinerary' && (
          <div className="space-y-6">
            <div className="flex justify-between items-end mb-2">
              <div>
                <h3 className="text-lg font-bold text-gray-900">Day 1: Historical Taraz</h3>
                <p className="text-sm text-gray-500">Oct 12, 2026</p>
              </div>
              <button className="text-emerald-600 text-sm font-semibold">+ Add Activity</button>
            </div>
            
            {/* Timeline Item */}
            <div className="relative pl-6 border-l-2 border-emerald-100 space-y-6">
              <div className="relative">
                <div className="absolute -left-[31px] bg-emerald-600 border-4 border-white w-4 h-4 rounded-full"></div>
                <div className="bg-white p-4 rounded-2xl border border-gray-100 shadow-sm">
                  <p className="text-xs text-emerald-600 font-bold mb-1">10:00 AM</p>
                  <h4 className="font-bold text-gray-900 mb-1">Karakhan Mausoleum</h4>
                  <p className="text-sm text-gray-500">Visit the ancient mausoleum.</p>
                </div>
              </div>
              
              <div className="relative">
                <div className="absolute -left-[31px] bg-emerald-600 border-4 border-white w-4 h-4 rounded-full"></div>
                <div className="bg-white p-4 rounded-2xl border border-gray-100 shadow-sm">
                  <p className="text-xs text-emerald-600 font-bold mb-1">1:00 PM</p>
                  <h4 className="font-bold text-gray-900 mb-1">Lunch at Chaykhana Navat</h4>
                  <p className="text-sm text-gray-500">Traditional Beshbarmak and tea.</p>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeTab === 'Packing' && (
          <div className="space-y-4">
            <div className="bg-emerald-50 rounded-2xl p-4 flex items-center justify-between">
              <div>
                <h3 className="font-bold text-emerald-900">Packing Progress</h3>
                <p className="text-sm text-emerald-700 mt-1">3 of 10 items packed</p>
              </div>
              <div className="w-12 h-12 rounded-full border-4 border-emerald-200 border-t-emerald-600 flex items-center justify-center font-bold text-emerald-700 text-xs">
                30%
              </div>
            </div>
            
            <div className="bg-white rounded-2xl border border-gray-100 p-2">
              {['Passport / ID', 'Comfortable Walking Shoes', 'Camera', 'Warm Jacket (Mountain Trips)'].map((item, i) => (
                <label key={i} className="flex items-center space-x-3 p-3 hover:bg-gray-50 rounded-xl cursor-pointer transition-colors">
                  <input type="checkbox" defaultChecked={i === 0} className="w-5 h-5 rounded border-gray-300 text-emerald-600 focus:ring-emerald-500" />
                  <span className={`text-[15px] font-medium ${i === 0 ? 'text-gray-400 line-through' : 'text-gray-700'}`}>{item}</span>
                </label>
              ))}
            </div>
            
            <button className="w-full flex items-center justify-center space-x-2 py-4 border-2 border-dashed border-gray-200 rounded-2xl text-gray-500 font-bold hover:bg-gray-50 hover:text-emerald-600 transition-colors">
              <Plus size={20} />
              <span>Add New Item</span>
            </button>
          </div>
        )}

        {activeTab === 'Budget' && (
          <div className="space-y-6">
            <div className="bg-white rounded-[24px] border border-gray-100 shadow-sm p-6 text-center relative overflow-hidden">
              <div className="absolute top-0 right-0 w-32 h-32 bg-emerald-50 rounded-full blur-3xl -mr-10 -mt-10"></div>
              <p className="text-gray-500 font-medium mb-1">Total Budget</p>
              <h2 className="text-4xl font-black text-gray-900 mb-4">$500.00</h2>
              <div className="w-full h-2 bg-gray-100 rounded-full overflow-hidden">
                <div className="w-3/5 h-full bg-emerald-500 rounded-full"></div>
              </div>
              <p className="text-sm text-gray-500 mt-3 flex justify-between">
                <span>Spent: $300.00</span>
                <span>Left: $200.00</span>
              </p>
            </div>
            
            <h3 className="font-bold text-gray-900 mt-8 mb-4">Expenses</h3>
            
            <div className="space-y-3">
              {[
                { name: 'Arai Plaza Hotel', cat: 'Accommodation', price: '$150.00', date: 'Oct 10', icon: '🏨' },
                { name: 'Restaurant Bavaria', cat: 'Food', price: '$45.00', date: 'Oct 11', icon: '🍽️' },
                { name: 'Museum Entry', cat: 'Entertainment', price: '$15.00', date: 'Oct 12', icon: '🏛️' }
              ].map((expense, i) => (
                <div key={i} className="bg-white p-4 rounded-2xl border border-gray-100 flex items-center justify-between shadow-sm">
                  <div className="flex items-center space-x-4">
                    <div className="w-12 h-12 bg-gray-50 rounded-full flex items-center justify-center text-xl">
                      {expense.icon}
                    </div>
                    <div>
                      <h4 className="font-bold text-gray-900 text-sm mb-0.5">{expense.name}</h4>
                      <p className="text-xs text-gray-500">{expense.cat} • {expense.date}</p>
                    </div>
                  </div>
                  <span className="font-bold text-gray-900">{expense.price}</span>
                </div>
              ))}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
