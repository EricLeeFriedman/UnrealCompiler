target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [48 x i8], align 8
  %v28 = alloca [40 x i8], align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v27, i32 1)
  %t1 = call ptr @"??0T@@QEAA@XZ"(ptr %v28, i32 1)
  store ptr %v27, ptr %v29, align 8
  store ptr %v28, ptr %v30, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call ptr @__RTDynamicCast(ptr %t2, i32 0, ptr @"??_R0?AUP@@@8", ptr @"??_R0?AUQ@@@8", i32 0)
  store ptr %t3, ptr %v31, align 8
  %t4 = load ptr, ptr %v31, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v31, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 0
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ %t10, %L1 ], [ 0, %L2 ]
  %t12 = mul nsw i32 %t11, 10
  %t13 = load ptr, ptr %v30, align 8
  %t14 = call ptr @__RTDynamicCast(ptr %t13, i32 0, ptr @"??_R0?AUP@@@8", ptr @"??_R0?AUQ@@@8", i32 0)
  %t15 = icmp ne ptr %t14, null
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t12, %t16
  call void @"??1P@@UEAA@XZ"(ptr %v28)
  %t18 = getelementptr inbounds i8, ptr %v28, i64 24
  call void @"??1P@@UEAA@XZ"(ptr %v27)
  %t19 = getelementptr inbounds i8, ptr %v27, i64 16
  %t20 = getelementptr inbounds i8, ptr %v27, i64 32
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8S@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_7Q@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = trunc i32 3 to i8
  store i8 %t3, ptr %t2, align 1
  br label %L2
L2:
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = call ptr @"??0A@@QEAA@XZ"(ptr %t4, i32 0)
  store ptr @"??_7P@@6B@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t6, align 4
  store ptr @"??_7S@@6BP@@@", ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 16
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7S@@6BA@@@", ptr %t12, align 8
  ret ptr %this
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8T@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Q@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = trunc i32 3 to i8
  store i8 %t3, ptr %t2, align 1
  br label %L2
L2:
  store ptr @"??_7P@@6B@", ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t4, align 4
  store ptr @"??_7T@@6BP@@@", ptr %this, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 16
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7T@@6BQ@@@", ptr %t10, align 8
  ret ptr %this
}

$"??0T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8A@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Q@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = trunc i32 3 to i8
  store i8 %t2, ptr %t1, align 1
  br label %L2
L2:
  %t3 = load ptr, ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %this, i64 %t6
  store ptr @"??_7A@@6B@", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t8, align 4
  ret ptr %this
}

$"??0A@@QEAA@XZ" = comdat any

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

@"??_7Q@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Q@@6B@", ptr @"?get@Q@@UEAAHXZ"] }, comdat($"??_7Q@@6B@"), align 8

$"??_7Q@@6B@" = comdat largest

@"??_7Q@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Q@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7P@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4P@@6B@", ptr @"??_GP@@UEAAPEAXI@Z"] }, comdat($"??_7P@@6B@"), align 8

$"??_7P@@6B@" = comdat largest

@"??_7P@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7P@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7S@@6BP@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4S@@6BP@@@", ptr @"??_GS@@UEAAPEAXI@Z"] }, comdat($"??_7S@@6BP@@@"), align 8

$"??_7S@@6BP@@@" = comdat largest

@"??_7S@@6BP@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7S@@6BP@@@.rtti", i32 0, i32 0, i32 1)

@"??_7S@@6BA@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4S@@6BA@@@", ptr @"?get@Q@@UEAAHXZ"] }, comdat($"??_7S@@6BA@@@"), align 8

$"??_7S@@6BA@@@" = comdat largest

@"??_7S@@6BA@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7S@@6BA@@@.rtti", i32 0, i32 0, i32 1)

@"??_7T@@6BP@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4T@@6BP@@@", ptr @"??_GT@@UEAAPEAXI@Z"] }, comdat($"??_7T@@6BP@@@"), align 8

$"??_7T@@6BP@@@" = comdat largest

@"??_7T@@6BP@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7T@@6BP@@@.rtti", i32 0, i32 0, i32 1)

