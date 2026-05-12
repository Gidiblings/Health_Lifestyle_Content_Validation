import 'package:flutter/material.dart';

void main() {
  runApp(const HealthValidationApp());
}

class HealthValidationApp extends StatelessWidget {
  const HealthValidationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health Content Validator',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[50],
        useMaterial3: true,
      ),
      home: const MonthListScreen(),
    );
  }
}

// --- DATA MODELS ---
class Lesson {
  final String title;
  final String hook;
  final String content;
  final String powerMove;
  final String imageUrl;
  Lesson(this.title, this.hook, this.content, this.powerMove, this.imageUrl);
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  QuizQuestion(this.question, this.options, this.correctIndex);
}

class MonthData {
  final String monthTitle;
  final String part1Title;
  final List<Lesson> firstHalfLessons;
  final List<QuizQuestion> firstHalfQuiz;
  final String part2Title;
  final List<Lesson> secondHalfLessons;
  final List<QuizQuestion> secondHalfQuiz;
  final String taskTitle;
  final String taskDescription;

  MonthData({
    required this.monthTitle,
    required this.part1Title,
    required this.firstHalfLessons,
    required this.firstHalfQuiz,
    required this.part2Title,
    required this.secondHalfLessons,
    required this.secondHalfQuiz,
    required this.taskTitle,
    required this.taskDescription,
  });
}

