import 'package:flutter/material.dart';
import 'package:foodlens_ai/data/exceptions/api_exception.dart';

class CommonStateWidget extends StatelessWidget {
  final bool isLoading;
  final bool hasError;
  final bool hasNoResult;
  final ApiException? error;
  final VoidCallback? onRetry;
  final String? emptyMessage;
  final Widget child;

  const CommonStateWidget({
    super.key,
    this.isLoading = false,
    this.hasError = false,
    this.hasNoResult = false,
    this.error,
    this.onRetry,
    this.emptyMessage,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    if (isLoading) {
      return _buildLoadingState(colorScheme);
    }

    if (hasError && error != null) {
      return _buildErrorState(context, error!, textTheme, colorScheme);
    }

    if (hasNoResult) {
      return _buildEmptyState(textTheme, colorScheme);
    }

    return child;
  }

  Widget _buildLoadingState(ColorScheme colorScheme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
        ),
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    ApiException error,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    final (icon, title, message) = _getErrorDisplay(context, error);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(icon, color: Colors.grey[400], size: 64),
            const SizedBox(height: 16),
            Text(
              title,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: .w600,
                color: Colors.grey[700],
              ),
              textAlign: .center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              textAlign: .center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(TextTheme textTheme, ColorScheme colorScheme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.search_off_outlined, color: Colors.grey[400], size: 64),
            const SizedBox(height: 16),
            Text(
              'No Data Found',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: .w600,
                color: Colors.grey[700],
              ),
              textAlign: .center,
            ),
            const SizedBox(height: 8),
            Text(
              emptyMessage ?? 'We couldn\'t find data matching your search.',
              style: textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              textAlign: .center,
            ),
          ],
        ),
      ),
    );
  }

  (IconData icon, String title, String message) _getErrorDisplay(
    BuildContext context,
    ApiException error,
  ) {
    switch (error.type) {
      case .network:
        return (
          Icons.wifi_off_outlined,
          'No Internet Connection',
          'Please check your internet connection and try again.',
        );
      case .server:
        return (
          Icons.cloud_off_outlined,
          'Server Error',
          'Our server is experiencing issues. Please try again later.',
        );
      case .client:
        return (Icons.error_outline, 'Request Error', error.message);
      case .unknown:
        return (Icons.error_outline, 'Something Went Wrong', error.message);
    }
  }
}
