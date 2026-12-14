target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [8 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr @"??_7Base@@6B@", ptr %v33, align 8
  store ptr @"??_7Res@@6B@", ptr %v33, align 8
  %t0 = call i32 @"??$read@H$1??_9Res@@$B7AA@@YAHAEBURes@@@Z"(ptr %v33)
  store i32 %t0, ptr %v34, align 4
  %t1 = call i32 @"??$read@_N$1??_9Res@@$BBA@AA@@YAHAEBURes@@@Z"(ptr %v33)
  store i32 %t1, ptr %v35, align 4
  %t2 = call i32 @"??$read@H$1?Plain@Res@@QEBAHXZ@@YAHAEBURes@@@Z"(ptr %v33)
  store i32 %t2, ptr %v36, align 4
  %t3 = call i32 @"?of@?$Reader@$1??_9Base@@$B7AA@@SAHAEBUBase@@@Z"(ptr %v33)
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v34, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr %v35, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v36, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v37, align 4
  %t12 = add nsw i32 %t10, %t11
  call void @"??1Base@@UEAA@XZ"(ptr %v33)
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$read@H$1??_9Res@@$B7AA@@YAHAEBURes@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call i32 @"??_9Res@@$B7AA"(ptr %t0)
  ret i32 %t1
}

$"??$read@H$1??_9Res@@$B7AA@@YAHAEBURes@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$read@_N$1??_9Res@@$BBA@AA@@YAHAEBURes@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call zeroext i1 @"??_9Res@@$BBA@AA"(ptr %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$read@_N$1??_9Res@@$BBA@AA@@YAHAEBURes@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$read@H$1?Plain@Res@@QEBAHXZ@@YAHAEBURes@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call i32 @"?Plain@Res@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$read@H$1?Plain@Res@@QEBAHXZ@@YAHAEBURes@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Reader@$1??_9Base@@$B7AA@@SAHAEBUBase@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 @"??_9Base@@$B7AA"(ptr %t0)
  ret i32 %t1
}

$"?of@?$Reader@$1??_9Base@@$B7AA@@SAHAEBUBase@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Plain@Res@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 40
}

$"?Plain@Res@@QEBAHXZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"?Flag@Base@@UEBA_NXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Res@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GRes@@UEAAPEAXI@Z", ptr @"?Kind@Res@@UEBAHXZ", ptr @"?Flag@Res@@UEBA_NXZ"], comdat, align 8

$"??_7Res@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GRes@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GRes@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Flag@Base@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?Flag@Base@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?Kind@Res@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?Kind@Res@@UEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Flag@Res@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?Flag@Res@@UEBA_NXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_9Res@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9Res@@$B7AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9Res@@$BBA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Res@@$BBA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 2
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9Base@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9Base@@$B7AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