// --- THE COMPLETE DATABASE ---
final List<MonthData> appData = [
  MonthData(
    monthTitle: "MONTH 1",
    part1Title: "Part 1 (Week 1-2)",
    firstHalfLessons: [
      Lesson("Week 1 (Monday)", "Welcome to your health journey!", "Weight is just a number; health is a feeling. Instead of 'dieting,' we are focusing on 'nourishing.' Improving your nutrition today lowers your risk of complications (like BP and Sugar issues) later.", "Commit to using this app daily for just 2 minutes.", "https://i.ibb.co/WN58gMgw/week1-mon.png"),
      Lesson("Week 1 (Thursday)", "Slow progress is still progress.", "Losing about 0.5–1kg per week is the gold standard because it allows your body and metabolism to adjust properly. Most 'quick weight loss' promises online come from people selling products—not health professionals. Real, lasting change takes time.", "Remind yourself that consistency beats speed.", "https://i.ibb.co/8n5Z0FMS/week1-thurs.png"),
      Lesson("Week 2 (Monday)", "Is your phone battery full?", "Food is fuel. Just like you don't charge a phone that's at 100%, you don't need to eat if you aren't hungry. Listen to your body’s 'battery' level.", "Pause before your next meal. Are you actually hungry?", "https://i.ibb.co/hF0mXzXk/week2-mon.png"),
      Lesson("Week 2 (Thursday)", "The Energy Equation", "To lose weight, we need to use more energy than we take in. You don't need math—just focus on choosing foods that fill you up without 'overloading' the system.", "Swap one fried item today for something boiled or grilled.", "https://i.ibb.co/bMyK5S4Y/week2-thurs.png"),
    ],
    firstHalfQuiz: [
      QuizQuestion("What is the 'Gold Standard' for healthy, lasting weight loss?", ["A) Losing 5kg every week", "B) Losing 0.5kg to 1kg a week", "C) No weight loss unless it happens daily", "D) Using only detox teas"], 1),
      QuizQuestion("When should you ideally eat according to the 'Phone Battery' rule?", ["A) Whenever food is available", "B) When you actually start to feel hungry (battery draining)", "C) Every 2 hours", "D) Only once a day"], 1),
      QuizQuestion("What is a simple 'Energy Equation' swap to help lose weight?", ["A) Adding more oil to rice", "B) Skipping breakfast and doubling dinner", "C) Swapping one fried item for something boiled or grilled", "D) Drinking malt instead of water"], 2),
    ],
    part2Title: "Part 2 (Week 3-4)",
    secondHalfLessons: [
      Lesson("Week 3 (Monday)", "The 'Ideal' Nigerian Plate.", "Most Nigerian meals are made up mostly of staple (starchy) foods like rice, swallow, or yam. Your ideal plate should have half of your meal comprised of vegetables, then fill the rest with these starchy staples and protein.", "Today, fill half of your dinner plate with green leafy vegetables you already know.", "https://i.ibb.co/zHjVdqZ7/week3-mon.png"),
      Lesson("Week 3 (Thursday)", "Fiber is your secret weapon.", "Vegetables are high in fiber. Fiber acts like a broom in your gut, slowing down sugar absorption and keeping you full for hours.", "Add one extra handful of vegetables to your lunch. Non-leafy options count too.", "https://i.ibb.co/5fFKYs4/week3-thurs.png"),
      Lesson("Week 4 (Monday)", "No kitchen scale? No problem", "Use your closed fist to measure your portion of carbohydrate-based foods like rice, yam, or eba—it’s a simple size your body can handle.", "Measure your dinner portion using your fist. Is it bigger than you thought?", "https://i.ibb.co/bTscXPk/week4-mon.png"),
      Lesson("Week 4 (Thursday)", "Protein Power", "Protein helps keep you full and supports your muscles while losing weight. Your serving should be about the size of your open palm.", "Aim to include one palm-sized portion of protein at every meal today.", "https://i.ibb.co/wFqhnR78/week4-thurs.png"),
    ],
    secondHalfQuiz: [
      QuizQuestion("To stay full, what should nearly half (50%) of your Nigerian plate consist of?", ["A) Rice or Yam", "B) Meat and Fish", "C) Vegetables (Fiber-rich foods)", "D) Stew oil and sauces"], 2),
      QuizQuestion("How should you measure your portion of Swallow or rice/millet using the 'Fist Rule'?", ["A) Two open palms", "B) Size of your closed fist", "C) Fill the entire plate", "D) Use a plastic party bowl"], 1),
      QuizQuestion("How large should your protein serving be at a meal?", ["A) The size of your open palm", "B) The size of your thumb", "C) Three large pieces", "D) Half a chicken"], 0),
    ],
    taskTitle: "Monthly Project (Week 1-4)",
    taskDescription: "Take a photo of your dinner. Show your closed fist next to your portion of rice or swallow, and your open palm next to your protein. Make sure half the plate is vegetables.",
  ),
  MonthData(
    monthTitle: "MONTH 2",
    part1Title: "Part 1 (Week 5-6)",
    firstHalfLessons: [
      Lesson("Week 5 (Monday)", "What Is 'Real Food'—Really?", "'Real foods' are foods that look close to how they came from nature (e.g., beans, vegetables, fresh fish). They digest more slowly, helping you feel full longer.", "Try one full day where your meals come from fresh foods. Aim to avoid wrappers.", "https://i.ibb.co/v4SWzTPf/week5-mon.jpg"),
      Lesson("Week 5 (Thursday)", "Processing Changes How Food Acts", "When foods are heavily processed—sweetened, flavored, or refined—they are absorbed very fast in the body, leading to quick hunger and fat storage.", "Today, choose a minimally-processed swap. Boiled egg instead of meat pie.", "https://i.ibb.co/CZcmKpP/week5-thurs.jpg"),
      Lesson("Week 6 (Monday)", "Why Ultra-Processed Foods Keep You Stuck", "Ultra-processed foods (like biscuits, sodas, and many packaged snacks) are designed to be over-palatable. Additives make them easy to overeat.", "At midday today, skip buying a packaged snack. Choose a natural option instead.", "https://i.ibb.co/sf89kQq/week6-mon.jpg"),
      Lesson("Week 6 (Thursday)", "Reading Food Labels—The Smart Way", "A simple rule: foods with familiar ingredients (like 'whole wheat' or 'peanuts') are usually better options. Be careful with foods labeled 'diet' or 'light'.", "Compare two packaged foods today. Choose the one with shorter, familiar ingredients.", "https://i.ibb.co/4ws5nfhS/week6-thurs.png"),
    ],
    firstHalfQuiz: [
      QuizQuestion("Why is choosing foods like beans, vegetables, and fresh fish helpful for weight loss?", ["A) They contain zero calories.", "B) They digest slowly and help you stay full longer.", "C) They melt fat directly.", "D) They work only when eaten at night."], 1),
      QuizQuestion("What happens when you eat highly processed foods that are sweetened, flavoured or refined?", ["A) They digest slowly and reduce hunger.", "B) They turn into vitamins quickly.", "C) They are absorbed fast and increase fat storage.", "D) They loses all their calories."], 2),
      QuizQuestion("Why should you be cautious of foods containing many unfamiliar, chemical-sounding ingredients?", ["A) They are usually fortified with extra-vitamins.", "B) They are ultra-processed and easy to overeat.", "C) They help you feel full for longer.", "D) They are safer than natural foods."], 1),
    ],
    part2Title: "Part 2 (Week 7-8)",
    secondHalfLessons: [
      Lesson("Week 7 (Monday)", "Stop drinking your calories.", "Soft drinks and juices are liquid sugar. They pass through your body quickly and don’t make you feel full.", "Today, swap sugary drinks for water, plain zobo, or unsweetened tiger-nut drink.", "https://i.ibb.co/HT4xrp5v/week7-mon.png"),
      Lesson("Week 7 (Thursday)", "The Hunger Gap.", "Feeling hungry in-between meals is normal. The key is to snack smart.", "Next time you feel 'snacky,' drink a glass of water first. If still hungry, eat real food.", "https://i.ibb.co/jkVrDTf3/week7-thurs.jpg"),
      Lesson("Week 8 (Monday)", "Your Food Environment Shapes Your Choices", "If your neighborhood mostly has packaged foods, it’s easy to get trapped by convenience.", "What’s easiest to access near you? Awareness helps you plan better.", "https://i.ibb.co/KjmFBx5f/week8-mon.png"),
      Lesson("Week 8 (Thursday)", "The Food Marketing Trap", "Fresh foods rarely need billboards. If a product needs flashy ads, your body probably doesn’t need it.", "Before buying, ask: 'Would I still choose this without the advert?'", "https://i.ibb.co/QWjRQJz/week8-thurs.png"),
    ],
    secondHalfQuiz: [
      QuizQuestion("Why are sugar drinks like soda or packaged fruit juices considered 'Liquid Calories'?", ["A) They are absorbed slowly and keep you full.", "B) They don’t fill you up, so you often eat a full meal on top of them", "C) They are made from 100% fresh fruit.", "D) They are healthier than eating the fruit."], 1),
      QuizQuestion("What is the best first step if you feel hungry between lunch and dinner?", ["A) Buy a bag of Chin-chin immediately.", "B) Drink a glass of water first, then choose a light, real food snack if still hungry.", "C) Skip the snack to save calories.", "D) Drink a pack of fruit juice for energy."], 1),
      QuizQuestion("Which statement best describes how food marketing and your local food environment influence your choices'?", ["A) If a food is advertised or easy to find, it is always healthier.", "B) Bright packaging, celebrity endorsements, and nearby stores can influence what you eat, even if fresh foods would be better.", "C) Only labels on packages matter not TV or social media.", "D) Eating intentions always override the environment"], 1),
    ],
    taskTitle: "Monthly Project (Week 5-8)",
    taskDescription: "Take a photo of the 'Ingredients List' on a snack you usually eat. Circle sugar or unfamiliar ingredients. Is it ultra-processed?",
  ),
  MonthData(
    monthTitle: "MONTH 3",
    part1Title: "Part 1 (Week 9-10)",
    firstHalfLessons: [
      Lesson("Week 9 (Monday)", "Movement Fits Into Your Day", "Exercise happens through daily movement. Walking longer routes or using stairs all add up.", "Add movement naturally today: take stairs or drop off one bus stop early.", "https://i.ibb.co/Gv9Zdx5n/week9-mon.png"),
      Lesson("Week 9 (Thursday)", "There is a fun side to this!", "Movement doesn’t have to feel like exercise. Dancing, playing with kids, or football all count.", "Do something fun that gets you moving today.", "https://i.ibb.co/6RW6Jdj1/week9-thurs.png"),
      Lesson("Week 10 (Monday)", "The 10-Minute Rule", "Can't do 30 minutes? Do 10 minutes three times. Brisk walking is 'Soft Work' for your heart!", "Walk briskly for 10 minutes after your lunch today.", "https://i.ibb.co/Wpq7KKSN/Week10-mon.png"),
      Lesson("Week 10 (Thursday)", "The Danger of Sitting.", "Sitting for long periods slows down how your muscles use fat and sugar.", "Every 30–60 minutes, stand up and move for 1–2 minutes.", "https://i.ibb.co/7tLmsW7F/week10-thurs.png"),
    ],
    firstHalfQuiz: [
      QuizQuestion("What does the '10-Minute Rule' suggest for busy days?", ["A) Skip exercise entirely", "B) 10 mins of brisk movement 3 times a day is effective", "C) Only gym workouts count", "D) 10 mins is too short to matter"], 1),
      QuizQuestion("Why is sitting for long periods risky for your health progress?", ["A) It slows how muscles use fat and sugar", "B) It makes exercise later useless", "C) It only affects older adults", "D) It improves metabolism over time"], 0),
      QuizQuestion("What of these is a simple or fun way to add activity to your day?", ["A) Visit a gym far away", "B) Get off one bus stop early and walk the rest", "C) Dance in your house", "D) Take the stairs instead of the elevator"], 1),
    ],
    part2Title: "Part 2 (Week 11-12)",
    secondHalfLessons: [
      Lesson("Week 11 (Monday)", "The 'Brisk' Factor.", "Walking fast enough that you can still talk, but you can’t sing. That’s the fat-burning zone.", "Try a 'Brisk Walk' today—move like you’re late!", "https://i.ibb.co/ynwYbwVv/week11-mon.png"),
      Lesson("Week 11 (Thursday)", "Muscle: Your Internal Engine", "Building slight muscle helps burn calories even at rest.", "Pick one: 10 mini squats, 10 calf raises, or 10 wall push-ups.", "https://i.ibb.co/20gSwhbX/week11-thurs.png"),
      Lesson("Week 12 (Monday)", "Stretch it: Protect Your Joints", "Simple stretching helps reduce tension and keep joints healthy for people carrying extra weight.", "Try one set: 10 side stretches, 10 calf stretches, 10 shoulder rolls.", "https://i.ibb.co/d4kJmW8k/week12-mon.png"),
      Lesson("Week 12 (Thursday)", "The IPAQ Goal.", "Experts recommend 150 minutes of moderate activity per week (about 22 mins a day).", "Total up your active minutes today. Squeeze in a walk if needed.", "https://i.ibb.co/KpNb4yCT/week12-thurs.png"),
    ],
    secondHalfQuiz: [
      QuizQuestion("What is the 'Talk Test' for your fat-burning zone?", ["A) You can sing while walking", "B) You are too breathless to speak", "C) You can talk, but you're moving too fast to sing", "D) You must be completely silent"], 2),
      QuizQuestion("Why is building muscle (like squats) beneficial even at rest?", ["A) Muscle burns more calories than fat tissue at rest", "B) Muscle makes you weigh less instantly", "C) Muscle stops hunger", "D) Muscle turns into water"], 0),
      QuizQuestion("Why are stretching exercises important for people with extra weight?", ["A) They burn the most calories", "B) They replace the need for brisk-walking", "C) The completely stop hunger", "D) They reduce joint strain and improve flexibility"], 3),
    ],
    taskTitle: "Monthly Project (Week 9-12)",
    taskDescription: "Record a 30-second video of yourself walking briskly. Try to sing—if you can't, you're in the fat-burning zone!",
  ),
  MonthData(
    monthTitle: "MONTH 4",
    part1Title: "Part 1 (Week 13-14)",
    firstHalfLessons: [
      Lesson("Week 13 (Monday)", "Head hunger vs Stomach hunger", "Emotional (head) hunger comes suddenly. Real physical hunger builds slowly over hours.", "Next time you feel a sudden craving, drink water and wait 10 minutes.", "https://i.ibb.co/YBn9RyVh/week13-mon.png"),
      Lesson("Week 13 (Thursday)", "Mindful bites.", "It takes 20-30 minutes for your brain to know you're full. Slow down.", "Put your spoon down between every bite of your meal.", "https://i.ibb.co/wrLTFQTH/week13-thurs.png"),
      Lesson("Week 14 (Monday)", "Navigating the Owanbe.", "Nigerian parties are full of oil and sugar. Pick one treat and fill the rest with protein/salad.", "Skip the small chops and go straight for the main meal—sensibly.", "https://i.ibb.co/8LjJJcds/week14-mon.png"),
      Lesson("Week 14 (Thursday)", "Social pressure.", "It’s okay to say 'No' to a second serving. 'I’m full, thank you' is powerful.", "Practice saying 'No' to an extra portion today.", "https://i.ibb.co/FqkW6T2n/week14-thurs.png"),
    ],
    firstHalfQuiz: [
      QuizQuestion("What is a key difference between 'Real' and 'Head' (Emotional) Hunger?", ["A) Head hunger grows slowly", "B) Real hunger comes on suddenly", "C) Real hunger grows slowly; Head hunger comes suddenly", "D) No difference"], 2),
      QuizQuestion("Why put your spoon down between bites?", ["A) To prevent food being hot", "B) It gives the brain 20 mins to receive the 'full' signal", "C) Formal dining rule", "D) Makes portion look bigger"], 1),
      QuizQuestion("How should you handle 'Social Pressure' for extra helpings at an Owanbe?", ["A) Accept it to be polite", "B) Say 'I am full, thank you'—it's a health tool", "C) Hide food in a napkin", "D) Leave immediately"], 1),
    ],
    part2Title: "Part 2 (Week 15-16)",
    secondHalfLessons: [
      Lesson("Week 15 (Monday)", "Late Night Habit?", "Eating heavily right before bed disrupts sleep and digestion.", "Finish your last main meal 2–3 hours before bedtime.", "https://i.ibb.co/3Yk0hbSH/week15-mon.png"),
      Lesson("Week 15 (Thursday)", "Sleep and your waistline.", "Poor sleep changes hormones that control hunger, leading to strong cravings.", "Aim for at least 7 hours of sleep every day.", "https://i.ibb.co/GKJZXpf/week15-thurs.png"),
      Lesson("Week 16 (Monday)", "Stress and fat.", "Stress releases cortisol, encouraging belly fat storage.", "Take 5 deep breaths when stressed instead of reaching for food.", "https://i.ibb.co/jvvy5Tfq/week16-mon.png"),
      Lesson("Week 16 (Thursday)", "Water: Your Helper", "Water supports digestion and boosts metabolism slightly.", "Sip water regularly throughout the day.", "https://i.ibb.co/WW1Mst72/week16-thurs.png"),
    ],
    secondHalfQuiz: [
      QuizQuestion("Why is eating heavy meals right before bed not recommended?", ["A) It always causest instant weight gain", "B) It can disrupt sleep and make appetite control harder the next day", "C) Your body can´t digest food at night", "D) You brun more calories if you wait until late"], 1),
      QuizQuestion("How does drinking enough water support your body besides fullness?", ["A) Makes you feel sleepy", "B) Increases appetite", "C) Helps digestion and nutrient absorption, boosts metabolism, improves exercise performance", "D) No effect"], 2),
      QuizQuestion("What effect does 'Cortisol' (stress hormone) have on the body?", ["A) Helps sleep", "B) Encourages fat storage around the belly", "C) Instant weight loss", "D) Strengthens muscles"], 1),
    ],
    taskTitle: "Monthly Project (Week 13-16)",
    taskDescription: "Eat one full meal in total silence with no phone/TV. Note when you felt full.",
  ),
  MonthData(
    monthTitle: "MONTH 5",
    part1Title: "Part 1 (Week 17-18)",
    firstHalfLessons: [
      Lesson("Week 17 (Monday)", "Alcohol’s hidden calories.", "One beer has 150–200 calories (like 3 puff-puffs). It adds up fast!", "Try to cut your usual alcohol amount by half this week.", "https://i.ibb.co/DDzqjqT9/week17-mon.png"),
      Lesson("Week 17 (Thursday)", "Standard drink size", "One small glass of wine or small beer. Most large bottles count as two.", "Measure your drink. Are you having more than you think?", "https://i.ibb.co/VWTRvSYC/week17-thurs.png"),
      Lesson("Week 18 (Monday)", "The fat-burning pause.", "Alcohol literally pauses weight loss because the body processes it first.", "Try an alcohol-free week and notice your energy.", "https://i.ibb.co/qY3ZdVXw/week18-mon.png"),
      Lesson("Week 18 (Thursday)", "Alcohol and your liver.", "Your liver is your main fat-burner. Keep it healthy.", "Choose zobo or unsweetened tiger-nut drink tonight.", "https://i.ibb.co/bYfBJ2q/week18-thurs.png"),
    ],
    firstHalfQuiz: [
      QuizQuestion("How many calories are in one bottle of beer?", ["A) Zero", "B) 50", "C) 150-200 (like 3 puff-puffs)", "D) 1,000"], 2),
      QuizQuestion("What happens to fat burning when you drink alcohol?", ["A) Speeds up", "B) Pauses as body prioritizes the alcohol", "C) Turns alcohol to muscle", "D) No effect"], 1),
    ],
    part2Title: "Part 2 (Week 19-20)",
    secondHalfLessons: [
      Lesson("Week 19 (Monday)", "Smoking and oxygen", "Smoking reduces oxygen flow, making movement harder.", "Reflect on how your breathing feels during activity.", "https://i.ibb.co/Kjjy8MtL/week19-mon.png"),
      Lesson("Week 19 (Thursday)", "Breaking the cycle.", "Most smoking is triggered by habits. Quitting improves health in weeks.", "Identify your main smoking trigger today.", "https://i.ibb.co/XZTC30kZ/week19-thurs.png"),
      Lesson("Week 20 (Monday)", "Beware Quick-Fix Pills", "Unapproved fat-burning pills can be harmful to your organs.", "Stick to habits, not 'miracle' pills.", "https://i.ibb.co/Kj120DQK/week20-mon.png"),
      Lesson("Week 20 (Thursday)", "Genes vs Habits", "Genes load the gun, but habits pull the trigger. You have the power.", "Treat healthy habits as daily protection.", "https://i.ibb.co/Tq7M0bTM/week20-thurs.png"),
    ],
    secondHalfQuiz: [
      QuizQuestion("Why can smoking increase health risk even when some looks thin?", ["A) Smoking increases internal fat around vital organs", "B) Smoking replaces food intake", "C) Tobacco contains hidden sugar", "D) Smokers exercise more"], 0),
      QuizQuestion("What is the first step to breaking a habit like smoking?", ["A) Ignoring the urge", "B) Identifying your triggers'", "C) Smoking only at night", "D) Depending on pills or supplements"], 1),
      QuizQuestion("If Obesity runs in your family, what is the best response?", ["A) Accept weight gain as unavoidable", "B) Start quick-fix early'", "C) Use healthy habits as daily protection", "D) Avoid thinking about it"], 2),
    ],
    taskTitle: "Monthly Project (Week 17-20)",
    taskDescription: "Write a personal risk note: One health issue you want to avoid and one habit protecting you.",
  ),
  MonthData(
    monthTitle: "MONTH 6",
    part1Title: "Part 1 (Week 21-22)",
    firstHalfLessons: [
      Lesson("Week 21 (Monday)", "Hitting a plateau.", "Sometimes the scale stops moving. Your body is adjusting.", "Measure your waist with a string. Is it smaller?", "https://i.ibb.co/KjZK9CvP/week21-mon.png"),
      Lesson("Week 21 (Thursday)", "Non-scale victories.", "Better-fitting clothes and easier breathing are wins the scale can't show.", "Write down one thing that feels easier now than in Week 1.", "https://i.ibb.co/qL5HRyMN/week21-thurs.png"),
      Lesson("Week 22 (Monday)", "Screens off, forks up.", "Eating while scrolling can make you eat ~20% more.", "Eat your lunch today with no phone and no TV.", "https://i.ibb.co/nNBMjMwj/week22-mon.png"),
      Lesson("Week 22 (Thursday)", "The power of savoring.", "Notice flavors and textures; your brain feels satisfied with less food.", "Try to name 3 different flavors in your dinner tonight.", "https://i.ibb.co/5WTNMYKy/week22-thurs.png"),
    ],
    firstHalfQuiz: [
      QuizQuestion("Weight loss has slowed down or the scale stopped moving. What does this mean?", ["A) Your body is adjusting; this is a normal plateau", "B) The program is not working", "C) You should stop your healthy habits", "D) You must skip meals to lose weight"], 0),
      QuizQuestion("Which of the following is an example of a 'Non-Scale Victory'?", ["A) Weighing yourself every hour", "B) Clothes fitting better or breathing feeling easier", "C) Eating less than everyone else", "D) Avoiding all carbohydrates"], 1),
      QuizQuestion("Why avoid eating while watching TV or using your phone?", ["A) It makes food taste worse", "B) It causes you to eat ~20% more due to distraction", "C) It slows down digestion completely", "D) It prevents your body from absorbing nutrients"], 1),
    ],
    part2Title: "Part 2 (Week 23-24)",
    secondHalfLessons: [
      Lesson("Week 23 (Monday)", "The oil factor.", "Many Nigerian stews are heavy in oil. Removing excess oil saves hundreds of calories.", "Use a spoon to skim excess red oil from the top of your stew.", "https://i.ibb.co/TBKND5V7/week23-mon.png"),
      Lesson("Week 23 (Thursday)", "Cooking as self-care.", "At home, you control the salt, sugar, and oil.", "Prepare 3 home-cooked meals this weekend.", "https://i.ibb.co/GfKTP71D/week23-thurs.png"),
      Lesson("Week 24 (Monday)", "This is the new normal.", "You haven’t finished a diet—you’ve started a lifestyle.", "Write down 3 healthy habits you’re proud of starting.", "https://i.ibb.co/Xrc5Dhyr/week24-mon.png"),
      Lesson("Week 24 (Thursday)", "The journey continues.", "Consistency is your strength. Your health is a long-term investment.", "Set one new health goal for the next 6 months.", "https://i.ibb.co/XZwqqBkc/week24-thurs.png"),
    ],
    secondHalfQuiz: [
      QuizQuestion("Why is it helpful to remove (skim) excess oil from the top of stews?", ["A) It makes the food cook faster", "B) It can reduce calories by about 200 per meal", "C) Oil has zero calories", "D) It changes the color of the food"], 1),
      QuizQuestion("What is the main benefit of cooking meals at home more often?", ["A) You have no control over ingredients", "B) Home meals are always more expensive", "C) You control the salt, sugar, and oil levels", "D) Restaurant meals are always healthier"], 2),
      QuizQuestion("Why is this called a 'new lifestyle' rather than a 'diet'?", ["A) The changes are temporary", "B) You should stop once you lose weight", "C) Consistent habits support long-term health", "D) You no longer need to pay attention to food"], 2),
    ],
    taskTitle: "Monthly Project (Week 21-24)",
    taskDescription: "You’ve made it! Choose one habit you loved and share your success via Photo or Voice Note.",
  ),
];

