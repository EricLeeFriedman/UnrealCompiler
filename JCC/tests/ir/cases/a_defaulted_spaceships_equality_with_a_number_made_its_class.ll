target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

define dso_local zeroext i1 @"?same@@YA_NAEAUWrapper@@AEBH@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0Wrapper@@QEAA@H@Z"(ptr %m0, i32 %t2)
  %t4 = load i32, ptr %t0, align 4
  %t5 = load i32, ptr %m0, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t7 = load i8, ptr %m1, align 1
  %t8 = icmp ne i8 %t7, 0
  ret i1 %t8
}

define dso_local zeroext i1 @"?differs@@YA_NAEAUWrapper@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = call ptr @"??0Wrapper@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load i32, ptr %m0, align 4
  %t3 = load i32, ptr %t1, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t5 = load i8, ptr %m1, align 1
  %t6 = icmp eq i8 %t5, 0
  ret i1 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Wrapper@@QEAA@H@Z"(ptr %v37, i32 3)
  store i32 3, ptr %m0, align 4
  %t1 = call zeroext i1 @"?same@@YA_NAEAUWrapper@@AEBH@Z"(ptr %v37, ptr %m0)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t3 = call zeroext i1 @"?differs@@YA_NAEAUWrapper@@@Z"(ptr %v37)
  br i1 %t3, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0Wrapper@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Wrapper@@QEAA@H@Z" = comdat any

