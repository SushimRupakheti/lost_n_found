import 'package:hive_flutter/adapters.dart';
import 'package:lost_n_found/core/constants/hive_table_constants.dart';
import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';
import 'package:uuid/uuid.dart';

part 'batch_hive_model.g.dart';

@HiveType(typeId:HiveTableConstant.batchTypeId)
class BatchHiveModel extends HiveObject{
  @HiveField(0)
  final String? batchId;

  @HiveField(1)
  final String batchName;

  @HiveField(2)
  final String? status;

  //constructor 
  BatchHiveModel({String? batchId,required this.batchName,String? status})
  :batchId=batchId ?? Uuid().v4(),
  status =status ?? 'active';

  //convert Model to Batch Entity:tala bata mathi jada:means that get request
  BatchEntity toEntity(){
    return BatchEntity(batchName: batchName, batchId: batchId,status: status);
  }

  //convert batch entiity to model 
  factory BatchHiveModel.fromEntity(BatchEntity entity){
    return BatchHiveModel(batchName: entity.batchName);
  }

  //convert list of model to list of batch entity
  static List <BatchEntity> toEntityList(List<BatchHiveModel>models){
    return models.map((model)=>model.toEntity()).toList();
  }
}