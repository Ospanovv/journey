import '../models/place.dart';

const List<Category> categories = <Category>[
  'Тарихи орындар',
  'Табиғат және саябақтар',
  'Тамақтану',
  'Ойын-сауық',
  'Қонақүйлер',
  'Сауда',
  'Мәдениет',
  'Отбасылық орындар',
];

const Map<String, List<String>> placeImagesByExactName = <String, List<String>>{
  'Aisha Bibi Mausoleum': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/5/59/Aisha_Bibi_Mausoleum.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Mausoleum_of_Aisha_Bibi_%285551802706%29.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Aisha-Bibi-Mausoleum-by-A.Savin.jpg',
  ],
  'Karakhan Mausoleum': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/0/0e/Karakhan_Mausoleum_Taraz.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Karakhan_Mausoleum.JPG',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Karakhan_Mausoleum_in_Taraz%2C_Kazakhstan.JPG',
  ],
  'Babaji Khatun Mausoleum': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/3/3e/Babaji_Khatun_Mausoleum.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Babazhi_Khatun_Mausoleum.JPG',
  ],
  'Akyrtas Archaeological Complex': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/7/70/Akyrtas_Kazakhstan.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Akyrtas.JPG',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Akyrtas1.jpg',
  ],
  'Tekturmas Complex': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/3/33/Tekturmas_Mausoleum_Taraz.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Tekturmas_%285550974832%29.jpg',
  ],
  'Central Park Taraz': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/4/47/Central_park_taraz.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Park_%285605627705%29.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Park_%285605627784%29.jpg',
  ],
  'Talas Alatau': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/0/0f/Talas_Alatau.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Manas_Peak_at_Sunset.jpg',
    'https://commons.wikimedia.org/wiki/Special:FilePath/Mountains_in_Kyrgyzstan_in_Talas_Alatoo.jpg',
  ],
  'Merke Gorge': <String>[
    'https://upload.wikimedia.org/wikipedia/commons/8/87/Merke_gorge_kazakhstan.jpg',
    'https://api.qazinform.com/storage/news/September2023/converted/1024x768/16958972606564334a57a13.jpeg',
    'https://api.qazinform.com/storage/news/September2023/converted/1024x768/16958972606564334a579f6.webp',
  ],
};

List<String> _imagesFor(String exactPlaceName) {
  return placeImagesByExactName[exactPlaceName] ??
      const <String>[
        'https://upload.wikimedia.org/wikipedia/commons/b/b1/Taraz_city_kazakhstan.jpg',
      ];
}

