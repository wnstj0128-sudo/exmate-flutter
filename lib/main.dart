import 'package:flutter/material.dart';

void main() {
  runApp(const ExMateApp());
}

enum AccountType { user, owner }
enum HomeTab { venues, sparring, reservations }
enum OwnerTab { venues, schedule, requests }

class Sport {
  const Sport(this.name, this.levels, {this.sparring = false});

  final String name;
  final List<String> levels;
  final bool sparring;
}

class Venue {
  const Venue({
    required this.name,
    required this.sports,
    required this.location,
    required this.price,
    required this.rating,
    required this.photoLabel,
    required this.times,
    required this.notice,
    required this.distance,
  });

  final String name;
  final List<String> sports;
  final String location;
  final String price;
  final String rating;
  final String photoLabel;
  final List<String> times;
  final String notice;
  final String distance;
}

class Reservation {
  const Reservation(this.venue, this.sport, this.time, this.status);

  final String venue;
  final String sport;
  final String time;
  final String status;
}

const sports = <Sport>[
  Sport('축구', ['입문', '초급', '중급', '상급']),
  Sport('테니스', ['입문', 'NTRP 2.0', 'NTRP 3.0', 'NTRP 4.0+']),
  Sport('배드민턴', ['D조', 'C조', 'B조', 'A조']),
  Sport('배구', ['입문', '동호회', '선출', '엘리트']),
  Sport('탁구', ['입문', '6부', '5부', '4부 이상']),
  Sport('야구', ['루키', '사회인 4부', '사회인 3부', '선출']),
  Sport('소프트볼', ['입문', '초급', '중급', '상급']),
  Sport('티볼', ['입문', '초급', '중급']),
  Sport('복싱', ['입문', '스파링 초급', '중급', '상급'], sparring: true),
  Sport('주짓수', ['화이트', '블루', '퍼플', '브라운+'], sparring: true),
  Sport('레슬링', ['입문', '초급', '중급', '선출'], sparring: true),
];

const sampleVenues = <Venue>[
  Venue(
    name: '강남 멀티 스포츠돔',
    sports: ['축구', '배구', '배드민턴'],
    location: '서울 강남구 테헤란로 21',
    price: '60,000원 / 1시간',
    rating: '4.8',
    photoLabel: '실내 인조잔디 · 조명 · 샤워실',
    times: ['오늘 18:00', '오늘 20:00', '내일 09:00'],
    notice: '팀 경기, 동호회 대관, 단체 예약 가능',
    distance: '1.8km',
  ),
  Venue(
    name: '서초 라켓클럽',
    sports: ['테니스', '탁구', '배드민턴'],
    location: '서울 서초구 반포대로 8',
    price: '28,000원 / 1시간',
    rating: '4.6',
    photoLabel: '하드코트 3면 · 라켓 대여',
    times: ['오늘 19:00', '내일 07:00', '내일 21:00'],
    notice: '단식, 복식, 레슨 코트 예약 가능',
    distance: '2.4km',
  ),
  Venue(
    name: '마포 베이스필드',
    sports: ['야구', '소프트볼', '티볼'],
    location: '서울 마포구 월드컵북로 240',
    price: '120,000원 / 2시간',
    rating: '4.7',
    photoLabel: '타격 케이지 · 기록실 · 주차',
    times: ['토 10:00', '토 14:00', '일 16:00'],
    notice: '리그 경기와 가족 티볼 이벤트 운영',
    distance: '6.1km',
  ),
  Venue(
    name: '성수 컴뱃짐',
    sports: ['복싱', '주짓수', '레슬링'],
    location: '서울 성동구 아차산로 11',
    price: '15,000원 / 스파링 세션',
    rating: '4.9',
    photoLabel: '매트존 · 링 · 보호장비',
    times: ['오늘 21:00', '내일 12:00', '금 20:00'],
    notice: '체급, 실력, 주손 기준 스파링 매칭',
    distance: '4.0km',
  ),
];

