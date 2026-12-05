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
class_name Gs2LogQueryResourceFlowResult
extends RefCounted


var nodes = null
var links = null
var triggers = null
var acquired = null
var consumed = null
var units = null
var metadata = null


func with_nodes(v) -> Gs2LogQueryResourceFlowResult:
    nodes = v
    return self


func with_links(v) -> Gs2LogQueryResourceFlowResult:
    links = v
    return self


func with_triggers(v) -> Gs2LogQueryResourceFlowResult:
    triggers = v
    return self


func with_acquired(v) -> Gs2LogQueryResourceFlowResult:
    acquired = v
    return self


func with_consumed(v) -> Gs2LogQueryResourceFlowResult:
    consumed = v
    return self


func with_units(v) -> Gs2LogQueryResourceFlowResult:
    units = v
    return self


func with_metadata(v) -> Gs2LogQueryResourceFlowResult:
    metadata = v
    return self


static func from_dict(data) -> Gs2LogQueryResourceFlowResult:
    if data == null:
        return null
    var ret = Gs2LogQueryResourceFlowResult.new()
    ret.nodes = null if data.get("nodes") == null else data.get("nodes").map(func(v): return Gs2LogResourceFlowNode.from_dict(v))
    ret.links = null if data.get("links") == null else data.get("links").map(func(v): return Gs2LogResourceFlowLink.from_dict(v))
    ret.triggers = null if data.get("triggers") == null else data.get("triggers").map(func(v): return Gs2LogResourceFlowTrigger.from_dict(v))
    ret.acquired = null if data.get("acquired") == null else float(data.get("acquired"))
    ret.consumed = null if data.get("consumed") == null else float(data.get("consumed"))
    ret.units = null if data.get("units") == null else int(data.get("units"))
    ret.metadata = null if data.get("metadata") == null else Gs2ResultMetadata.from_dict(data.get("metadata"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["nodes"] = null if nodes == null else nodes.map(func(v): return null if v == null else v.to_dict())
    ret["links"] = null if links == null else links.map(func(v): return null if v == null else v.to_dict())
    ret["triggers"] = null if triggers == null else triggers.map(func(v): return null if v == null else v.to_dict())
    ret["acquired"] = acquired
    ret["consumed"] = consumed
    ret["units"] = units
    ret["metadata"] = null if metadata == null else metadata.to_dict()
    return ret