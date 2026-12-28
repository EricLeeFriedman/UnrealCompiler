target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define linkonce_odr dso_local void @"??__E?r@?$S@N@@2UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?r@?$S@N@@2UR@@A", i32 77)
  ret void
}

$"??__E?r@?$S@N@@2UR@@A@@YAXXZ" = comdat any

$"?r@?$S@N@@2UR@@A" = comdat any

@"?r@?$S@N@@2UR@@A" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?n@?$S@D@@2HA" = comdat any

@"?n@?$S@D@@2HA" = weak_odr dso_local global [4 x i8] c"2\00\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r@?$S@D@@2UR@@A", align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t3 = load i32, ptr @"?r@?$S@N@@2UR@@A", align 4
  %t4 = icmp eq i32 %t3, 77
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr @"?r@?$S@H@@2UR@@A", align 4
  %t8 = icmp eq i32 %t7, 4
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr @"?n@?$S@D@@2HA", align 4
  %t12 = icmp eq i32 %t11, 50
  br i1 %t12, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t13 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr @"?n@?$S@F@@2HA", align 4
  %t16 = icmp eq i32 %t15, 4
  br i1 %t16, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t17 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i32, ptr @"?made@@3HA", align 4
  %t20 = icmp eq i32 %t19, 3
  br i1 %t20, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t21 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t22 = add nsw i32 %t18, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0R@@QEAA@H@Z" = comdat any

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?r@?$S@N@@2UR@@A@@YAXXZ", ptr @"?r@?$S@N@@2UR@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?r@?$S@D@@2UR@@A@@YAXXZ", ptr @"?r@?$S@D@@2UR@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?r@?$S@H@@2UR@@A@@YAXXZ", ptr @"?r@?$S@H@@2UR@@A" }]

@llvm.used = appending global [3 x ptr] [ptr @"?r@?$S@N@@2UR@@A", ptr @"?r@?$S@D@@2UR@@A", ptr @"?r@?$S@H@@2UR@@A"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?r@?$S@D@@2UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  %t1 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?r@?$S@D@@2UR@@A", i32 %t0)
  ret void
}

$"??__E?r@?$S@D@@2UR@@A@@YAXXZ" = comdat any

$"?r@?$S@D@@2UR@@A" = comdat any

@"?r@?$S@D@@2UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?r@?$S@H@@2UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?r@?$S@H@@2UR@@A", i32 %t0)
  ret void
}

$"??__E?r@?$S@H@@2UR@@A@@YAXXZ" = comdat any

$"?r@?$S@H@@2UR@@A" = comdat any

@"?r@?$S@H@@2UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?n@?$S@F@@2HA" = comdat any

@"?n@?$S@F@@2HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

