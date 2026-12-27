import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/auth_screen.dart';
import '../features/auth/providers/auth_provider.dart';
import '../features/chat/presentation/chat_room_screen.dart';
import '../features/chat/presentation/chats_list_screen.dart';
import '../features/favourites/presentation/favourites_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/listings/presentation/book_detail_screen.dart';
import '../features/listings/presentation/my_listings_screen.dart';
import '../features/listings/presentation/sell_book_screen.dart';
import '../features/notifications/presentation/notifications_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/profile/presentation/account_screen.dart';
import '../features/profile/presentation/admin_moderation_screen.dart';
import '../features/profile/presentation/edit_profile_screen.dart';
import '../features/profile/presentation/seller_profile_screen.dart';
import '../features/search/presentation/isbn_scanner_screen.dart';
import '../features/search/presentation/search_screen.dart';
import '../features/transactions/presentation/offers_screen.dart';
import '../features/transactions/presentation/transaction_detail_screen.dart';
import '../features/transactions/presentation/transactions_screen.dart';
import 'app_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      if (auth.isLoading) return null;

      final loc = state.matchedLocation;
      final isAuthRoute = loc == '/auth';
      final isOnboardingRoute = loc == '/onboarding';

      if (!auth.isAuthenticated) {
        return isAuthRoute ? null : '/auth';
      }
      if (auth.needsOnboarding) {
        return isOnboardingRoute ? null : '/onboarding';
      }
      if (isAuthRoute || isOnboardingRoute) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/auth',
        builder: (_, _) => const AuthScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, _) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favourites',
                builder: (_, _) => const FavouritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/sell',
                builder: (_, _) => const SellBookScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/chats',
                builder: (_, _) => const ChatsListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/account',
                builder: (_, _) => const AccountScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/search',
        builder: (_, state) => SearchScreen(
          initialQuery: state.uri.queryParameters['q'],
          initialCategory: state.uri.queryParameters['category'],
        ),
      ),
      GoRoute(
        path: '/scan-isbn',
        builder: (_, _) => const IsbnScannerScreen(),
      ),
      GoRoute(
        path: '/listing/:id',
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BookDetailScreen(listingId: id);
        },
      ),
      GoRoute(
        path: '/my-listings',
        builder: (_, _) => const MyListingsScreen(),
      ),
      GoRoute(
        path: '/chat/:id',
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ChatRoomScreen(conversationId: id);
        },
      ),
      GoRoute(
        path: '/offers',
        builder: (_, _) => const OffersScreen(),
      ),
      GoRoute(
        path: '/transactions',
        builder: (_, _) => const TransactionsScreen(),
      ),
      GoRoute(
        path: '/transactions/:id',
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return TransactionDetailScreen(transactionId: id);
        },
      ),
      GoRoute(
        path: '/seller/:id',
        builder: (_, state) {
          final id = int.parse(state.pathParameters['id']!);
          return SellerProfileScreen(userId: id);
        },
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (_, _) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/admin',
        builder: (_, _) => const AdminModerationScreen(),
      ),
    ],
  );
});
