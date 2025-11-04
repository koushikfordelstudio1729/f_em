import 'dart:io';

import 'package:em_signer_flutter/commons/data/repositories/o_auth_repository_impl.dart';
import 'package:em_signer_flutter/commons/presenters/providers/centralized_datasource_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// These Providers will be used to provide the required dependencies to the
/// Signup Page ViewModel and Login Page ViewModel
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

// Provide the global key through a provider
final navigatorKeyProvider = Provider((ref) => appNavigatorKey);

// Google Sign In Provider
final googleSignInProvider = Provider(
  (ref) => Platform.isIOS
      ? GoogleSignIn(
          scopes: [
            'email',
            'profile',
            'openid',
          ],
        )
      : GoogleSignIn(
          scopes: [
            'email',
            'profile',
            'openid',
          ],
        ),
);

// OAuth Repository Provider
final oAuthRepositoryProvider = Provider((ref) {
  // return OAuthRepositoryImpl(
  //   ref.read(googleSignInProvider),
  //   FirebaseAuth.instance,
  //   ref.read(centralizedDatasourceProvider),
  // );
  return OAuthRepositoryImpl(
    ref.read(googleSignInProvider),
    ref.read(centralizedDatasourceProvider),
    navigatorKey: appNavigatorKey,
  );
})
  ..registerProvider();
