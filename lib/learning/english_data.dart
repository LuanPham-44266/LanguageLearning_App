// English Learning Data
// This file contains comprehensive learning content for all categories

class EnglishLearningData {
  // ==================== VOCABULARY ====================
  static const Map<String, List<Map<String, String>>> vocabulary = {
    "Basics": [
      {"word": "Hello", "translation": "A greeting"},
      {"word": "World", "translation": "The earth and all its inhabitants"},
      {"word": "Learn", "translation": "To gain knowledge"},
      {"word": "Book", "translation": "Written pages bound together"},
      {"word": "School", "translation": "Place of learning"},
      {"word": "Friend", "translation": "A person you like"},
      {"word": "Family", "translation": "Your relatives"},
      {"word": "House", "translation": "Where you live"},
      {"word": "Water", "translation": "Liquid for drinking"},
      {"word": "Food", "translation": "What you eat"},
    ],
    "Numbers": [
      {"word": "One", "translation": "1"},
      {"word": "Two", "translation": "2"},
      {"word": "Three", "translation": "3"},
      {"word": "Four", "translation": "4"},
      {"word": "Five", "translation": "5"},
      {"word": "Six", "translation": "6"},
      {"word": "Seven", "translation": "7"},
      {"word": "Eight", "translation": "8"},
      {"word": "Nine", "translation": "9"},
      {"word": "Ten", "translation": "10"},
    ],
    "Colors": [
      {"word": "Red", "translation": "Color of blood"},
      {"word": "Blue", "translation": "Color of sky"},
      {"word": "Green", "translation": "Color of grass"},
      {"word": "Yellow", "translation": "Color of sun"},
      {"word": "Black", "translation": "Darkest color"},
      {"word": "White", "translation": "Lightest color"},
      {"word": "Orange", "translation": "Color of fruit"},
      {"word": "Purple", "translation": "Royal color"},
    ],
    "Animals": [
      {"word": "Dog", "translation": "A pet animal"},
      {"word": "Cat", "translation": "A furry pet"},
      {"word": "Bird", "translation": "Flying animal"},
      {"word": "Fish", "translation": "Swimming animal"},
      {"word": "Lion", "translation": "King of jungle"},
      {"word": "Elephant", "translation": "Large land animal"},
      {"word": "Horse", "translation": "Riding animal"},
      {"word": "Monkey", "translation": "Clever animal"},
    ],
    "Food": [
      {"word": "Apple", "translation": "A red fruit"},
      {"word": "Bread", "translation": "Food made from flour"},
      {"word": "Milk", "translation": "White drink"},
      {"word": "Rice", "translation": "Grain food"},
      {"word": "Egg", "translation": "Food from chickens"},
      {"word": "Chicken", "translation": "Poultry meat"},
      {"word": "Rice", "translation": "Staple food"},
      {"word": "Vegetables", "translation": "Healthy plants"},
    ],
  };

  // ==================== PHRASES AND EXPRESSIONS ====================
  static const Map<String, List<Map<String, String>>> phrases = {
    "Greetings": [
      {"phrase": "Hello!", "meaning": "A general greeting"},
      {"phrase": "Good morning!", "meaning": "Morning greeting"},
      {"phrase": "Good afternoon!", "meaning": "Afternoon greeting"},
      {"phrase": "Good evening!", "meaning": "Evening greeting"},
      {"phrase": "Good night!", "meaning": "Night farewell"},
      {"phrase": "How are you?", "meaning": "Asking about wellbeing"},
      {"phrase": "Nice to meet you!", "meaning": "First meeting greeting"},
      {"phrase": "See you later!", "meaning": "Informal farewell"},
    ],
    "Common Expressions": [
      {"phrase": "Thank you", "meaning": "Expressing gratitude"},
      {"phrase": "You're welcome", "meaning": "Response to thanks"},
      {"phrase": "Please", "meaning": "Making a polite request"},
      {"phrase": "Excuse me", "meaning": "Getting attention politely"},
      {"phrase": "I'm sorry", "meaning": "Expressing apology"},
      {"phrase": "No problem", "meaning": "It's okay"},
      {"phrase": "Of course", "meaning": "Certainly"},
      {"phrase": "Sure thing", "meaning": "Definitely"},
    ],
    "Questions": [
      {"phrase": "What's your name?", "meaning": "Asking someone's name"},
      {"phrase": "Where are you from?", "meaning": "Asking origin"},
      {"phrase": "How much is this?", "meaning": "Asking price"},
      {"phrase": "Can you help me?", "meaning": "Asking for help"},
      {"phrase": "What time is it?", "meaning": "Asking the time"},
      {"phrase": "Where is the bathroom?", "meaning": "Finding restroom"},
      {"phrase": "Do you speak English?", "meaning": "Language question"},
    ],
    "Shopping": [
      {"phrase": "How much does it cost?", "meaning": "Asking price"},
      {"phrase": "Can I try this on?", "meaning": "Asking to try clothes"},
      {"phrase": "Do you have this in another size?", "meaning": "Size question"},
      {"phrase": "I'm just looking", "meaning": "Not ready to buy"},
      {"phrase": "That's too expensive", "meaning": "Price complaint"},
      {"phrase": "Can you give me a discount?", "meaning": "Negotiating price"},
    ],
    "At Restaurant": [
      {"phrase": "A table for two, please", "meaning": "Requesting table"},
      {"phrase": "Can I see the menu?", "meaning": "Asking for menu"},
      {"phrase": "I'm ready to order", "meaning": "Want to order"},
      {"phrase": "The check, please", "meaning": "Requesting bill"},
      {"phrase": "This is delicious!", "meaning": "Complimenting food"},
      {"phrase": "Can I have the receipt?", "meaning": "Getting receipt"},
    ],
  };

