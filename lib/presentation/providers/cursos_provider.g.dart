// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursos_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CursosNotifier)
final cursosProvider = CursosNotifierProvider._();

final class CursosNotifierProvider
    extends $NotifierProvider<CursosNotifier, List<Curso>> {
  CursosNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cursosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cursosNotifierHash();

  @$internal
  @override
  CursosNotifier create() => CursosNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Curso> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Curso>>(value),
    );
  }
}

String _$cursosNotifierHash() => r'9c7a0ea7b0f2bff08905cc83819c2d3a766e1887';

abstract class _$CursosNotifier extends $Notifier<List<Curso>> {
  List<Curso> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Curso>, List<Curso>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Curso>, List<Curso>>,
              List<Curso>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
