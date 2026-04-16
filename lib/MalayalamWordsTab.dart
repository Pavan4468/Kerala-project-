import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SouthIndianWordsTab extends StatefulWidget {
  const SouthIndianWordsTab({super.key});

  @override
  State<SouthIndianWordsTab> createState() => _SouthIndianWordsTabState();
}

class _SouthIndianWordsTabState extends State<SouthIndianWordsTab> {
  String _selectedLanguage = 'Malayalam'; // Default language

  // Language options
  final List<String> languages = ['Malayalam', 'Telugu', 'Tamil'];

  // ==================== MALAYALAM DATA ====================
  static final List<Map<String, String>> malayalamWords = [
    {'english': 'Hello', 'local': 'നമസ്കാരം', 'pronunciation': 'Namaskāram'},
    {'english': 'Thank you', 'local': 'നന്ദി', 'pronunciation': 'Nandi'},
    {'english': 'Yes', 'local': 'അതെ', 'pronunciation': 'Athe'},
    {'english': 'No', 'local': 'ഇല്ല', 'pronunciation': 'Illa'},
    {'english': 'Please', 'local': 'ദയവായി', 'pronunciation': 'Dayavāyi'},
    {'english': 'Sorry', 'local': 'ക്ഷമിക്കണം', 'pronunciation': 'Kshamikkanam'},
    {'english': 'Water', 'local': 'വെള്ളം', 'pronunciation': 'Vellam'},
    {'english': 'Food', 'local': 'ഭക്ഷണം', 'pronunciation': 'Bhakshanam'},
    {'english': 'How much?', 'local': 'എത്ര?', 'pronunciation': 'Ethra?'},
    {'english': 'Where is...?', 'local': '... എവിടെയാണ്?', 'pronunciation': '... Evideyāṇu?'},
    {'english': 'Toilet', 'local': 'ശുചിമുറി', 'pronunciation': 'Shuchimuri'},
    {'english': 'Help', 'local': 'സഹായം', 'pronunciation': 'Sahāyam'},
    {'english': 'Good', 'local': 'നല്ലത്', 'pronunciation': 'Nallathu'},
    {'english': 'Bad', 'local': 'മോശം', 'pronunciation': 'Mōsham'},
    {'english': 'Hot', 'local': 'ചൂട്', 'pronunciation': 'Chūdu'},
    {'english': 'Cold', 'local': 'തണുപ്പ്', 'pronunciation': 'Thanuppu'},
    {'english': 'Left', 'local': 'ഇടത്', 'pronunciation': 'Idathu'},
    {'english': 'Right', 'local': 'വലത്', 'pronunciation': 'Valathu'},
    {'english': 'Straight', 'local': 'നേരെ', 'pronunciation': 'Nēre'},
    {'english': 'Stop', 'local': 'നിർത്തുക', 'pronunciation': 'Nirthuka'},
    {'english': 'Go', 'local': 'പോകുക', 'pronunciation': 'Pōkuka'},
    {'english': 'Come', 'local': 'വരിക', 'pronunciation': 'Varika'},
    {'english': 'Today', 'local': 'ഇന്ന്', 'pronunciation': 'Innu'},
    {'english': 'Tomorrow', 'local': 'നാളെ', 'pronunciation': 'Nāle'},
    {'english': 'Yesterday', 'local': 'ഇന്നലെ', 'pronunciation': 'Innāle'},
    {'english': 'Hotel', 'local': 'ഹോട്ടൽ', 'pronunciation': 'Hōṭṭal'},
    {'english': 'Room', 'local': 'മുറി', 'pronunciation': 'Muri'},
    {'english': 'Taxi', 'local': 'ടാക്സി', 'pronunciation': 'Ṭāksi'},
    {'english': 'Bus', 'local': 'ബസ്', 'pronunciation': 'Bas'},
    {'english': 'Train', 'local': 'ട്രെയിൻ', 'pronunciation': 'Treyn'},
    {'english': 'Airport', 'local': 'വിമാനത്താവളം', 'pronunciation': 'Vimānattāvalam'},
    {'english': 'Station', 'local': 'സ്റ്റേഷൻ', 'pronunciation': 'Steṣhan'},
    {'english': 'Shop', 'local': 'കട', 'pronunciation': 'Kada'},
    {'english': 'Market', 'local': 'മാർക്കറ്റ്', 'pronunciation': 'Mārkkaṟṟ'},
    {'english': 'Big', 'local': 'വലുത്', 'pronunciation': 'Valuthu'},
    {'english': 'Small', 'local': 'ചെറുത്', 'pronunciation': 'Cheruthu'},
    {'english': 'Open', 'local': 'തുറന്നത്', 'pronunciation': 'Thuṟannathu'},
    {'english': 'Closed', 'local': 'അടച്ചത്', 'pronunciation': 'Aṭachathu'},
    {'english': 'What is this?', 'local': 'ഇത് എന്താണ്?', 'pronunciation': 'Ithu enthāṇu?'},
    {'english': 'Beautiful', 'local': 'സുന്ദരം', 'pronunciation': 'Sundaram'},
    {'english': 'Delicious', 'local': 'രുചികരം', 'pronunciation': 'Ruchikaram'},
    {'english': 'Spicy', 'local': 'കാരം', 'pronunciation': 'Kāram'},
    {'english': 'Sweet', 'local': 'മധുരം', 'pronunciation': 'Madhuram'},
    {'english': 'Good morning', 'local': 'സുപ്രഭാതം', 'pronunciation': 'Suprabhātham'},
    {'english': 'Good night', 'local': 'ശുഭരാത്രി', 'pronunciation': 'Shubharātri'},
  ];

