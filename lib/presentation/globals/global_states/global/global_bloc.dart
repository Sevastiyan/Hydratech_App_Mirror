import 'dart:async';

import 'package:flex_sense/application/base_bloc/base_cubit.dart';
import 'package:flex_sense/presentation/globals/global_states/global/global_state.dart';
import 'package:flex_sense/presentation/globals/global_states/global/reload_param.dart';


class GlobalBloc extends BaseCubit<GlobalState> {
  GlobalBloc() : super(GlobalState());
  final _reloadStream = StreamController<ReloadParam>.broadcast();

  @override
  Future<void> close() {
    _reloadStream.close();
    return super.close();
  }

  //************************ GLOBAL CHANGES ****************************** */
  Stream<ReloadParam> listenGlobalChanges() {
    return _reloadStream.stream;
  }

  void notifyGlobalChanges(ReloadParam param) {
    return _reloadStream.add(param);
  }
}
