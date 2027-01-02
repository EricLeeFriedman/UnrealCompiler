target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gone@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?caught@@YAHAEAUP@@@Z"(ptr %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v31 = alloca ptr, align 8
  %v33 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = invoke ptr @__RTDynamicCast(ptr %t0, i32 0, ptr @"??_R0?AUP@@@8", ptr @"??_R0?AUQ@@@8", i32 1)
          to label %L5 unwind label %L1
L5:
  call void @"??1G@@QEAA@XZ"(ptr %v33)
  ret i32 1
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  store i32 2, ptr %m0
  catchret from %cp3 to label %L4
L4:
  %t2 = load i32, ptr %m0
  ret i32 %t2
L2:
  unreachable
}

define dso_local i32 @"?member@@YAHAEAUP@@@Z"(ptr %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v34 = alloca ptr, align 8
  %v36 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = invoke ptr @"??0M@@QEAA@AEAUP@@@Z"(ptr %v36, ptr %t0)
          to label %L5 unwind label %L1
L5:
  call void @"??1G@@QEAA@XZ"(ptr %v36)
  ret i32 1
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  store i32 2, ptr %m0
  catchret from %cp3 to label %L4
L4:
  %t2 = load i32, ptr %m0
  ret i32 %t2
L2:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [16 x i8], align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr @"??_7P@@6B@", ptr %v39, align 8
  store ptr @"??_7S@@6B@", ptr %v39, align 8
  store ptr @"??_7P@@6B@", ptr %v40, align 8
  %t0 = getelementptr inbounds i8, ptr %v40, i64 8
  store ptr @"??_7Q@@6B@", ptr %t0, align 8
  store ptr @"??_7Both@@6BP@@@", ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  store ptr @"??_7Both@@6BQ@@@", ptr %t1, align 8
  store ptr %v39, ptr %v41, align 8
  %t2 = call i32 @"?caught@@YAHAEAUP@@@Z"(ptr %v39)
  %t3 = call i32 @"?caught@@YAHAEAUP@@@Z"(ptr %v40)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?member@@YAHAEAUP@@@Z"(ptr %v39)
  %t7 = mul nsw i32 %t6, 9
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?member@@YAHAEAUP@@@Z"(ptr %v40)
  %t10 = mul nsw i32 %t9, 27
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr @"?gone@@3HA", align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v42, align 4
  %t15 = load i32, ptr %v42, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = zext i1 false to i32
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v42, align 4
  %t19 = load i32, ptr %v42, align 4
  %t20 = mul nsw i32 %t19, 2
  %t21 = zext i1 true to i32
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v42, align 4
  %t23 = load i32, ptr %v42, align 4
  %t24 = mul nsw i32 %t23, 2
  %t25 = zext i1 true to i32
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v42, align 4
  %t27 = load i32, ptr %v42, align 4
  %t28 = mul nsw i32 %t27, 2
  %t29 = zext i1 true to i32
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v42, align 4
  %t31 = load i32, ptr %v42, align 4
  %t32 = mul nsw i32 %t31, 2
  %t33 = zext i1 false to i32
  %t34 = add nsw i32 %t32, %t33
  %t35 = getelementptr inbounds i8, ptr %v40, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %t35)
  call void @"??1P@@UEAA@XZ"(ptr %v40)
  call void @"??1P@@UEAA@XZ"(ptr %v39)
  ret i32 %t34
}

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEAUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v29, align 8
  %t4 = call ptr @__RTDynamicCast(ptr %t3, i32 0, ptr @"??_R0?AUP@@@8", ptr @"??_R0?AUQ@@@8", i32 1)
  store ptr %t4, ptr %t2, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@AEAUP@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Q@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Q@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1P@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@@UEAA@XZ" = comdat any

@"??_7P@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4P@@6B@", ptr @"??_GP@@UEAAPEAXI@Z"] }, comdat($"??_7P@@6B@"), align 8

$"??_7P@@6B@" = comdat largest

@"??_7P@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7P@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7S@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4S@@6B@", ptr @"??_GS@@UEAAPEAXI@Z"] }, comdat($"??_7S@@6B@"), align 8

$"??_7S@@6B@" = comdat largest

@"??_7S@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7S@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7Q@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Q@@6B@", ptr @"??_GQ@@UEAAPEAXI@Z"] }, comdat($"??_7Q@@6B@"), align 8

$"??_7Q@@6B@" = comdat largest

@"??_7Q@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Q@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7Both@@6BP@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Both@@6BP@@@", ptr @"??_GBoth@@UEAAPEAXI@Z"] }, comdat($"??_7Both@@6BP@@@"), align 8

$"??_7Both@@6BP@@@" = comdat largest

@"??_7Both@@6BP@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Both@@6BP@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_EBoth@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EBoth@@W7EAAPEAXI@Z" = comdat any

@"??_7Both@@6BQ@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Both@@6BQ@@@", ptr @"??_EBoth@@W7EAAPEAXI@Z"] }, comdat($"??_7Both@@6BQ@@@"), align 8

$"??_7Both@@6BQ@@@" = comdat largest

@"??_7Both@@6BQ@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Both@@6BQ@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GP@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GP@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GQ@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Q@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GQ@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %t0)
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBoth@@UEAAPEAXI@Z" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare ptr @__RTDynamicCast(ptr, i32, ptr, ptr, i32)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUP@@@8" = comdat any

@"??_R0?AUP@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUP@@\00" }, comdat

$"??_R0?AUQ@@@8" = comdat any

@"??_R0?AUQ@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUQ@@\00" }, comdat

$"??_R1A@?0A@EA@P@@8" = comdat any

@"??_R1A@?0A@EA@P@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2P@@8" = comdat any

@"??_R2P@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3P@@8" = comdat any

@"??_R3P@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4P@@6B@" = comdat any

@"??_R4P@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4P@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUS@@@8" = comdat any

@"??_R0?AUS@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUS@@\00" }, comdat

$"??_R1A@?0A@EA@S@@8" = comdat any

@"??_R1A@?0A@EA@S@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUS@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2S@@8" = comdat any

@"??_R2S@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3S@@8" = comdat any

@"??_R3S@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4S@@6B@" = comdat any

@"??_R4S@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUS@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4S@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@Q@@8" = comdat any

@"??_R1A@?0A@EA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Q@@8" = comdat any

@"??_R2Q@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Q@@8" = comdat any

@"??_R3Q@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4Q@@6B@" = comdat any

@"??_R4Q@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Q@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUBoth@@@8" = comdat any

@"??_R0?AUBoth@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUBoth@@\00" }, comdat

$"??_R1A@?0A@EA@Both@@8" = comdat any

@"??_R1A@?0A@EA@Both@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBoth@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 2, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Both@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EA@Q@@8" = comdat any

@"??_R17?0A@EA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 8, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Both@@8" = comdat any

@"??_R2Both@@8" = linkonce_odr constant [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Both@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Both@@8" = comdat any

@"??_R3Both@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 3, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Both@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4Both@@6BP@@@" = comdat any

@"??_R4Both@@6BP@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBoth@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Both@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Both@@6BP@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4Both@@6BQ@@@" = comdat any

@"??_R4Both@@6BQ@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 8, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBoth@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Both@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Both@@6BQ@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