Color sportColor(String sport) {
  switch (sport) {
    case '축구':
      return const Color(0xFF00A85A);
    case '테니스':
    case '배드민턴':
    case '탁구':
      return const Color(0xFF2563EB);
    case '야구':
    case '소프트볼':
    case '티볼':
      return const Color(0xFFEF4444);
    case '복싱':
    case '주짓수':
    case '레슬링':
      return const Color(0xFF7C3AED);
    case '배구':
      return const Color(0xFFF59E0B);
    default:
      return const Color(0xFF0F766E);
  }
}

IconData sportIcon(String sport) {
  switch (sport) {
    case '축구':
    case '배구':
      return Icons.sports_soccer;
    case '테니스':
    case '배드민턴':
    case '탁구':
      return Icons.sports_tennis;
    case '야구':
    case '소프트볼':
    case '티볼':
      return Icons.sports_baseball;
    case '복싱':
    case '주짓수':
    case '레슬링':
      return Icons.fitness_center;
    default:
      return Icons.storefront;
  }
}

class ExMateApp extends StatelessWidget {
  const ExMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF00A85A),
      primary: const Color(0xFF00A85A),
      secondary: const Color(0xFF111827),
      background: const Color(0xFFF7F8FA),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ExMate',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        fontFamily: 'sans',
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF00A85A),
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
      home: const ExMateHome(),
    );
  }
}

class ExMateHome extends StatefulWidget {
  const ExMateHome({super.key});

  @override
  State<ExMateHome> createState() => _ExMateHomeState();
}

class _ExMateHomeState extends State<ExMateHome> {
  var loggedIn = false;
  var accountType = AccountType.user;
  var tab = HomeTab.venues;
  var ownerTab = OwnerTab.venues;
  var selectedSport = '전체';
  final reservations = <Reservation>[
    const Reservation('서초 라켓클럽', '테니스', '내일 07:00', '확정'),
    const Reservation('성수 컴뱃짐', '복싱', '금 20:00', '승인 대기'),
  ];

  List<Venue> get filteredVenues {
    if (selectedSport == '전체') return sampleVenues;
    return sampleVenues.where((venue) => venue.sports.contains(selectedSport)).toList();
  }

  void openLogin() async {
    final result = await Navigator.of(context).push<_LoginResult>(
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
    if (result == null) return;
    setState(() {
      loggedIn = true;
      accountType = result.accountType;
    });
    if (result.accountType == AccountType.owner && mounted) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OwnerHomePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            AppHeader(
              loggedIn: loggedIn,
              onLogin: openLogin,
              onLogout: () => setState(() => loggedIn = false),
            ),
            const SizedBox(height: 14),
            const SearchPanel(),
            const SizedBox(height: 14),
            SegmentRow<HomeTab>(
              values: HomeTab.values,
              selected: tab,
              label: (value) => switch (value) {
                HomeTab.venues => '구장',
                HomeTab.sparring => '스파링',
                HomeTab.reservations => '예약',
              },
              onSelected: (value) => setState(() => tab = value),
            ),
            const SizedBox(height: 14),
            if (tab == HomeTab.venues) ...[
              SportPicker(
                selectedSport: selectedSport,
                onSelect: (value) => setState(() => selectedSport = value),
              ),
              const SizedBox(height: 14),
              AvailableNowRow(venues: filteredVenues),
              const SizedBox(height: 14),
              for (final venue in filteredVenues) ...[
                VenueCard(
                  venue: venue,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => VenueDetailPage(
                        venue: venue,
                        loggedIn: loggedIn,
                        onRequireLogin: openLogin,
                        onReserved: (reservation) => setState(() => reservations.add(reservation)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ],
            if (tab == HomeTab.sparring)
              SparringPanel(loggedIn: loggedIn, onLogin: openLogin),
            if (tab == HomeTab.reservations)
              loggedIn
                  ? Column(
                      children: [
                        for (final reservation in reservations) ...[
                          ReservationCard(reservation: reservation),
                          const SizedBox(height: 10),
                        ],
                      ],
                    )
                  : LoginRequiredPanel(onLogin: openLogin),
          ],
        ),
      ),
    );
  }
}

class AppHeader extends StatelessWidget {
  const AppHeader({
    required this.loggedIn,
    required this.onLogin,
    required this.onLogout,
    super.key,
  });

