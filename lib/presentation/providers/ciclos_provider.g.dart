// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ciclos_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CiclosPorCurso)
final ciclosPorCursoProvider = CiclosPorCursoFamily._();

final class CiclosPorCursoProvider
    extends $AsyncNotifierProvider<CiclosPorCurso, List<Ciclo>> {
  CiclosPorCursoProvider._({
    required CiclosPorCursoFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'ciclosPorCursoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ciclosPorCursoHash();

  @override
  String toString() {
    return r'ciclosPorCursoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CiclosPorCurso create() => CiclosPorCurso();

  @override
  bool operator ==(Object other) {
    return other is CiclosPorCursoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ciclosPorCursoHash() => r'e1955c9cfce6268cc9c165ed88b044603e23f498';

final class CiclosPorCursoFamily extends $Family
    with
        $ClassFamilyOverride<
          CiclosPorCurso,
          AsyncValue<List<Ciclo>>,
          List<Ciclo>,
          FutureOr<List<Ciclo>>,
          String
        > {
  CiclosPorCursoFamily._()
    : super(
        retry: null,
        name: r'ciclosPorCursoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CiclosPorCursoProvider call(String cursoId) =>
      CiclosPorCursoProvider._(argument: cursoId, from: this);

  @override
  String toString() => r'ciclosPorCursoProvider';
}

abstract class _$CiclosPorCurso extends $AsyncNotifier<List<Ciclo>> {
  late final _$args = ref.$arg as String;
  String get cursoId => _$args;

  FutureOr<List<Ciclo>> build(String cursoId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Ciclo>>, List<Ciclo>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Ciclo>>, List<Ciclo>>,
              AsyncValue<List<Ciclo>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