  // ==================== GRAMMAR ====================
  static const Map<String, List<Map<String, String>>> grammar = {
    "Present Simple": [
      {"rule": "I/You/We/They + verb", "example": "I eat breakfast every day"},
      {"rule": "He/She/It + verb + s", "example": "She works at a bank"},
      {"rule": "Negative: don't/doesn't + verb", "example": "I don't like coffee"},
      {"rule": "Question: Do/Does + subject + verb?", "example": "Do you speak English?"},
    ],
    "Past Simple": [
      {"rule": "Regular verbs: verb + ed", "example": "I walked to school"},
      {"rule": "Irregular verbs: special form", "example": "I went to London"},
      {"rule": "Negative: didn't + verb", "example": "She didn't come yesterday"},
      {"rule": "Question: Did + subject + verb?", "example": "Did you see the movie?"},
    ],
    "Future Simple": [
      {"rule": "Will + verb", "example": "I will call you later"},
      {"rule": "Going to + verb", "example": "I'm going to study"},
      {"rule": "Negative: won't + verb", "example": "It won't rain today"},
      {"rule": "Question: Will + subject + verb?", "example": "Will you come to party?"},
    ],
    "Present Continuous": [
      {"rule": "am/is/are + verb-ing", "example": "I am reading a book"},
      {"rule": "For actions happening now", "example": "She is eating lunch"},
      {"rule": "For temporary situations", "example": "I'm staying with friends"},
    ],
    "Past Continuous": [
      {"rule": "was/were + verb-ing", "example": "I was sleeping when you called"},
      {"rule": "For actions in progress", "example": "They were watching TV"},
      {"rule": "With Past Simple", "example": "I was studying when he arrived"},
    ],
    "Present Perfect": [
      {"rule": "have/has + past participle", "example": "I have finished my homework"},
      {"rule": "For experiences", "example": "Have you ever been to Paris?"},
      {"rule": "For completed actions", "example": "She has already eaten"},
    ],
    "Comparatives": [
      {"rule": "Add -er or use 'more'", "example": "She is taller than me"},
      {"rule": "With 'than'", "example": "This book is more interesting"},
      {"rule": "Irregular forms", "example": "Good - Better - Best"},
    ],
    "Modal Verbs": [
      {"rule": "Can - ability/permission", "example": "I can swim"},
      {"rule": "Could - past ability", "example": "Could you help me?"},
      {"rule": "May - permission/request", "example": "May I come in?"},
      {"rule": "Must - obligation", "example": "I must go now"},
      {"rule": "Should - advice", "example": "You should study more"},
    ],
  };

