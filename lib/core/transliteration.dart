import 'package:flutter/widgets.dart';

/// Transliterates family member and family-tree names across English and all
/// 22 Indian Eighth Schedule languages without modifying stored source data.
String transliteratePersonName(String name, String languageCode) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return '';
  if (languageCode == 'en') {
    // Preserve original Latin names (or user-entered Indic names in English UI).
    return trimmed;
  }

  final buffer = StringBuffer();
  final tokenRegex = RegExp(r"([A-Za-z]+(?:['’][A-Za-z]+)?|[\u0900-\u0D7F]+|[^A-Za-z\u0900-\u0D7F]+)");
  for (final match in tokenRegex.allMatches(trimmed)) {
    final token = match.group(0)!;
    if (_isLatinWord(token)) {
      buffer.write(_transliterateLatinToken(token, languageCode));
    } else if (_isBrahmicWord(token)) {
      final devanagari = _toDevanagariFromBrahmic(token);
      buffer.write(_fromDevanagari(devanagari, languageCode));
    } else {
      buffer.write(token);
    }
  }
  return buffer.toString();
}

/// Extracts up to two grapheme initials respecting Indic matras/conjuncts.
String localizedInitials(String displayName) {
  final parts = displayName
      .trim()
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '';
  if (parts.length == 1) {
    return parts.first.characters.take(2).toString().toUpperCase();
  }
  return (parts.first.characters.first + parts.last.characters.first)
      .toUpperCase();
}

bool _isLatinWord(String s) => RegExp(r"^[A-Za-z]+(?:['’][A-Za-z]+)?$").hasMatch(s);

bool _isBrahmicWord(String s) => RegExp(r'^[\u0900-\u0D7F]+$').hasMatch(s);

String _transliterateLatinToken(String rawToken, String languageCode) {
  // Handle English possessive like "Rohan's" -> "Rohan"
  var token = rawToken;
  if (token.endsWith("'s") || token.endsWith('’s')) {
    token = token.substring(0, token.length - 2);
  } else if (token.endsWith("'") || token.endsWith('’')) {
    token = token.substring(0, token.length - 1);
  }
  if (token.isEmpty) return rawToken;

  final lower = token.toLowerCase();
  final langOverride = _langSpecificDevanagari[languageCode]?[lower];
  final devanagari =
      langOverride ??
      _commonDevanagariNames[lower] ??
      _transliterateCompoundOrWord(lower);
  return _fromDevanagari(devanagari, languageCode);
}

String _transliterateCompoundOrWord(String lower) {
  if (lower.length >= 6) {
    for (final (suffix, devSuffix) in _compoundSuffixes) {
      if (lower.endsWith(suffix) && lower.length - suffix.length >= 3) {
        final stem = lower.substring(0, lower.length - suffix.length);
        final devStem =
            _commonDevanagariNames[stem] ?? _romanToDevanagari(stem);
        return '$devStem$devSuffix';
      }
    }
  }
  return _romanToDevanagari(lower);
}

const List<(String, String)> _compoundSuffixes = [
  ('shankar', 'शंकर'),
  ('prasad', 'प्रसाद'),
  ('chand', 'चंद'),
  ('sagar', 'सागर'),
  ('kumar', 'कुमार'),
  ('nath', 'नाथ'),
  ('kant', 'कांत'),
  ('ram', 'राम'),
  ('rao', 'राव'),
  ('bai', 'बाई'),
  ('tai', 'ताई'),
  ('das', 'दास'),
  ('pal', 'पाल'),
  ('raj', 'राज'),
  ('lal', 'लाल'),
  ('dev', 'देव'),
];

const Map<String, Map<String, String>> _langSpecificDevanagari = {
  'mr': {
    'rathod': 'राठोड',
    'patil': 'पाटील',
    'vanshavali': 'वंशावळी',
  },
  'gu': {
    'rathod': 'राठोड',
    'patil': 'पाटील',
    'vanshavali': 'वंशावळी',
  },
  'hi': {
    'rathod': 'राठौड़',
    'patil': 'पाटिल',
    'vanshavali': 'वंशावली',
  },
};

