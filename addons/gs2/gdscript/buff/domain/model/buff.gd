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
# deny overwrite
class_name Gs2BuffBuffDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2BuffRestClient
var namespace_name: Variant = null
var user_id: Variant = null
# diff +++ start
var buff_entry_models: Variant = null
var new_context_stack: Variant = null
# diff +++ end


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    user_id_
):
    _gs2 = gs2
    _client = Gs2BuffRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    user_id = user_id_


func apply(
    request: Gs2BuffApplyBuffByUserIdRequest
) -> Gs2AsyncResult:
    # diff --- start
    # request = request.with_context_stack(_gs2.default_context_stack if request.context_stack == null or request.context_stack == "" else request.context_stack)
    # diff --- end
    request = request.with_namespace_name(namespace_name)
    request = request.with_user_id(user_id)
    var async_result = await Gs2BuffApplyBuffByUserIdMethodCache.invoke(
        _gs2.cache,
        user_id,
        null,
        request,
        func(): return await _client.apply_buff_by_user_id(request)
    )
    if async_result.error != null:
        return async_result
    var result = async_result.result
    var script_transaction_error = _gs2.update_cache_from_script_transaction_results(null if result == null else result.metadata, null)
    if script_transaction_error != null:
        return Gs2AsyncResult.new(null, script_transaction_error)
    # diff --- start
    # var domain = []
    # if result != null and result.items != null:
    #     for v in result.items:
    #         domain.append(Gs2BuffBuffEntryModelDomain.new(
    #             _gs2,
    #             namespace_name,
    #             (null if v == null else v.name)
    #         ))
    # return Gs2AsyncResult.new(domain, null)
    # diff --- end
    # diff +++ start
    buff_entry_models = null if result == null else result.items
    new_context_stack = null if result == null else result.new_context_stack
    _gs2.default_context_stack = new_context_stack
    _gs2.clear_cache()
    return Gs2AsyncResult.new(null if result == null else result.items, null)
    # diff +++ end