// --- UI SCREENS ---

class MonthListScreen extends StatelessWidget {
  const MonthListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expert Validation')),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.teal[800], borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Welcome, Expert Validator", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 8),
                const Text(
                  "Please rate each content section, sets of biweekly question, and monthly tasks. Details of the rating scale can be found below",
                  style: TextStyle(color: Colors.white70),
                ),
                const Divider(color: Colors.white30, height: 20),
                const Text("Grading Scale:", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const Text("1 = Unclear / Unrelated", style: TextStyle(color: Colors.white)),
                const Text("4 = Very Clear / Highly Related", style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: appData.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(appData[index].monthTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => MonthDetailScreen(month: appData[index]))),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MonthDetailScreen extends StatefulWidget {
  final MonthData month;
  const MonthDetailScreen({super.key, required this.month});

  @override
  State<MonthDetailScreen> createState() => _MonthDetailScreenState();
}

class _MonthDetailScreenState extends State<MonthDetailScreen> {
  final Map<String, int> ratings = {};

  Widget _buildRatingRow(String key) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 8, bottom: 4),
          child: Text("Rate", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey, fontSize: 13)),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (index) {
            int score = index + 1;
            bool isSelected = ratings[key] == score;
            return ChoiceChip(
              label: Text("$score"),
              selected: isSelected,
              onSelected: (val) => setState(() => ratings[key] = score),
              selectedColor: Colors.teal,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
            );
          }),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.month.monthTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _partHeader(widget.month.part1Title),
            ...widget.month.firstHalfLessons.map((l) => _buildLessonCard(l)),
            _buildQuizBox(widget.month.firstHalfQuiz, "${widget.month.monthTitle} Quiz 1"),
            
            _partHeader(widget.month.part2Title),
            ...widget.month.secondHalfLessons.map((l) => _buildLessonCard(l)),
            _buildQuizBox(widget.month.secondHalfQuiz, "${widget.month.monthTitle} Quiz 2"),
            
            _partHeader("Monthly Task"),
            _buildTaskBox(),

            const Divider(height: 50, thickness: 2),
            const Text("OVERALL QUALITATIVE FEEDBACK", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
            const SizedBox(height: 15),
            const TextField(
              decoration: InputDecoration(labelText: "Key Strengths", border: OutlineInputBorder(), hintText: "What was done well this month?"),
              maxLines: 3,
            ),
            const SizedBox(height: 15),
            const TextField(
              decoration: InputDecoration(labelText: "Areas of Improvement", border: OutlineInputBorder(), hintText: "What needs to be fixed or clarified?"),
              maxLines: 3,
            ),
            
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 60), backgroundColor: Colors.teal, foregroundColor: Colors.white),
              onPressed: () => Navigator.pop(context),
              child: const Text("Save & Exit Month", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _partHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal)),
    );
  }

  Widget _buildLessonCard(Lesson lesson) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.black,
            constraints: const BoxConstraints(maxHeight: 450),
            width: double.infinity,
            child: Image.network(lesson.imageUrl, fit: BoxFit.contain),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
                const SizedBox(height: 12),
                _richText("Hook", lesson.hook),
                _richText("Content", lesson.content),
                _richText("Power Move", lesson.powerMove),
                const Divider(),
                _buildRatingRow(lesson.title),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _richText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black, fontSize: 15, height: 1.4),
          children: [
            TextSpan(text: "$label: ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizBox(List<QuizQuestion> questions, String key) {
    return Card(
      color: Colors.amber[50],
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Bi-weekly Questions Set", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 10),
            ...questions.map((q) => Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Q: ${q.question}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...List.generate(q.options.length, (i) {
                    bool correct = i == q.correctIndex;
                    return Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.only(bottom: 6),
                      decoration: BoxDecoration(
                        color: correct ? Colors.green[100] : Colors.white,
                        border: Border.all(color: correct ? Colors.green : Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: Text(q.options[i])),
                          if (correct) const Icon(Icons.check_circle, size: 18, color: Colors.green),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            )),
            const Divider(),
            _buildRatingRow(key),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskBox() {
    return Card(
      color: Colors.blue[50],
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.month.taskTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 8),
            Text(widget.month.taskDescription, style: const TextStyle(fontSize: 15, height: 1.4)),
            const Divider(),
            _buildRatingRow(widget.month.taskTitle),
          ],
        ),
      ),
    );
  }
}