@"??_7T@@6BQ@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4T@@6BQ@@@", ptr @"?get@Q@@UEAAHXZ"] }, comdat($"??_7T@@6BQ@@@"), align 8

$"??_7T@@6BQ@@@" = comdat largest

@"??_7T@@6BQ@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7T@@6BQ@@@.rtti", i32 0, i32 0, i32 1)

@"??_7A@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4A@@6B@", ptr @"?get@Q@@UEAAHXZ"] }, comdat($"??_7A@@6B@"), align 8

$"??_7A@@6B@" = comdat largest

@"??_7A@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7A@@6B@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GP@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GP@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GT@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 40)
  br label %L2
L2:
  ret ptr %this
}

$"??_GT@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Q@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

$"?get@Q@@UEAAHXZ" = comdat any

declare ptr @__RTDynamicCast(ptr, i32, ptr, ptr, i32)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUP@@@8" = comdat any

@"??_R0?AUP@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUP@@\00" }, comdat

$"??_R0?AUQ@@@8" = comdat any

@"??_R0?AUQ@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUQ@@\00" }, comdat

$"??_8S@@7B@" = comdat any

@"??_8S@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8T@@7B@" = comdat any

@"??_8T@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -16, i32 8], comdat, align 4

$"??_8A@@7B@" = comdat any

@"??_8A@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_R1A@?0A@EA@Q@@8" = comdat any

@"??_R1A@?0A@EA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Q@@8" = comdat any

@"??_R2Q@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Q@@8" = comdat any

@"??_R3Q@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4Q@@6B@" = comdat any

@"??_R4Q@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Q@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@P@@8" = comdat any

@"??_R1A@?0A@EA@P@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2P@@8" = comdat any

@"??_R2P@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3P@@8" = comdat any

@"??_R3P@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4P@@6B@" = comdat any

@"??_R4P@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4P@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUS@@@8" = comdat any

@"??_R0?AUS@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUS@@\00" }, comdat

$"??_R1A@?0A@EA@S@@8" = comdat any

@"??_R1A@?0A@EA@S@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUS@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 3, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"??_R1A@?0A@EA@A@@8" = comdat any

@"??_R1A@?0A@EA@A@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@A@3FA@Q@@8" = comdat any

@"??_R1A@A@3FA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 0, i32 4, i32 80, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2A@@8" = comdat any

@"??_R2A@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@A@3FA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3A@@8" = comdat any

@"??_R3A@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BA@?0A@EN@A@@8" = comdat any

@"??_R1BA@?0A@EN@A@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 16, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@BA@3FA@Q@@8" = comdat any

@"??_R1A@BA@3FA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 16, i32 4, i32 80, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2S@@8" = comdat any

@"??_R2S@@8" = linkonce_odr constant [5 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BA@?0A@EN@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@BA@3FA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3S@@8" = comdat any

@"??_R3S@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 3, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4S@@6BP@@@" = comdat any

@"??_R4S@@6BP@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUS@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4S@@6BP@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4S@@6BA@@@" = comdat any

@"??_R4S@@6BA@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 32, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUS@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3S@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4S@@6BA@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUT@@@8" = comdat any

@"??_R0?AUT@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUT@@\00" }, comdat

$"??_R1A@?0A@EA@T@@8" = comdat any

@"??_R1A@?0A@EA@T@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUT@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 2, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3T@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@BA@3FN@Q@@8" = comdat any

@"??_R1A@BA@3FN@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 16, i32 4, i32 93, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2T@@8" = comdat any

@"??_R2T@@8" = linkonce_odr constant [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@T@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@BA@3FN@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3T@@8" = comdat any

@"??_R3T@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 3, i32 3, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2T@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4T@@6BP@@@" = comdat any

@"??_R4T@@6BP@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUT@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3T@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4T@@6BP@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4T@@6BQ@@@" = comdat any

@"??_R4T@@6BQ@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 24, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUT@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3T@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4T@@6BQ@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4A@@6B@" = comdat any

@"??_R4A@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 16, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4A@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

