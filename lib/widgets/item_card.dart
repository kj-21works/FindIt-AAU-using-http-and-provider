import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/item_model.dart';
import '../utils/app_theme.dart';

class ItemCard extends StatelessWidget {
  final Item item;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ItemCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      _StatusBadge(status: item.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _InfoRow(
                    icon: Icons.category_outlined,
                    text: item.category,
                  ),
                  const SizedBox(height: 3),
                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    text: item.location,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDate(),
                      Row(
                        children: [
                          _ActionIconButton(
                            icon: Icons.edit_outlined,
                            color: AppTheme.primaryGreen,
                            tooltip: 'Edit',
                            onTap: onEdit,
                          ),
                          const SizedBox(width: 4),
                          _ActionIconButton(
                            icon: Icons.delete_outline,
                            color: AppTheme.lostRed,
                            tooltip: 'Delete',
                            onTap: onDelete,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    final url = item.imageUrl.isNotEmpty
        ? item.imageUrl
        : AppConstants.placeholderImage;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: CachedNetworkImage(
        imageUrl: url,
        height: 160,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: 160,
          color: AppTheme.lightGreen,
          child: const Center(
            child: CircularProgressIndicator(
              color: AppTheme.primaryGreen,
              strokeWidth: 2,
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          height: 160,
          color: AppTheme.lightGreen,
          child: const Center(
            child: Icon(Icons.image_not_supported_outlined,
                size: 40, color: AppTheme.primaryGreen),
          ),
        ),
      ),
    );
  }

  Widget _buildDate() {
    String formatted = '';
    try {
      final dt = DateTime.parse(item.date);
      formatted = DateFormat('MMM dd, yyyy').format(dt);
    } catch (_) {
      formatted = item.date;
    }
    return Row(
      children: [
        const Icon(Icons.calendar_today_outlined, size: 13, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          formatted,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final isLost = status == 'Lost';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isLost
            ? AppTheme.lostRed.withValues(alpha: 0.12)
            : AppTheme.foundTeal.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isLost ? AppTheme.lostRed : AppTheme.foundTeal,
          width: 1,
        ),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isLost ? AppTheme.lostRed : AppTheme.foundTeal,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[600]),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, color: Colors.grey[700]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;
  const _ActionIconButton(
      {required this.icon,
      required this.color,
      required this.tooltip,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 20, color: color),
        ),
      ),
    );
  }
}
