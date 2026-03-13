export type Category = 'Historical' | 'Nature & Parks' | 'Restaurants & Food' | 'Entertainment' | 'Hotels' | 'Shopping' | 'Culture' | 'Family places';

export interface Place {
  id: string;
  name: string;
  category: Category;
  shortDescription: string;
  history: string;
  latitude: number;
  longitude: number;
  address: string;
  images: string[];
  rating: number;
  recommendedTime: string;
}

export const placesData: Place[] = [
  // Historical
  {
    id: "1",
    name: "Aisha Bibi Mausoleum",
    category: "Historical",
    shortDescription: "An 11th or 12th-century mausoleum for Aisha Bibi, a noblewoman.",
    history: "The mausoleum is renowned for its entirely terracotta-tiled exterior, one of the only such monuments in Kazakhstan. It is a symbol of eternal love.",
    latitude: 42.8333,
    longitude: 71.2081,
    address: "Aisha Bibi Village, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1542640244-7e672d6cef4e?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.8,
    recommendedTime: "1-2 hours"
  },
  {
    id: "2",
    name: "Babaji Khatun Mausoleum",
    category: "Historical",
    shortDescription: "A unique 11th-century mausoleum known for its distinctive 16-ribbed umbrella dome.",
    history: "Built near the Aisha Bibi mausoleum, it serves as the resting place for Aisha's devoted companion and nanny, Babaji Khatun.",
    latitude: 42.8335,
    longitude: 71.2085,
    address: "Aisha Bibi Village, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1565034946492-c4e9541a0279?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.6,
    recommendedTime: "1 hour"
  },
  {
    id: "3",
    name: "Karakhan Mausoleum",
    category: "Historical",
    shortDescription: "The resting place of a Karakhanid ruler from the 11th century.",
    history: "Originally built in the 11th century, it was heavily reconstructed in 1906. It houses the remains of the founder of the Karakhanid state in this region.",
    latitude: 42.8988,
    longitude: 71.3912,
    address: "Tole Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.7,
    recommendedTime: "1-2 hours"
  },
  {
    id: "4",
    name: "Tekturmas Architectural Complex",
    category: "Historical",
    shortDescription: "A historical complex built on a hilltop overlooking the Talas River.",
    history: "It is considered a sacred place for Muslims. The original mausoleum of Sultan Makhmud-khan was destroyed in the 1930s but has since been restored.",
    latitude: 42.8872,
    longitude: 71.4239,
    address: "Tekturmas Hill, Taraz",
    images: ["https://images.unsplash.com/photo-1628003180415-b65ef3a55fb1?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.7,
    recommendedTime: "1.5 hours"
  },
  {
    id: "5",
    name: "Akyrtas Palace Complex",
    category: "Historical",
    shortDescription: "Ruins of a massive, uncompleted stone palace complex from the 8th-9th centuries.",
    history: "The origins of Akyrtas remain mysterious, with some scholars attributing it to Arab commanders or Karluks. Its massive stone blocks are unique in Central Asia.",
    latitude: 42.9514,
    longitude: 71.8028,
    address: "Near Akchulak railway station, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1533154683836-84ea7a0bc311?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.5,
    recommendedTime: "2-3 hours"
  },
  {
    id: "6",
    name: "Dauitbek Mausoleum",
    category: "Historical",
    shortDescription: "A 13th-century mausoleum built for the Mongol viceroy of Taraz.",
    history: "Dauitbek (Ulugh-Bilge-Iqbal-khan) was a local ruler whose strict governance led to his assassination. The unique tombstone is engraved in Arabic.",
    latitude: 42.8992,
    longitude: 71.3910,
    address: "Tole Bi Street, Taraz (near Karakhan)",
    images: ["https://images.unsplash.com/photo-1601362840469-51e4d8d58785?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.4,
    recommendedTime: "45 minutes"
  },
  {
    id: "7",
    name: "Tortkul Caravanserai",
    category: "Historical",
    shortDescription: "An ancient caravanserai located on the Great Silk Road.",
    history: "Excavations revealed an 11th-13th century trading post. It has been restored to give tourists a glimpse of the merchant lifestyle of the Silk Road.",
    latitude: 42.8900,
    longitude: 71.3800,
    address: "Suleimanov Street, Taraz",
    images: ["https://images.unsplash.com/photo-1568853702167-9aa8fdfdc3e9?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.3,
    recommendedTime: "1 hour"
  },
  
  // Nature & Parks
  {
    id: "8",
    name: "Berikara Gorge",
    category: "Nature & Parks",
    shortDescription: "A stunning mountain gorge known for rare flora and fauna.",
    history: "Berikara is a protected nature reserve. It is famous for its unique ash groves and wild tulips (Tulipa kaufmanniana).",
    latitude: 42.5000,
    longitude: 70.8000,
    address: "Zhuazly District, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.9,
    recommendedTime: "4-6 hours"
  },
  {
    id: "9",
    name: "Merke Gorge and Radon Springs",
    category: "Nature & Parks",
    shortDescription: "Mountain resort famous for healing radon waters and beautiful scenery.",
    history: "Used since ancient times for its healing properties, the Merke gorge is full of ancient stone statues (balbals) hidden among the hills.",
    latitude: 42.8711,
    longitude: 73.1819,
    address: "Merke District, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1542224566-6e85f2e6772f?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.8,
    recommendedTime: "1-2 days"
  },
  {
    id: "10",
    name: "Karalma Ski Resort",
    category: "Nature & Parks",
    shortDescription: "A newly developed ski resort offering winter sports and summer hikes.",
    history: "Opened recently to boost tourism in the Jambyl region, providing modern cable cars and slopes up to 2,500m.",
    latitude: 42.4500,
    longitude: 70.5500,
    address: "Zhualy District, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1551524164-687a55dd1126?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.5,
    recommendedTime: "Half day"
  },
  {
    id: "11",
    name: "Koksai Gorge",
    category: "Nature & Parks",
    shortDescription: "A rugged and picturesque gorge, part of the Aksu-Zhabagly Nature Reserve buffer zone.",
    history: "This is a pristine environment ideal for eco-tourism, featuring rapid mountain rivers and diverse wildlife.",
    latitude: 42.4200,
    longitude: 70.4800,
    address: "Jambyl Region",
    images: ["https://images.unsplash.com/photo-1506905925246-21f4c3110856?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.6,
    recommendedTime: "3-5 hours"
  },
  {
    id: "12",
    name: "Zhenis (Victory) Park",
    category: "Nature & Parks",
    shortDescription: "A large memorial park dedicated to the heroes of WWII.",
    history: "Established to honor the memory of those who fought in the Great Patriotic War, featuring eternal flames and grand monuments.",
    latitude: 42.8965,
    longitude: 71.3965,
    address: "Tole Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1490750967868-88cb44cb2e34?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.4,
    recommendedTime: "1-2 hours"
  },
  {
    id: "13",
    name: "Lake Bilikol",
    category: "Nature & Parks",
    shortDescription: "A large, tranquil lake perfect for fishing and birdwatching.",
    history: "Historically an important water source for local agriculture and nomadic herders.",
    latitude: 43.1800,
    longitude: 70.7800,
    address: "Talas District, Jambyl Region",
    images: ["https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.2,
    recommendedTime: "3-4 hours"
  },

  // Restaurants & Food
  {
    id: "14",
    name: "Restaurant 'Bavaria'",
    category: "Restaurants & Food",
    shortDescription: "A popular spot offering European cuisine and a great atmosphere.",
    history: "Opened in the heart of Taraz, it's known for its high-quality steaks, local brews, and lively evening vibe.",
    latitude: 42.9001,
    longitude: 71.3850,
    address: "Aiteke Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.6,
    recommendedTime: "1.5 hours"
  },
  {
    id: "15",
    name: "Chaykhana 'Navat'",
    category: "Restaurants & Food",
    shortDescription: "Traditional Central Asian tea house offering authentic local dishes.",
    history: "Renowned for its Beshbarmak, Plov, and Baursaks, decorated with traditional carpets and wooden carvings.",
    latitude: 42.9030,
    longitude: 71.3880,
    address: "Zhambyl Prospekt, Taraz",
    images: ["https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.8,
    recommendedTime: "1-2 hours"
  },
  {
    id: "16",
    name: "Gakku Traditional Restaurant",
    category: "Restaurants & Food",
    shortDescription: "High-end dining focusing on Kazakh national cuisine.",
    history: "Aimed at preserving nomadic culinary traditions while offering a modern dining experience.",
    latitude: 42.8980,
    longitude: 71.3930,
    address: "Suleimanov Street, Taraz",
    images: ["https://images.unsplash.com/photo-1544148103-0773bf10d330?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.7,
    recommendedTime: "2 hours"
  },
  {
    id: "17",
    name: "Marakanda Cafe",
    category: "Restaurants & Food",
    shortDescription: "Cozy cafe with Uzbek and Uighur specialties.",
    history: "Named after the ancient city of Samarkand (Marakanda), reflecting the Silk Road heritage of Taraz.",
    latitude: 42.9055,
    longitude: 71.3750,
    address: "Abai Avenue, Taraz",
    images: ["https://images.unsplash.com/photo-1554679665-f5537f187268?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.5,
    recommendedTime: "1 hour"
  },

  // Entertainment
  {
    id: "18",
    name: "Taraz Aqua Park",
    category: "Entertainment",
    shortDescription: "A large outdoor water park ideal for summer heat relief.",
    history: "A modern entertainment complex built to provide locals and tourists a fun escape during the hot summer months.",
    latitude: 42.8950,
    longitude: 71.3700,
    address: "Tole Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1582650117390-2e45ea138fb3?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.3,
    recommendedTime: "3-4 hours"
  },
  {
    id: "19",
    name: "Kinopark 4 Smart Taraz",
    category: "Entertainment",
    shortDescription: "Modern multiplex cinema showing the latest international and local films.",
    history: "The most popular cinema in the city, providing high-quality digital projection and comfortable seating.",
    latitude: 42.9015,
    longitude: 71.3855,
    address: "Mart Shopping Center, Taraz",
    images: ["https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.6,
    recommendedTime: "2-3 hours"
  },

  // Hotels
  {
    id: "20",
    name: "Arai Plaza Hotel",
    category: "Hotels",
    shortDescription: "A premium 4-star hotel offering excellent amenities.",
    history: "One of the best modern hotels in Taraz, frequently hosting international guests and conferences.",
    latitude: 42.8995,
    longitude: 71.3810,
    address: "Tole Bi Street 27, Taraz",
    images: ["https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.7,
    recommendedTime: "Overnight"
  },
  {
    id: "21",
    name: "Hotel 'Taraz'",
    category: "Hotels",
    shortDescription: "A well-known central hotel with comfortable rooms.",
    history: "A staple in the city for decades, recently renovated to meet modern hospitality standards.",
    latitude: 42.9040,
    longitude: 71.3890,
    address: "Zhambyl Prospekt 84, Taraz",
    images: ["https://images.unsplash.com/photo-1542314831-c6a4d142104d?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.4,
    recommendedTime: "Overnight"
  },
  {
    id: "22",
    name: "Gornoye Solntse Resort",
    category: "Hotels",
    shortDescription: "A mountain resort offering a peaceful retreat away from the city.",
    history: "Built as a health and wellness retreat, capitalizing on the fresh mountain air of the Jambyl region.",
    latitude: 42.5500,
    longitude: 71.0500,
    address: "Jambyl Region Mountains",
    images: ["https://images.unsplash.com/photo-1587061949409-02df41d5e562?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.8,
    recommendedTime: "2-3 days"
  },

  // Shopping
  {
    id: "23",
    name: "Mart Shopping Center",
    category: "Shopping",
    shortDescription: "The largest modern shopping mall in Taraz.",
    history: "A hub of modern commerce, offering international clothing brands, a food court, and entertainment zones.",
    latitude: 42.9015,
    longitude: 71.3855,
    address: "Tole Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1519567281023-dc5a2bc386fb?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.6,
    recommendedTime: "2 hours"
  },
  {
    id: "24",
    name: "Green Bazaar (Kök Bazar)",
    category: "Shopping",
    shortDescription: "A bustling traditional market offering fresh produce and local goods.",
    history: "The oldest and most authentic market in the city, where you can buy everything from fresh kumis to spices and textiles.",
    latitude: 42.9080,
    longitude: 71.3780,
    address: "Kazybek Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1533900298318-6b8da08a523e?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.7,
    recommendedTime: "1-2 hours"
  },
  {
    id: "25",
    name: "Taraz Mall",
    category: "Shopping",
    shortDescription: "A popular destination for casual shopping and dining.",
    history: "A newer addition to the city's commercial landscape, providing locals with a variety of retail options.",
    latitude: 42.8900,
    longitude: 71.3900,
    address: "Abai Avenue, Taraz",
    images: ["https://images.unsplash.com/photo-1601506521937-0121a7fc2a6b?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.2,
    recommendedTime: "1.5 hours"
  },

  // Culture
  {
    id: "26",
    name: "Taraz Regional Museum",
    category: "Culture",
    shortDescription: "The premier museum detailing the history of the Jambyl region.",
    history: "Houses an extensive collection of artifacts from the Silk Road, ancient Turkic balbals, and exhibits on Kazakh ethnography.",
    latitude: 42.9020,
    longitude: 71.3870,
    address: "Tole Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.8,
    recommendedTime: "2 hours"
  },
  {
    id: "27",
    name: "Shakhristan Ancient Taraz",
    category: "Culture",
    shortDescription: "An open-air museum and archaeological park in the center of the city.",
    history: "Excavations revealed the central part (Shakhristan) of the ancient city of Taraz, dating back to the 1st century BC. Now an interactive historical park.",
    latitude: 42.9000,
    longitude: 71.3840,
    address: "Tole Bi Street, Taraz",
    images: ["https://images.unsplash.com/photo-1580974582391-a6649c82a85f?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.9,
    recommendedTime: "2 hours"
  },
  {
    id: "28",
    name: "Abai Drama Theatre",
    category: "Culture",
    shortDescription: "The central hub for theatrical performances in Jambyl region.",
    history: "Named after the famous Kazakh poet Abai Qunanbaiuly, it stages both classical Kazakh plays and international productions.",
    latitude: 42.9035,
    longitude: 71.3820,
    address: "Abai Avenue, Taraz",
    images: ["https://images.unsplash.com/photo-1507676184212-d0330a156780?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.6,
    recommendedTime: "2-3 hours"
  },

  // Family places
  {
    id: "29",
    name: "Balbobek Amusement Park",
    category: "Family places",
    shortDescription: "A children's park with rides, playgrounds, and cafes.",
    history: "A beloved local park where generations of Taraz residents have brought their children for weekend fun.",
    latitude: 42.8985,
    longitude: 71.3925,
    address: "Central Taraz",
    images: ["https://images.unsplash.com/photo-1513889961551-628c1e5e2ee9?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.4,
    recommendedTime: "2 hours"
  },
  {
    id: "30",
    name: "Central Park of Taraz",
    category: "Family places",
    shortDescription: "The main city park, featuring walking paths, fountains, and small attractions.",
    history: "The green lung of the city, heavily modernized recently with new pathways, lighting, and recreational zones for families.",
    latitude: 42.9050,
    longitude: 71.3860,
    address: "Zhambyl Prospekt, Taraz",
    images: ["https://images.unsplash.com/photo-1519331379826-f10be5486c6f?auto=format&fit=crop&q=80&w=1000"],
    rating: 4.5,
    recommendedTime: "1-2 hours"
  }
];
