import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';

class _GovServiceItem {
  final IconData icon;
  final String title;
  final String authority;
  final String summary;
  final List<String> steps;
  final String officialUrl;

  const _GovServiceItem({
    required this.icon,
    required this.title,
    required this.authority,
    required this.summary,
    required this.steps,
    required this.officialUrl,
  });
}

class GovernmentServicesScreen extends StatefulWidget {
  const GovernmentServicesScreen({super.key});

  @override
  State<GovernmentServicesScreen> createState() =>
      _GovernmentServicesScreenState();
}

class _GovernmentServicesScreenState extends State<GovernmentServicesScreen> {
  static const List<_GovServiceItem> _services = [
    _GovServiceItem(
      icon: Icons.fingerprint_rounded,
      title: 'Aadhaar Card',
      authority: 'UIDAI (Unique Identification Authority of India)',
      summary:
          'Unique 12-digit biometric identity number for residents of India.',
      steps: [
        'Visit the official myAadhaar portal or locate the nearest Aadhaar Seva Kendra.',
        'Book an appointment and carry valid Proof of Identity and Address documents.',
        'Complete biometric enrollment (fingerprints, iris scan, and photograph).',
        'Collect your enrollment slip and download e-Aadhaar once generated.',
      ],
      officialUrl: 'https://myaadhaar.uidai.gov.in',
    ),
    _GovServiceItem(
      icon: Icons.credit_card_rounded,
      title: 'PAN Card',
      authority: 'Income Tax Department / Protean (NSDL) & UTIITSL',
      summary:
          'Permanent Account Number used for tax filing and financial transactions.',
      steps: [
        'Open the official PAN online application portal.',
        'Select Form 49A (for Indian citizens) and fill in personal details.',
        'Upload identity, address, and date-of-birth documents or use e-KYC.',
        'Pay the application fee and track status using the acknowledgement number.',
      ],
      officialUrl:
          'https://www.onlineservices.nsdl.com/paam/endUserRegisterContact.html',
    ),
    _GovServiceItem(
      icon: Icons.flight_takeoff_rounded,
      title: 'Passport',
      authority: 'Ministry of External Affairs (Passport Seva)',
      summary:
          'Official travel document for international travel and identity verification.',
      steps: [
        'Register and log in on the Passport Seva portal.',
        'Fill the Fresh Passport application form and submit it online.',
        'Pay the fee and schedule an appointment at your nearest PSK / POPSK.',
        'Visit with original documents for verification and police clearance.',
      ],
      officialUrl: 'https://www.passportindia.gov.in',
    ),
    _GovServiceItem(
      icon: Icons.how_to_vote_rounded,
      title: 'Voter ID (EPIC)',
      authority: 'Election Commission of India',
      summary:
          'Electors Photo Identity Card required to vote in local, state, and national elections.',
      steps: [
        'Sign in to the official Voters’ Services Portal.',
        'Select Form 6 to register as a new voter.',
        'Upload your passport-size photo, age proof, and address proof.',
        'Submit the application and track verification via your reference number.',
      ],
      officialUrl: 'https://voters.eci.gov.in',
    ),
    _GovServiceItem(
      icon: Icons.directions_car_rounded,
      title: 'Driving Licence',
      authority: 'Ministry of Road Transport & Highways (Parivahan)',
      summary:
          'Official permit to drive motor vehicles on Indian roads.',
      steps: [
        'Visit the Parivahan Sewa portal and choose your state.',
        'Apply for a Learner’s Licence (LL) and pass the online road-safety test.',
        'After 30 days, apply for a Permanent Driving Licence (DL) and book a slot.',
        'Pass the driving test at the RTO to receive your smart card / digital DL.',
      ],
      officialUrl: 'https://parivahan.gov.in',
    ),
    _GovServiceItem(
      icon: Icons.rice_bowl_rounded,
      title: 'Ration Card',
      authority: 'National Food Security Act (NFSA) / State Food Dept.',
      summary:
          'Official document enabling eligible households to access subsidized food grains.',
      steps: [
        'Visit the NFSA portal or your state’s Food & Civil Supplies website.',
        'Register an account and select New Ration Card application.',
        'Enter family member details and upload Aadhaar, income, and address proofs.',
        'Submit and track approval through the state PDS portal.',
      ],
      officialUrl: 'https://nfsa.gov.in',
    ),
    _GovServiceItem(
      icon: Icons.verified_rounded,
      title: 'Certificates (Birth, Income, Caste & Domicile)',
      authority: 'State e-District Portals & DigiLocker',
      summary:
          'Essential civil certificates for education, scholarships, jobs, and welfare schemes.',
      steps: [
        'Visit your state’s official e-District portal or DigiLocker.',
        'Choose the required certificate (Income, Caste, Birth, or Domicile).',
        'Upload supporting proofs (Aadhaar, ration card, school or hospital records).',
        'Pay the nominal fee and download the digitally signed certificate.',
      ],
      officialUrl: 'https://www.digilocker.gov.in',
    ),
  ];

  String _query = '';

  void _copyLink(String url) {
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Official link copied: $url'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filtered = _query.trim().isEmpty
        ? _services
        : _services
            .where(
              (s) =>
                  s.title.toLowerCase().contains(_query.toLowerCase()) ||
                  s.authority.toLowerCase().contains(_query.toLowerCase()) ||
                  s.summary.toLowerCase().contains(_query.toLowerCase()),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Government Services')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search Aadhaar, PAN, Passport, Voter ID...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppTheme.primaryOrange,
                ),
                filled: true,
                fillColor: AppTheme.cardWhite,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryOrange,
                    width: 1.6,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              itemCount: filtered.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final service = filtered[index];
                return Card(
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      leading: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppTheme.softOrange,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.paleOrangeBorder),
                        ),
                        child: Icon(
                          service.icon,
                          color: AppTheme.deepOrange,
                          size: 24,
                        ),
                      ),
                      title: Text(service.title, style: textTheme.titleMedium),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          service.authority,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppTheme.deepOrange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      trailing: BookmarkButton(
                        item: BookmarkItem(
                          id: 'service_${service.title}',
                          title: service.title,
                          type: 'Service',
                          subtitle: service.authority,
                        ),
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            service.summary,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Application Steps',
                            style: TextStyle(
                              color: AppTheme.textDark,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...List.generate(service.steps.length, (stepIndex) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 22,
                                  height: 22,
                                  alignment: Alignment.center,
                                  margin: const EdgeInsets.only(right: 10),
                                  decoration: BoxDecoration(
                                    color: AppTheme.softOrange,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '${stepIndex + 1}',
                                    style: const TextStyle(
                                      color: AppTheme.deepOrange,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    service.steps[stepIndex],
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.textDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.softOrange,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.paleOrangeBorder),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.language_rounded,
                                color: AppTheme.deepOrange,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  service.officialUrl,
                                  style: const TextStyle(
                                    color: AppTheme.deepOrange,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () =>
                                    _copyLink(service.officialUrl),
                                icon: const Icon(
                                  Icons.copy_rounded,
                                  size: 16,
                                  color: AppTheme.deepOrange,
                                ),
                                label: const Text(
                                  'Copy',
                                  style: TextStyle(
                                    color: AppTheme.deepOrange,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
