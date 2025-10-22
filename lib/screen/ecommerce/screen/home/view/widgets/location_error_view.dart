import 'package:flutter/material.dart';

class LocationErrorView extends StatelessWidget {
  final String errorMessage;
  final bool isLocationError;
  final VoidCallback onRetry;
  final VoidCallback? onOpenSettings;

  const LocationErrorView({
    super.key,
    required this.errorMessage,
    required this.isLocationError,
    required this.onRetry,
    this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon
            Icon(
              isLocationError ? Icons.location_off : Icons.error_outline,
              size: 60,
              color: Colors.red,
            ),
            const SizedBox(height: 20),

            // Error message
            Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Retry button
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Try Again'),
            ),

            // Settings button (for location errors)
            if (isLocationError && onOpenSettings != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: TextButton(
                  onPressed: onOpenSettings,
                  child: const Text('Open Settings'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