const Map<String, String> _commonDevanagariNames = {
  'rohan': 'रोहन',
  'suresh': 'सुरेश',
  'sushila': 'सुशीला',
  'ramesh': 'रमेश',
  'savita': 'सविता',
  'rathod': 'राठोड',
  'shantaram': 'शांताराम',
  'shaantaram': 'शांताराम',
  'shanta': 'शांता',
  'shaanta': 'शांता',
  'shantanu': 'शंतनू',
  'tukaram': 'तुकाराम',
  'sitaram': 'सीताराम',
  'seetaram': 'सीताराम',
  'balram': 'बलराम',
  'balaram': 'बलराम',
  'parshuram': 'परशुराम',
  'atmaram': 'आत्माराम',
  'baburao': 'बाबुराव',
  'dattatray': 'दत्तात्रय',
  'datta': 'दत्ता',
  'pandurang': 'पांडुरंग',
  'gangadhar': 'गंगाधर',
  'narayan': 'नारायण',
  'vitthal': 'विठ्ठल',
  'vithoba': 'विठोबा',
  'namdev': 'नामदेव',
  'mahadev': 'महादेव',
  'dnyaneshwar': 'ज्ञानेश्वर',
  'pandharinath': 'पंढरीनाथ',
  'eknath': 'एकनाथ',
  'bhanudas': 'भानुदास',
  'haridas': 'हरिदास',
  'devidas': 'देविदास',
  'bhagwan': 'भगवान',
  'sarjerao': 'सर्जेराव',
  'shankarrao': 'शंकरराव',
  'madhavrao': 'माधवराव',
  'vasantrao': 'वसंतराव',
  'sahebrao': 'साहेबराव',
  'vasant': 'वसंत',
  'hemant': 'हेमंत',
  'jayant': 'जयंत',
  'sushant': 'सुशांत',
  'nishant': 'निशांत',
  'vikrant': 'विक्रांत',
  'shrikant': 'श्रीकांत',
  'ramakant': 'रमाकांत',
  'laxmikant': 'लक्ष्मीकांत',
  'chandrakant': 'चंद्रकांत',
  'suryakant': 'सूर्यकांत',
  'umakant': 'उमाकांत',
  'padmakar': 'पद्माकर',
  'prabhakar': 'प्रभाकर',
  'divakar': 'दिवाकर',
  'diwakar': 'दिवाकर',
  'sudhakar': 'सुधाकर',
  'bhaskar': 'भास्कर',
  'damodar': 'दामोदर',
  'madhukar': 'मधुकर',
  'manohar': 'मनोहर',
  'keshav': 'केशव',
  'madhav': 'माधव',
  'raghav': 'राघव',
  'govind': 'गोविंद',
  'arvind': 'अरविंद',
  'mukund': 'मुकुंद',
  'anand': 'आनंद',
  'vinod': 'विनोद',
  'ashok': 'अशोक',
  'kishor': 'किशोर',
  'dilip': 'दिलीप',
  'satish': 'सतीश',
  'nitish': 'नीतीश',
  'girish': 'गिरीश',
  'harish': 'हरीश',
  'manish': 'मनीष',
  'sharad': 'शरद',
  'milind': 'मिलिंद',
  'ganpat': 'गणपत',
  'bhagwat': 'भागवत',
  'yashwant': 'यशवंत',
  'balwant': 'बळवंत',
  'hanumant': 'हनुमंत',
  'saidas': 'साईदास',
  'pramod': 'प्रमोद',
  'sunil': 'सुनील',
  'roshan': 'रोशन',
  'aarav': 'आरव',
  'asha': 'आशा',
  'patil': 'पाटील',
  'sunita': 'सुनीता',
  'vijay': 'विजय',
  'ganesh': 'गणेश',
  'rajesh': 'राजेश',
  'mahesh': 'महेश',
  'naresh': 'नरेश',
  'dinesh': 'दिनेश',
  'paresh': 'परेश',
  'ritesh': 'रितेश',
  'umesh': 'उमेश',
  'yogesh': 'योगेश',
  'mukesh': 'मुकेश',
  'lokesh': 'लोकेश',
  'hitesh': 'हितेश',
  'nilesh': 'निलेश',
  'shailesh': 'शैलेश',
  'sandesh': 'संदेश',
  'rajendra': 'राजेंद्र',
  'surendra': 'सुरेंद्र',
  'ravindra': 'रवींद्र',
  'mahendra': 'महेंद्र',
  'narendra': 'नरेंद्र',
  'devendra': 'देवेंद्र',
  'upendra': 'उपेंद्र',
  'jitendra': 'जितेंद्र',
  'prakash': 'प्रकाश',
  'vikas': 'विकास',
  'akash': 'आकाश',
  'anita': 'अनीता',
  'kavita': 'कविता',
  'nita': 'नीता',
  'geeta': 'गीता',
  'gita': 'गीता',
  'seeta': 'सीता',
  'sita': 'सीता',
  'riya': 'रिया',
  'priya': 'प्रिया',
  'pooja': 'पूजा',
  'puja': 'पूजा',
  'neha': 'नेहा',
  'sneha': 'स्नेहा',
  'radha': 'राधा',
  'laxmi': 'लक्ष्मी',
  'lakshmi': 'लक्ष्मी',
  'saraswati': 'सरस्वती',
  'parvati': 'पार्वती',
  'meera': 'मीरा',
  'kiran': 'किरण',
  'anjali': 'अंजली',
  'pallavi': 'पल्लवी',
  'manisha': 'मनीषा',
  'yogita': 'योगिता',
  'sangita': 'संगीता',
  'sangeeta': 'संगीता',
  'sujata': 'सुजाता',
  'namrata': 'नम्रता',
  'rohini': 'रोहिणी',
  'ashwini': 'अश्विनी',
  'shubhangi': 'शुभांगी',
  'vaishali': 'वैशाली',
  'swapnali': 'स्वप्नाली',
  'pranjal': 'प्रांजल',
  'snehal': 'स्नेहल',
  'komal': 'कोमल',
  'sonal': 'सोनल',
  'kajal': 'काजल',
  'payal': 'पायल',
  'poonam': 'पूनम',
  'punam': 'पूनम',
  'rekha': 'रेखा',
  'lata': 'लता',
  'usha': 'उषा',
  'nisha': 'निशा',
  'disha': 'दिशा',
  'archana': 'अर्चना',
  'vandana': 'वंदना',
  'kalpana': 'कल्पना',
  'sadhana': 'साधना',
  'bhavna': 'भावना',
  'bhavana': 'भावना',
  'suvarna': 'सुवर्णा',
  'ratna': 'रत्ना',
  'prerna': 'प्रेरणा',
  'shobha': 'शोभा',
  'pratibha': 'प्रतिभा',
  'pradnya': 'प्रज्ञा',
  'prajakta': 'प्राजक्ता',
  'manjusha': 'मंजूषा',
  'varsha': 'वर्षा',
  'shraddha': 'श्रद्धा',
  'kaveri': 'कावेरी',
  'godavari': 'गोदावरी',
  'yamuna': 'यमुना',
  'ganga': 'गंगा',
  'durga': 'दुर्गा',
  'ambika': 'अंबिका',
  'renuka': 'रेणुका',
  'shakuntala': 'शकुंतला',
  'sulochana': 'सुलोचना',
  'mandakini': 'मंदाकिनी',
  'vasundhara': 'वसुंधरा',
  'sharma': 'शर्मा',
  'verma': 'वर्मा',
  'varma': 'वर्मा',
  'gupta': 'गुप्ता',
  'patel': 'पटेल',
  'deshmukh': 'देशमुख',
  'kulkarni': 'कुलकर्णी',
  'joshi': 'जोशी',
  'jadhav': 'जाधव',
  'pawar': 'पवार',
  'shinde': 'शिंदे',
  'kale': 'काळे',
  'bhide': 'भिडे',
  'gokhale': 'गोखले',
  'ranade': 'रानडे',
  'chavan': 'चव्हाण',
  'bhosale': 'भोसले',
  'gaikwad': 'गायकवाड',
  'gayakwad': 'गायकवाड',
  'gaekwad': 'गायकवाड',
  'waghmare': 'वाघमारे',
  'wagh': 'वाघ',
  'sawant': 'सावंत',
  'kadam': 'कदम',
  'more': 'मोरे',
  'salunkhe': 'साळुंखे',
  'mane': 'माने',
  'babar': 'बाबर',
  'nikam': 'निकम',
  'thorat': 'थोरात',
  'shirsath': 'शिरसाठ',
  'kshirsagar': 'क्षीरसागर',
  'bhalerao': 'भालेराव',
  'sonawane': 'सोनवणे',
  'sonavane': 'सोनवणे',
  'ahirrao': 'अहिरराव',
  'ahire': 'अहिरे',
  'borse': 'बोरसे',
  'mahajan': 'महाजन',
  'chaudhari': 'चौधरी',
  'chaudhary': 'चौधरी',
  'choudhary': 'चौधरी',
  'pandey': 'पांडे',
  'tiwari': 'तिवारी',
  'mishra': 'मिश्रा',
  'shukla': 'शुक्ला',
  'singh': 'सिंग',
  'yadav': 'यादव',
  'desai': 'देसाई',
  'deshpande': 'देशपांडे',
  'apte': 'आपटे',
  'tilak': 'टिळक',
  'phule': 'फुले',
  'ambedkar': 'आंबेडकर',
  'gadkari': 'गडकरी',
  'salve': 'साळवे',
  'kamble': 'कांबळे',
  'bansode': 'बनसोडे',
  'surve': 'सुर्वे',
  'rane': 'राणे',
  'naik': 'नाईक',
  'nayak': 'नायक',
  'thakur': 'ठाकूर',
  'thakare': 'ठाकरे',
  'mohite': 'मोहिते',
  'shirke': 'शिर्के',
  'ghadge': 'घाडगे',
  'nimbalkar': 'निंबाळकर',
  'tambe': 'तांबे',
  'bhoir': 'भोईर',
  'mhatre': 'म्हात्रे',
  'dalvi': 'दळवी',
  'raut': 'राऊत',
  'shelar': 'शेलार',
  'shende': 'शेंडे',
  'sable': 'साबळे',
  'sabale': 'साबळे',
  'lokhande': 'लोखंडे',
  'ubale': 'उबाळे',
  'ingole': 'इंगोले',
  'bhagat': 'भगत',
  'borkar': 'बोरकर',
  'agarwal': 'अग्रवाल',
  'agrawal': 'अग्रवाल',
  'khan': 'खान',
  'shaikh': 'शेख',
  'ansari': 'अंसारी',
  'omkar': 'ओंकार',
  'amit': 'अमित',
  'sumit': 'सुमित',
  'sameer': 'समीर',
  'samir': 'समीर',
  'sandeep': 'संदीप',
  'sandip': 'संदीप',
  'pradeep': 'प्रदीप',
  'pradip': 'प्रदीप',
  'kuldeep': 'कुलदीप',
  'kuldip': 'कुलदीप',
  'rohit': 'रोहित',
  'rahul': 'राहुल',
  'sanjay': 'संजय',
  'ajay': 'अजय',
  'nikhil': 'निखिल',
  'deepak': 'दीपक',
  'dipak': 'दीपक',
  'pranav': 'प्रणव',
  'swapnil': 'स्वप्निल',
  'vaibhav': 'वैभव',
  'tushar': 'तुषार',
  'akshay': 'अक्षय',
  'sachin': 'सचिन',
  'nitin': 'नितीन',
  'prashant': 'प्रशांत',
  'siddharth': 'सिद्धार्थ',
  'aditya': 'आदित्य',
  'arjun': 'अर्जुन',
  'krishna': 'कृष्ण',
  'ram': 'राम',
  'shyam': 'श्याम',
  'hari': 'हरि',
  'shri': 'श्री',
  'vanshavali': 'वंशावली',
  'family': 'फॅमिली',
  'tree': 'ट्री',
  'branches': 'ब्रांचेस',
  'roots': 'रूट्स',
};

