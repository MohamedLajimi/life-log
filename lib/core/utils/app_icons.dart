import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class AppIcons {
  static const Map<String, IconData> icons = {
    // ── Mood & Mental Health ───────  ───────────────────────────────────────
    'm_mood': Icons.mood,
    'm_self_improvement': Icons.self_improvement, // meditation
    'm_spa': Icons.spa, // relaxation/mindfulness
    'm_psychology': Icons.psychology, // mental/brain
    // ── Sleep & Rest ──────────────────────────────────────────────────────
    'm_bed': Icons.bed,
    'c_moon': CupertinoIcons.moon_fill,

    // ── Fitness & Movement ────────────────────────────────────────────────
    'm_fitness_center': Icons.fitness_center, // gym/weights
    'm_directions_run': Icons.directions_run, // running
    'm_directions_bike': Icons.directions_bike, // cycling
    'm_directions_walk': Icons.directions_walk, // walking/steps
    'm_hiking': Icons.hiking, // outdoors/hiking
    'm_pool': Icons.pool, // swimming
    'm_sports_martial_arts': Icons.sports_martial_arts, // martial arts/yoga
    // ── Sports ────────────────────────────────────────────────────────────
    'm_sports_soccer': Icons.sports_soccer, // football
    'm_sports_basketball': Icons.sports_basketball,
    'm_sports_tennis': Icons.sports_tennis,

    // ── Food & Drink ──────────────────────────────────────────────────────
    'm_restaurant': Icons.restaurant, // general food
    'm_lunch_dining': Icons.lunch_dining, // meal/burger
    'm_local_pizza': Icons.local_pizza, // fast food
    'm_coffee': Icons.coffee, // coffee/caffeine
    'c_drop': CupertinoIcons.drop_fill, // water/hydration
    'm_local_bar': Icons.local_bar, // alcohol/drinks
    'm_sports_bar': Icons.sports_bar, // beer
    'm_no_food': Icons.no_food, // fasting/skipping meals
    // ── Substances ────────────────────────────────────────────────────────
    'm_smoking': Icons.smoking_rooms, // cigarettes/smoking
    'm_medication': Icons.medication, // supplements/meds
    // ── Work & Productivity ───────────────────────────────────────────────
    'm_laptop': Icons.laptop, // work/remote work
    'm_school': Icons.school, // study/learning
    'm_edit_note': Icons.edit_note, // journaling/notes
    'm_task_alt': Icons.task_alt, // tasks/to-do
    'c_bolt': CupertinoIcons.bolt_fill, // energy/productivity
    // ── Health & Body ─────────────────────────────────────────────────────
    'm_favorite': Icons.favorite, // heart rate/health
    'm_monitor_heart': Icons.monitor_heart, // vitals
    'm_scale': Icons.scale, // weight
    'm_sick': Icons.sick, // illness
    'c_flame': CupertinoIcons.flame_fill, // calories/streak
    // ── Social & Relationships ────────────────────────────────────────────
    'm_chat': Icons.chat, // messaging
    'm_people': Icons.people, // social time/friends
    'm_family_restroom': Icons.family_restroom, // family time
    // ── Finance ───────────────────────────────────────────────────────────
    'c_money': CupertinoIcons.money_dollar,
    'm_savings': Icons.savings, // saving money
    // ── Lifestyle & Hobbies ───────────────────────────────────────────────
    'm_palette': Icons.palette, // creative/art
    'm_music_note': Icons.music_note, // music
    'c_book': CupertinoIcons.book_fill, // reading
    'm_tv': Icons.tv, // TV/streaming
    'm_smartphone': Icons.smartphone, // screen time
    'c_gamepad': CupertinoIcons.gamecontroller_fill, // gaming
    'c_headphones': CupertinoIcons.headphones, // podcasts/audio
    'c_camera': CupertinoIcons.camera_fill, // photography
    // ── Nature & Outdoors ─────────────────────────────────────────────────
    'c_sun': CupertinoIcons.sun_max_fill, // sunlight/outdoors
    'c_tree': CupertinoIcons.tree, // nature
    'c_snow': CupertinoIcons.snow, // cold/weather
    // ── Travel & Transport ────────────────────────────────────────────────
    'c_car': CupertinoIcons.car_detailed, // commute/driving
    'm_travel': Icons.airplanemode_active, // travel
    'm_train': Icons.train, // public transport
    // ── Misc ──────────────────────────────────────────────────────────────
    'c_clock': CupertinoIcons.clock_fill, // time tracking
    'c_cart': CupertinoIcons.cart_fill, // shopping
    'm_star': Icons.star, // rating/general
    'm_flag': Icons.flag, // goals/milestones
    'm_emoji_events': Icons.emoji_events, // achievements
    'm_pets': Icons.pets, // pets
    'm_child_care': Icons.child_care, // parenting/kids
    'm_volunteer': Icons.volunteer_activism, // gratitude/kindness
    'm_pray': Icons.front_hand, // prayer/spirituality
    'm_clean_hands': Icons.clean_hands, // hygiene/self-care
  };

  static List<String> get availableIcons => icons.keys.toList();
}
