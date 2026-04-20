import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> offers = ["Summer Sale", "Winter Bonanza", "Festival Special"];

    List<Map<String, String>> places = [
      {
        "name": "Goa",
        "location": "India",
        "image": "https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=400",
        "price": "₹2500",
      },
      {
        "name": "Shimla",
        "location": "India",
        "image": "https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?w=400",
        "price": "₹3200",
      },
      {
        "name": "Kerala",
        "location": "India",
        "image": "https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=400",
        "price": "₹4100",
      },
      {
        "name": "Rajasthan",
        "location": "India",
        "image": "https://images.unsplash.com/photo-1477587458883-47145ed94245?w=400",
        "price": "₹1900",
      },
      {
        "name": "Manali",
        "location": "India",
        "image": "https://images.unsplash.com/photo-1626015365107-a7e5ca94b0c6?w=400",
        "price": "₹3800",
      },
      {
        "name": "Mysore",
        "location": "India",
        "image": "https://images.unsplash.com/photo-1570458436416-b8fcccfe883f?w=400",
        "price": "₹2100",
      },
    ];

    List<Map<String, String>> hotels = [
      {"name": "Grand Palace", "location": "Mumbai", "price": "₹3500"},
      {"name": "Sea View Inn", "location": "Goa", "price": "₹2800"},
      {"name": "Mountain Retreat", "location": "Shimla", "price": "₹4200"},
      {"name": "Desert Camp", "location": "Rajasthan", "price": "₹1900"},
      {"name": "Lake Side Resort", "location": "Udaipur", "price": "₹5000"},
    ];

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Tourist App",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        leading: const Icon(Icons.travel_explore, color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ── SEARCH BAR ──
              TextField(
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: "Search places...",
                  prefixIcon: const Icon(Icons.search),
                ),
              ),

              const SizedBox(height: 20),

              // ── TOP BANNER IMAGE (Image.network) ──
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  "https://images.unsplash.com/photo-1524492412937-b28074a5d7da?w=800",
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // ── OFFERS HORIZONTAL SCROLL ──
              const Text(
                "Offers",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: offers.map((e) =>
                    Container(
                      margin: const EdgeInsets.only(right: 10),
                      width: 180,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          e,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ).toList(),
                ),
              ),

              const SizedBox(height: 20),

              // ── HOTELS LIST (ListView.builder) ──
              const Text(
                "Popular Hotels",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: hotels.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.deepPurple.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.hotel,
                            color: Colors.deepPurple,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              hotels[index]["name"]!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              hotels[index]["location"]!,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          hotels[index]["price"]!,
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // ── PLACES GRID (GridView.builder) ──
              const Text(
                "Places",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: places.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image inside grid
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          child: Image.network(
                            places[index]["image"]!,
                            width: double.infinity,
                            height: 120,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                places[index]["name"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                places[index]["location"]!,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                places[index]["price"]!,
                                style: const TextStyle(
                                  color: Colors.deepPurple,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}