  final bool loggedIn;
  final VoidCallback onLogin;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF00A85A), Color(0xFF2DD4BF)]),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.sports_soccer, color: Colors.white),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ExMate', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
              Text('가까운 구장과 매칭을 빠르게 찾기', style: TextStyle(color: Color(0xFF6B7280))),
            ],
          ),
        ),
        TextButton.icon(
          onPressed: loggedIn ? onLogout : onLogin,
          icon: Icon(loggedIn ? Icons.logout : Icons.login, size: 18),
          label: Text(loggedIn ? '로그아웃' : '로그인'),
        ),
      ],
    );
  }
}

class SearchPanel extends StatelessWidget {
  const SearchPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF111827), Color(0xFF065F46), Color(0xFF00A85A)]),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('서울 강남구', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text('오늘 예약 가능한 구장', style: TextStyle(color: Color(0xFFD1FAE5))),
              ],
            ),
          ),
          Pill(
            text: '위치 변경',
            background: Colors.white.withOpacity(0.18),
            foreground: Colors.white,
          ),
        ],
      ),
    );
  }
}

class SportPicker extends StatelessWidget {
  const SportPicker({
    required this.selectedSport,
    required this.onSelect,
    super.key,
  });

  final String selectedSport;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final names = ['전체', ...sports.map((sport) => sport.name)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('종목', style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, index) {
              final name = names[index];
              final selected = selectedSport == name;
              final color = name == '전체' ? const Color(0xFF111827) : sportColor(name);
              return ChoiceChip(
                selected: selected,
                onSelected: (_) => onSelect(name),
                avatar: Icon(name == '전체' ? Icons.search : sportIcon(name), size: 17, color: selected ? Colors.white : color),
                label: Text(name),
                selectedColor: color,
                labelStyle: TextStyle(color: selected ? Colors.white : const Color(0xFF111827), fontWeight: FontWeight.bold),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemCount: names.length,
          ),
        ),
      ],
    );
  }
}

class AvailableNowRow extends StatelessWidget {
  const AvailableNowRow({required this.venues, super.key});

  final List<Venue> venues;

  @override
  Widget build(BuildContext context) {
    final slots = venues.expand((venue) => venue.times.take(2).map((time) => (venue, time))).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.schedule, color: Color(0xFFF59E0B), size: 18),
            SizedBox(width: 6),
            Text('빠른 예약', style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, index) {
              final (venue, time) = slots[index];
              final accent = sportColor(venue.sports.first);
              return Container(
                width: 176,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: accent.withOpacity(0.22)),
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [accent.withOpacity(0.10), Colors.white],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.schedule, color: accent, size: 17),
                        const SizedBox(width: 6),
                        Text(time, style: TextStyle(color: accent, fontWeight: FontWeight.w900)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(venue.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(venue.price, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF6B7280))),
                  ],
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemCount: slots.length,
          ),
        ),
      ],
    );
  }
}

class VenueCard extends StatelessWidget {
  const VenueCard({required this.venue, required this.onTap, super.key});

