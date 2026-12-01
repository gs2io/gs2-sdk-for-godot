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
class_name Gs2FormationErrorResolver
extends RefCounted


static func resolve(method: String, error: Gs2Exception) -> Gs2Exception:
    if error == null:
        return null
    match method:
        "SetForm", "SetFormByUserId", "SetFormWithSignature", "SetFormWithVerify", "SetPropertyForm", "SetPropertyFormByUserId", "SetPropertyFormWithSignature", "SetPropertyFormWithVerify":
            if error.has_error_code("formation.slot.propertyId.notMatchRegex"):
                return Gs2FormationPropertyIdNotMatchRegexException.new(error)
            elif error.has_error_code("formation.slot.propertyId.duplicated"):
                return Gs2FormationPropertyIdDuplicatedException.new(error)
    return error