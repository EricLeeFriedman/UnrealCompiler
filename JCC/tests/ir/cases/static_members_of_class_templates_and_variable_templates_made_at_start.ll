target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?use@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r@?$S@D@@2UR@@A", align 4
  %t1 = load i32, ptr @"?r@?$S@H@@2UR@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?ir@?$S@D@@2UR@@A", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"??$vt@F@@3UR@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"??$vt@N@@3UR@@A", align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = add nsw i32 %t8, 12
  %t10 = add nsw i32 %t9, 3
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %t0 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t0, ptr %v33, align 4
  %t1 = call i32 @"?use@@YAHXZ"()
  store i32 %t1, ptr %v34, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = add nsw i32 1, 4
  %t4 = add nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 102
  %t6 = add nsw i32 %t5, 108
  %t7 = add nsw i32 %t6, 12
  %t8 = add nsw i32 %t7, 3
  %t9 = icmp eq i32 %t2, %t8
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t11 = load i32, ptr %v33, align 4
  %t12 = icmp eq i32 %t11, 5
  br i1 %t12, label %L4, label %L5
L4:
  %t13 = load i32, ptr @"?made@@3HA", align 4
  %t14 = icmp eq i32 %t13, 5
  br label %L5
L5:
  %t15 = phi i1 [ false, %L3 ], [ %t14, %L4 ]
  br i1 %t15, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t16 = phi i32 [ 2, %L6 ], [ 0, %L7 ]
  %t17 = add nsw i32 %t10, %t16
  ret i32 %t17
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

@llvm.global_ctors = appending global [5 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?r@?$S@D@@2UR@@A@@YAXXZ", ptr @"?r@?$S@D@@2UR@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?r@?$S@H@@2UR@@A@@YAXXZ", ptr @"?r@?$S@H@@2UR@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?ir@?$S@D@@2UR@@A@@YAXXZ", ptr @"?ir@?$S@D@@2UR@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$vt@F@@3UR@@A@@YAXXZ", ptr @"??$vt@F@@3UR@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$vt@N@@3UR@@A@@YAXXZ", ptr @"??$vt@N@@3UR@@A" }]

@llvm.used = appending global [5 x ptr] [ptr @"?r@?$S@D@@2UR@@A", ptr @"?r@?$S@H@@2UR@@A", ptr @"?ir@?$S@D@@2UR@@A", ptr @"??$vt@F@@3UR@@A", ptr @"??$vt@N@@3UR@@A"], section "llvm.metadata"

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

define linkonce_odr dso_local void @"??__E?ir@?$S@D@@2UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?ir@?$S@D@@2UR@@A", i32 %t1)
  ret void
}

$"??__E?ir@?$S@D@@2UR@@A@@YAXXZ" = comdat any

$"?ir@?$S@D@@2UR@@A" = comdat any

@"?ir@?$S@D@@2UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$vt@F@@3UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 %t0, 100
  %t2 = call ptr @"??0R@@QEAA@H@Z"(ptr @"??$vt@F@@3UR@@A", i32 %t1)
  ret void
}

$"??__E?$vt@F@@3UR@@A@@YAXXZ" = comdat any

$"??$vt@F@@3UR@@A" = comdat any

@"??$vt@F@@3UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$vt@N@@3UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  %t1 = add nsw i32 %t0, 100
  %t2 = call ptr @"??0R@@QEAA@H@Z"(ptr @"??$vt@N@@3UR@@A", i32 %t1)
  ret void
}

$"??__E?$vt@N@@3UR@@A@@YAXXZ" = comdat any

$"??$vt@N@@3UR@@A" = comdat any

@"??$vt@N@@3UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