const _devVowels = {
  'a': ('अ', ''),
  'aa': ('आ', 'ा'),
  'i': ('इ', 'ि'),
  'ee': ('ई', 'ी'),
  'ii': ('ई', 'ी'),
  'u': ('उ', 'ु'),
  'oo': ('ऊ', 'ू'),
  'uu': ('ऊ', 'ू'),
  'e': ('ए', 'े'),
  'ai': ('ऐ', 'ै'),
  'o': ('ओ', 'ो'),
  'au': ('औ', 'ौ'),
  'ou': ('औ', 'ौ'),
  'ri': ('ऋ', 'ृ'),
};

const _devConsonants = <String, String>{
  'ksh': 'क्ष',
  'dny': 'ज्ञ',
  'gya': 'ज्ञ',
  'chh': 'छ',
  'shh': 'ष',
  'shr': 'श्र',
  'kh': 'ख',
  'gh': 'घ',
  'ng': 'ङ',
  'ch': 'च',
  'jh': 'झ',
  'ny': 'ञ',
  'th': 'थ',
  'dh': 'ध',
  'ph': 'फ',
  'bh': 'भ',
  'sh': 'श',
  'k': 'क',
  'q': 'क',
  'g': 'ग',
  'j': 'ज',
  'z': 'झ',
  't': 'त',
  'd': 'द',
  'n': 'न',
  'p': 'प',
  'f': 'फ',
  'b': 'ब',
  'm': 'म',
  'y': 'य',
  'r': 'र',
  'l': 'ल',
  'v': 'व',
  'w': 'व',
  's': 'स',
  'h': 'ह',
  'c': 'क',
};

