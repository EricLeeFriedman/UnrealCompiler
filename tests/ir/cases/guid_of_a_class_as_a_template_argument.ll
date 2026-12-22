target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %t0 = call i32 @"?first@?$ByPointer@$1?_GUID_12345678_9abc_def0_1234_56789abcdef0@@3U__s_GUID@@B@@QEBAHXZ"(ptr %v31)
  %t1 = call i32 @"?first@?$ByPointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@QEBAHXZ"(ptr %v32)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$free_by_pointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call ptr @"?get@?$ByPointer@$1?_GUID_12345678_9abc_def0_1234_56789abcdef0@@3U__s_GUID@@B@@QEBAPEBU_GUID@@XZ"(ptr %v31)
  %t6 = call ptr @"?get@?$ByPointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@QEBAPEBU_GUID@@XZ"(ptr %v32)
  %t7 = icmp ne ptr %t5, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?first@?$ByPointer@$1?_GUID_12345678_9abc_def0_1234_56789abcdef0@@3U__s_GUID@@B@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @_GUID_12345678_9abc_def0_1234_56789abcdef0, align 4
  %t1 = and i32 %t0, 255
  ret i32 %t1
}

$"?first@?$ByPointer@$1?_GUID_12345678_9abc_def0_1234_56789abcdef0@@3U__s_GUID@@B@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@?$ByPointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee, align 4
  %t1 = and i32 %t0, 255
  ret i32 %t1
}

$"?first@?$ByPointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$free_by_pointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee, i64 4
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

$"??$free_by_pointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$ByPointer@$1?_GUID_12345678_9abc_def0_1234_56789abcdef0@@3U__s_GUID@@B@@QEBAPEBU_GUID@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @_GUID_12345678_9abc_def0_1234_56789abcdef0
}

$"?get@?$ByPointer@$1?_GUID_12345678_9abc_def0_1234_56789abcdef0@@3U__s_GUID@@B@@QEBAPEBU_GUID@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$ByPointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@QEBAPEBU_GUID@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee
}

$"?get@?$ByPointer@$1?_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee@@3U__s_GUID@@B@@QEBAPEBU_GUID@@XZ" = comdat any

$_GUID_12345678_9abc_def0_1234_56789abcdef0 = comdat any

@_GUID_12345678_9abc_def0_1234_56789abcdef0 = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 305419896, i16 -25924, i16 -8464, [8 x i8] c"\12\34\56\78\9A\BC\DE\F0" }, comdat

$_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee = comdat any

@_GUID_aaaaaaaa_bbbb_cccc_dddd_eeeeeeeeeeee = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 -1431655766, i16 -17477, i16 -13108, [8 x i8] c"\DD\DD\EE\EE\EE\EE\EE\EE" }, comdat

