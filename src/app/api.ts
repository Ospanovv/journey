import { placesData, Place } from './data';

export const api = {
  // GET /places
  getPlaces: async (): Promise<Place[]> => {
    return new Promise(resolve => {
      setTimeout(() => resolve(placesData), 500);
    });
  },
  
  // GET /places/category/{category}
  getPlacesByCategory: async (category: string): Promise<Place[]> => {
    return new Promise(resolve => {
      setTimeout(() => {
        resolve(placesData.filter(p => p.category.toLowerCase() === category.toLowerCase()));
      }, 500);
    });
  },

  // GET /place/{id}
  getPlaceById: async (id: string): Promise<Place | undefined> => {
    return new Promise(resolve => {
      setTimeout(() => {
        resolve(placesData.find(p => p.id === id));
      }, 300);
    });
  }
};
