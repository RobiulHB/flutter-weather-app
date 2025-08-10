import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const WeatherApp());

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: Colors.white),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF121C3B), Color(0xFF3F2B83), Color(0xFF9D52AC)],
            stops: [0.0, 0.55, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Text(
                  "North America\nMax: 24°   Min:18°",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("7-Days Forecasts",
                      style: Theme.of(context).textTheme.titleMedium),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 120,
                  child: Row(
                    children: [
                      const ChevronButton(isLeft: true),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i) => ForecastChip(
                            temp: ["19°", "18°", "18°", "19°"][i],
                            day: ["Mon", "Tue", "Wed", "Thu"][i],
                            icon: i.isEven
                                ? CupertinoIcons.cloud_drizzle_fill
                                : CupertinoIcons.cloud_rain_fill,
                          ),
                          separatorBuilder: (_, __) => const SizedBox(width: 14),
                          itemCount: 4,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const ChevronButton(isLeft: false),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const AirQualityCard(),
                const Spacer(),
                const Row(
                  children: [
                    Expanded(
                      child: InfoTile(
                        title: "SUNRISE",
                        big: "5:28 AM",
                        sub: "Sunset: 7.25PM",
                        icon: CupertinoIcons.sun_max,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: InfoTile(
                        title: "UV INDEX",
                        big: "4",
                        sub: "Moderate",
                        icon: CupertinoIcons.sun_min,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ForecastChip extends StatelessWidget {
  final String temp;
  final String day;
  final IconData icon;
  const ForecastChip({
    super.key,
    required this.temp,
    required this.day,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 82,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A2ECF), Color(0xFF6E73DE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(temp, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 8),
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(day, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
        ],
      ),
    );
  }
}

class ChevronButton extends StatelessWidget {
  final bool isLeft;
  const ChevronButton({super.key, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 72,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        isLeft ? CupertinoIcons.chevron_left : CupertinoIcons.chevron_right,
        color: Colors.white,
        size: 18,
      ),
    );
  }
}

class AirQualityCard extends StatelessWidget {
  const AirQualityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 174,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3E2D8F), Color(0xFF9D52AC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF504E4E).withOpacity(0.25),
            offset: const Offset(2, 2),
            blurRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              OutlinedIcon(icon: CupertinoIcons.scope, size: 20),
              SizedBox(width: 8),
              Text("AIR QUALITY", style: TextStyle(fontSize: 16, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            "3-Low Health Risk",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: Colors.white),
          ),
          const Spacer(),
          Row(
            children: const [
              Text("See more", style: TextStyle(fontSize: 16, color: Colors.white)),
              Spacer(),
              Icon(CupertinoIcons.chevron_right, color: Colors.white, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}

class OutlinedIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  const OutlinedIcon({super.key, required this.icon, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + 8,
      height: size + 8,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: size, color: Colors.white),
    );
  }
}

class InfoTile extends StatelessWidget {
  final String title;
  final String big;
  final String sub;
  final IconData icon;
  const InfoTile({
    super.key,
    required this.title,
    required this.big,
    required this.sub,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.35)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
            ],
          ),
          const Spacer(),
          Text(big, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(color: Colors.white.withOpacity(0.8))),
        ],
      ),
    );
  }
}