bool _isVowelChar(String ch) =>
    ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u';

String _romanToDevanagari(String w) {
  if (w.isEmpty) return '';
  final out = StringBuffer();
  var i = 0;
  var needVowelForConsonant = false;

  void flushPendingSchwaBeforeConsonant() {
    if (needVowelForConsonant) {
      out.write('्');
      needVowelForConsonant = false;
    }
  }

  while (i < w.length) {
    final rem = w.substring(i);

    // Handle 'c' followed by e/i/y -> स
    String? matchedCons;
    if (rem.startsWith('c') &&
        !rem.startsWith('ch') &&
        rem.length > 1 &&
        (rem[1] == 'e' || rem[1] == 'i' || rem[1] == 'y')) {
      matchedCons = 'स';
      flushPendingSchwaBeforeConsonant();
      out.write(matchedCons);
      needVowelForConsonant = true;
      i += 1;
      continue;
    }

    // Special nasalization: n or m followed by another consonant (other than y/r/l/v/w/h)
    if (needVowelForConsonant == false &&
        (w[i] == 'n' || w[i] == 'm') &&
        i > 0 &&
        i + 1 < w.length &&
        !_isVowelChar(w[i + 1]) &&
        w[i + 1] != w[i] &&
        w[i + 1] != 'y' &&
        w[i + 1] != 'r' &&
        w[i + 1] != 'h') {
      out.write('ं');
      i += 1;
      continue;
    }

    // Longest-match vowel (only if NOT starting consonant onset unless it's a vowel letter)
    String? vKey;
    for (final k in const ['aa', 'ai', 'au', 'ou', 'ee', 'ii', 'oo', 'uu']) {
      if (rem.startsWith(k)) {
        vKey = k;
        break;
      }
    }
    if (vKey == null && _isVowelChar(w[i])) {
      vKey = w[i];
    }

    if (vKey != null) {
      var effectiveKey = vKey;
      // Final 'a' in Indian names is typically long (आ / ा) unless already 'aa'
      if (i + vKey.length == w.length) {
        if (effectiveKey == 'a') {
          effectiveKey = 'aa';
        } else if (effectiveKey == 'i' && w.length >= 4 && !needVowelForConsonant) {
          effectiveKey = 'ee';
        } else if (effectiveKey == 'i' && w.length >= 5) {
          effectiveKey = 'ee';
        }
      }
      final pair = _devVowels[effectiveKey]!;
      if (needVowelForConsonant) {
        out.write(pair.$2);
        needVowelForConsonant = false;
      } else {
        out.write(pair.$1);
      }
      i += vKey.length;
      continue;
    }

    // Special consonant + 'ri' -> ऋ matra when followed by consonant (e.g., krishna)
    if (rem.startsWith('ri') &&
        needVowelForConsonant &&
        i + 2 < w.length &&
        !_isVowelChar(w[i + 2])) {
      // keep previous consonant attached cleanly
    }

    // Longest-match consonant
    String? cKey;
    for (final k in _devConsonants.keys) {
      if (rem.startsWith(k)) {
        cKey = k;
        break;
      }
    }

    if (cKey != null) {
      // Check contextual nasal before consonant if schwa already absorbed
      if (needVowelForConsonant) {
        // If current char is n/m before stop consonant inside word: use anusvara
        if ((cKey == 'n' || cKey == 'm') &&
            i + 1 < w.length &&
            !_isVowelChar(w[i + 1]) &&
            w[i + 1] != cKey &&
            w[i + 1] != 'y' &&
            w[i + 1] != 'r' &&
            w[i + 1] != 'h') {
          out.write('ं');
          needVowelForConsonant = false;
          i += 1;
          continue;
        }
        out.write('्');
      }
      out.write(_devConsonants[cKey]!);
      needVowelForConsonant = true;
      i += cKey.length;
      continue;
    }

    flushPendingSchwaBeforeConsonant();
    out.write(w[i]);
    i += 1;
  }

  // Final consonant keeps bare schwa (standard Hindi/Marathi/Gujarati orthography).
  return out.toString();
}

