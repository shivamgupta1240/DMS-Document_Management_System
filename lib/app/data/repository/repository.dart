import 'package:document_management_system/app/core/base/base_remote_source.dart';
import 'package:document_management_system/app/core/model/generic_reponse_wrapper.dart';
import 'package:document_management_system/app/network/dio_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Repository extends BaseRemoteSource {
  Future<GenericReponseWrapper> loginApi(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

}