  // ==================== TELUGU DATA ====================
  static final List<Map<String, String>> teluguWords = [
    {'english': 'Hello', 'local': 'నమస్కారం', 'pronunciation': 'Namaskāram'},
    {'english': 'Thank you', 'local': 'ధన్యవాదాలు', 'pronunciation': 'Dhanyavādālu'},
    {'english': 'Yes', 'local': 'అవును', 'pronunciation': 'Avunu'},
    {'english': 'No', 'local': 'కాదు', 'pronunciation': 'Kādu'},
    {'english': 'Please', 'local': 'దయచేసి', 'pronunciation': 'Dayachēsi'},
    {'english': 'Sorry', 'local': 'క్షమించండి', 'pronunciation': 'Kshaminchandi'},
    {'english': 'Water', 'local': 'నీళ్లు', 'pronunciation': 'Nīḷḷu'},
    {'english': 'Food', 'local': 'భోజనం', 'pronunciation': 'Bhōjanam'},
    {'english': 'How much?', 'local': 'ఎంత?', 'pronunciation': 'Entha?'},
    {'english': 'Where is...?', 'local': '... ఎక్కడ?', 'pronunciation': '... Ekkada?'},
    {'english': 'Toilet', 'local': 'టాయిలెట్ / ముచ్చటగది', 'pronunciation': 'Ṭāyleṭ / Muchchaṭagadi'},
    {'english': 'Help', 'local': 'సహాయం', 'pronunciation': 'Sahāyam'},
    {'english': 'Good', 'local': 'మంచి', 'pronunciation': 'Manchi'},
    {'english': 'Bad', 'local': 'చెడు', 'pronunciation': 'Chedu'},
    {'english': 'Hot', 'local': 'వేడి', 'pronunciation': 'Vēdi'},
    {'english': 'Cold', 'local': 'చల్లగా', 'pronunciation': 'Challagā'},
    {'english': 'Left', 'local': 'ఎడమ', 'pronunciation': 'Edama'},
    {'english': 'Right', 'local': 'కుడి', 'pronunciation': 'Kudi'},
    {'english': 'Straight', 'local': 'నేరుగా', 'pronunciation': 'Nērugā'},
    {'english': 'Stop', 'local': 'ఆపు', 'pronunciation': 'Āpu'},
    {'english': 'Go', 'local': 'పో', 'pronunciation': 'Pō'},
    {'english': 'Come', 'local': 'రా', 'pronunciation': 'Rā'},
    {'english': 'Today', 'local': 'ఈరోజు', 'pronunciation': 'Īrōju'},
    {'english': 'Tomorrow', 'local': 'రేపు', 'pronunciation': 'Rēpu'},
    {'english': 'Yesterday', 'local': 'నిన్న', 'pronunciation': 'Ninna'},
    {'english': 'Hotel', 'local': 'హోటల్', 'pronunciation': 'Hōṭal'},
    {'english': 'Room', 'local': 'గది', 'pronunciation': 'Gadi'},
    {'english': 'Taxi', 'local': 'టాక్సీ', 'pronunciation': 'Ṭāksī'},
    {'english': 'Bus', 'local': 'బస్సు', 'pronunciation': 'Bassu'},
    {'english': 'Train', 'local': 'రైలు', 'pronunciation': 'Railu'},
    {'english': 'Airport', 'local': 'విమానాశ్రయం', 'pronunciation': 'Vimānāśrayam'},
    {'english': 'Station', 'local': 'స్టేషన్', 'pronunciation': 'Steṣan'},
    {'english': 'Shop', 'local': 'షాపు', 'pronunciation': 'Shāpu'},
    {'english': 'Market', 'local': 'మార్కెట్', 'pronunciation': 'Mārkeṭ'},
    {'english': 'Big', 'local': 'పెద్ద', 'pronunciation': 'Pedda'},
    {'english': 'Small', 'local': 'చిన్న', 'pronunciation': 'Chinna'},
    {'english': 'Open', 'local': 'తెరవబడింది', 'pronunciation': 'Teravabaḍindi'},
    {'english': 'Closed', 'local': 'మూసివేయబడింది', 'pronunciation': 'Mūsivēyabaḍindi'},
    {'english': 'What is this?', 'local': 'ఇది ఏమిటి?', 'pronunciation': 'Idi ēmiṭi?'},
    {'english': 'Beautiful', 'local': 'అందమైన', 'pronunciation': 'Andamaina'},
    {'english': 'Delicious', 'local': 'రుచికరమైన', 'pronunciation': 'Ruchikaramaina'},
    {'english': 'Spicy', 'local': 'కారం', 'pronunciation': 'Kāram'},
    {'english': 'Sweet', 'local': 'తీపి', 'pronunciation': 'Tīpi'},
    {'english': 'Good morning', 'local': 'శుభోదయం', 'pronunciation': 'Shubhōdayam'},
    {'english': 'Good night', 'local': 'శుభరాత్రి', 'pronunciation': 'Shubharātri'},
  ];