// ============================================================================
// Brahmic cross-script converter + Urdu/Santali/Meitei transcoders
// ============================================================================

/// Normalizes any Brahmic script (Devanagari..Malayalam) back to Devanagari.
String _toDevanagariFromBrahmic(String text) {
  final out = StringBuffer();
  for (final rune in text.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      out.writeCharCode(rune);
    } else if (rune == 0x09F0) {
      out.write('र'); // Assamese Ra
    } else if (rune == 0x09F1) {
      out.write('व'); // Assamese Wa
    } else if (rune == 0x0A71) {
      // Gurmukhi Addak -> handled below via doubling or skip
    } else if (rune == 0x0A70) {
      out.write('ं'); // Gurmukhi Tippi
    } else if (rune >= 0x0980 && rune <= 0x0D7F) {
      final blockBase = (rune ~/ 0x80) * 0x80;
      final offset = rune - blockBase;
      out.writeCharCode(0x0900 + offset);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

String _fromDevanagari(String dev, String languageCode) {
  return switch (languageCode) {
    'en' => dev,
    'hi' || 'mr' || 'sa' || 'ne' || 'kok' || 'mai' || 'doi' || 'brx' => dev,
    'gu' => _devToBlock(dev, 0x0A80),
    'pa' => _devToGurmukhi(dev),
    'bn' => _devToBengali(dev, assamese: false),
    'as' => _devToBengali(dev, assamese: true),
    'or' => _devToOdia(dev),
    'ta' => _devToTamil(dev),
    'te' => _devToSouth(dev, 0x0C00),
    'kn' => _devToSouth(dev, 0x0C80),
    'ml' => _devToSouth(dev, 0x0D00),
    'ur' || 'sd' || 'ks' => _devToPersoArabic(dev),
    'sat' => _devToOlChiki(dev),
    'mni' => _devToMeitei(dev),
    _ => dev,
  };
}

String _devToBlock(String dev, int targetBase) {
  final out = StringBuffer();
  for (final rune in dev.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      final mapped = _mapDevanagariOffset(rune - 0x0900, targetBase);
      out.writeCharCode(mapped);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

int _mapDevanagariOffset(int off, int targetBase) {
  // Handle common Devanagari letters without direct equivalents in Gujarati/etc.
  if (off == 0x5C) return targetBase + 0x3C; // nukta
  if (off == 0x58) return targetBase + 0x15; // क
  if (off == 0x59) return targetBase + 0x16; // ख
  if (off == 0x5A) return targetBase + 0x17; // ग
  if (off == 0x5B) return targetBase + 0x1C; // ज
  if (off == 0x5C) return targetBase + 0x21; // ड
  if (off == 0x5D) return targetBase + 0x21; // ड़ -> ड
  if (off == 0x5E) return targetBase + 0x22; // ढ
  if (off == 0x5F) return targetBase + 0x2B; // फ
  if (off == 0x72) return targetBase + 0x0F; // ॲ -> ए
  if (off == 0x0D) return targetBase + 0x0F; // ऑ -> ए
  if (off == 0x45) return targetBase + 0x47; // ॅ -> े
  if (off == 0x49) return targetBase + 0x4B; // ॉ -> ो
  return targetBase + off;
}

String _devToSouth(String dev, int targetBase) {
  final out = StringBuffer();
  for (final rune in dev.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      var off = rune - 0x0900;
      if (off == 0x5D) off = 0x21; // ड़ -> ड
      if (off == 0x02) off = 0x02; // anusvara
      if (off == 0x0D || off == 0x0E) off = 0x0F;
      if (off == 0x11 || off == 0x12) off = 0x13;
      if (off == 0x45 || off == 0x46) off = 0x47;
      if (off == 0x49 || off == 0x4A) off = 0x4B;
      if (off == 0x3C) continue; // drop nukta
      out.writeCharCode(targetBase + off);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

String _devToBengali(String dev, {required bool assamese}) {
  final out = StringBuffer();
  for (final rune in dev.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      final off = rune - 0x0900;
      if (assamese && off == 0x30) {
        out.writeCharCode(0x09F0); // ৰ
        continue;
      }
      if (off == 0x35) {
        // व: Bengali maps to ব; Assamese uses ৱ
        out.writeCharCode(assamese ? 0x09F1 : 0x09AC);
        continue;
      }
      if (off == 0x5D) {
        out.writeCharCode(0x09DC); // ড়
        continue;
      }
      if (off == 0x33) {
        // ळ -> ল
        out.writeCharCode(0x09B2);
        continue;
      }
      if (off == 0x45 || off == 0x49) {
        out.writeCharCode(off == 0x45 ? 0x09C7 : 0x09CB);
        continue;
      }
      out.writeCharCode(0x0980 + off);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

String _devToGurmukhi(String dev) {
  final out = StringBuffer();
  for (final rune in dev.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      final off = rune - 0x0900;
      if (off == 0x02) {
        out.writeCharCode(0x0A02); // bindi
        continue;
      }
      if (off == 0x5D) {
        out.writeCharCode(0x0A5C); // ੜ
        continue;
      }
      if (off == 0x37) {
        // ष -> ਸ਼
        out.write('ਸ਼');
        continue;
      }
      if (off == 0x45 || off == 0x49) {
        out.writeCharCode(off == 0x45 ? 0x0A47 : 0x0A4B);
        continue;
      }
      out.writeCharCode(0x0A00 + off);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

String _devToOdia(String dev) {
  final out = StringBuffer();
  for (final rune in dev.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      final off = rune - 0x0900;
      if (off == 0x5D) {
        out.writeCharCode(0x0B5C);
        continue;
      }
      if (off == 0x45 || off == 0x49) {
        out.writeCharCode(off == 0x45 ? 0x0B47 : 0x0B4B);
        continue;
      }
      out.writeCharCode(0x0B00 + off);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

String _devToTamil(String dev) {
  const map = <int, String>{
    0x02: 'ம்',
    0x05: 'அ',
    0x06: 'ஆ',
    0x07: 'இ',
    0x08: 'ஈ',
    0x09: 'உ',
    0x0A: 'ஊ',
    0x0F: 'எ',
    0x10: 'ஐ',
    0x13: 'ஒ',
    0x14: 'ஓ',
    0x15: 'க', 0x16: 'க', 0x17: 'க', 0x18: 'க', 0x19: 'ங',
    0x1A: 'ச', 0x1B: 'ச', 0x1C: 'ஜ', 0x1D: 'ஜ', 0x1E: 'ஞ',
    0x1F: 'ட', 0x20: 'ட', 0x21: 'ட', 0x22: 'ட', 0x5D: 'ட', 0x23: 'ண',
    0x24: 'த', 0x25: 'த', 0x26: 'த', 0x27: 'த', 0x28: 'ந',
    0x2A: 'ப', 0x2B: 'ப', 0x2C: 'ப', 0x2D: 'ப', 0x2E: 'ம',
    0x2F: 'ய', 0x30: 'ர', 0x32: 'ல', 0x33: 'ள', 0x35: 'வ',
    0x36: 'ஶ', 0x37: 'ஷ', 0x38: 'ஸ', 0x39: 'ஹ',
    0x3E: 'ா', 0x3F: 'ி', 0x40: 'ீ', 0x41: 'ு', 0x42: 'ூ',
    0x43: '்ரு',
    0x47: 'ே', 0x48: 'ை', 0x4B: 'ோ', 0x4C: 'ௌ', 0x4D: '்',
    0x45: 'ே', 0x49: 'ோ',
  };
  final out = StringBuffer();
  final runes = dev.runes.toList();
  for (var i = 0; i < runes.length; i++) {
    final rune = runes[i];
    if (rune >= 0x0900 && rune <= 0x097F) {
      final off = rune - 0x0900;
      if (off == 0x3C) continue;
      out.write(map[off] ?? '');
      // In Tamil, word-final bare consonant takes pulli ்
      final isCons = off >= 0x15 && off <= 0x39;
      if (isCons && i == runes.length - 1) {
        out.write('்');
      }
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

String _devToPersoArabic(String dev) {
  const indepVowels = <int, String>{
    0x02: 'ن',
    0x05: 'ا',
    0x06: 'آ',
    0x07: 'اِ',
    0x08: 'اِی',
    0x09: 'اُ',
    0x0A: 'اُو',
    0x0F: 'اے',
    0x10: 'اَے',
    0x13: 'او',
    0x14: 'اَو',
  };
  const cons = <int, String>{
    0x15: 'ک', 0x16: 'کھ', 0x17: 'گ', 0x18: 'گھ', 0x19: 'ن',
    0x1A: 'چ', 0x1B: 'چھ', 0x1C: 'ج', 0x1D: 'جھ', 0x1E: 'ن',
    0x1F: 'ٹ', 0x20: 'ٹھ', 0x21: 'ڈ', 0x22: 'ڈھ', 0x5D: 'ڑ', 0x23: 'ن',
    0x24: 'ت', 0x25: 'تھ', 0x26: 'د', 0x27: 'دھ', 0x28: 'ن',
    0x2A: 'پ', 0x2B: 'پھ', 0x2C: 'ب', 0x2D: 'بھ', 0x2E: 'م',
    0x2F: 'ی', 0x30: 'ر', 0x32: 'ل', 0x33: 'ل', 0x35: 'و',
    0x36: 'ش', 0x37: 'ش', 0x38: 'س', 0x39: 'ہ',
  };
  const matras = <int, String>{
    0x3E: 'ا',
    0x3F: 'ِ',
    0x40: 'ی',
    0x41: 'ُ',
    0x42: 'و',
    0x43: 'رِ',
    0x47: 'ی',
    0x48: 'َے',
    0x4B: 'و',
    0x4C: 'َو',
    0x4D: '',
  };

  final out = StringBuffer();
  final runes = dev.runes.toList();
  for (var i = 0; i < runes.length; i++) {
    final rune = runes[i];
    if (rune < 0x0900 || rune > 0x097F) {
      out.writeCharCode(rune);
      continue;
    }
    final off = rune - 0x0900;
    if (off == 0x3C) continue;
    if (indepVowels.containsKey(off)) {
      out.write(indepVowels[off]);
      continue;
    }
    if (matras.containsKey(off)) {
      var m = matras[off]!;
      // Final 'e' or 'i' uses bari ye ے when end of word for -e
      if (off == 0x47 && i == runes.length - 1) m = 'ے';
      out.write(m);
      continue;
    }
    out.write(cons[off] ?? '');
  }
  return out.toString();
}

String _devToOlChiki(String dev) {
  const map = <int, String>{
    0x02: 'ᱝ',
    0x05: 'ᱟ', 0x06: 'ᱟ', 0x07: 'ᱤ', 0x08: 'ᱤ', 0x09: 'ᱩ', 0x0A: 'ᱩ',
    0x0F: 'ᱮ', 0x10: 'ᱮ', 0x13: 'ᱳ', 0x14: 'ᱳ',
    0x15: 'ᱠ', 0x16: 'ᱠᱷ', 0x17: 'ᱜ', 0x18: 'ᱜᱷ', 0x19: 'ᱝ',
    0x1A: 'ᱪ', 0x1B: 'ᱪᱷ', 0x1C: 'ᱡ', 0x1D: 'ᱡᱷ', 0x1E: 'ᱧ',
    0x1F: 'ᱴ', 0x20: 'ᱴᱷ', 0x21: 'ᱰ', 0x22: 'ᱰᱷ', 0x5D: 'ᱲ', 0x23: 'ᱱ',
    0x24: 'ᱛ', 0x25: 'ᱛᱷ', 0x26: 'ᱫ', 0x27: 'ᱫᱷ', 0x28: 'ᱱ',
    0x2A: 'ᱯ', 0x2B: 'ᱯᱷ', 0x2C: 'ᱵ', 0x2D: 'ᱵᱷ', 0x2E: 'ᱢ',
    0x2F: 'ᱭ', 0x30: 'ᱨ', 0x32: 'ᱞ', 0x33: 'ᱞ', 0x35: 'ᱣ',
    0x36: 'ᱥ', 0x37: 'ᱥ', 0x38: 'ᱥ', 0x39: 'ᱦ',
    0x3E: 'ᱟ', 0x3F: 'ᱤ', 0x40: 'ᱤ', 0x41: 'ᱩ', 0x42: 'ᱩ',
    0x43: 'ᱨᱤ', 0x47: 'ᱮ', 0x48: 'ᱟᱭ', 0x4B: 'ᱳ', 0x4C: 'ᱟᱣ', 0x4D: '',
  };
  return _mapDevanagariWithInherentA(dev, map, 'ᱟ');
}

String _devToMeitei(String dev) {
  const map = <int, String>{
    0x02: 'ꯪ',
    0x05: 'ꯑ', 0x06: 'ꯑꯥ', 0x07: 'ꯏ', 0x08: 'ꯏ', 0x09: 'ꯎ', 0x0A: 'ꯎ',
    0x0F: 'ꯑꯦ', 0x10: 'ꯑꯩ', 0x13: 'ꯑꯣ', 0x14: 'ꯑꯧ',
    0x15: 'ꯀ', 0x16: 'ꯈ', 0x17: 'ꯒ', 0x18: 'ꯘ', 0x19: 'ꯉ',
    0x1A: 'ꯆ', 0x1B: 'ꯆ', 0x1C: 'ꯖ', 0x1D: 'ꯓ', 0x1E: 'ꯅ',
    0x1F: 'ꯇ', 0x20: 'ꯊ', 0x21: 'ꯗ', 0x22: 'ꯙ', 0x5D: 'ꯔ', 0x23: 'ꯅ',
    0x24: 'ꯇ', 0x25: 'ꯊ', 0x26: 'ꯗ', 0x27: 'ꯙ', 0x28: 'ꯅ',
    0x2A: 'ꯄ', 0x2B: 'ꯐ', 0x2C: 'ꯕ', 0x2D: 'ꯚ', 0x2E: 'ꯃ',
    0x2F: 'ꯌ', 0x30: 'ꯔ', 0x32: 'ꯂ', 0x33: 'ꯂ', 0x35: 'ꯋ',
    0x36: 'ꯁ', 0x37: 'ꯁ', 0x38: 'ꯁ', 0x39: 'ꯍ',
    0x3E: 'ꯥ', 0x3F: 'ꯤ', 0x40: 'ꯤ', 0x41: 'ꯨ', 0x42: 'ꯨ',
    0x43: '꯭ꯔꯤ', 0x47: 'ꯦ', 0x48: 'ꯩ', 0x4B: 'ꯣ', 0x4C: 'ꯧ', 0x4D: '꯭',
  };
  final out = StringBuffer();
  for (final rune in dev.runes) {
    if (rune >= 0x0900 && rune <= 0x097F) {
      out.write(map[rune - 0x0900] ?? '');
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

/// Maps Devanagari to alphabetic scripts (like Ol Chiki) where medial inherent
/// 'a' between consonants must be written explicitly.
String _mapDevanagariWithInherentA(
  String dev,
  Map<int, String> map,
  String schwaVowel,
) {
  final out = StringBuffer();
  final runes = dev.runes.toList();
  for (var i = 0; i < runes.length; i++) {
    final rune = runes[i];
    if (rune < 0x0900 || rune > 0x097F) {
      out.writeCharCode(rune);
      continue;
    }
    final off = rune - 0x0900;
    if (off == 0x3C) continue;
    out.write(map[off] ?? '');
    final isCons = off >= 0x15 && off <= 0x39 || off == 0x5D;
    if (isCons && i + 1 < runes.length) {
      final next = runes[i + 1] - 0x0900;
      final nextIsMatraOrVirama =
          next == 0x4D || (next >= 0x3E && next <= 0x4C);
      if (!nextIsMatraOrVirama) {
        out.write(schwaVowel);
      }
    }
  }
  return out.toString();
}
