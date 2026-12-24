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
class_name Gs2DeployChangeSetRequest
extends Gs2Request


var stack_name = null
var mode = null
var template = null
var upload_token = null
var parameters = null


func with_stack_name(v) -> Gs2DeployChangeSetRequest:
    stack_name = v
    return self


func with_mode(v) -> Gs2DeployChangeSetRequest:
    mode = v
    return self


func with_template(v) -> Gs2DeployChangeSetRequest:
    template = v
    return self


func with_upload_token(v) -> Gs2DeployChangeSetRequest:
    upload_token = v
    return self


func with_parameters(v) -> Gs2DeployChangeSetRequest:
    parameters = v
    return self


static func from_dict(data) -> Gs2DeployChangeSetRequest:
    if data == null:
        return null
    var ret = Gs2DeployChangeSetRequest.new()
    ret.stack_name = null if data.get("stackName") == null else str(data.get("stackName"))
    ret.mode = null if data.get("mode") == null else str(data.get("mode"))
    ret.template = null if data.get("template") == null else str(data.get("template"))
    ret.upload_token = null if data.get("uploadToken") == null else str(data.get("uploadToken"))
    ret.parameters = null if data.get("parameters") == null else data.get("parameters").map(func(v): return Gs2DeployStackParameter.from_dict(v))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["stackName"] = stack_name
    ret["mode"] = mode
    ret["template"] = template
    ret["uploadToken"] = upload_token
    ret["parameters"] = null if parameters == null else parameters.map(func(v): return null if v == null else v.to_dict())
    return ret