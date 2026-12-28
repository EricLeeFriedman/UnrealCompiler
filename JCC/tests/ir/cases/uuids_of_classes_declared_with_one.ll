target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?get@@YAJPEAUIUnknown@@PEAPEAUIThing@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call ptr @"??$IID_PPV_ARGS_Helper@UIThing@@@@YAPEAPEAXPEAPEAUIThing@@@Z"(ptr %t1)
  %t3 = load ptr, ptr %t0, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t0, ptr @_GUID_a5d6c4ab_1234_4bcd_9e0f_0123456789ab, ptr %t2)
  ret i32 %t6
}

define dso_local i32 @"?get2@@YAJPEAUIUnknown@@PEAPEAUIThing@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = call i32 @"??$QueryInterface@UIThing@@@IUnknown@@QEAAJPEAPEAUIThing@@@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

define dso_local ptr @"?enumerator@@YAAEBU_GUID@@XZ"() {
L0:
  ret ptr @_GUID_bcde0395_e52f_467c_8e3d_c4579291692e
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  store ptr @"??_7IUnknown@@6B@", ptr %v50, align 8
  store ptr @"??_7IThing@@6B@", ptr %v50, align 8
  store ptr @"??_7Thing@@6B@", ptr %v50, align 8
  store ptr null, ptr %v51, align 8
  %t0 = call i32 @"?get@@YAJPEAUIUnknown@@PEAPEAUIThing@@@Z"(ptr %v50, ptr %v51)
  store i32 %t0, ptr %v52, align 4
  %t1 = call i32 @"?get2@@YAJPEAUIUnknown@@PEAPEAUIThing@@@Z"(ptr %v50, ptr %v51)
  store i32 %t1, ptr %v53, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = load i32, ptr %v53, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v51, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 1
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  %t10 = add nsw i32 %t4, %t9
  %t11 = call ptr @"?enumerator@@YAAEBU_GUID@@XZ"()
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i16, ptr %t12, align 2
  %t14 = zext i16 %t13 to i32
  %t15 = and i32 %t14, 15
  %t16 = add nsw i32 %t10, %t15
  %t17 = getelementptr inbounds i8, ptr @_GUID_00000000_0000_0000_c000_000000000046, i64 8
  %t18 = sext i32 0 to i64
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = zext i8 %t20 to i32
  %t22 = add nsw i32 %t16, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??$IID_PPV_ARGS_Helper@UIThing@@@@YAPEAPEAXPEAPEAUIThing@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  ret ptr %t0
}

$"??$IID_PPV_ARGS_Helper@UIThing@@@@YAPEAPEAXPEAPEAUIThing@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$QueryInterface@UIThing@@@IUnknown@@QEAAJPEAPEAUIThing@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t0, ptr @_GUID_a5d6c4ab_1234_4bcd_9e0f_0123456789ab, ptr %t1)
  ret i32 %t5
}

$"??$QueryInterface@UIThing@@@IUnknown@@QEAAJPEAPEAUIThing@@@Z" = comdat any

@"??_7IUnknown@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7IUnknown@@6B@" = comdat any

@"??_7IThing@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7IThing@@6B@" = comdat any

@"??_7Thing@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?QueryInterface@Thing@@UEAAJAEBU_GUID@@PEAPEAX@Z", ptr @"?f@Thing@@UEAAHXZ"], comdat, align 8

$"??_7Thing@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?QueryInterface@Thing@@UEAAJAEBU_GUID@@PEAPEAX@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v39, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = and i32 %t3, 255
  %t5 = load ptr, ptr %v38, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = sext i32 7 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = zext i8 %t9 to i32
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

$"?QueryInterface@Thing@@UEAAJAEBU_GUID@@PEAPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Thing@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@Thing@@UEAAHXZ" = comdat any

declare dso_local void @_purecall()

$_GUID_a5d6c4ab_1234_4bcd_9e0f_0123456789ab = comdat any

@_GUID_a5d6c4ab_1234_4bcd_9e0f_0123456789ab = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 -1512651605, i16 4660, i16 19405, [8 x i8] c"\9E\0F\01\23\45\67\89\AB" }, comdat

$_GUID_bcde0395_e52f_467c_8e3d_c4579291692e = comdat any

@_GUID_bcde0395_e52f_467c_8e3d_c4579291692e = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 -1126300779, i16 -6865, i16 18044, [8 x i8] c"\8E\3D\C4\57\92\91\69\2E" }, comdat

$_GUID_00000000_0000_0000_c000_000000000046 = comdat any

@_GUID_00000000_0000_0000_c000_000000000046 = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 0, i16 0, i16 0, [8 x i8] c"\C0\00\00\00\00\00\00\46" }, comdat