  // ==================== TAMIL DATA ====================
  static final List<Map<String, String>> tamilWords = [
    {'english': 'Hello', 'local': 'வணக்கம்', 'pronunciation': 'Vanakkam'},
    {'english': 'Thank you', 'local': 'நன்றி', 'pronunciation': 'Nandri'},
    {'english': 'Yes', 'local': 'ஆமாம்', 'pronunciation': 'Āmām'},
    {'english': 'No', 'local': 'இல்லை', 'pronunciation': 'Illai'},
    {'english': 'Please', 'local': 'தயவுசெய்து', 'pronunciation': 'Thayavuseythu'},
    {'english': 'Sorry', 'local': 'மன்னிக்கவும்', 'pronunciation': 'Mannikkavum'},
    {'english': 'Water', 'local': 'தண்ணீர்', 'pronunciation': 'Thanneer'},
    {'english': 'Food', 'local': 'உணவு', 'pronunciation': 'Unavu'},
    {'english': 'How much?', 'local': 'எவ்வளவு?', 'pronunciation': 'Evvalavu?'},
    {'english': 'Where is...?', 'local': '... எங்கே?', 'pronunciation': '... Engē?'},
    {'english': 'Toilet', 'local': 'கழிவறை', 'pronunciation': 'Kazhivarai'},
    {'english': 'Help', 'local': 'உதவி', 'pronunciation': 'Uthavi'},
    {'english': 'Good', 'local': 'நல்ல', 'pronunciation': 'Nalla'},
    {'english': 'Bad', 'local': 'மோசம்', 'pronunciation': 'Mōsam'},
    {'english': 'Hot', 'local': 'சூடு', 'pronunciation': 'Sūdu'},
    {'english': 'Cold', 'local': 'குளிர்', 'pronunciation': 'Kuḷir'},
    {'english': 'Left', 'local': 'இடது', 'pronunciation': 'Idathu'},
    {'english': 'Right', 'local': 'வலது', 'pronunciation': 'Valathu'},
    {'english': 'Straight', 'local': 'நேராக', 'pronunciation': 'Nērāga'},
    {'english': 'Stop', 'local': 'நிறுத்து', 'pronunciation': 'Niruththu'},
    {'english': 'Go', 'local': 'போ', 'pronunciation': 'Pō'},
    {'english': 'Come', 'local': 'வா', 'pronunciation': 'Vā'},
    {'english': 'Today', 'local': 'இன்று', 'pronunciation': 'Indru'},
    {'english': 'Tomorrow', 'local': 'நாளை', 'pronunciation': 'Nāḷai'},
    {'english': 'Yesterday', 'local': 'நேற்று', 'pronunciation': 'Nēṟṟu'},
    {'english': 'Hotel', 'local': 'ஹோட்டல்', 'pronunciation': 'Hōṭṭal'},
    {'english': 'Room', 'local': 'அறை', 'pronunciation': 'Aṟai'},
    {'english': 'Taxi', 'local': 'டாக்ஸி', 'pronunciation': 'Ṭāksi'},
    {'english': 'Bus', 'local': 'பேருந்து', 'pronunciation': 'Pērundhu'},
    {'english': 'Train', 'local': 'ரயில்', 'pronunciation': 'Rayil'},
    {'english': 'Airport', 'local': 'விமான நிலையம்', 'pronunciation': 'Vimāna nilaiyam'},
    {'english': 'Station', 'local': 'நிலையம்', 'pronunciation': 'Nilaiyam'},
    {'english': 'Shop', 'local': 'கடை', 'pronunciation': 'Kadai'},
    {'english': 'Market', 'local': 'சந்தை', 'pronunciation': 'Sandhai'},
    {'english': 'Big', 'local': 'பெரிய', 'pronunciation': 'Periya'},
    {'english': 'Small', 'local': 'சிறிய', 'pronunciation': 'Siriya'},
    {'english': 'Open', 'local': 'திறந்த', 'pronunciation': 'Thirandha'},
    {'english': 'Closed', 'local': 'மூடிய', 'pronunciation': 'Mūdiya'},
    {'english': 'What is this?', 'local': 'இது என்ன?', 'pronunciation': 'Idhu enna?'},
    {'english': 'Beautiful', 'local': 'அழகான', 'pronunciation': 'Azhagāna'},
    {'english': 'Delicious', 'local': 'ருசியான', 'pronunciation': 'Rusiyāna'},
    {'english': 'Spicy', 'local': 'காரம்', 'pronunciation': 'Kāram'},
    {'english': 'Sweet', 'local': 'இனிப்பு', 'pronunciation': 'Inippu'},
    {'english': 'Good morning', 'local': 'காலை வணக்கம்', 'pronunciation': 'Kālai vanakkam'},
    {'english': 'Good night', 'local': 'இனிய இரவு', 'pronunciation': 'Iniya iravu'},
  ];

