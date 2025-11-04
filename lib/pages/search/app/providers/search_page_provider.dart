import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_envelopes_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/search/app/viewmodels/search_page_state.dart';
import 'package:em_signer_flutter/pages/search/app/viewmodels/search_page_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchPageProvider =
    StateNotifierProvider<SearchPageViewModel, SearchPageState>((ref) {
  return SearchPageViewModel(ref.read(listAllEnvelopesprovider));
});

final listAllEnvelopesprovider = Provider<GetAllEnvelopesUsecase>((ref) {
  return GetAllEnvelopesUsecase(ref.read(homePageRepositoryProvider));
});
