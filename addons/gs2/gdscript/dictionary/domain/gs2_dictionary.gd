# Copyright 2016 Game Server Services, Inc. or its affiliates. All Rights
# Reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License").
# You may not use this file except in compliance with the License.
# A copy of the License is located at
#
#  http://www.apache.org/licenses/LICENSE-2.0
#
# or in the "license" file accompanying this file. This file is distributed
# on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either
# express or implied. See the License for the specific language governing
# permissions and limitations under the License.
class_name Gs2Dictionary
extends RefCounted



var _gs2: Gs2DomainCore
var _client: Gs2DictionaryRestClient
var url: Variant = null
var upload_token: Variant = null
var upload_url: Variant = null


func _init(
    gs2: Gs2DomainCore
):
    _gs2 = gs2
    _client = Gs2DictionaryRestClient.new(gs2.rest_session)


func create_namespace(
    request: Gs2DictionaryCreateNamespaceRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryCreateNamespaceMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.create_namespace(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var ref = null if result == null else result.item
    var domain = Gs2DictionaryNamespaceDomain.new(
        _gs2,
        (null if ref == null else ref.name)
    )
    return Gs2AsyncResult.new(domain, null)


func dump_user_data(
    request: Gs2DictionaryDumpUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryDumpUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.dump_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func check_dump_user_data(
    request: Gs2DictionaryCheckDumpUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryCheckDumpUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.check_dump_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    self.url = null if result == null else result.url
    domain.url = self.url
    return Gs2AsyncResult.new(domain, null)


func clean_user_data(
    request: Gs2DictionaryCleanUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryCleanUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.clean_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func check_clean_user_data(
    request: Gs2DictionaryCheckCleanUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryCheckCleanUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.check_clean_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func prepare_import_user_data(
    request: Gs2DictionaryPrepareImportUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryPrepareImportUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.prepare_import_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    self.upload_token = null if result == null else result.upload_token
    domain.upload_token = self.upload_token
    self.upload_url = null if result == null else result.upload_url
    domain.upload_url = self.upload_url
    return Gs2AsyncResult.new(domain, null)


func import_user_data(
    request: Gs2DictionaryImportUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryImportUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.import_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    return Gs2AsyncResult.new(domain, null)


func check_import_user_data(
    request: Gs2DictionaryCheckImportUserDataByUserIdRequest
) -> Gs2AsyncResult:
    var async_result = await Gs2DictionaryCheckImportUserDataByUserIdMethodCache.invoke(
        _gs2.cache,
        null,
        null,
        request,
        func(): return await _client.check_import_user_data_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    var domain = self
    self.url = null if result == null else result.url
    domain.url = self.url
    return Gs2AsyncResult.new(domain, null)


func namespaces(
    name_prefix = null
) -> Gs2DictionaryDescribeNamespacesIterator:
    return Gs2DictionaryDescribeNamespacesIterator.new(
        _gs2,
        _client,
        name_prefix
    )


func subscribe_namespaces(
    callback: Callable,
    name_prefix = null
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2DictionaryNamespace",
        Gs2DictionaryNamespaceCache.cache_parent_key(
            null
        ),
        callback
    )


func unsubscribe_namespaces(
    callback_id: int,
    name_prefix = null
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2DictionaryNamespace",
        Gs2DictionaryNamespaceCache.cache_parent_key(
            null
        ),
        callback_id
    )


func invalidate_namespaces(
    name_prefix = null
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2DictionaryNamespace",
        Gs2DictionaryNamespaceCache.cache_parent_key(
            null
        )
    )
func namespace_(
    namespace_name
) -> Gs2DictionaryNamespaceDomain:
    return Gs2DictionaryNamespaceDomain.new(
        _gs2,
        namespace_name
    )


static var add_entries_by_user_id_complete_callbacks: Array = []


func update_cache_from_stamp_sheet(
    transaction_id,
    time_offset,
    method: String,
    request,
    result
) -> void:
    if method == "AddEntriesByUserId":
        var request_model = Gs2DictionaryAddEntriesByUserIdRequest.from_dict(JSON.parse_string(request))
        var result_model = Gs2DictionaryAddEntriesByUserIdResult.from_dict(JSON.parse_string(result))
        Gs2DictionaryAddEntriesByUserIdMethodCache.put_cache(
            result_model,
            _gs2.cache,
            request_model.user_id,
            time_offset,
            request_model
        )
        for callback in add_entries_by_user_id_complete_callbacks:
            if callback is Callable and callback.is_valid():
                callback.call(transaction_id, request_model, result_model)
        return
    pass


static var delete_entries_by_user_id_complete_callbacks: Array = []


func update_cache_from_stamp_task(
    task_id,
    time_offset,
    method: String,
    request,
    result
) -> void:
    if method == "DeleteEntriesByUserId":
        var request_model = Gs2DictionaryDeleteEntriesByUserIdRequest.from_dict(JSON.parse_string(request))
        var result_model = Gs2DictionaryDeleteEntriesByUserIdResult.from_dict(JSON.parse_string(result))
        Gs2DictionaryDeleteEntriesByUserIdMethodCache.put_cache(
            result_model,
            _gs2.cache,
            request_model.user_id,
            time_offset,
            request_model
        )
        for callback in delete_entries_by_user_id_complete_callbacks:
            if callback is Callable and callback.is_valid():
                callback.call(task_id, request_model, result_model)
        return
    if method == "VerifyEntryByUserId":
        if result == null:
            return
        var request_model = Gs2DictionaryVerifyEntryByUserIdRequest.from_dict(JSON.parse_string(request))
        var result_model = Gs2DictionaryVerifyEntryByUserIdResult.from_dict(JSON.parse_string(result))
        Gs2DictionaryVerifyEntryByUserIdMethodCache.put_cache(
            result_model,
            _gs2.cache,
            request_model.user_id,
            time_offset,
            request_model
        )
        return
    if method == "VerifyEntryCountByUserId":
        if result == null:
            return
        var request_model = Gs2DictionaryVerifyEntryCountByUserIdRequest.from_dict(JSON.parse_string(request))
        var result_model = Gs2DictionaryVerifyEntryCountByUserIdResult.from_dict(JSON.parse_string(result))
        Gs2DictionaryVerifyEntryCountByUserIdMethodCache.put_cache(
            result_model,
            _gs2.cache,
            request_model.user_id,
            time_offset,
            request_model
        )
        return
    pass


func update_cache_from_job_result(
    method: String,
    time_offset,
    job,
    result
) -> void:
    if method == "add_entries_by_user_id":
        var request_model = Gs2DictionaryAddEntriesByUserIdRequest.from_dict(JSON.parse_string(job.args))
        var result_model = Gs2DictionaryAddEntriesByUserIdResult.from_dict(JSON.parse_string(result.result))
        Gs2DictionaryAddEntriesByUserIdMethodCache.put_cache(
            result_model,
            _gs2.cache,
            request_model.user_id,
            time_offset,
            request_model
        )
        for callback in add_entries_by_user_id_complete_callbacks:
            if callback is Callable and callback.is_valid():
                callback.call(job.job_id, request_model, result_model)
        return
    pass


func handle_notification(
    action: String,
    payload
) -> void:
    var data = JSON.parse_string(payload) if payload is String else payload
    pass