  final Venue venue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = sportColor(venue.sports.first);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [accent.withOpacity(0.10), Colors.white, Colors.white]),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              VenueThumb(venue: venue),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(venue.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                        ),
                        Icon(Icons.location_on, color: accent, size: 14),
                        Text(venue.distance, style: const TextStyle(color: Color(0xFF6B7280))),
                      ],
                    ),
                    const SizedBox(height: 5),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final sport in venue.sports.take(3)) ...[
                            MiniSportPill(sport: sport),
                            const SizedBox(width: 6),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(venue.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF6B7280))),
                    Text(venue.price, style: const TextStyle(fontWeight: FontWeight.w700)),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFF59E0B), size: 15),
                        Expanded(
                          child: Text(' ${venue.rating} · ${venue.photoLabel}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF6B7280))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class VenueThumb extends StatelessWidget {
  const VenueThumb({required this.venue, super.key});

  final Venue venue;

  @override
  Widget build(BuildContext context) {
    final color = sportColor(venue.sports.first);
    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(colors: [color, color.withOpacity(0.72)]),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(sportIcon(venue.sports.first), color: Colors.white, size: 28),
          const SizedBox(height: 3),
          Text(venue.sports.first, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class VenueDetailPage extends StatelessWidget {
  const VenueDetailPage({
    required this.venue,
    required this.loggedIn,
    required this.onRequireLogin,
    required this.onReserved,
    super.key,
  });

  final Venue venue;
  final bool loggedIn;
  final VoidCallback onRequireLogin;
  final ValueChanged<Reservation> onReserved;

  @override
  Widget build(BuildContext context) {
    final accent = sportColor(venue.sports.first);
    return Scaffold(
      appBar: AppBar(title: Text(venue.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 210,
            padding: const EdgeInsets.all(18),
            alignment: Alignment.bottomLeft,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(colors: [const Color(0xFF111827), accent, const Color(0xFF2DD4BF)]),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(sportIcon(venue.sports.first), color: Colors.white, size: 34),
                const SizedBox(height: 8),
                Text(venue.photoLabel, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(venue.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final sport in venue.sports) MiniSportPill(sport: sport)],
          ),
          const SizedBox(height: 12),
          Text(venue.location),
          Text(venue.price, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
          const SizedBox(height: 14),
          InfoCard(title: '예약 가능 시간', child: Column(children: [for (final time in venue.times) TimeRow(time: time, status: '예약 가능')])),
          const SizedBox(height: 14),
          InfoCard(title: '구장 안내', child: Text(venue.notice, style: const TextStyle(color: Color(0xFF6B7280)))),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () {
              if (!loggedIn) {
                onRequireLogin();
                return;
              }
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BookingPage(
                    venue: venue,
                    onComplete: (reservation) {
                      onReserved(reservation);
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              );
            },
            icon: const Icon(Icons.check),
            label: Text(loggedIn ? '예약하기' : '로그인하고 예약하기'),
            style: FilledButton.styleFrom(backgroundColor: accent),
          ),
        ],
      ),
    );
  }
}

class BookingPage extends StatefulWidget {
  const BookingPage({required this.venue, required this.onComplete, super.key});

  final Venue venue;
  final ValueChanged<Reservation> onComplete;

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  late String selectedSport = widget.venue.sports.first;
  late String selectedTime = widget.venue.times.first;
  final memoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('예약 신청')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InfoCard(
            title: widget.venue.name,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentRow<String>(
                  values: widget.venue.sports,
                  selected: selectedSport,
                  label: (value) => value,
                  onSelected: (value) => setState(() => selectedSport = value),
                ),
                const SizedBox(height: 14),
                SegmentRow<String>(
                  values: widget.venue.times,
                  selected: selectedTime,
                  label: (value) => value,
                  onSelected: (value) => setState(() => selectedTime = value),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: memoController,
                  minLines: 3,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: '요청 사항 예: 장비 대여, 팀명, 인원', border: OutlineInputBorder()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => widget.onComplete(Reservation(widget.venue.name, selectedSport, selectedTime, '승인 대기')),
            icon: const Icon(Icons.check),
            label: const Text('예약 요청 보내기'),
          ),
        ],
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var accountType = AccountType.user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('로그인')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('예약, 승인 현황, 스파링 매칭을 계정에 저장합니다.', style: TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 16),
          SegmentRow<AccountType>(
            values: AccountType.values,
            selected: accountType,
            label: (value) => value == AccountType.user ? '사용자' : '구장 운영자',
            onSelected: (value) => setState(() => accountType = value),
          ),
          const SizedBox(height: 16),
          InfoCard(
            title: '계정 정보',
            child: Column(
              children: [
                const TextField(decoration: InputDecoration(labelText: '아이디 또는 이메일', border: OutlineInputBorder())),
                const SizedBox(height: 12),
                const TextField(obscureText: true, decoration: InputDecoration(labelText: '비밀번호', border: OutlineInputBorder())),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(_LoginResult(accountType)),
                  icon: const Icon(Icons.login),
                  label: const Text('로그인'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Center(child: Text('아이디가 없다면?', style: TextStyle(color: Color(0xFF6B7280)))),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const UserSignUpPage())),
                icon: const Icon(Icons.person_add, size: 17),
                label: const Text('사용자 회원가입'),
              ),
              TextButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OwnerSignUpPage())),
                icon: const Icon(Icons.storefront, size: 17),
                label: const Text('운영자 회원가입'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoginResult {
  const _LoginResult(this.accountType);
  final AccountType accountType;
}

class UserSignUpPage extends StatefulWidget {
  const UserSignUpPage({super.key});

  @override
  State<UserSignUpPage> createState() => _UserSignUpPageState();
}

class _UserSignUpPageState extends State<UserSignUpPage> {
  var selectedSport = '축구';
  var selectedLevel = '입문';
  var stance = '오른손잡이';

  @override
  Widget build(BuildContext context) {
    final currentSport = sports.firstWhere((sport) => sport.name == selectedSport);
    return Scaffold(
      appBar: AppBar(title: const Text('사용자 회원가입')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InfoCard(
            title: '프로필',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TextField(decoration: InputDecoration(labelText: '이름 또는 닉네임', border: OutlineInputBorder())),
                const SizedBox(height: 14),
                SportPicker(
                  selectedSport: selectedSport,
                  onSelect: (value) => setState(() {
                    selectedSport = value == '전체' ? '축구' : value;
                    selectedLevel = sports.firstWhere((sport) => sport.name == selectedSport).levels.first;
                  }),
                ),
                const SizedBox(height: 14),
                SegmentRow<String>(
                  values: currentSport.levels,
                  selected: selectedLevel,
                  label: (value) => value,
                  onSelected: (value) => setState(() => selectedLevel = value),
                ),
                if (currentSport.sparring) ...[
                  const SizedBox(height: 14),
                  const TextField(decoration: InputDecoration(labelText: '체급 예: 70kg, 라이트급', border: OutlineInputBorder())),
                  const SizedBox(height: 14),
                  SegmentRow<String>(
                    values: const ['오른손잡이', '왼손잡이', '양손'],
                    selected: stance,
                    label: (value) => value,
                    onSelected: (value) => setState(() => stance = value),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(onPressed: () => Navigator.of(context).pop(), child: const Text('가입 완료')),
        ],
      ),
    );
  }
}

class OwnerSignUpPage extends StatelessWidget {
  const OwnerSignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('구장 운영자 회원가입')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InfoCard(
            title: '운영 정보',
            child: Column(
              children: [
                const TextField(decoration: InputDecoration(labelText: '상호명', border: OutlineInputBorder())),
                const SizedBox(height: 12),
                const TextField(decoration: InputDecoration(labelText: '대표 구장 위치', border: OutlineInputBorder())),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) {
                      final sport = sports[index];
                      return Chip(avatar: Icon(sportIcon(sport.name), color: sportColor(sport.name), size: 17), label: Text(sport.name));
                    },
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemCount: sports.length,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(onPressed: () => Navigator.of(context).pop(), child: const Text('운영자 가입 완료')),
        ],
      ),
    );
  }
}

class OwnerHomePage extends StatelessWidget {
  const OwnerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('운영자 센터')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OwnerVenueFormPage())),
            icon: const Icon(Icons.add),
            label: const Text('새 구장 등록'),
          ),
          const SizedBox(height: 14),
          for (final venue in sampleVenues.take(2)) ...[
            VenueCard(venue: venue, onTap: () {}),
            const SizedBox(height: 12),
          ],
          InfoCard(
            title: '운영 시간',
            child: Column(
              children: const [
                TimeRow(time: '월·수·금 18:00-23:00', status: '반복 오픈'),
                TimeRow(time: '토 10:00-18:00', status: '팀 경기 우선'),
                TimeRow(time: '일 14:00-20:00', status: '대관 가능'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OwnerVenueFormPage extends StatelessWidget {
  const OwnerVenueFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('구장 등록')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(decoration: InputDecoration(labelText: '구장명', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: '위치', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: '가격 예: 시간당 40,000원', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: '사진 URL 또는 업로드 메모', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          const TextField(minLines: 2, maxLines: 3, decoration: InputDecoration(labelText: '예약 가능 시간 예: 월 18:00, 수 20:00', border: OutlineInputBorder())),
          const SizedBox(height: 14),
          FilledButton(onPressed: () => Navigator.of(context).pop(), child: const Text('저장')),
        ],
      ),
    );
  }
}

class SparringPanel extends StatelessWidget {
  const SparringPanel({required this.loggedIn, required this.onLogin, super.key});

  final bool loggedIn;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      title: '스파링 매칭',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('체급, 실력, 주손, 룰, 보호장비 기준으로 상대와 장소를 함께 찾습니다.', style: TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 10),
          const PreferenceRow(label: '추천', value: '성수 컴뱃짐 · 오늘 21:00'),
          const PreferenceRow(label: '조건', value: '복싱 중급 · 70kg · 오른손잡이'),
          if (!loggedIn) ...[
            const SizedBox(height: 12),
            FilledButton.icon(onPressed: onLogin, icon: const Icon(Icons.login), label: const Text('로그인하고 매칭 보기')),
          ],
        ],
      ),
    );
  }
}

class LoginRequiredPanel extends StatelessWidget {
  const LoginRequiredPanel({required this.onLogin, super.key});

  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      title: '로그인이 필요합니다',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('예약 내역은 로그인 후 확인할 수 있습니다.', style: TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 12),
          FilledButton.icon(onPressed: onLogin, icon: const Icon(Icons.login), label: const Text('로그인')),
        ],
      ),
    );
  }
}

