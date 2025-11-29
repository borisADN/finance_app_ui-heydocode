import 'package:application/helper/colors.dart';
import 'package:application/screens/card_screen.dart';
import 'package:application/screens/drawer.dart';
import 'package:application/widgets/bottom_item.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int touchedIndex = -1;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final resWidth = MediaQuery.of(context).size.width;
    final resHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      key: _scaffoldKey,
      drawer: DrawerScreen(),
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: GestureDetector(
          onTap: () {
            _scaffoldKey.currentState!.openDrawer();
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/images/menu.png", color: Colors.white),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset("assets/images/my_profile.jpg"),
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.only(left: 10, right: 10),
        children: [
          SizedBox(height: resHeight * 0.025),
          Text(
            "Votre solde",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: resHeight * 0.025),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CardScreen()),
              );
            },
            child: Container(
              height: resHeight * 0.125,
              decoration: BoxDecoration(
                color: ksecondarycolor,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Nov 27, 2025",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        SizedBox(height: 5),
                        Text(
                          "856250 FCFA",
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "15%",
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge!.copyWith(color: Colors.green),
                        ),
                        SizedBox(width: 5),
                        Icon(Icons.arrow_upward, color: Colors.green),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: resHeight * 0.025),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ActionIcon(icon: Icons.arrow_upward, color: kprimarycolor),
              ActionIcon(icon: Icons.arrow_downward, color: kprimarycolor),
              ActionIcon(icon: Icons.food_bank, color: kprimarycolor),
              ActionIcon(
                icon: Icons.charging_station_rounded,
                color: kprimarycolor,
              ),
            ],
          ),
          SizedBox(height: resHeight * 0.025),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Activités",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Container(
                width: resWidth * 0.25,
                decoration: BoxDecoration(
                  color: ksecondarycolor,
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Center(
                    child: Text(
                      "Récents",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: resHeight * 0.025),
          Container(height: resHeight * 0.3, child: BarChart(mainBarData())),
          SizedBox(height: resHeight * 0.025),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 30),
        child: Container(
          decoration: BoxDecoration(
            color: ksecondarycolor,
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BottomItem(
                  onTap: () {
                    setState(() {
                      bottomIndex = 0;
                    });
                  },
                  icon: Icons.home,
                  active: bottomIndex == 0 ? true : false,
                ),
                BottomItem(
                  onTap: () {
                    setState(() {
                      bottomIndex = 1;
                    });
                  },
                  active: bottomIndex == 1 ? true : false,
                  icon: Icons.notifications,
                ),
                BottomItem(
                  onTap: () {
                    setState(() {
                      bottomIndex = 2;
                    });
                  },
                  active: bottomIndex == 2 ? true : false,
                  icon: Icons.chat_bubble,
                ),
                BottomItem(
                  onTap: () {
                    setState(() {
                      bottomIndex = 3;
                    });
                  },
                  active: bottomIndex == 3 ? true : false,
                  icon: Icons.settings,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    Color barColor = kprimarycolor,
    double width = 15,
    List<int> showTooltips = const [],
  }) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: barColor,
          width: width,
          borderSide: BorderSide(color: Colors.white, width: 1),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 15,
            color: ksecondarycolor,
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(7, (i) {
    switch (i) {
      case 0:
        return makeGroupData(0, 5);
      case 1:
        return makeGroupData(1, 6.5);
      case 2:
        return makeGroupData(2, 5);
      case 3:
        return makeGroupData(3, 7.5);
      case 4:
        return makeGroupData(4, 9);
      case 5:
        return makeGroupData(5, 11.5);
      case 6:
        return makeGroupData(6, 6.5);
      default:
        return throw Error();
    }
  });

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (group) {
            switch (group.barRods.first.color) {
              case kprimarycolor:
                return kprimarycolor;
              case ksecondarycolor:
                return ksecondarycolor;
              default:
                return Colors.white;
            }
          },
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            String weekDay;
            switch (group.x) {
              case 0:
                weekDay = 'Jan';
                break;
              case 1:
                weekDay = 'Fev';
                break;
              case 2:
                weekDay = 'Mars';
                break;
              case 3:
                weekDay = 'Avril';
                break;
              case 4:
                weekDay = 'Mai';
                break;
              case 5:
                weekDay = 'Juin';
                break;
              case 6:
                weekDay = 'Juil';
                break;
              default:
                throw Error();
            }
            return BarTooltipItem(
              '$weekDay\n',
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: (rod.toY - 1).toString(),
                  style: const TextStyle(
                    color: kprimarycolor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            );
          },
        ),
        touchCallback: (FlTouchEvent event, barTouchResponse) {
          setState(() {
            if (!event.isInterestedForInteractions ||
                barTouchResponse == null ||
                barTouchResponse.spot == null) {
              touchedIndex = -1;
              return;
            }
            touchedIndex = barTouchResponse.spot!.touchedBarGroupIndex;
          });
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: getTitles,
            reservedSize: 38,
          ),
        ),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      barGroups: showingGroups(),
      gridData: FlGridData(show: false),
    );
  }

  Widget getTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    Widget text;
    switch (value.toInt()) {
      case 0:
        text = const Text('Jan', style: style);
        break;
      case 1:
        text = const Text('Fev', style: style);
        break;
      case 2:
        text = const Text('Mars', style: style);
        break;
      case 3:
        text = const Text('Avril', style: style);
        break;
      case 4:
        text = const Text('Mai', style: style);
        break;
      case 5:
        text = const Text('Juin', style: style);
        break;
      case 6:
        text = const Text('Juil', style: style);
        break;
      default:
        text = const Text('', style: style);
        break;
    }
    return SideTitleWidget(meta: meta, space: 16, child: text);
  }
}

class ActionIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const ActionIcon({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ksecondarycolor, // Assurez-vous que ksecondarycolor est défini
        borderRadius: BorderRadius.all(Radius.circular(25)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Icon(icon, color: color, size: 35),
      ),
    );
  }
}

// Container(
              //   decoration: BoxDecoration(
              //     color: ksecondarycolor,
              //     borderRadius: BorderRadius.all(Radius.circular(25)),
              //   ),
              //   child: Padding(
              //     padding: const EdgeInsets.all(15.0),
              //     child: Icon(
              //       Icons.arrow_upward,
              //       color: kprimarycolor,
              //       size: 35,
              //     ),
              //   ),
              // ),