  // ==================== DIALOGUES AND CONVERSATIONS ====================
  static const Map<String, List<Map<String, String>>> dialogues = {
    "At Coffee Shop": [
      {"speaker": "Customer", "dialogue": "Good morning! Can I have a coffee, please?"},
      {"speaker": "Barista", "dialogue": "Good morning! Sure, would you like it hot or iced?"},
      {"speaker": "Customer", "dialogue": "Hot, please. And do you have any cakes?"},
      {"speaker": "Barista", "dialogue": "Yes, we have chocolate cake and cheesecake today."},
      {"speaker": "Customer", "dialogue": "I'll have a slice of chocolate cake, please."},
      {"speaker": "Barista", "dialogue": "That will be 5 dollars 50 cents. Would you like anything else?"},
      {"speaker": "Customer", "dialogue": "No, that's all. Thank you!"},
      {"speaker": "Barista", "dialogue": "Your order will be ready in a few minutes. Enjoy!"},
    ],
    "Asking for Directions": [
      {"speaker": "Tourist", "dialogue": "Excuse me, can you help me?"},
      {"speaker": "Local", "dialogue": "Of course! What do you need?"},
      {"speaker": "Tourist", "dialogue": "How do I get to the train station?"},
      {"speaker": "Local", "dialogue": "Go straight for two blocks, then turn left."},
      {"speaker": "Tourist", "dialogue": "Is it far from here?"},
      {"speaker": "Local", "dialogue": "No, it's about a 5-minute walk."},
      {"speaker": "Tourist", "dialogue": "Thank you so much!"},
      {"speaker": "Local", "dialogue": "You're welcome! Have a nice day!"},
    ],
    "At the Doctor": [
      {"speaker": "Doctor", "dialogue": "Good morning. What brings you in today?"},
      {"speaker": "Patient", "dialogue": "Good morning, doctor. I have a headache and fever."},
      {"speaker": "Doctor", "dialogue": "I see. How long have you been feeling this way?"},
      {"speaker": "Patient", "dialogue": "Since yesterday morning."},
      {"speaker": "Doctor", "dialogue": "Let me check your temperature. Please open your mouth."},
      {"speaker": "Doctor", "dialogue": "You have a fever. It's 38 degrees."},
      {"speaker": "Doctor", "dialogue": "Take this medicine three times a day and rest."},
      {"speaker": "Patient", "dialogue": "Thank you, doctor. Should I come back?"},
      {"speaker": "Doctor", "dialogue": "If symptoms continue for more than three days."},
    ],
    "Job Interview": [
      {"speaker": "Interviewer", "dialogue": "Please have a seat. Can you tell me about yourself?"},
      {"speaker": "Candidate", "dialogue": "I graduated from university two years ago."},
      {"speaker": "Candidate", "dialogue": "I have been working as a designer since then."},
      {"speaker": "Interviewer", "dialogue": "Why do you want to work for our company?"},
      {"speaker": "Candidate", "dialogue": "I love your products and the company culture."},
      {"speaker": "Interviewer", "dialogue": "What are your strengths?"},
      {"speaker": "Candidate", "dialogue": "I'm creative, hardworking, and a good team player."},
      {"speaker": "Interviewer", "dialogue": "Great! We'll contact you soon."},
    ],
    "Making Friends": [
      {"speaker": "Person A", "dialogue": "Hi! I'm Sarah. Are you new here?"},
      {"speaker": "Person B", "dialogue": "Yes, I just moved here last week."},
      {"speaker": "Person A", "dialogue": "Nice to meet you! Where are you from?"},
      {"speaker": "Person B", "dialogue": "I'm from Brazil. And you?"},
      {"speaker": "Person A", "dialogue": "I'm from here. Would you like to grab coffee sometime?"},
      {"speaker": "Person B", "dialogue": "That sounds great! What's your number?"},
      {"speaker": "Person A", "dialogue": "It's 555-1234. Text me anytime!"},
      {"speaker": "Person B", "dialogue": "Perfect! Nice meeting you, Sarah!"},
    ],
    "At the Supermarket": [
      {"speaker": "Customer", "dialogue": "Excuse me, where can I find the milk?"},
      {"speaker": "Staff", "dialogue": "It's in aisle 3, on the left side."},
      {"speaker": "Customer", "dialogue": "Thank you! Also, do you have fresh bread?"},
      {"speaker": "Staff", "dialogue": "The bakery is at the back of the store."},
      {"speaker": "Customer", "dialogue": "One more thing, where are the checkout counters?"},
      {"speaker": "Staff", "dialogue": "Go straight and you'll see them on your right."},
      {"speaker": "Customer", "dialogue": "Thanks for your help!"},
      {"speaker": "Staff", "dialogue": "You're welcome! Happy shopping!"},
    ],
  };