final List<Place> placesData = <Place>[
  Place(
    id: '1',
    name: 'Айша бибі кесенесі',
    category: 'Тарихи орындар',
    shortDescription:
        'XI–XII ғасырлардағы сәулет ескерткіші, Жамбыл өңірінің ең танымал тарихи нысаны.',
    history:
        'Айша бибі кесенесі Қарахан дәуірінің жауһары саналады. Күйдірілген қышпен өрнектелген қабырғалары арқылы ортағасырлық құрылыс өнерінің жоғары деңгейін көрсетеді.',
    latitude: 42.8333,
    longitude: 71.2081,
    address: 'Айша бибі ауылы, Жамбыл облысы',
    images: _imagesFor('Aisha Bibi Mausoleum'),
    rating: 4.9,
    recommendedTime: '1-2 сағат',
    clothingAdvice:
        'Жеңіл әрі ыңғайлы киім, жазда бас киім, кешке жеңіл күрте. Киелі орын болғандықтан ашық-шашық емес киім ұсынылады.',
    budget: 'Бір адамға орташа бюджет: 15 000–28 000 ₸',
    transportOptions: <String>[
      'Жеке көлік',
      'Такси',
      'Тараздан экскурсиялық шағын автобус',
    ],
    routeInfo:
        'Тараз қаласынан шамамен 18 км. Төле би көшесі жақтан Қайнар бағытындағы жолмен 30-40 минутта жетуге болады.',
    stayOptions: <String>['Taraz Plaza Hotel', 'Keruen Hotel', 'Jambyl Hotel'],
    foodPlaces: <String>[
      'Navat шайханасы',
      'Bavaria мейрамханасы',
      'Жергілікті ұлттық асханалар',
    ],
    breakfastSuggestions: <String>['Баурсақ пен қаймақ', 'Сүтті шай және құрт'],
    lunchSuggestions: <String>['Бешбармақ', 'Палау'],
    dinnerSuggestions: <String>['Қуырдақ', 'Гриль ет және салат'],
    distance: 'Тараз қаласы орталығынан ~18 км',
    etiquette:
        'Кесене аумағында тыныштық сақтап, тарихи құрылысқа қол тигізбеу, қоқыс тастамау керек.',
    activities: <String>[
      'Тарихи экскурсия',
      'Фото түсіру',
      'Жақын маңдағы Бабаджа қатын кесенесіне бару',
    ],
    contactPerson: 'Тараз туристік ақпарат орталығы',
    contactInfo: '+7 (7262) 55-88-10, tourism@taraz.kz',
    essentials: <String>[
      'Су',
      'Қуаттағыш (powerbank)',
      'Күннен қорғайтын крем',
      'Жеңіл бас киім',
    ],
    bestSeason: 'Ең қолайлы маусым: сәуір-маусым және қыркүйек-қазан',
    gallery: _imagesFor('Aisha Bibi Mausoleum'),
    mapInfo: 'Координат: 42.8333, 71.2081',
  ),
  Place(
    id: '2',
    name: 'Қарахан кесенесі',
    category: 'Тарихи орындар',
    shortDescription:
        'Тараздың көне орталығындағы Қараханид дәуіріне жататын маңызды сәулет нысаны.',
    history:
        'Қарахан кесенесі ортағасырлық Тараздың саяси және рухани өмірімен тығыз байланысты. Нысан қала тарихын тануда негізгі ескерткіштердің бірі.',
    latitude: 42.8988,
    longitude: 71.3912,
    address: 'Төле би көшесі, Тараз қаласы',
    images: _imagesFor('Karakhan Mausoleum'),
    rating: 4.8,
    recommendedTime: '1-2 сағат',
    clothingAdvice:
        'Қала ішіндегі жаяу серуенге ыңғайлы аяқ киім, жазда жеңіл киім, көктем-күзде жұқа сырт киім.',
    budget: 'Бір адамға орташа бюджет: 12 000–25 000 ₸',
    transportOptions: <String>[
      'Қоғамдық автобус',
      'Такси',
      'Жаяу/электросамокат (қала орталығы)',
    ],
    routeInfo:
        'Тараз орталығынан тікелей жетуге болады. Көп бағытты қоғамдық көлік Төле би көшесі арқылы өтеді.',
    stayOptions: <String>['Keruen Hotel', 'Jambyl Hotel', 'Taraz Plaza Hotel'],
    foodPlaces: <String>[
      'Bavaria',
      'Marakanda Cafe',
      'Орталықтағы кофеханалар',
    ],
    breakfastSuggestions: <String>['Омлет және кофе', 'Самса және шай'],
    lunchSuggestions: <String>['Лағман', 'Манты'],
    dinnerSuggestions: <String>['Қазақша ет ас мәзірі', 'Еуропалық мәзір'],
    distance: 'Тараз орталығы ішінде, 1-3 км радиус',
    etiquette:
        'Тарихи ескерткіш аумағын таза ұстау, дыбысты қатты шығармау, басқа келушілерге құрметпен қарау.',
    activities: <String>[
      'Тарихи фото-серуен',
      'Жақын маңдағы көне нысандарды аралау',
      'Гидпен экскурсия',
    ],
    contactPerson: 'Тараз қалалық туризм бөлімі',
    contactInfo: '+7 (7262) 43-21-09, info@visit-taraz.kz',
    essentials: <String>['Жеке куәлік', 'Қолайлы аяқ киім', 'Су'],
    bestSeason: 'Наурыз-мамыр және қыркүйек-қараша',
    gallery: _imagesFor('Karakhan Mausoleum'),
    mapInfo: 'Координат: 42.8988, 71.3912',
  ),
  Place(
    id: '3',
    name: 'Бабаджа қатын кесенесі',
    category: 'Тарихи орындар',
    shortDescription:
        'Қолшатыр пішінді күмбезімен танымал ерекше ортағасырлық кесене.',
    history:
        'Бабаджа қатын кесенесі Айша бибі кешенімен бірге Жібек жолы бойындағы сәулет мәдениетінің көрнекті үлгісі ретінде бағаланады.',
    latitude: 42.8335,
    longitude: 71.2085,
    address: 'Айша бибі ауылы маңы, Жамбыл облысы',
    images: _imagesFor('Babaji Khatun Mausoleum'),
    rating: 4.7,
    recommendedTime: '1 сағат',
    clothingAdvice:
        'Жеңіл әрі жинақы киім, күн ашықта бас киім, киелі орын мәдениетіне сай жабықтау стиль ұсынылады.',
    budget: 'Бір адамға орташа бюджет: 12 000–24 000 ₸',
    transportOptions: <String>['Жеке көлік', 'Такси', 'Экскурсиялық тур'],
    routeInfo:
        'Айша бибі кесенесіне барар жолмен бір бағытта орналасқан, екі нысанды бір күнде аралауға ыңғайлы.',
    stayOptions: <String>['Taraz Plaza Hotel', 'Keruen Hotel'],
    foodPlaces: <String>[
      'Тараз қаласындағы ұлттық асханалар',
      'Кешенге жақын жол бойы дәмханалары',
    ],
    breakfastSuggestions: <String>['Каша және шай', 'Баурсақ'],
    lunchSuggestions: <String>['Палау', 'Сорпа'],
    dinnerSuggestions: <String>['Қазақша ет тағамдары'],
    distance: 'Тараздан ~18 км',
    etiquette:
        'Ескерткіш қабырғасына сүйенбеу, жазу қалдырмау, фотосурет түсіргенде басқа келушілерге кедергі келтірмеу.',
    activities: <String>[
      'Айша бибі мен Бабаджа қатын кешенін бірге көру',
      'Сәулет деталдарын зерттеу',
    ],
    contactPerson: 'Экскурсиялық қызмет орталығы',
    contactInfo: '+7 (7262) 55-88-10',
    essentials: <String>['Су', 'Күннен қорғайтын көзілдірік', 'Фотоаппарат'],
    bestSeason: 'Көктем мен күз',
    gallery: _imagesFor('Babaji Khatun Mausoleum'),
    mapInfo: 'Координат: 42.8335, 71.2085',
  ),
  Place(
    id: '4',
    name: 'Ақыртас археологиялық кешені',
    category: 'Тарихи орындар',
    shortDescription:
        'Ірі тас блоктардан салынған жұмбағы көп көне археологиялық кешен.',
    history:
        'Ақыртас кешені VIII-IX ғасырлармен байланыстырылып, құрылыс мақсаты әлі күнге дейін ғалымдар арасында талқыланады. Бұл нысан аймақ археологиясының басты символдарының бірі.',
    latitude: 42.9514,
    longitude: 71.8028,
    address: 'Ақшолақ станциясы маңы, Жамбыл облысы',
    images: _imagesFor('Akyrtas Archaeological Complex'),
    rating: 4.7,
    recommendedTime: '2-3 сағат',
    clothingAdvice:
        'Дала аймағына сай спорттық аяқ киім, бас киім, желге қарсы жеңіл күрте, жазда күннен қорғаныс қажет.',
    budget: 'Бір адамға орташа бюджет: 22 000–45 000 ₸',
    transportOptions: <String>[
      'Жеке көлік',
      'Такси (күнімен)',
      'Туристік автобус',
    ],
    routeInfo:
        'Тараздан шамамен 45-50 км. Таңертең ерте шығып, жолға су мен азық алып барған дұрыс.',
    stayOptions: <String>['Taraz Plaza Hotel', 'Jambyl Hotel'],
    foodPlaces: <String>[
      'Тараздағы кешкі ас орындары',
      'Жол бойындағы дәмханалар',
    ],
    breakfastSuggestions: <String>['Жеңіл сэндвич', 'Йогурт, жеміс'],
    lunchSuggestions: <String>['Жолға арналған ланч-бокс', 'Кәуап'],
    dinnerSuggestions: <String>['Қалаға оралғаннан кейін толық кешкі ас'],
    distance: 'Тараздан ~45-50 км',
    etiquette:
        'Археологиялық нысандарды қозғамау, тас құрылымдарға шықпау, белгіленген соқпақтан шықпау керек.',
    activities: <String>['Архео-тур', 'Панорамалық фото', 'Гидпен тарихи шолу'],
    contactPerson: 'Ақыртас нысанының келушілер орталығы',
    contactInfo: '+7 (7262) 40-17-77',
    essentials: <String>[
      'Су (кемі 1 л)',
      'Ыңғайлы аяқ киім',
      'Күннен қорғайтын крем',
      'Дәрі қобдишасы',
    ],
    bestSeason: 'Сәуір-маусым, қыркүйек-қазан',
    gallery: _imagesFor('Akyrtas Archaeological Complex'),
    mapInfo: 'Координат: 42.9514, 71.8028',
  ),
  Place(
    id: '5',
    name: 'Тектұрмас кешені',
    category: 'Тарихи орындар',
    shortDescription:
        'Талас өзені аңғарын шолатын, рухани және тарихи маңызы жоғары кешен.',
    history:
        'Тектұрмас кешені Тараздың тарихи келбетін айқындайтын киелі орындардың бірі. Мұнда жергілікті тарих, панорама және зиярат мәдениеті тоғысады.',
    latitude: 42.8872,
    longitude: 71.4239,
    address: 'Тектұрмас төбесі, Тараз қаласы',
    images: _imagesFor('Tekturmas Complex'),
    rating: 4.8,
    recommendedTime: '1.5 сағат',
    clothingAdvice:
        'Баспалдақпен көтерілуге ыңғайлы аяқ киім, желді күнге жеңіл күрте, кешкі салқынға дайын киім.',
    budget: 'Бір адамға орташа бюджет: 10 000–22 000 ₸',
    transportOptions: <String>['Такси', 'Жеке көлік', 'Қоғамдық көлік + жаяу'],
    routeInfo:
        'Қала орталығынан қысқа уақытта жетуге болады. Кешкі уақытта күн бату көрінісі өте әдемі.',
    stayOptions: <String>['Keruen Hotel', 'Taraz Plaza Hotel'],
    foodPlaces: <String>['Қала орталығындағы мейрамханалар', 'Кофехана'],
    breakfastSuggestions: <String>['Кофе және круассан'],
    lunchSuggestions: <String>['Палау', 'Салат'],
    dinnerSuggestions: <String>['Стейк/гриль', 'Ұлттық кешкі ас'],
    distance: 'Тараз орталығынан ~6 км',
    etiquette:
        'Киелі орын аймағында тыныштық сақтау, қоқыс қалдырмау, басқа келушілердің құлшылық етуіне кедергі жасамау.',
    activities: <String>[
      'Қала панорамасын тамашалау',
      'Күн бату уақытында фото',
      'Тарихи кешенді аралау',
    ],
    contactPerson: 'Тараз туристік ақпарат орталығы',
    contactInfo: '+7 (7262) 55-88-10',
    essentials: <String>['Су', 'Ыңғайлы аяқ киім', 'Фотоаппарат'],
    bestSeason: 'Жыл бойы, әсіресе көктем және күз',
    gallery: _imagesFor('Tekturmas Complex'),
    mapInfo: 'Координат: 42.8872, 71.4239',
  ),
  Place(
    id: '6',
    name: 'Тараз орталық саябағы',
    category: 'Отбасылық орындар',
    shortDescription:
        'Отбасылық серуенге, демалысқа және қала ішіндегі тынығуға қолайлы орталық саябақ.',
    history:
        'Орталық саябақ Тараз тұрғындарының күнделікті демалыс мәдениетінің маңызды бөлігі. Мұнда серуен жолдары, көлеңкелі аймақтар және ойын-сауық орындары бар.',
    latitude: 42.905,
    longitude: 71.386,
    address: 'Тараз қаласының орталығы',
    images: _imagesFor('Central Park Taraz'),
    rating: 4.6,
    recommendedTime: '1-2 сағат',
    clothingAdvice:
        'Күнделікті ыңғайлы киім, балалармен барсаңыз спорттық аяқ киім және жеңіл сырт киім алған дұрыс.',
    budget: 'Бір адамға орташа бюджет: 8 000–18 000 ₸',
    transportOptions: <String>['Жаяу', 'Қоғамдық көлік', 'Такси'],
    routeInfo:
        'Қала орталығында орналасқан, көпшілік бағыттағы автобустар мен такси қызметі қолжетімді.',
    stayOptions: <String>['Jambyl Hotel', 'Keruen Hotel'],
    foodPlaces: <String>['Саябақ маңындағы кафелер', 'Фаст-фуд нүктелері'],
    breakfastSuggestions: <String>['Кофе, бәліш'],
    lunchSuggestions: <String>['Пицца, салат'],
    dinnerSuggestions: <String>['Отбасылық мейрамхана мәзірі'],
    distance: 'Тараз орталығында, 0-2 км',
    etiquette:
        'Саябақ тазалығын сақтау, балалар алаңында қауіпсіздік ережесін ұстану, қоғамдық тәртіпті бұзбау.',
    activities: <String>[
      'Жаяу серуен',
      'Балалар аймағында демалыс',
      'Кешкі фото-серуен',
    ],
    contactPerson: 'Қалалық саябақ әкімшілігі',
    contactInfo: '+7 (7262) 52-14-33',
    essentials: <String>[
      'Су',
      'Қолшатыр/күнқағар',
      'Балаларға арналған қажет заттар',
    ],
    bestSeason: 'Сәуір-қазан',
    gallery: _imagesFor('Central Park Taraz'),
    mapInfo: 'Координат: 42.9050, 71.3860',
  ),
  Place(
    id: '7',
    name: 'Талас Алатауы',
    category: 'Табиғат және саябақтар',
    shortDescription:
        'Биік таулы аймақ, треккинг пен табиғат туризміне арналған көркем бағыт.',
    history:
        'Талас Алатауы Жамбыл өңірінің табиғи әлеуетін айқындайтын басты ландшафттардың бірі. Бұл аймақ экотуризм мен белсенді демалысқа сұранысқа ие.',
    latitude: 42.3,
    longitude: 70.9,
    address: 'Талас Алатауы жоталары, Жамбыл облысы',
    images: _imagesFor('Talas Alatau'),
    rating: 4.9,
    recommendedTime: 'Толық күн',
    clothingAdvice:
        'Таулы аймаққа арналған жылы қабат киім, треккинг аяқ киімі, жел/жаңбырдан қорғайтын сырт киім қажет.',
    budget: 'Бір адамға орташа бюджет: 28 000–65 000 ₸',
    transportOptions: <String>[
      'Жол талғамайтын көлік',
      'Тур компаниясының транспорты',
    ],
    routeInfo:
        'Алдын ала маршрут жасап, ауа райын тексеріп барыңыз. Қиын учаскелер үшін жергілікті гидпен бару қауіпсіз.',
    stayOptions: <String>[
      'Тау бөктеріндегі демалыс базалары',
      'Тараз қаласындағы қонақүйлер',
    ],
    foodPlaces: <String>['Жолға арналған тағам', 'База асханасы'],
    breakfastSuggestions: <String>['Энергетикалық ботқа', 'Жеміс, шай'],
    lunchSuggestions: <String>['Ланч-бокс', 'Сорпа'],
    dinnerSuggestions: <String>['Ыстық ас, шай'],
    distance: 'Тараздан бағытқа байланысты 80-150 км',
    etiquette:
        'Табиғатты ластамау, отты тек рұқсат етілген жерде жағу, қауіпті аймақтарда нұсқаушы нұсқауын сақтау қажет.',
    activities: <String>['Треккинг', 'Панорамалық фото', 'Эко-серуен'],
    contactPerson: 'Аймақтық туроператор / гид',
    contactInfo: '+7 (777) 905-21-11',
    essentials: <String>[
      'Треккинг аяқ киімі',
      'Жылы киім',
      'Фонарик',
      'Дәрі қобдишасы',
      'Навигатор/офлайн карта',
    ],
    bestSeason: 'Маусым-қыркүйек',
    gallery: _imagesFor('Talas Alatau'),
    mapInfo: 'Координат: 42.3000, 70.9000',
  ),
  Place(
    id: '8',
    name: 'Меркі шатқалы',
    category: 'Табиғат және саябақтар',
    shortDescription:
        'Меркі таулы шатқалы — табиғи көрінісі әсем, экосеруенге қолайлы аймақ.',
    history:
        'Меркі шатқалы аймақтағы табиғи-сауықтыру бағыттарының бірі ретінде танымал. Таза ауа, таулы рельеф және маусымдық өсімдік жамылғысы туристерді тартады.',
    latitude: 42.8711,
    longitude: 73.1819,
    address: 'Меркі ауданы, Жамбыл облысы',
    images: _imagesFor('Merke Gorge'),
    rating: 4.8,
    recommendedTime: '3-6 сағат',
    clothingAdvice:
        'Тауға ыңғайлы аяқ киім, желге қарсы күрте, ыстық күні бас киім және су міндетті.',
    budget: 'Бір адамға орташа бюджет: 20 000–48 000 ₸',
    transportOptions: <String>[
      'Жеке көлік',
      'Такси (күнімен)',
      'Экскурсиялық көлік',
    ],
    routeInfo:
        'Тараздан Меркі бағытына трасса арқылы жетіп, шатқалға жергілікті жолмен кіресіз. Ертерек шыққан тиімді.',
    stayOptions: <String>[
      'Меркі маңындағы демалыс орындары',
      'Тараз қонақүйлері',
    ],
    foodPlaces: <String>['Жол бойы кафелері', 'Пикникке арналған азық'],
    breakfastSuggestions: <String>['Жеңіл таңғы ас', 'Ыстық шай'],
    lunchSuggestions: <String>['Пикник мәзірі', 'Сорпа'],
    dinnerSuggestions: <String>['Қалаға оралған соң мейрамхана'],
    distance: 'Тараздан ~110-130 км',
    etiquette:
        'Табиғи аймақта қоқыс қалдырмау, өсімдікке/жартасқа зиян келтірмеу, топпен жүргенде қауіпсіздік ережесін сақтау.',
    activities: <String>[
      'Шатқал бойымен серуен',
      'Фото және видео түсіру',
      'Жеңіл хайкинг',
    ],
    contactPerson: 'Меркі туристік бағыт үйлестірушісі',
    contactInfo: '+7 (72632) 3-18-54',
    essentials: <String>[
      'Су',
      'Спорттық аяқ киім',
      'Жаңбыр күртесі',
      'Қуаттағыш',
    ],
    bestSeason: 'Мамыр-қыркүйек',
    gallery: _imagesFor('Merke Gorge'),
    mapInfo: 'Координат: 42.8711, 73.1819',
  ),
];
