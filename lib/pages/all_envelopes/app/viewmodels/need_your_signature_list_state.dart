import '../../domain/entities/envelope_data_entity.dart';

class NeedYourSignatureListState{
  final bool isLoading;
  final List<EnvelopeDataEntity>? entitiesList ;
  final bool isBulkSign;
  final List<bool> checkedItem;

  NeedYourSignatureListState({
    this.isLoading = true,
    this.entitiesList= const[],
    this.isBulkSign = false,
    this.checkedItem = const []

  });
  bool get isEmpty => entitiesList!.isEmpty;
  int get selectedItems => checkedItem.where((item) => item == true).length;
  

  NeedYourSignatureListState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
    final isBulkSign,
    List<bool>? checkedItem,
    
  }){
    return NeedYourSignatureListState(
        isLoading: isLoading ?? this.isLoading,
        
        entitiesList: entitiesList ?? this.entitiesList,
        isBulkSign: isBulkSign ?? this.isBulkSign,
        checkedItem: checkedItem??this.checkedItem
    );
  }
}