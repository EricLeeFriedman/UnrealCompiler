target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %v18 = alloca i32, align 4
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 1)
  store i8 1, ptr %m1, align 1
  %t3 = call ptr @"??0A@@QEAA@H@Z"(ptr %v20, i32 2)
  %t4 = call i32 @"?f@@YAHXZ"()
  store i32 %t4, ptr %v21, align 4
  %t5 = load i32, ptr %v20, align 4
  %t6 = load i32, ptr %v21, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1A@@QEAA@XZ"(ptr %v20)
  %t8 = icmp ne i32 %t7, 0
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  %t10 = zext i1 %t9 to i32
  %t11 = load i8, ptr %m1, align 1
  %t12 = icmp ne i8 %t11, 0
  br i1 %t12, label %L3, label %L4
L3:
  call void @"??1A@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L4
L4:
  ret i32 %t10
}

define dso_local i32 @"?h@@YAHAEBUA@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?k@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 5)
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %v26, i32 6)
  %t2 = load i32, ptr %v26, align 4
  call void @"??1A@@QEAA@XZ"(ptr %v26)
  %t3 = call i32 @"?h@@YAHAEBUA@@H@Z"(ptr %m0, i32 %t2)
  call void @"??1A@@QEAA@XZ"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?g@@YAHH@Z"(i32 0)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?k@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v13, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

