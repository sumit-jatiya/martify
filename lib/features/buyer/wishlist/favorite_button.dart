import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../buyer/home/home_screen.dart'; // or wherever your ProductModel is defined
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../controllers/wishlist_controller.dart';

/// Animated favorite / wishlist button that adds/removes product from Firestore wishlist.
/// Usage: FavoriteButton(product: product)
class FavoriteButton extends ConsumerStatefulWidget {
  final ProductModel product;
  const FavoriteButton({super.key, required this.product});

  @override
  ConsumerState<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends ConsumerState<FavoriteButton> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  bool _isLiked = false;
  bool _loading = true; // while checking firestore

  final _fire = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  StreamSubscription? _wishlistSub;

  @override
  void initState() {

      super.initState();
      _wishlistSub = FirebaseFirestore.instance
          .collection('wishlist')
          .snapshots()
          .listen((snapshot) {
        if (mounted) {
          setState(() {
            // update your UI safely
          });
        }
      });


    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
    _scale = Tween<double>(begin: 1.0, end: 1.25).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));

    // initial check if already in wishlist
    _checkWishlistStatus();
  }

  @override
  void dispose() {
    _wishlistSub?.cancel();

    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _checkWishlistStatus() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      setState(() {
        _isLiked = false;
        _loading = false;
      });
      return;
    }

    try {
      final q = await _fire
          .collection('wishlist')
          .where('userId', isEqualTo: uid)
          .where('productId', isEqualTo: widget.product.id)
          .limit(1)
          .get();

      setState(() {
        _isLiked = q.docs.isNotEmpty;
        _loading = false;
      });
    } catch (e) {
      // silently fail; allow user to toggle
      setState(() {
        _isLiked = false;
        _loading = false;
      });
    }
  }

  Future<void> _toggleLike() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to use wishlist')),
      );
      return;
    }

    setState(() => _loading = true);

    if (!_isLiked) {
      // add to wishlist
      try {
        await ref.read(wishlistControllerProvider.notifier).addToWishlist({
          'productId': widget.product.id,
          'name': widget.product.name,
          'price': widget.product.price,
          'imageUrl': widget.product.imageUrl,
          'userId': uid,
        });

        // animate heart
        await _ctrl.forward();
        await _ctrl.reverse();

        setState(() {
          _isLiked = true;
          _loading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Added to wishlist'),
        ));
      } catch (e) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add: $e')));
      }
    } else {
      // remove from wishlist (delete all matching docs)
      try {
        await ref.read(wishlistControllerProvider.notifier).removeFromWishlist(widget.product.id);

        // small pop animation
        await _ctrl.forward();
        await _ctrl.reverse();

        setState(() {
          _isLiked = false;
          _loading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Removed from wishlist'),
        ));
      } catch (e) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to remove: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // while checking firestore, show placeholder to avoid flicker
    if (_loading) {
      return const SizedBox(
        width: 42,
        height: 42,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }

    return GestureDetector(
      onTap: _toggleLike,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: _isLiked ? Colors.pink.shade50 : Colors.white.withOpacity(0.04),
            shape: BoxShape.circle,
            boxShadow: _isLiked
                ? [BoxShadow(color: Colors.pink.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))]
                : [BoxShadow(color: Colors.black12, blurRadius: 4)],
          ),
          child: Icon(
            _isLiked ? Icons.favorite : Icons.favorite_border,
            color: _isLiked ? Colors.pink : Colors.grey.shade700,
            size: 22,
          ),
        ),
      ),
    );
  }
}
