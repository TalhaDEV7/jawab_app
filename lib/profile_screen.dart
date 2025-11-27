import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 20),

              /// Profile circle
              const CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xffEDE7FF),
                child: Icon(Icons.person, size: 55, color: Color(0xff8A63F8)),
              ),

              const SizedBox(height: 12),

              /// Name
              const Text(
                "Nesrine Hamdane",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff8A63F8),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "@Nes_Hamdene",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Phd. Philosophy",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 30),
              const Text(
                "Experienced President of university and establishing private English Curriculums schools with a demonstrated history of working in the civil engineering projects in different countries. Skilled in E-Learning, Intercultural Communication, Analytical Skills, Coaching, and Strategic Planning. Strong business development professional with a Doctor of Philosophy (PhD) focused in Project Management from The University of Manchester",
                style: TextStyle(
                  fontFamily: "Cairo-regular",
                  fontSize: 14,
                  
                  color: Colors.black,
                ),
              ),


              /// edit profile button
              
              
            profileActionRow(),
            const SizedBox(height: 20,),
            Align(
              alignment: Alignment.topLeft,
              child: const Text(
                  "Points Earned",
                  style: TextStyle(
                    fontFamily: "cairo-bold",

                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff8A63F8),
                  ),
                ),
            ),
              /// point card-
              pointsChartCard(),

              const SizedBox(height: 10),

             

              const SizedBox(height: 25),

              /// history 
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "History",
                  style: TextStyle(
                    fontFamily: "cairo-bold",
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                    color: Color(0xff8A63F8),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              _historyTile("Questions", "122"),
              _historyTile("Polls", "56"),
              _historyTile("Answers", "335"),

              const SizedBox(height: 30),

              /// LOGOUT BUTTON 
              _roundedButton(
                label: "Logout",
                svgPath: 'assets/svg/log-out.svg',
                color: const Color(0xff8A63F8),
              ),

              const SizedBox(height: 20),

              ///  DELETE ACCOUNT BUTTON 
              _roundedButton(
                label: "Delete my Account",
                svgPath: 'assets/svg/user-x.svg',
                color:const Color(0xff8A63F8),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _historyTile(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.history, size: 22, color: Color(0xff8A63F8)),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(value),
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _roundedButton({
    required String label,
    required String svgPath,
    required Color color,
  }) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            svgPath,
            height: 24,
            width: 24,
            color: color,
            ),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontFamily: "Cairo-Medium",
              fontWeight: FontWeight.w500,
              color: color,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
Widget pointsChartCard() {
  return Container(
    padding: const EdgeInsets.all(20),
    margin: const EdgeInsets.only(top: 15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Big Number
        const Text(
          "540",
          style: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.bold,
            color: Color(0xff8A63F8),
          ),
        ),
        const Text("Points"),

        const SizedBox(height: 20),

        // Line Chart
        SizedBox(
          height: 180,
          child: LineChart(
            LineChartData(
              minX: 0,
              maxX: 6,
              minY: 0,
              maxY: 40,
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    getTitlesWidget: (value, meta) {
                      const days = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
                      return Text(
                        days[value.toInt()],
                        style: const TextStyle(fontSize: 12),
                      );
                    },
                  ),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: const [
                    FlSpot(0, 15),
                    FlSpot(1, 20),
                    FlSpot(2, 23),
                    FlSpot(3, 35),
                    FlSpot(4, 32),
                    FlSpot(5, 28),
                    FlSpot(6, 21),
                  ],
                  isCurved: true,
                  color: const Color(0xff8A63F8),
                  barWidth: 3,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xff8A63F8).withOpacity(0.35),
                        const Color(0xff8A63F8).withOpacity(0.05),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

}
Widget profileActionRow() {
  return Padding(
    padding: const EdgeInsets.only(top: 15),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Edit Profile Button
        Container(
          padding: const EdgeInsets.only(top: 18, bottom: 18, left: 93, right: 59),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                blurRadius: 8,
                offset: Offset(0, 3),
                color: Colors.black.withOpacity(0.12),
              ),
            ],
          ),
          child: Row(
            children: [
              SvgPicture.asset(
              'assets/svg/square-pen.svg',
              width: 24,
              height: 24,
              color: Colors.grey,            
              colorBlendMode: BlendMode.srcIn,
            ),
              const SizedBox(width: 10),
              const Text(
                "Edit Profile",
                style: TextStyle(
                  fontFamily: "Cairo-Medium",
                  fontSize: 14,
                  color: Color.fromARGB(255, 158, 158, 158),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        
        SizedBox(width: 2),
        // Settings Button
        Container(
          padding: const EdgeInsets.only(top: 17.02, bottom: 17.02, left: 18.0, right: 18.04),

          
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                blurRadius: 8,
                offset: Offset(0, 3),
                color: Colors.black.withOpacity(0.12),
              ),
            ],
          ),
          child: Center(
            child: SvgPicture.asset(
  'assets/svg/settings.svg',
  width: 24,
  height: 24,
  colorFilter: const ColorFilter.mode(
    Colors.grey,
    BlendMode.srcIn,
  ),
),
          )
        ),
      ],
    ),
  );
}


