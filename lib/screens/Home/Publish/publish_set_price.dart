import 'package:flutter/material.dart';
import 'route_publishing_coordinator.dart';
import 'publish_return.dart';

void main() {
  runApp(MaterialApp(
    home: PricePerSeatScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class PricePerSeatScreen extends StatefulWidget {
  const PricePerSeatScreen({super.key});

  @override
  _PricePerSeatScreenState createState() => _PricePerSeatScreenState();
}

class _PricePerSeatScreenState extends State<PricePerSeatScreen> {
  // Initial price
  int _minPrice = 50;
  int _maxPrice = 0;
  final _coordinator = RoutePublishingCoordinator();
  int _price = 320;
  int _recommendedPrice = 0;

  // Function to decrease price
  void _decreasePrice() {
    setState(() {
      if (_price > _minPrice && _price - 10 > _minPrice) _price -= 10;
    });
  }

  // Function to increase price
  void _increasePrice() {
    setState(() {
      if (_price < _maxPrice && _price + 10 < _maxPrice) _price += 10;
    });
  }

  void _handlePriceSet() {
    _coordinator.updatePrice(amount: _price.toDouble(), currency: 'INR');

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ReturnRideScreen()),
    );
  }

  int _calculatePrice(double distance) {
    return (distance * 5.5 / 10).round() * 10 + 50;
  }

  @override
  void initState() {
    super.initState();
    _price =
        _calculatePrice(_coordinator.getDistance()); // Initialize `_price` here
    _recommendedPrice = _price;
    _maxPrice = (_recommendedPrice + _recommendedPrice * 0.35).round();
    _minPrice = (_recommendedPrice - _recommendedPrice * 0.35).round();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // Navigate back
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text(
              'Set your price per seat',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrease button
                GestureDetector(
                  onTap: _decreasePrice,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue.withOpacity(0.2),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Icon(Icons.remove, color: Colors.blue, size: 32),
                  ),
                ),
                SizedBox(width: 30),
                // Price display
                Text(
                  '₹$_price',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 30),
                // Increase button
                GestureDetector(
                  onTap: _increasePrice,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue.withOpacity(0.2),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Icon(Icons.add, color: Colors.blue, size: 32),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Recommended price range
            Container(
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                'Recommended price: ${_recommendedPrice - 10} - ${_recommendedPrice + 10}',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            SizedBox(height: 40),
            // Description
            Text(
              'Perfect price for the ride!\nYou’ll get passengers in no time.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            Spacer(),
            // Next button
            Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: () {
                  // Add navigation or action here
                  _handlePriceSet();
                  // Navigator.pushNamed(context, '/publish_return');
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black54,
                  ),
                  padding: EdgeInsets.all(16),
                  child: Icon(Icons.arrow_forward, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
