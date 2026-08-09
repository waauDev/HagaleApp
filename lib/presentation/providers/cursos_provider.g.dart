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
    extends $AsyncNotifierProvider<CursosNotifier, List<Curso>> {
  CursosNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cursosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cursosNotifierHash();

  @$internal
  @override
  CursosNotifier create() => CursosNotifier();
}

String _$cursosNotifierHash() => r'be26c3d08d924272b953fb36fc11c944f36f4d60';

abstract class _$CursosNotifier extends $AsyncNotifier<List<Curso>> {
  FutureOr<List<Curso>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Curso>>, List<Curso>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Curso>>, List<Curso>>,
              AsyncValue<List<Curso>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
