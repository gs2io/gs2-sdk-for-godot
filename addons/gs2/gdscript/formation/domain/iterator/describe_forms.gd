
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
class_name Gs2FormationDescribeFormsIterator
extends RefCounted


static var fetch_size: Variant = null

var _gs2: Gs2DomainCore
var _client: Gs2FormationRestClient
var namespace_name: Variant = null
var mold_model_name: Variant = null
var access_token: Gs2AuthAccessToken
var user_id: Variant:
    get:
        return null if access_token == null else access_token.user_id
var _page_token: Variant = null
var _last: bool = false


func _init(
    gs2: Gs2DomainCore,
    client,
    namespace_name_,
    mold_model_name_,
    access_token_
):
    _gs2 = gs2
    _client = client
    namespace_name = namespace_name_
    mold_model_name = mold_model_name_
    access_token = access_token_
    _last = false


func load() -> Gs2AsyncResult:
    var result = []
    _page_token = null
    _last = false
    _gs2.cache.mark_list_cached_if_user_data_loaded(
        "Gs2FormationForm",
        Gs2FormationFormCache.cache_parent_key(
            namespace_name,
            user_id,
            mold_model_name,
            null if access_token == null else access_token.time_offset
        ),
        user_id,
        null if access_token == null else access_token.time_offset
    )
    var cached = _gs2.cache.try_get_list(
        "Gs2FormationForm",
        
        Gs2FormationFormCache.cache_parent_key(
            namespace_name,
            user_id,
            mold_model_name,
            null if access_token == null else access_token.time_offset
        )
    )
    if cached[1]:
        var list = []
        for item in cached[0]:
            list.append(item)
        return Gs2AsyncResult.new(list, null)
    while not _last:
        var request = Gs2FormationDescribeFormsRequest.new()
        request = request.with_context_stack(_gs2.default_context_stack)
        request = request.with_namespace_name(namespace_name)
        request = request.with_mold_model_name(mold_model_name)
        request = request.with_access_token(null if access_token == null else access_token.token)
        request = request.with_page_token(_page_token)
        request = request.with_limit(fetch_size)
        var r = await _client.describe_forms(request)
        if r.error != null:
            return r
        var page = []
        for item in (r.result.items if r.result.items != null else []):
            page.append(item)
        result.append_array(page)
        _page_token = r.result.next_page_token
        _last = _page_token == null
        Gs2FormationDescribeFormsMethodCache.put_cache(
            r.result,
            _gs2.cache,
            user_id,
            null if access_token == null else access_token.time_offset,
            request
        )
    _gs2.cache.set_list_cached(
        "Gs2FormationForm",
        
        Gs2FormationFormCache.cache_parent_key(
            namespace_name,
            user_id,
            mold_model_name,
            null if access_token == null else access_token.time_offset
        )
    )
    return Gs2AsyncResult.new(result, null)