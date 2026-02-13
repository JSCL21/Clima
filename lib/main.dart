import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clima App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ==================== PANTALLA PRINCIPAL ====================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos simulados del clima
    const String ciudad = 'Buenos Aires';
    const int temperatura = 24;
    const String condicionClima = 'soleado';
    const String descripcion = 'Cielo despejado';

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF87CEEB), // Azul cielo
              Color(0xFF1E90FF), // Azul más oscuro
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Nombre de la ciudad
              const Text(
                ciudad,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              
              // Icono del clima
              Icon(
                _getWeatherIcon(condicionClima),
                size: 120,
                color: Colors.yellow,
              ),
              const SizedBox(height: 20),
              
              // Temperatura actual
              Text(
                '$temperatura°C',
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.w300,
                  color: Colors.white,
                ),
              ),
              
              // Descripción del clima
              Text(
                descripcion,
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 50),
              
              // Botón para ver detalles
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DetailsScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1E90FF),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.info_outline),
                label: const Text(
                  'Ver Detalles',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Función para obtener el icono según la condición climática
  IconData _getWeatherIcon(String condition) {
    switch (condition) {
      case 'soleado':
        return Icons.wb_sunny;
      case 'nublado':
        return Icons.cloud;
      case 'lluvia':
        return Icons.water_drop;
      case 'tormenta':
        return Icons.thunderstorm;
      case 'nieve':
        return Icons.ac_unit;
      default:
        return Icons.wb_sunny;
    }
  }
}

// ==================== PANTALLA DE DETALLES ====================
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos simulados adicionales
    const int humedad = 65;
    const double velocidadViento = 12.5;
    const String ciudad = 'Buenos Aires';

    // Pronóstico simulado para los próximos días
    final List<Map<String, dynamic>> pronostico = [
      {'dia': 'Lunes', 'temp': 26, 'icon': Icons.wb_sunny, 'color': Colors.orange},
      {'dia': 'Martes', 'temp': 23, 'icon': Icons.cloud, 'color': Colors.grey},
      {'dia': 'Miércoles', 'temp': 20, 'icon': Icons.water_drop, 'color': Colors.blue},
      {'dia': 'Jueves', 'temp': 25, 'icon': Icons.wb_sunny, 'color': Colors.orange},
      {'dia': 'Viernes', 'temp': 22, 'icon': Icons.thunderstorm, 'color': Colors.purple},
      {'dia': 'Sábado', 'temp': 24, 'icon': Icons.wb_sunny, 'color': Colors.orange},
      {'dia': 'Domingo', 'temp': 21, 'icon': Icons.cloud, 'color': Colors.grey},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles del Clima'),
        backgroundColor: const Color(0xFF1E90FF),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF87CEEB),
              Color(0xFF1E90FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Información de la ciudad
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  ciudad,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              
              // Fila con información de humedad y viento
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Humedad
                    _buildInfoCard(
                      icon: Icons.water_drop,
                      label: 'Humedad',
                      value: '$humedad%',
                      color: Colors.blue,
                    ),
                    // Velocidad del viento
                    _buildInfoCard(
                      icon: Icons.air,
                      label: 'Viento',
                      value: '${velocidadViento.toString()} km/h',
                      color: Colors.green,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Título del pronóstico
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      'Pronóstico de 7 días',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 15),
              
              // Lista del pronóstico (ListView)
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  itemCount: pronostico.length,
                  itemBuilder: (context, index) {
                    final dia = pronostico[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        leading: Icon(
                          dia['icon'],
                          size: 40,
                          color: dia['color'],
                        ),
                        title: Text(
                          dia['dia'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        trailing: Text(
                          '${dia['temp']}°C',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: dia['color'],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              // Botón para volver
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1E90FF),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text(
                    'Volver',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget reutilizable para las tarjetas de información
  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
