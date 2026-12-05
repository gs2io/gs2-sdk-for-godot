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
class_name Gs2LogQueryResourceFlowRequest
extends Gs2Request


var namespace_name = null
var begin = null
var end = null
var pivot_type = null
var pivot_key = null
var max_nodes_per_column = null


func with_namespace_name(v) -> Gs2LogQueryResourceFlowRequest:
    namespace_name = v
    return self


func with_begin(v) -> Gs2LogQueryResourceFlowRequest:
    begin = v
    return self


func with_end(v) -> Gs2LogQueryResourceFlowRequest:
    end = v
    return self


func with_pivot_type(v) -> Gs2LogQueryResourceFlowRequest:
    pivot_type = v
    return self


func with_pivot_key(v) -> Gs2LogQueryResourceFlowRequest:
    pivot_key = v
    return self


func with_max_nodes_per_column(v) -> Gs2LogQueryResourceFlowRequest:
    max_nodes_per_column = v
    return self


static func from_dict(data) -> Gs2LogQueryResourceFlowRequest:
    if data == null:
        return null
    var ret = Gs2LogQueryResourceFlowRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.begin = null if data.get("begin") == null else int(data.get("begin"))
    ret.end = null if data.get("end") == null else int(data.get("end"))
    ret.pivot_type = null if data.get("pivotType") == null else str(data.get("pivotType"))
    ret.pivot_key = null if data.get("pivotKey") == null else str(data.get("pivotKey"))
    ret.max_nodes_per_column = null if data.get("maxNodesPerColumn") == null else int(data.get("maxNodesPerColumn"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["begin"] = begin
    ret["end"] = end
    ret["pivotType"] = pivot_type
    ret["pivotKey"] = pivot_key
    ret["maxNodesPerColumn"] = max_nodes_per_column
    return ret