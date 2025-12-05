import 'package:lovoj/stylist/model/old/stylist_questionnaire_model.dart';

class StylistQuestion {
  static List<StylistQuestionnaireModel> list = [
    StylistQuestionnaireModel(
      question: 'What is the first step you take when a new client approaches you for styling advice?',
      options: [
        'Immediately suggest current fashion trends',
        'Discuss their personal style preferences and lifestyle',
        'Show them your portfolio of previous work',
        'Recommend a complete wardrobe overhaul',
      ],
      answer: 1,
    ),
    StylistQuestionnaireModel(
      question: 'How do you stay updated with the latest fashion trends and industry developments?',
      options: [
        'Follow fashion influencers on social media',
        'Read fashion magazines and blogs',
        'Attend fashion shows and industry events',
        'All of the above',
      ],
      answer: 3,
    ),
    StylistQuestionnaireModel(
      question: 'Which body type is best suited for an A-line dress?',
      options: [
        'Pear-shaped',
        'Apple-shaped',
        'Rectangle-shaped',
        'Hourglass-shaped',
      ],
      answer: 0,
    ),
    StylistQuestionnaireModel(
      question: 'What factors do you consider when selecting colors for a client\'s outfit?',
      options: [
        'Current color trends',
        'The client\'s skin tone, hair color, and personal preferences',
        'Availability of clothing items',
        'The season of the year',
      ],
      answer: 1,
    ),
    StylistQuestionnaireModel(
      question: 'How do you handle a situation where a client is not satisfied with your styling choices?',
      options: [
        'Convince them that your choices are the best',
        'Listen to their concerns and make adjustments accordingly',
        'Ask them to try the outfit for a week before making changes',
        'Offer a full refund',
      ],
      answer: 1,
    ),
    StylistQuestionnaireModel(
      question: 'Which accessory would you recommend to elevate a simple, classic outfit for an evening event?',
      options: [
        'A statement necklace',
        'A pair of stud earrings',
        'A leather belt',
        'A wool scarf',
      ],
      answer: 0,
    ),
    StylistQuestionnaireModel(
      question: 'When working with a limited budget, what is the best strategy for creating a stylish and versatile wardrobe?',
      options: [
        'Invest in a few high-quality basics',
        'Buy trendy, low-cost items',
        'Focus on statement pieces',
        'Purchase only sale items',
      ],
      answer: 0,
    ),
    StylistQuestionnaireModel(
      question: 'What is the purpose of using a mood board in the styling process?',
      options: [
        'To showcase the latest trends',
        'To visualize and communicate the styling vision',
        'To compare different client styles',
        'To organize the stylist\'s schedule',
      ],
      answer: 1,
    ),
    StylistQuestionnaireModel(
      question: 'How do you ensure that the outfits you select for a photoshoot align with the brand\'s image and message?',
      options: [
        'Follow the stylist\'s personal preferences',
        'Refer to the brand\'s style guidelines and past campaigns',
        'Choose the latest fashion trends',
        'Select colors that are trending',
      ],
      answer: 1,
    ),
    StylistQuestionnaireModel(
      question: 'What is the best way to approach styling for a client with a professional dress code but who wants to incorporate a unique personal touch?',
      options: [
        'Stick strictly to the professional dress code',
        'Incorporate subtle accessories and unique details within the dress code limits',
        'Encourage the client to express their style freely',
        'Advise the client to keep their unique style for off-hours only',
      ],
      answer: 1,
    ),
  ];
}