  // ==================== CULTURAL INSIGHTS ====================
  static const Map<String, List<Map<String, String>>> culturalInsights = {
    "American Culture": [
      {"topic": "Personal Space", "insight": "Americans value personal space and typically stand about arm's length apart during conversations."},
      {"topic": "Tipping", "insight": "Tipping 15-20% at restaurants is customary in the US."},
      {"topic": "Punctuality", "insight": "Being on time is important. Arriving 5-10 minutes early shows respect."},
      {"topic": "Small Talk", "insight": "Americans often make small talk about weather, sports, or weekend plans."},
    ],
    "British Culture": [
      {"topic": "Queuing", "insight": "British people respect queues and jumping in line is considered very rude."},
      {"topic": "Tea Time", "insight": "Tea is a big part of British culture. 'Fancy a cup of tea?' is a common greeting."},
      {"topic": "Politeness", "insight": "British people use 'please', 'thank you', and 'sorry' very frequently."},
      {"topic": "Understatement", "insight": "British communication often uses understatement and indirect expressions."},
    ],
    "Greetings Around World": [
      {"topic": "Japan - Bowing", "insight": "Bowing is the traditional greeting in Japan. The deeper the bow, the more respect shown."},
      {"topic": "France - La Bise", "insight": "French people greet friends with light kisses on both cheeks."},
      {"topic": "India - Namaste", "insight": "Namaste, with palms pressed together, is a common greeting in India."},
      {"topic": "New Zealand - Hongi", "insight": "Maori people press noses together as a traditional greeting."},
    ],
    "Dining Etiquette": [
      {"topic": "Japan", "insight": "It's polite to slurp noodles in Japan. It shows you enjoy the food."},
      {"topic": "China", "insight": "Leaving a little food on your plate shows you are full."},
      {"topic": "Italy", "insight": "Never order cappuccino after 11am - it's considered a breakfast drink."},
      {"topic": "Middle East", "insight": "Using your left hand to eat or give things is considered impolite."},
    ],
    "Business Culture": [
      {"topic": "Germany", "insight": "Germans value punctuality and direct communication in business."},
      {"topic": "Japan", "insight": "Business cards should be given and received with both hands."},
      {"topic": "Brazil", "insight": "Brazilians prefer face-to-face meetings and building personal relationships."},
      {"topic": "UAE", "insight": "Business meetings may start with tea or coffee and casual conversation."},
    ],
    "Social Customs": [
      {"topic": "Eye Contact", "insight": "In Western cultures, eye contact shows confidence. In some Asian cultures, it's respectful to look down."},
      {"topic": "Gift Giving", "insight": "In China, avoid giving clocks or white flowers as gifts (associated with death)."},
      {"topic": "Personal Questions", "insight": "In some cultures, asking about salary or age is normal. In others, it's very rude."},
      {"topic": "Shoes Indoors", "insight": "In many Asian and Middle Eastern homes, removing shoes before entering is expected."},
    ],
  };

  // Get all vocabulary topics
  static List<String> getVocabularyTopics() {
    return vocabulary.keys.toList();
  }

  // Get vocabulary words for a topic
  static List<Map<String, String>> getVocabularyWords(String topic) {
    return vocabulary[topic] ?? [];
  }

  // Get all phrases topics
  static List<String> getPhrasesTopics() {
    return phrases.keys.toList();
  }

  // Get phrases for a topic
  static List<Map<String, String>> getPhrases(String topic) {
    return phrases[topic] ?? [];
  }

  // Get all grammar topics
  static List<String> getGrammarTopics() {
    return grammar.keys.toList();
  }

  // Get grammar rules for a topic
  static List<Map<String, String>> getGrammarRules(String topic) {
    return grammar[topic] ?? [];
  }

  // Get all dialogue topics
  static List<String> getDialogueTopics() {
    return dialogues.keys.toList();
  }

  // Get dialogue for a topic
  static List<Map<String, String>> getDialogue(String topic) {
    return dialogues[topic] ?? [];
  }

  // Get all cultural insight topics
  static List<String> getCulturalTopics() {
    return culturalInsights.keys.toList();
  }

  // Get cultural insights for a topic
  static List<Map<String, String>> getCultural(String topic) {
    return culturalInsights[topic] ?? [];
  }

  // Get all categories for Reading section
  static Map<String, dynamic> getAllCategories() {
    return {
      "Vocabulary": {
        "topics": vocabulary.keys.toList(),
        "icon": "book"
      },
      "Phrases and Expressions": {
        "topics": phrases.keys.toList(),
        "icon": "chat"
      },
      "Grammar": {
        "topics": grammar.keys.toList(),
        "icon": "school"
      },
      "Dialogues and Conversations": {
        "topics": dialogues.keys.toList(),
        "icon": "people"
      },
      "Cultural Insights": {
        "topics": culturalInsights.keys.toList(),
        "icon": "public"
      },
    };
  }
}
