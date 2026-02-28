import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: PilotDashboard(),
      debugShowCheckedModeBanner: false,
    ));

class PilotDashboard extends StatelessWidget {
  final List<String> months = [
    "Month 1 (Week 1-4)",
    "Month 2 (Week 5-8)",
    "Month 3 (Week 9-12)",
    "Month 4 (Week 13-16)",
    "Month 5 (Week 17-20)",
    "Month 6 (Week 21-24)"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expert Content Validation")),
      body: ListView.builder(
        itemCount: months.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text("${index + 1}")),
              title: Text(months[index]),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MonthDetailScreen(monthIndex: index + 1)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class MonthDetailScreen extends StatelessWidget {
  final int monthIndex;
  const MonthDetailScreen({super.key, required this.monthIndex});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Month $monthIndex Validation"),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: "Health Messages"),
              Tab(text: "Biweekly Quiz"),
              Tab(text: "Monthly Task"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            WeeklyUnitsTab(month: monthIndex),
            BiWeeklyQuizTab(month: monthIndex),
            MonthlyTaskTab(month: monthIndex),
          ],
        ),
      ),
    );
  }
}

class WeeklyUnitsTab extends StatelessWidget {
  final int month;
  const WeeklyUnitsTab({super.key, required this.month});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> lessons = getWeeklyData(month);
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lessons.length,
      itemBuilder: (context, index) {
        var lesson = lessons[index];
        return Column(
          children: [
            Card(
              clipBehavior: Clip.antiAlias,
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.green[800],
                    width: double.infinity,
                    child: Text(lesson['hook']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  if (lesson['img'] != null && lesson['img']!.isNotEmpty)
                    Image.network(
                      lesson['img']!,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const SizedBox(
                        height: 100,
                        child: Center(child: Icon(Icons.broken_image, color: Colors.grey)),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("CONTENT:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 5),
                        Text(lesson['content']!, style: const TextStyle(fontSize: 15, height: 1.4)),
                        const Divider(height: 30),
                        const Text("POWER MOVE:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange, fontSize: 12)),
                        const SizedBox(height: 5),
                        Text(lesson['power']!, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _ratingSection("Message ${index + 1}"),
            const SizedBox(height: 30),
          ],
        );
      },
    );
  }
}

class BiWeeklyQuizTab extends StatelessWidget {
  final int month;
  const BiWeeklyQuizTab({super.key, required this.month});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> quizzes = getQuizData(month);
    if (quizzes.isEmpty) return const Center(child: Text("No quizzes for this month."));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: quizzes.length,
      itemBuilder: (context, index) {
        var quiz = quizzes[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(quiz['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 15),
            ...(quiz['questions'] as List).map((q) => Card(
              margin: const EdgeInsets.only(bottom: 15),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(q['q'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 10),
                    // Check for correct answer and highlight it
                    ...(q['options'] as List).asMap().entries.map((entry) {
                      int optIndex = entry.key;
                      String optText = entry.value;
                      bool isCorrect = q['correct'] == optIndex;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isCorrect ? Colors.green.withOpacity(0.15) : Colors.transparent,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: isCorrect ? Colors.green : Colors.transparent),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.circle_outlined,
                              color: isCorrect ? Colors.green : Colors.grey,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                optText,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isCorrect ? FontWeight.bold : FontWeight.normal,
                                  color: isCorrect ? Colors.green[800] : Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            )).toList(),
            _ratingSection("Quiz ${index + 1}"),
            const Divider(height: 50, thickness: 2),
          ],
        );
      },
    );
  }
}

class MonthlyTaskTab extends StatelessWidget {
  final int month;
  const MonthlyTaskTab({super.key, required this.month});

  @override
  Widget build(BuildContext context) {
    var task = getMonthlyTask(month);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Icon(Icons.stars, size: 60, color: Colors.orange),
          const SizedBox(height: 20),
          Text(task['title']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Text(task['desc']!, style: const TextStyle(fontSize: 16, height: 1.5), textAlign: TextAlign.left),
          const SizedBox(height: 40),
          _ratingSection("Monthly Task"),
        ],
      ),
    );
  }
}

Widget _ratingSection(String label) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
    child: Column(
      children: [
        Text("Expert I-CVI Rating for $label", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [1, 2, 3, 4].map((i) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ActionChip(
              label: Text("$i"), 
              backgroundColor: Colors.white,
              onPressed: () {
                // Future integration: Save rating to database here
              },
            ),
          )).toList(),
        ),
      ],
    ),
  );
}

// --- DATA ENGINE: ALL 6 MONTHS LOADED WITH IMAGES ---

List<Map<String, String>> getWeeklyData(int month) {
  switch (month) {
    case 1:
      return [
        {"hook": "Welcome to your health journey!", "content": "Weight is just a number; health is a feeling. Instead of 'dieting,' we are focusing on 'nourishing.' Improving your nutrition today lowers your risk of complications (like BP and Sugar issues) later.", "power": "Commit to using this app daily for just 2 minutes.", "img": "https://i.ibb.co/s9wt7XvJ/week1-mon.png"},
        {"hook": "Slow progress is still progress.", "content": "Rapid weight loss often comes back. Losing just 0.5kg to 1kg a week is the 'Gold Standard.' It gives your skin and metabolism time to adjust.", "power": "Notice this: many fast weight loss promises online come from sellers or untrained people. Real change takes time. How many came to mind? No need to say—we know.", "img": "https://i.ibb.co/cKsrffxz/week1-thurs.png"},
        {"hook": "Is your phone battery full?", "content": "Food is fuel. Just like you don't charge a phone that's at 100%, you don't need to eat if you aren't hungry. Listen to your body’s 'battery' level.", "power": "Pause before your next meal. Are you actually hungry?", "img": "https://i.ibb.co/Mk94s9L4/week2-mon.png"},
        {"hook": "The Energy Equation", "content": "To lose weight, we need to use more energy than we take in. You don't need math—just focus on choosing foods that fill you up without 'overloading' the system.", "power": "Swap one fried item today for something boiled or grilled.", "img": "https://i.ibb.co/Fb4PysLX/week2-thurs.png"},
        {"hook": "The 'Ideal' Nigerian Plate.", "content": "Most Nigerian plates are 70% carbs (Rice/Eba). Let's flip it! Aim for 40-50% Carbs with more vegetables and protein. This is the secret to staying full while losing weight.", "power": "Fill half your dinner plate with greens (ewedu/ayoyo, pumpkin leaves, water leaves, bitter leaves, green, soko leaves, or baobab leaves etc.) today.", "img": "https://i.ibb.co/Zp1tL3q3/week3-mon.png"},
        {"hook": "Fiber is your secret weapon.", "content": "Vegetables are high in fiber. Fiber acts like a broom in your gut, slowing down sugar absorption and keeping you full for hours.", "power": "Add one extra handful of vegetables to your lunch today.", "img": "https://i.ibb.co/JRK8qYFX/week3-thurs.png"},
        {"hook": "Forget the kitchen scale!", "content": "Your hand is the only measuring tool you need. Use your closed fist to measure your portion of Rice, Yam, or Eba. It’s the perfect size for your stomach.", "power": "Measure your dinner portion using your fist. Is it bigger than you thought?", "img": "https://i.ibb.co/rR9c3wF4/week4-mon.png"},
        {"hook": "Protein Power", "content": "Protein (Fish, Chicken, Beans, Eggs) keeps your muscles strong. Your serving should be the size of your open palm (excluding fingers)", "power": "Ensure you have a palm-sized protein at every main meal today. If you’ve been eating less, start now!", "img": "https://i.ibb.co/x8D84FKP/week4-thurs.png"},
      ];
    case 2:
      return [
        {"hook": "What is 'Real Food'?", "content": "'Living Foods' are those that haven't been changed much by factories—think yams, beans, and fresh fish. They contain the vitamins your body needs to burn fat.", "power": "Buy one local fresh fruit or vegetable you haven't eaten in a while.", "img": "https://i.ibb.co/chbG4dZm/week5-mon.jpg"},
        {"hook": "Processing Matters.", "content": "The more a food is 'processed' (crushed, bleached, sugared), the faster it turns into fat in your body. Try to eat food in its most natural form possible.", "power": "Go for a boiled egg over a meat pie, or tiger nut over a chin-chin today.", "img": "https://i.ibb.co/Zp95RHph/week5-thurs.jpg"},
        {"hook": "Spotting Ultra-Processed Foods.", "content": "Ultra-processed foods (UPFs) like instant noodles or packaged biscuits are designed to be 'addictive.' They trick your brain into eating more than you need.", "power": "Read the back of a snack pack. Can you pronounce all the ingredients?", "img": "https://i.ibb.co/gLq4YmDG/week6-mon.jpg"},
        {"hook": "The Ingredients rule.", "content": "The more ingredients a food has—especially ones you wouldn’t normally find in your kitchen—the more likely it is ultra-processed. These foods often contain hidden 'empty' calories that can slow weight loss.", "power": "Try to have a 'Whole Food Day' today—nothing from a colorful wrapper!", "img": "https://i.ibb.co/CpG9ZmLL/week6-thurs.jpg"},
        {"hook": "Stop drinking your calories.", "content": "Soft drinks and 'Malt' drinks are liquid sugar. They don't make you feel full, so you end up eating a meal on top of those 10 cubes of sugar.", "power": "Swap your soda for water, plain Zobo or tiger nut drink today.", "img": "https://i.ibb.co/60MzHY1S/week7-mon.jpg"},
        {"hook": "The Sugar Trap.", "content": "High sugar intake causes 'Belly Fat.' Even 'Fruit Juices' in packs are often just sugar water. The best way to eat fruit is to actually eat the fruit, not drink it.", "power": "Eat an orange instead of drinking orange juice today.", "img": "https://i.ibb.co/Nd6kXXbb/week7-thurs.jpg"},
        {"hook": "Smart Snacking.", "content": "Snacks aren't the enemy—the type of snack is. Avoid 'Chin-chin' or buns, which are fried dough. These are 'calorie bombs.'", "power": "Choose 10-12 roasted groundnuts or a garden egg as your snack today.", "img": "https://i.ibb.co/dwyCDxkK/week8-mon.jpg"},
        {"hook": "The Hunger Gap.", "content": "If you get hungry between lunch and dinner, it's okay to eat! Just keep it light so you don't ruin your appetite for a healthy dinner.", "power": "Have a glass of water first when you feel 'snacky'—you might just be thirsty.", "img": "https://i.ibb.co/PyczHd1/week8-thurs.jpg"},
      ];
    case 3:
      return [
        {"hook": "Movement isn't a punishment.", "content": "You don't necessarily need a gym. 'Physical Activity' is just moving your body. Walking to the bus stop or taking the stairs counts as 'Exercise.'", "power": "Try jogging in place—or using the stairs if you see them", "img": "https://i.ibb.co/Y4vBBrVs/week9-mon.png"},
        {"hook": "The 10-Minute Rule", "content": "Can't do 30 minutes of exercise? Do 10 minutes three times. It has the same heart-health benefits. Brisk walking is 'Soft Work' for your heart!", "power": "Walk briskly for 10 minutes after your lunch today.", "img": "https://i.ibb.co/Qvr2s9d7/week9-thurs.png"},
        {"hook": "The Danger of Sitting.", "content": "Sitting for too long 'turns off' your fat-burning enzymes. Even if you walk later, sitting all day is risky.", "power": "Stand up and stretch for 1–2 minutes every 30–60 minutes to keep your metabolism active", "img": "https://i.ibb.co/wZq7G0q4/week10-mon.png"},
        {"hook": "Active Commuting", "content": "Most young people move alot but in buses & cars! Frame your daily commute as your 'Health Time.' Dropping one bus stop early adds vital steps to your day.", "power": "Drop one stop early or park further away and walk the rest", "img": "https://i.ibb.co/7NLXZ4cq/week10-thurs.png"},
        {"hook": "Steps to Success.", "content": "Increasing your steps is the easiest way to burn extra energy. You don't need a tracker; just aim to walk a bit more than you did yesterday.", "power": "Walk for 15 minutes this evening while listening to music.", "img": "https://i.ibb.co/p6d5LLXb/week11-mon.png"},
        {"hook": "The 'Brisk' Factor.", "content": "To count as 'moderate activity,' you should be walking fast enough that you can still talk, but you can’t sing. That’s the 'fat-burning zone.'", "power": "Try a 'Brisk Walk' today—move like you’re late for an appointment!", "img": "https://i.ibb.co/RGpTvB8V/week11-thurs.png"},
        {"hook": "Muscle: Your Internal Engine.", "content": "Muscle burns more calories than fat, even when you are sleeping. Doing simple bodyweight moves helps keep your metabolism high.", "power": "Pick one: 10 mini squats, 10 calf raises, or 10 wall push-ups while waiting for food or before your bath.", "img": "https://i.ibb.co/dw8SyZXp/week12-mon.png"},
        {"hook": "The IPAQ Goal.", "content": "Public health experts suggest 150 minutes of moderate activity a week. That’s just 22 minutes a day. You’ve got this!", "power": "Total up your active minutes today. Did you hit 20?", "img": "https://i.ibb.co/JRDtjjpr/week12-thurs.png"},
      ];
    case 4:
      return [
        {"hook": "Are you actually hungry?", "content": "We often eat because we are stressed, bored, or tired. This is called emotional eating. Real hunger grows slowly, while 'head hunger' comes suddenly.", "power": "Next time you crave a snack, drink water and wait 10 minutes.", "img": "https://i.ibb.co/NnmQqt5y/week13-mon.png"},
        {"hook": "Mindful bites.", "content": "It takes about 20 minutes for your brain to know your stomach is full. When you eat too fast, you eat more than you need. Slow down and enjoy the food.", "power": "Put your spoon down between every bite of dinner tonight.", "img": "https://i.ibb.co/F46mrRc8/week13-thurs.png"},
        {"hook": "Navigating the Owanbe.", "content": "Nigerian parties are beautiful but often full of oil and sugar. You can still enjoy them. Pick one 'treat' and fill the rest of your plate with protein and salad.", "power": "If you’re at a party, skip the small chops and go straight for the main meal—sensibly.", "img": "https://i.ibb.co/wFZTqxPN/week14-mon.png"},
        {"hook": "Social pressure.", "content": "It’s okay to say 'No' to a second serving. Your health is more important than pleasing the host. 'I’m full, thank you' is a powerful sentence.", "power": "Practice saying 'No' to an extra portion today.", "img": "https://i.ibb.co/gbPcdJbQ/week14-thurs.png"},
        {"hook": "Reading the fine print.", "content": "Food labels can be tricky. Sugar is often hidden under names like 'sucrose' or 'corn syrup.' Don’t be fooled by healthy-looking packaging.", "power": "Find 'sugar' on a food label today. Where does it appear on the list?", "img": "https://i.ibb.co/LXzzj5fP/week15-mon.png"},
        {"hook": "The 'light' myth.", "content": "'Diet' or 'light' foods often add more salt or thickeners to replace fat. Real food doesn’t need a 'light' label.", "power": "Compare two brands of the same snack. Choose the one with fewer, familiar ingredients.", "img": "https://i.ibb.co/FkD60L92/week15-thurs.png"},
        {"hook": "Sleep and your waistline.", "content": "When you don’t sleep enough, your body releases hunger hormones. This makes you crave sugar and bread the next day to stay awake.", "power": "Aim for at least 7 hours of sleep tonight to protect your progress.", "img": "https://i.ibb.co/99SwnfMm/week16-mon.png"},
        {"hook": "Stress and fat.", "content": "Stress releases cortisol, a hormone that encourages fat storage around the belly. Managing stress works better than stress eating.", "power": "Take 5 deep breaths before you start your workday today.", "img": "https://i.ibb.co/sp2JXXvH/week16-thurs.png"},
      ];
    case 5:
      return [
        {"hook": "Alcohol’s hidden calories.", "content": "One bottle of beer has about 150–200 calories—that’s like eating 3 puff-puff balls. It adds up fast! Beer is also rarely taken alone and is often paired with fatty foods, adding even more calories.", "power": "Count your drinks last week. Zero? Reward yourself with boiled fish! Had some? Try halving it next week.", "img": "https://i.ibb.co/bRPTp6sT/week17-mon.png"},
        {"hook": "The fat-burning pause.", "content": "When you drink alcohol, your body stops burning fat so it can process alcohol first. Alcohol literally pauses weight loss.", "power": "Have at least 3 drink-free days this week.", "img": "https://i.ibb.co/93BVpkJn/week17-thurs.png"},
        {"hook": "What is a 'standard drink'?", "content": "One standard drink is a small glass of wine, one shot of gin, or 330ml of beer. Most 'large' bottles in Nigeria count as two servings.", "power": "Measure your drink tonight. Are you pouring a double?", "img": "https://i.ibb.co/bM02Fww3/week18-mon.png"},
        {"hook": "Alcohol and your liver.", "content": "Your liver is your main fat-burner. Keeping it healthy by reducing alcohol makes weight loss much easier.", "power": "Swap your beer for a Chapman made with soda water and fresh lime.", "img": "https://i.ibb.co/nqPyj5Bs/week18-thurs.png"},
        {"hook": "Tobacco and your heart.", "content": "Smoking damages blood vessels and makes it harder for your heart to pump. This makes physical activity feel more tiring and difficult.", "power": "Think of one time smoking stopped you—or someone you know—from being active.", "img": "https://i.ibb.co/whmskFT7/week19-mon.png"},
        {"hook": "Smoking and belly fat.", "content": "Smokers often have more 'internal fat' around the organs than non-smokers, even if they look thin.", "power": "Can you manage just 1–2 cigarettes this week? Every cigarette less counts.", "img": "https://i.ibb.co/RkVcJQGg/week19-thurs.png"},
        {"hook": "Identify your triggers.", "content": "Do you smoke when stressed? With coffee? After meals? Knowing your trigger is the first step to breaking the habit.", "power": "When a craving hits, drink a glass of ice-cold water instead.", "img": "https://i.ibb.co/bfgCsyw/week20-mon.png"},
        {"hook": "The benefits of quitting.", "content": "Within weeks of reducing or quitting tobacco, your lung capacity improves. Daily activities start to feel easier.", "power": "Spend the money you would have used for tobacco on a healthy fruit snack.", "img": "https://i.ibb.co/S7GyVFHt/week20-thurs.png"},
      ];
    case 6:
      return [
        {"hook": "Hitting a plateau.", "content": "Sometimes the scale stops moving—and that’s normal. Your body may just be adjusting. Keep the habits; progress will follow.", "power": "Measure your waist with a string. Is it smaller even if the scale hasn’t changed?", "img": "https://i.ibb.co/YB8VqP07/week21-mon.png"},
        {"hook": "Non-scale victories.", "content": "Better-fitting clothes, easier breathing, and more energy are wins the scale can’t show.", "power": "Write down one thing that feels easier now than it did in Week 1.", "img": "https://i.ibb.co/wFc2Rynt/week21-thurs.png"},
        {"hook": "Screens off, forks up.", "content": "Eating while watching TV or scrolling on your phone can make you eat about 20% more because you miss fullness signals.", "power": "Eat your lunch today with no phone and no TV.", "img": "https://i.ibb.co/SDSV2Xqt/week22-mon.png"},
        {"hook": "The power of savoring.", "content": "When you slow down and notice flavors and textures, your brain feels more satisfied with less food.", "power": "Try to name 3 different flavors in your dinner tonight.", "img": "https://i.ibb.co/v4W6L8hn/week22-thurs.png"},
        {"hook": "The oil factor.", "content": "Many Nigerian stews are heavy in oil. Just one tablespoon of oil has about 120 calories. Removing excess oil can save hundreds of calories.", "power": "Use a spoon to skim excess red oil from the top of your stew.", "img": "https://i.ibb.co/GfmXP6bP/week23-mon.png"},
        {"hook": "Cooking as self-care.", "content": "When you cook at home, you control the salt, sugar, and oil. Restaurant meals are usually much higher in calories.", "power": "Prepare 3 home-cooked meals this weekend for the coming week.", "img": "https://i.ibb.co/ynHfDMdb/week23-thurs.png"},
        {"hook": "This is the new normal.", "content": "You haven’t finished a diet—you’ve started a lifestyle. Look at how far you’ve come. Consistency is your strength.", "power": "Write down 3 healthy habits you’re proud of starting.", "img": "https://i.ibb.co/VYgfx9hZ/week24-mon.png"},
        {"hook": "The journey continues.", "content": "You now have the tools. Keep using the Plate Model and the Fist Rule. Your health is a long-term investment.", "power": "Set one new health goal for the next 6 months.", "img": "https://i.ibb.co/6JDfXnCC/week24-thurs.png"},
      ];
    default:
      return [];
  }
}

List<Map<String, dynamic>> getQuizData(int month) {
  switch (month) {
    case 1:
      return [
        {"title": "Bi-weekly Question (Week 1 and 2)", "questions": [
          {"q": "What is the 'Gold Standard' for healthy, lasting weight loss?", "options": ["A) Losing 5kg every week", "B) Losing 0.5kg to 1kg a week", "C) No weight loss unless it happens daily", "D) Using only detox teas"], "correct": 1},
          {"q": "When should you ideally eat according to the 'Phone Battery' rule?", "options": ["A) Whenever food is available", "B) Only when your hunger levels are low (battery draining)", "C) Every 2 hours", "D) Only once a day"], "correct": 1},
          {"q": "What is a simple 'Energy Equation' swap to help lose weight?", "options": ["A) Adding more oil to rice", "B) Skipping breakfast and doubling dinner", "C) Swapping one fried item for something boiled or grilled", "D) Drinking malt instead of water"], "correct": 2}
        ]},
        {"title": "Bi-weekly question (Week 3-4)", "questions": [
          {"q": "To stay full, what should nearly half (50%) of your Nigerian plate consist of?", "options": ["A) Rice or Yam", "B) Meat and Fish", "C) Vegetables (Fiber)", "D) Stew oil and sauces"], "correct": 2},
          {"q": "How should you measure your portion of Swallow or Rice using the 'Fist Rule'?", "options": ["A) Two open palms", "B) Size of your closed fist", "C) Fill the entire plate", "D) Use a plastic party bowl"], "correct": 1},
          {"q": "How large should your protein serving (Fish/Chicken/Meat) be?", "options": ["A) The size of your open palm", "B) The size of your thumb", "C) Three large pieces", "D) Half a chicken"], "correct": 0}
        ]}
      ];
    case 2:
      return [
        {"title": "Bi-weekly Question (Week 5 & 6)", "questions": [
          {"q": "Why is choosing fresh beans or fish specifically labeled as a strategy for weight loss?", "options": ["A) These foods are lower in salt than any packaged snack.", "B) They contain the specific vitamins your body needs to effectively burn fat.", "C) They are easier to cook than Ultra-processed instant noodles.", "D) They take longer to digest, causing the body to work harder."], "correct": 3},
          {"q": "What happens inside your body when you eat highly processed foods (crushed, bleached, or sugared)?", "options": ["A) It stays in your stomach longer.", "B) It turns into vitamins more quickly.", "C) It is absorbed faster, often causing blood sugar increase and quicker fat storage.", "D) It loses all its calories."], "correct": 2},
          {"q": "Why should you be wary of snacks containing many unfamiliar, chemical-sounding ingredients?", "options": ["A) It means the food is packed with vitamins.", "B) They are Ultra-Processed Foods that stall weight loss.", "C) It means it is packed with extra nutrients.", "D) Long lists mean the food keeps you full longer."], "correct": 1}
        ]},
        {"title": "Bi-weekly questions (Week 7 & 8)", "questions": [
          {"q": "Why are soft drinks and Malt drinks often called 'Liquid Sugar'?", "options": ["A) They make you feel too full to eat.", "B) They have high sugar but don't make you feel full.", "C) They are made from 100% fresh fruit.", "D) They help burn belly fat."], "correct": 1},
          {"q": "You feel hungry between lunch and dinner; what should you try first?", "options": ["A) Buy a bag of Chin-chin immediately.", "B) Drink water, as you might actually be thirsty.", "C) Skip your next meal entirely.", "D) Drink a pack of fruit juice for energy."], "correct": 1},
          {"q": "Why are snacks like cake and buns specifically called 'Calorie Bombs'?", "options": ["A) They provide an explosion of vitamins.", "B) They provide high calories with very little nutritional value.", "C) They are the best choice for fatigue.", "D) They are healthy energy for exercise."], "correct": 1}
        ]}
      ];
    case 3:
      return [
        {"title": "Bi-weekly Questions (Week 9 & 10)", "questions": [
          {"q": "What does the '10-Minute Rule' suggest for busy days?", "options": ["A) Skip exercise entirely", "B) 10 mins of brisk movement 3 times a day is effective", "C) Only gym workouts count", "D) 10 mins is too short"], "correct": 1},
          {"q": "Why is sitting for long periods risky for your progress?", "options": ["A) It makes you sleepier", "B) It 'turns off' your fat-burning enzymes", "C) It only matters if you don't walk later", "D) It increases height"], "correct": 1},
          {"q": "What is an example of 'Active Commuting' in the city?", "options": ["A) Taking a taxi to the door", "B) Dropping one bus stop early and walking", "C) Sitting in traffic", "D) Driving a manual car"], "correct": 1}
        ]},
        {"title": "Bi-weekly Questions (Week 11 & 12)", "questions": [
          {"q": "What is the 'Talk Test' for your fat-burning zone?", "options": ["A) You can sing while walking", "B) You are too breathless to speak", "C) You can talk, but you're moving too fast to sing", "D) Silence is required"], "correct": 2},
          {"q": "Why is building muscle (like squats) beneficial even at rest?", "options": ["A) Muscle burns more calories than fat tissue at rest", "B) Muscle makes you weigh less", "C) Muscle stops hunger", "D) Muscle turns into water"], "correct": 0},
          {"q": "What is the weekly moderate activity goal for a healthy heart?", "options": ["A) 60 minutes", "B) 150 minutes (22 mins/day)", "C) 1,000 minutes", "D) 10 minutes on Sundays"], "correct": 1}
        ]}
      ];
    case 4:
      return [
        {"title": "Bi-weekly Questions (Week 13 & 14)", "questions": [
          {"q": "What is a key difference between 'Real' and 'Head' (Emotional) Hunger?", "options": ["A) Head hunger grows slowly", "B) Real hunger comes on suddenly", "C) Real hunger grows slowly; Head hunger comes suddenly", "D) No difference"], "correct": 2},
          {"q": "Why put your spoon down between bites?", "options": ["A) To prevent food being hot", "B) It gives the brain 20 mins to receive the 'full' signal", "C) Formal dining rule", "D) Makes portion look bigger"], "correct": 1},
          {"q": "How should you handle 'Social Pressure' for extra helpings at an Owanbe?", "options": ["A) Accept it to be polite", "B) Say 'I am full, thank you'—it's a health tool", "C) Hide food in a napkin", "D) Leave immediately"], "correct": 1}
        ]},
        {"title": "Bi-weekly Questions (Week 15 & 16)", "questions": [
          {"q": "Why be wary of 'Diet' or 'Light' food labels?", "options": ["A) Always the healthiest", "B) Often add salt/thickeners to replace fat taste", "C) Zero calories", "D) Only for athletes"], "correct": 1},
          {"q": "How does getting less than 7 hours of sleep affect appetite?", "options": ["A) Want more vegetables", "B) Releases hormones for sugar/bread cravings", "C) Burns more fat", "D) No effect"], "correct": 1},
          {"q": "What effect does 'Cortisol' (stress hormone) have on the body?", "options": ["A) Helps sleep", "B) Encourages fat storage around the belly", "C) Instant weight loss", "D) Strengthens muscles"], "correct": 1}
        ]}
      ];
    case 5:
      return [
        {"title": "Bi-weekly Questions (Week 17 & 18)", "questions": [
          {"q": "How many calories are in one bottle of beer?", "options": ["A) Zero", "B) 50", "C) 150-200 (like 3 puff-puffs)", "D) 1,000"], "correct": 2},
          {"q": "What happens to fat burning when you drink alcohol?", "options": ["A) Speeds up", "B) Pauses as body prioritizes the alcohol", "C) Turns alcohol to muscle", "D) No effect"], "correct": 1}
        ]},
        {"title": "Bi-weekly Question (Week 19 & 20)", "questions": [
          {"q": "Why do smokers often have more 'Internal Fat' even if thin?", "options": ["A) Tobacco stores fat around vital organs", "B) Smoking replaces food", "C) Tobacco has hidden sugar", "D) Lack of sleep"], "correct": 0},
          {"q": "What is the first step to breaking a habit or craving?", "options": ["A) Hiding it", "B) Identifying your 'Triggers'", "C) Having 'one last time' daily", "D) Buying more to get tired of it"], "correct": 1}
        ]}
      ];
    case 6:
      return [
        {"title": "Bi-weekly Question (Week 21 & 22)", "questions": [
          {"q": "Weight loss has slowed down or the scale stopped moving. What does this mean?", "options": ["A) Your body is adjusting; this is a normal plateau", "B) The program is not working", "C) You should stop your healthy habits", "D) You must skip meals to lose weight"], "correct": 0},
          {"q": "Which of the following is an example of a 'Non-Scale Victory'?", "options": ["A) Weighing yourself every hour", "B) Clothes fitting better or breathing feeling easier", "C) Eating less than everyone else", "D) Avoiding all carbohydrates"], "correct": 1},
          {"q": "Why avoid eating while watching TV or using your phone?", "options": ["A) It makes food taste worse", "B) It causes you to eat ~20% more due to distraction", "C) It slows down digestion completely", "D) It prevents your body from absorbing nutrients"], "correct": 1}
        ]},
        {"title": "Bi-weekly questions (weeks 23 & 24)", "questions": [
          {"q": "Why is it helpful to remove (skim) excess oil from the top of stews?", "options": ["A) It makes the food cook faster", "B) It can reduce calories by about 200 per meal", "C) Oil has zero calories", "D) It changes the color of the food"], "correct": 1},
          {"q": "What is the main benefit of cooking meals at home more often?", "options": ["A) You have no control over ingredients", "B) Home meals are always more expensive", "C) You control the salt, sugar, and oil levels", "D) Restaurant meals are always healthier"], "correct": 2},
          {"q": "Why is this called a 'new lifestyle' rather than a 'diet'?", "options": ["A) The changes are temporary", "B) You should stop once you lose weight", "C) Consistent habits support long-term health", "D) You no longer need to pay attention to food"], "correct": 2}
        ]}
      ];
    default:
      return [];
  }
}

Map<String, String> getMonthlyTask(int month) {
  switch (month) {
    case 1:
      return {"title": "The 'Hand-Measured' Plate", "desc": "Take a photo of your dinner. Use your fist to show the portion of carbs (Rice/Swallow) and your palm to show your protein. Ensure half the plate is covered in greens."};
    case 2:
      return {"title": "The Sugar-Free Swap", "desc": "Take a clear photo of your meal served with a fruit and/or glass of water instead of a soft drink.\n\nAfterwards, send us a short voice note answering:\n1. How difficult/easy was it to pick water over carbonated drinks?\n2. Did you feel less heavy or bloated?\n3. What was your secret to staying disciplined?"};
    case 3:
      return {"title": "The 10-Minute Brisk Walk", "desc": "Record a 30-second video of yourself walking briskly or doing your 10 mini-squats. Tell us how you felt afterward."};
    case 4:
      return {"title": "The Ingredient Detective", "desc": "Take a photo of the 'Ingredients List' on a snack you usually eat. Circle the sugar or any ingredient you can't pronounce. What's your judgement, is it an ultra-processed food?"};
    case 5:
      return {"title": "Letter to Yourself", "desc": "We presume this is an alcohol- and smoke-free month for you. Write a short love letter to yourself or someone you care about. Tell them why it’s important to quit smoking and limit alcohol intake, and share one simple tip to help them stay on track."};
    case 6:
      return {"title": "Your New Lifestyle", "desc": "You’ve made it! This final month is about the one change you’ve mastered so well it is now part of who you are.\n\nChoose one habit you loved from the program and share your success via Photo, Voice Note, or a Text Reflection of how this habit makes you feel."};
    default:
      return {"title": "Task", "desc": "Reflect on this month's journey."};
  }
}