class SegmentRow<T> extends StatelessWidget {
  const SegmentRow({
    required this.values,
    required this.selected,
    required this.label,
    required this.onSelected,
    super.key,
  });

  final List<T> values;
  final T selected;
  final String Function(T) label;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    if (values.length > 3) {
      return SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, index) => _SegmentChip(
            text: label(values[index]),
            selected: values[index] == selected,
            onTap: () => onSelected(values[index]),
          ),
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemCount: values.length,
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: const Color(0xFFE6E8EB), borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          for (final value in values)
            Expanded(
              child: _SegmentChip(
                text: label(value),
                selected: value == selected,
                onTap: () => onSelected(value),
              ),
            ),
        ],
      ),
    );
  }
}

class _SegmentChip extends StatelessWidget {
  const _SegmentChip({required this.text, required this.selected, required this.onTap});

  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        constraints: const BoxConstraints(minWidth: 92),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: selected ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(6)),
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: selected ? const Color(0xFF00A85A) : const Color(0xFF6B7280), fontWeight: selected ? FontWeight.bold : FontWeight.w500),
        ),
      ),
    );
  }
}

class MiniSportPill extends StatelessWidget {
  const MiniSportPill({required this.sport, super.key});

  final String sport;

  @override
  Widget build(BuildContext context) {
    final color = sportColor(sport);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(sportIcon(sport), color: color, size: 13),
          const SizedBox(width: 4),
          Text(sport, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class ReservationCard extends StatelessWidget {
  const ReservationCard({required this.reservation, super.key});

  final Reservation reservation;

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      title: reservation.venue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${reservation.sport} · ${reservation.time}'),
          Text(reservation.status, style: const TextStyle(color: Color(0xFF00A85A), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class TimeRow extends StatelessWidget {
  const TimeRow({required this.time, required this.status, super.key});

  final String time;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          const Icon(Icons.schedule, color: Color(0xFF00A85A), size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(time, style: const TextStyle(fontWeight: FontWeight.w700))),
          Text(status, style: const TextStyle(color: Color(0xFF00A85A), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class PreferenceRow extends StatelessWidget {
  const PreferenceRow({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
        Flexible(child: Text(value, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w700))),
      ],
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill({
    required this.text,
    this.background = const Color(0xFFE8F5EF),
    this.foreground = const Color(0xFF00A85A),
    super.key,
  });

  final String text;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: TextStyle(color: foreground, fontWeight: FontWeight.bold)),
    );
  }
}
