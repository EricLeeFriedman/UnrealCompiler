target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 0, ptr %v29, align 4
  store i32 21, ptr %m0, align 4
  %t0 = call ptr @"??$?0H@?$NoDestroy@UCounted@@@@QEAA@$$QEAH@Z"(ptr %v30, ptr %m0)
  %t1 = load i32, ptr %v30, align 4
  %t2 = icmp eq i32 %t1, 21
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v29, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v29, align 4
  br label %L2
L2:
  call void @"??1?$NoDestroy@UCounted@@@@QEAA@XZ"(ptr %v30)
  %t5 = load i32, ptr @"?ended@@3HA", align 4
  %t6 = icmp eq i32 %t5, 0
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load i32, ptr %v29, align 4
  %t8 = add nsw i32 %t7, 2
  store i32 %t8, ptr %v29, align 4
  br label %L4
L4:
  %t9 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v31, i32 1)
  call void @"??1Counted@@QEAA@XZ"(ptr %v31)
  %t10 = load i32, ptr @"?ended@@3HA", align 4
  %t11 = icmp eq i32 %t10, 1
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load i32, ptr %v29, align 4
  %t13 = add nsw i32 %t12, 4
  store i32 %t13, ptr %v29, align 4
  br label %L6
L6:
  %t14 = load i32, ptr %v29, align 4
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?0H@?$NoDestroy@UCounted@@@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %t1, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@?$NoDestroy@UCounted@@@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1?$NoDestroy@UCounted@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$NoDestroy@UCounted@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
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

