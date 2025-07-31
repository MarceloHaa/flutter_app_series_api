import 'package:app3_series_api/custom_drawer.dart';
import 'package:app3_series_api/tv_show_model.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class BaseScreen extends StatelessWidget {
  final Widget child;

  const BaseScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final currentLocation = GoRouterState.of(context).uri.toString();
    final isFavoritesPage = currentLocation == '/';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [Text('Eu Amo Séries 🎬')],
        ),
      ),
      drawer: CustomDrawer(),
      body: child,
      floatingActionButton: isFavoritesPage ? _buildSpeedDial(context) : null,
    );
  }

  Widget _buildSpeedDial(BuildContext context) {
    return SpeedDial(
      icon: Icons.sort,
      activeIcon: Icons.close,
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Colors.white,
      activeForegroundColor: Colors.white,
      activeBackgroundColor: Colors.red,
      visible: true,
      closeManually: false,
      curve: Curves.bounceIn,
      overlayColor: Colors.black,
      overlayOpacity: 0.5,
      tooltip: 'Opções de Ordenação',
      heroTag: 'speed-dial-hero-tag',
      animationCurve: Curves.elasticInOut,
      isOpenOnStart: false,
      animationDuration: const Duration(milliseconds: 500),
      spaceBetweenChildren: 4,
      direction: SpeedDialDirection.up,

      children: [
        SpeedDialChild(
          child: Icon(Icons.sort_by_alpha, color: Colors.white),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          label: 'Nome (A-Z)',
          labelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          labelBackgroundColor: Colors.white,
          onTap: () => _sortByName(context, ascending: true),
        ),

        SpeedDialChild(
          child: Icon(Icons.sort_by_alpha, color: Colors.white),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          label: 'Nome (Z-A)',
          labelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          labelBackgroundColor: Colors.white,
          onTap: () => _sortByName(context, ascending: false),
        ),

        SpeedDialChild(
          child: Icon(Icons.star, color: Colors.white),
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          label: 'Nota ⭐ (Maior)',
          labelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          labelBackgroundColor: Colors.white,
          onTap: () => _sortByRating(context, ascending: false),
        ),

        SpeedDialChild(
          child: Icon(Icons.star_border, color: Colors.white),
          backgroundColor: Colors.amber,
          foregroundColor: Colors.white,
          label: 'Nota ⭐ (Menor)',
          labelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          labelBackgroundColor: Colors.white,
          onTap: () => _sortByRating(context, ascending: true),
        ),
      ],
    );
  }
}

void _sortByName(BuildContext context, {required bool ascending}) {
  final tvShowModel = Provider.of<TvShowModel>(context, listen: false);
  tvShowModel.sortByName(ascending: ascending);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Ordenado por nome ${ascending ? '(A-Z)' : '(Z-A)'}'),
      duration: Duration(seconds: 2),
    ),
  );
}

void _sortByRating(BuildContext context, {required bool ascending}) {
  final tvShowModel = Provider.of<TvShowModel>(context, listen: false);
  tvShowModel.sortByRating(ascending: ascending);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        'Ordenado por nota ${ascending ? '(menor-maior)' : '(maior-menor)'}',
      ),
      duration: Duration(seconds: 2),
    ),
  );
}
