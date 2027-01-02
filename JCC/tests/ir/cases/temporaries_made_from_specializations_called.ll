target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

@"?ended@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$value@$04@@YAHXZ"()
  %t1 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m0, i32 %t0)
  call void @"??1Counted@@QEAA@XZ"(ptr %m0)
  %t2 = call i32 @"??$value@$05@@YAHXZ"()
  %t3 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m1, i32 %t2)
  call void @"??1Counted@@QEAA@XZ"(ptr %m1)
  %t4 = call i32 @"??$given@H@names@@YAHH@Z"(i32 7)
  %t5 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m2, i32 %t4)
  call void @"??1Counted@@QEAA@XZ"(ptr %m2)
  %t6 = load i32, ptr @"?made@@3HA", align 4
  %t7 = icmp eq i32 %t6, 567
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i32, ptr @"?ended@@3HA", align 4
  %t9 = icmp eq i32 %t8, 3
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t11 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$value@$04@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$value@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$value@$05@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$value@$05@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@H@names@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

$"??$given@H@names@@YAHH@Z" = comdat any

