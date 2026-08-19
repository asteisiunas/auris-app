// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$matchesHash() => r'97f531b55caad8bd5839be26f986e6230e2a6b15';

/// See also [matches].
@ProviderFor(matches)
final matchesProvider = AutoDisposeFutureProvider<List<Match>>.internal(
  matches,
  name: r'matchesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$matchesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MatchesRef = AutoDisposeFutureProviderRef<List<Match>>;
String _$matchControllerHash() => r'6c0e7e92e80c52a87a080cfc5bedbab82b4a2308';

/// See also [MatchController].
@ProviderFor(MatchController)
final matchControllerProvider =
    AutoDisposeNotifierProvider<MatchController, AsyncValue<void>>.internal(
      MatchController.new,
      name: r'matchControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$matchControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MatchController = AutoDisposeNotifier<AsyncValue<void>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
