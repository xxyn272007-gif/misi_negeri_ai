// core/error/failure.dart
//
// Failure hierarchy dasar — TAD v1.2 bagian 27, Sprint 1 Development
// Specification bagian 17. Dipakai bersama fpdart `Either`/`TaskEither`
// di seluruh repository (Domain layer).
//
// Aturan: file ini TIDAK PERNAH mengimpor package Firebase/Hive/dsb.
// (Firebase Exit Strategy, TAD 7.1) — murni Dart, murni kontrak.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Kontrak dasar seluruh Failure di aplikasi.
abstract class Failure {
  String get message;
}

/// Failure generik lintas-fitur — dipakai langsung oleh repository mana pun
/// yang mengalami kegagalan pada lapisan infrastruktur umum (jaringan,
/// cache lokal), bukan kegagalan yang spesifik pada satu domain fitur.
@freezed
sealed class CoreFailure with _$CoreFailure implements Failure {
  const factory CoreFailure.network({
    @Default('Periksa koneksi internet Anda dan coba lagi.') String message,
  }) = NetworkFailure;

  const factory CoreFailure.cache({
    @Default('Terjadi kendala membaca data lokal.') String message,
  }) = CacheFailure;

  const factory CoreFailure.validation({
    required String message,
  }) = ValidationFailure;

  const factory CoreFailure.unknown({
    @Default('Terjadi kesalahan tak terduga. Silakan coba lagi.')
        String message,
  }) = UnknownFailure;

  const CoreFailure._();
}