import 'package:flutter/material.dart';


class BookingListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> hotels = [
    {
      'label': 'Bao bữa sáng',
      'image': 'https://images.unsplash.com/photo-1506744038136-46273834b3fb', // replace with actual
      'name': 'aNhill Boutique',
      'rating': 9.5,
      'ratingText': 'Xuất sắc',
      'reviewCount': 95,
      'location': 'Huế',
      'distance': 0.6,
      'roomType': '1 suite riêng tư',
      'beds': 1,
      'price': 109,
      'currency': 'US\$',
      'note': 'Đã bao gồm thuế và phí',
    },
    {
      'label': 'Bao bữa sáng',
      'image': 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0', // replace with actual
      'name': 'An Nam Hue Boutique',
      'rating': 9.2,
      'ratingText': 'Tuyệt hảo',
      'reviewCount': 34,
      'location': 'Cư Chinh',
      'distance': 0.9,
      'roomType': '1 phòng khách sạn',
      'beds': 1,
      'price': 20,
      'currency': 'US\$',
      'note': 'Đã bao gồm thuế và phí',
    },
    {
      'label': null,
      'image': 'https://images.unsplash.com/photo-1494526585095-c41746248156', // replace with actual
      'name': 'Huế Jade Hill Villa',
      'rating': 8.0,
      'ratingText': 'Rất tốt',
      'reviewCount': 1,
      'location': 'Cư Chinh',
      'distance': 1.3,
      'roomType': '1 biệt thự nguyên căn – 1.000 m²',
      'details': '4 giường · 3 phòng ngủ · 1 phòng khách · 3 phòng tắm',
      'beds': null,
      'price': 285,
      'currency': 'US\$',
      'note': 'Đã bao gồm thuế và phí',
      'extraNote': 'Chỉ còn 1 căn với giá này trên Booking.com',
      'noPrepay': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 1,
        title: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.orange, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Xung quanh vị trí hiện tại',
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              VerticalDivider(color: Colors.grey, thickness: 1, width: 15),
              Text(
                '23 thg 10 - 24 thg 10',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // Sorting/filtering/map row
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.grey[300]!))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildOption(Icons.sort, 'Sắp xếp'),
                _buildOption(Icons.filter_list, 'Lọc'),
                _buildOption(Icons.map, 'Bản đồ'),
              ],
            ),
          ),
          // Item count text
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('757 chỗ nghỉ', style: TextStyle(fontWeight: FontWeight.w500)),
          ),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) => Divider(height: 1),
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                final item = hotels[index];
                return _buildHotelCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        SizedBox(width: 4),
        Text(label, style: TextStyle(color: Colors.black87, fontSize: 14))
      ],
    );
  }

  Widget _buildHotelCard(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          // Image with label
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(
                  item['image'],
                  width: 100,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              if (item['label'] != null)
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item['label'],
                      style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hotel name and favorite icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        item['name'],
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.favorite_border)
                  ],
                ),
                SizedBox(height: 4),
                // Rating and reviews
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade700,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item['rating'].toString(),
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      item['ratingText'],
                      style: TextStyle(fontSize: 12),
                    ),
                    Text(' · ${item['reviewCount']} đánh giá', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                  ],
                ),
                SizedBox(height: 4),
                // Location
                Row(
                  children: [
                    Icon(Icons.location_pin, size: 14, color: Colors.black54),
                    SizedBox(width: 4),
                    Text(
                      '${item['location']} · Cách bạn ${item['distance']}km',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                // Room info
                Text(
                  item['roomType'] + (item['beds'] != null ? ': ${item['beds']} giường' : ''),
                  style: TextStyle(fontSize: 12, color: Colors.black87),
                ),
                if (item['details'] != null)
                  Text(
                    item['details'],
                    style: TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                SizedBox(height: 6),
                // Price info
                RichText(
                  text: TextSpan(
                    text: '${item['currency']}',
                    style: TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(
                        text: item['price'].toString(),
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Text(item['note'], style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                if (item['extraNote'] != null)
                  Text(
                    item['extraNote'],
                    style: TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.w500),
                  ),
                if (item['noPrepay'] == true)
                  Row(
                    children: [
                      Icon(Icons.check, color: Colors.red, size: 14),
                      SizedBox(width: 4),
                      Text('Không cần thanh toán trước', style: TextStyle(fontSize: 12, color: Colors.red)),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}