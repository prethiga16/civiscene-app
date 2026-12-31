import 'package:flutter/material.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';

class _ScenarioItem {
  final IconData icon;
  final String title;
  final String category;
  final String problem;
  final List<String> options;
  final int correctIndex;
  final String appropriateAction;

  const _ScenarioItem({
    required this.icon,
    required this.title,
    required this.category,
    required this.problem,
    required this.options,
    required this.correctIndex,
    required this.appropriateAction,
  });
}

class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});

  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  static const List<String> _categories = [
    'All',
    'Traffic Rules',
    'Public Property',
    'Discrimination',
    'Voting',
    'Consumer Complaints',
    'Environment',
  ];

  static const List<_ScenarioItem> _scenarios = [
    // --- TRAFFIC RULES (5) ---
    _ScenarioItem(
      icon: Icons.two_wheeler_rounded,
      title: 'Riding Without a Helmet',
      category: 'Traffic Rules',
      problem:
          'A friend offers to give you a ride on a two-wheeler without a spare helmet.',
      options: [
        'Ride without a helmet since it is a short distance',
        'Politely decline and wait until a helmet is available',
        'Ask them to drive slowly on the footpath',
      ],
      correctIndex: 1,
      appropriateAction:
          'Always wear an ISI-certified helmet as required under the Motor Vehicles Act to protect yourself from head injuries.',
    ),
    _ScenarioItem(
      icon: Icons.traffic_rounded,
      title: 'Jumping a Red Light',
      category: 'Traffic Rules',
      problem:
          'The intersection looks empty late at night and the traffic signal is red.',
      options: [
        'Speed through because no one is watching',
        'Wait calmly until the light turns green',
        'Honk continuously at cars waiting ahead',
      ],
      correctIndex: 1,
      appropriateAction:
          'Stopping at red lights prevents sudden collisions with cross-traffic or pedestrians.',
    ),
    _ScenarioItem(
      icon: Icons.local_hospital_rounded,
      title: 'Blocking an Ambulance',
      category: 'Traffic Rules',
      problem:
          'You hear an ambulance siren approaching behind you in slow-moving traffic.',
      options: [
        'Safely move aside to give clear passage',
        'Keep driving straight because you are also in a hurry',
        'Follow closely behind the ambulance to beat traffic',
      ],
      correctIndex: 0,
      appropriateAction:
          'Yielding to emergency vehicles is a legal duty and can save a critical life.',
    ),
    _ScenarioItem(
      icon: Icons.phonelink_erase_rounded,
      title: 'Texting While Driving',
      category: 'Traffic Rules',
      problem:
          'You receive an urgent message while driving on a busy city road.',
      options: [
        'Reply quickly with one hand on the wheel',
        'Pull over safely before checking your phone',
        'Hold the phone on the steering wheel',
      ],
      correctIndex: 1,
      appropriateAction:
          'Distracted driving sharply raises accident risk; park safely before using a mobile device.',
    ),
    _ScenarioItem(
      icon: Icons.directions_walk_rounded,
      title: 'Pedestrian at Zebra Crossing',
      category: 'Traffic Rules',
      problem:
          'An elderly pedestrian is waiting to cross at a marked zebra crossing.',
      options: [
        'Accelerate past before they step onto the road',
        'Slow down and stop to let them cross safely',
        'Honk loudly to make them wait',
      ],
      correctIndex: 1,
      appropriateAction:
          'Pedestrians have the right of way at zebra crossings; courteous stopping keeps roads safe.',
    ),

    // --- PUBLIC PROPERTY (5) ---
    _ScenarioItem(
      icon: Icons.lightbulb_outline_rounded,
      title: 'Broken Streetlight',
      category: 'Public Property',
      problem:
          'Streetlights on your lane have been out for a week, making it unsafe at night.',
      options: [
        'Report it via the municipal helpline or portal',
        'Ignore it until someone else complains',
        'Try repairing the electrical pole yourself',
      ],
      correctIndex: 0,
      appropriateAction:
          'Official reporting creates a tracked ticket so trained workers repair it safely.',
    ),
    _ScenarioItem(
      icon: Icons.directions_bus_rounded,
      title: 'Vandalism in Public Bus',
      category: 'Public Property',
      problem:
          'Someone starts scratching and tearing seats inside a city bus.',
      options: [
        'Join in because the seats are old',
        'Alert the conductor or report to transport authorities',
        'Say nothing and look away',
      ],
      correctIndex: 1,
      appropriateAction:
          'Public transport is funded by taxpayers; alerting staff protects shared community property.',
    ),
    _ScenarioItem(
      icon: Icons.park_rounded,
      title: 'Damaged Park Bench',
      category: 'Public Property',
      problem:
          'You notice a broken bench with sharp metal edges in a neighborhood park.',
      options: [
        'Leave it for children to get hurt',
        'Report it to the local municipal park office',
        'Remove and throw away the bench yourself',
      ],
      correctIndex: 1,
      appropriateAction:
          'Reporting hazards helps civic authorities fix or replace public amenities promptly.',
    ),
    _ScenarioItem(
      icon: Icons.account_balance_rounded,
      title: 'Defacing a Heritage Monument',
      category: 'Public Property',
      problem:
          'Visitors begin writing their names on the walls of a historic monument.',
      options: [
        'Write your name below theirs',
        'Politely stop them or inform site security',
        'Ignore it since it is old stone',
      ],
      correctIndex: 1,
      appropriateAction:
          'Safeguarding public and heritage property is a Fundamental Duty under Article 51A(i).',
    ),
    _ScenarioItem(
      icon: Icons.water_drop_rounded,
      title: 'Leaking Public Water Pipe',
      category: 'Public Property',
      problem:
          'A main roadside water pipe has burst, wasting clean water for hours.',
      options: [
        'Inform the municipal water board immediately',
        'Walk past because it is not in your house',
        'Plug it forcefully with plastic bags',
      ],
      correctIndex: 0,
      appropriateAction:
          'Quick reporting prevents water wastage and avoids road damage or waterlogging.',
    ),

    // --- DISCRIMINATION (5) ---
    _ScenarioItem(
      icon: Icons.work_outline_rounded,
      title: 'Bias in Job Hiring',
      category: 'Discrimination',
      problem:
          'A qualified applicant is rejected solely because of their gender or caste.',
      options: [
        'Accept it as normal hiring practice',
        'Challenge the unfair practice through legal or HR channels',
        'Tell the applicant not to apply again',
      ],
      correctIndex: 1,
      appropriateAction:
          'Equality of opportunity is protected under Articles 14–16 of the Constitution.',
    ),
    _ScenarioItem(
      icon: Icons.accessible_rounded,
      title: 'Accessibility Barrier',
      category: 'Discrimination',
      problem:
          'A public building lacks a ramp, preventing a wheelchair user from entering.',
      options: [
        'Tell them to come back another day',
        'Assist them safely and request the authority to install a ramp',
        'Ignore the issue',
      ],
      correctIndex: 1,
      appropriateAction:
          'Under the Rights of Persons with Disabilities Act, public spaces must be accessible to all.',
    ),
    _ScenarioItem(
      icon: Icons.home_work_outlined,
      title: 'Housing Discrimination',
      category: 'Discrimination',
      problem:
          'A tenant is denied a rental home purely based on their religion or region.',
      options: [
        'Encourage the unfair restriction',
        'Promote inclusive housing and report unlawful discrimination',
        'Blame the tenant for asking',
      ],
      correctIndex: 1,
      appropriateAction:
          'Treating every citizen with dignity strengthens Article 15 principles and social harmony.',
    ),
    _ScenarioItem(
      icon: Icons.school_outlined,
      title: 'Denying School Admission',
      category: 'Discrimination',
      problem:
          'A neighborhood school refuses admission to a child from an economically weaker family.',
      options: [
        'Tell the parents to give up',
        'Contact the District Education Officer citing the RTE Act',
        'Pay a bribe for admission',
      ],
      correctIndex: 1,
      appropriateAction:
          'The RTE Act, 2009 and Article 21A guarantee free and compulsory education for ages 6–14.',
    ),
    _ScenarioItem(
      icon: Icons.forum_outlined,
      title: 'Bullying Over Language',
      category: 'Discrimination',
      problem:
          'Students mock a classmate for speaking with a regional accent.',
      options: [
        'Laugh along with the group',
        'Stand up for the classmate and promote mutual respect',
        'Record a video to share online',
      ],
      correctIndex: 1,
      appropriateAction:
          'Respecting linguistic and cultural diversity fosters brotherhood under Article 51A(e).',
    ),

    // --- VOTING (5) ---
    _ScenarioItem(
      icon: Icons.how_to_vote_rounded,
      title: 'Cash for Votes',
      category: 'Voting',
      problem:
          'A campaign worker offers you money in exchange for voting for a candidate.',
      options: [
        'Accept the money and promise your vote',
        'Refuse firmly and report the bribery to election officials',
        'Share the offer with friends',
      ],
      correctIndex: 1,
      appropriateAction:
          'Bribing voters is a serious electoral offence; report it to the Election Commission helpline.',
    ),
    _ScenarioItem(
      icon: Icons.badge_outlined,
      title: 'Missing Voter ID Verification',
      category: 'Voting',
      problem:
          'You realize two weeks before polling day that your name is missing from the voter list.',
      options: [
        'Skip voting in the election',
        'Check the portal and submit a correction request promptly',
        'Try to vote using someone else’s ID',
      ],
      correctIndex: 1,
      appropriateAction:
          'Verifying your voter roll early ensures you can exercise your democratic right legally.',
    ),
    _ScenarioItem(
      icon: Icons.fact_check_outlined,
      title: 'Fake Election News',
      category: 'Voting',
      problem:
          'A viral message falsely claims polling day has been postponed in your area.',
      options: [
        'Forward it to everyone immediately',
        'Verify with official Election Commission announcements',
        'Stay home without checking',
      ],
      correctIndex: 1,
      appropriateAction:
          'Always verify election dates and rules from official sources before sharing.',
    ),
    _ScenarioItem(
      icon: Icons.group_outlined,
      title: 'Informed Voting',
      category: 'Voting',
      problem:
          'You do not know anything about the local candidates standing in your ward.',
      options: [
        'Pick a symbol randomly',
        'Research candidates’ track records and manifestos before voting',
        'Leave the decision to rumors',
      ],
      correctIndex: 1,
      appropriateAction:
          'Informed voting holds leaders accountable and improves local governance.',
    ),
    _ScenarioItem(
      icon: Icons.elderly_rounded,
      title: 'Helping a Senior Voter',
      category: 'Voting',
      problem:
          'An elderly neighbor struggles to stand in the long queue outside the polling booth.',
      options: [
        'Ignore them and guard your spot',
        'Request booth volunteers for priority assistance',
        'Tell them to return home',
      ],
      correctIndex: 1,
      appropriateAction:
          'Election booths provide priority access and assistance for senior citizens and PwD voters.',
    ),

    // --- CONSUMER COMPLAINTS (5) ---
    _ScenarioItem(
      icon: Icons.shopping_bag_outlined,
      title: 'Defective Appliance',
      category: 'Consumer Complaints',
      problem:
          'A brand-new mixer stops working after two days and the shop refuses repair or refund.',
      options: [
        'Throw it away silently',
        'Keep the bill and file a complaint on the Consumer Helpline',
        'Argue violently in the store',
      ],
      correctIndex: 1,
      appropriateAction:
          'Under the Consumer Protection Act, 2019, you can seek replacement, refund, or compensation.',
    ),
    _ScenarioItem(
      icon: Icons.receipt_long_rounded,
      title: 'Overcharging Above MRP',
      category: 'Consumer Complaints',
      problem:
          'A vendor charges more than the printed MRP on a bottled drink.',
      options: [
        'Pay quietly without asking',
        'Politely point out the MRP and report persistent overcharging',
        'Take extra items without paying',
      ],
      correctIndex: 1,
      appropriateAction:
          'Charging above the Maximum Retail Price is an unfair trade practice under consumer law.',
    ),
    _ScenarioItem(
      icon: Icons.local_grocery_store_rounded,
      title: 'Expired Food Product',
      category: 'Consumer Complaints',
      problem:
          'You buy packaged snacks and discover the expiry date passed last month.',
      options: [
        'Eat them anyway to avoid wasting money',
        'Return with the receipt and report if still on shelves',
        'Gift them to someone else',
      ],
      correctIndex: 1,
      appropriateAction:
          'Selling expired food violates safety standards; report it to the store and food safety authorities.',
    ),
    _ScenarioItem(
      icon: Icons.online_prediction_rounded,
      title: 'Misleading Online Ad',
      category: 'Consumer Complaints',
      problem:
          'An online store delivers a product completely different from the advertised description.',
      options: [
        'Accept the loss and move on',
        'Raise a return dispute with proof and escalate to e-Daakhil',
        'Leave fake reviews on unrelated products',
      ],
      correctIndex: 1,
      appropriateAction:
          'Screenshot the listing and invoice to file a valid consumer redressal claim.',
    ),
    _ScenarioItem(
      icon: Icons.description_outlined,
      title: 'No Purchase Bill Given',
      category: 'Consumer Complaints',
      problem:
          'An electronics dealer refuses to give a proper receipt for a warranty item.',
      options: [
        'Buy it without proof of purchase',
        'Insist on an official GST invoice before paying',
        'Trust a verbal promise of warranty',
      ],
      correctIndex: 1,
      appropriateAction:
          'A valid invoice is essential proof for warranty claims and consumer court complaints.',
    ),

    // --- ENVIRONMENT (5) ---
    _ScenarioItem(
      icon: Icons.recycling_rounded,
      title: 'Mixed Waste Disposal',
      category: 'Environment',
      problem:
          'A neighbor mixes wet kitchen waste with recyclable plastic in the shared bin.',
      options: [
        'Mix your waste too since it does not matter',
        'Politely explain segregation benefits and collection schedules',
        'Argue loudly in front of everyone',
      ],
      correctIndex: 1,
      appropriateAction:
          'Waste segregation keeps recyclable material clean and reduces landfill pollution.',
    ),
    _ScenarioItem(
      icon: Icons.local_fire_department_rounded,
      title: 'Open Garbage Burning',
      category: 'Environment',
      problem:
          'Someone sets a pile of plastic and dry leaves on fire near homes.',
      options: [
        'Watch the smoke spread',
        'Ask them to stop safely or alert municipal sanitation',
        'Add more waste to the fire',
      ],
      correctIndex: 1,
      appropriateAction:
          'Burning plastic releases toxic fumes; composting or municipal pickup is much safer.',
    ),
    _ScenarioItem(
      icon: Icons.shopping_cart_outlined,
      title: 'Single-Use Plastic Bags',
      category: 'Environment',
      problem:
          'A shopkeeper offers thin single-use plastic bags for groceries.',
      options: [
        'Ask for extra plastic bags',
        'Carry and use a reusable cloth or jute bag',
        'Discard the bag on the roadside later',
      ],
      correctIndex: 1,
      appropriateAction:
          'Choosing reusable bags reduces plastic waste that clogs drains and harms wildlife.',
    ),
    _ScenarioItem(
      icon: Icons.water_damage_outlined,
      title: 'Dumping Waste in a Drain',
      category: 'Environment',
      problem:
          'A resident dumps construction debris into the street stormwater drain.',
      options: [
        'Ignore it until monsoon flooding happens',
        'Report the blockage to the local civic body',
        'Dump more debris beside it',
      ],
      correctIndex: 1,
      appropriateAction:
          'Blocked drains cause severe flooding and health hazards; official reporting prevents damage.',
    ),
    _ScenarioItem(
      icon: Icons.bolt_rounded,
      title: 'Energy & Water Wastage',
      category: 'Environment',
      problem:
          'Fans and lights stay on in an empty community hall after an event.',
      options: [
        'Leave them on for the next group',
        'Switch them off before leaving the hall',
        'Break the switch so it stops working',
      ],
      correctIndex: 1,
      appropriateAction:
          'Conserving electricity and water protects shared resources under Article 51A(g).',
    ),
  ];

  String _selectedCategory = 'All';
  final Map<String, int> _selectedOptions = {};

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filtered = _selectedCategory == 'All'
        ? _scenarios
        : _scenarios.where((s) => s.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Scenarios (${filtered.length})'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: _categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                  selectedColor: AppTheme.primaryOrange,
                  backgroundColor: AppTheme.cardWhite,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? AppTheme.primaryOrange
                        : const Color(0xFFE5E7EB),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: filtered.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final item = filtered[index];
                final chosen = _selectedOptions[item.title];
                final isCorrect = chosen == item.correctIndex;

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppTheme.softOrange,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item.icon,
                                color: AppTheme.deepOrange,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.title, style: textTheme.titleMedium),
                                  Text(
                                    item.category,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppTheme.deepOrange,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            BookmarkButton(
                              item: BookmarkItem(
                                id: 'scenario_${item.title}',
                                title: item.title,
                                type: 'Scenario',
                                subtitle: item.category,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Problem: ${item.problem}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...List.generate(item.options.length, (optIndex) {
                          final isSelected = chosen == optIndex;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: OutlinedButton(
                              onPressed: () {
                                setState(
                                  () => _selectedOptions[item.title] = optIndex,
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                backgroundColor: isSelected
                                    ? AppTheme.softOrange
                                    : AppTheme.cardWhite,
                                side: BorderSide(
                                  color: isSelected
                                      ? AppTheme.primaryOrange
                                      : const Color(0xFFE5E7EB),
                                  width: isSelected ? 1.5 : 1,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                item.options[optIndex],
                                style: const TextStyle(
                                  color: AppTheme.textDark,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          );
                        }),
                        if (chosen != null) ...[
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isCorrect
                                  ? const Color(0xFFECFDF5)
                                  : const Color(0xFFFFF7ED),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              isCorrect
                                  ? 'Appropriate Action: ${item.appropriateAction}'
                                  : 'Better Action: ${item.appropriateAction}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: isCorrect
                                    ? const Color(0xFF065F46)
                                    : AppTheme.deepOrange,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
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
