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
class_name Gs2SerialKeyLockoutSetting
extends RefCounted


var max_failed_attempts = null
var counting_period_minutes = null
var lockout_minutes = null


func with_max_failed_attempts(v) -> Gs2SerialKeyLockoutSetting:
    max_failed_attempts = v
    return self


func with_counting_period_minutes(v) -> Gs2SerialKeyLockoutSetting:
    counting_period_minutes = v
    return self


func with_lockout_minutes(v) -> Gs2SerialKeyLockoutSetting:
    lockout_minutes = v
    return self


static func from_dict(data) -> Gs2SerialKeyLockoutSetting:
    if data == null:
        return null
    var ret = Gs2SerialKeyLockoutSetting.new()
    ret.max_failed_attempts = null if data.get("maxFailedAttempts") == null else int(data.get("maxFailedAttempts"))
    ret.counting_period_minutes = null if data.get("countingPeriodMinutes") == null else int(data.get("countingPeriodMinutes"))
    ret.lockout_minutes = null if data.get("lockoutMinutes") == null else int(data.get("lockoutMinutes"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["maxFailedAttempts"] = max_failed_attempts
    ret["countingPeriodMinutes"] = counting_period_minutes
    ret["lockoutMinutes"] = lockout_minutes
    return ret