  List<Map<String, String>> get currentList {
    if (_selectedLanguage == 'Telugu') return teluguWords;
    if (_selectedLanguage == 'Tamil') return tamilWords;
    return malayalamWords;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0F0F0F), Color(0xFF1A1A1A)],
        ),
      ),
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            pinned: true,
            expandedHeight: 160,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              titlePadding: const EdgeInsets.only(bottom: 16),
              title: Text(
                'South Indian Phrases',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          // Language Selector Buttons
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: languages.map((lang) {
                    final isSelected = _selectedLanguage == lang;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedLanguage = lang;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF4CAF50)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            lang,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: isSelected ? Colors.white : Colors.grey[400],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final word = currentList[index];
                  return _WordCard(
                    english: word['english']!,
                    local: word['local']!,
                    pronunciation: word['pronunciation']!,
                    language: _selectedLanguage,
                  );
                },
                childCount: currentList.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
    );
  }
}

class _WordCard extends StatelessWidget {
  final String english;
  final String local;
  final String pronunciation;
  final String language;

  const _WordCard({
    required this.english,
    required this.local,
    required this.pronunciation,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    english,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  local,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF4CAF50),
                    letterSpacing: 0.5,
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              pronunciation,
              style: GoogleFonts.roboto(
                fontSize: 14,
                color: Colors.grey[400],
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              language,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}