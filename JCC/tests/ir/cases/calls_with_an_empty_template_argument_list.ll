target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Resolve@P@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp sgt i32 %t0, 3
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sub nsw i32 0, 1
  br label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = load i32, ptr %v27, align 4
  %t7 = call i32 @"??$Resolve@H@P@@QEBAHHH@Z"(ptr %t3, i32 %t6, i32 %t5)
  br label %L3
L3:
  %t8 = phi i32 [ %t2, %L1 ], [ %t7, %L2 ]
  ret i32 %t8
}

define dso_local i32 @"?S@P@@SAHH@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = call i32 @"??$S@H@P@@SAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sub nsw i32 0, 1
  br label %L3
L2:
  %t3 = load i32, ptr %v36, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call i32 @"??$g@H@@YAHH@Z"(i32 %t4)
  br label %L3
L3:
  %t6 = phi i32 [ %t2, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Resolve@P@@QEBAHHH@Z"(ptr %v39, i32 4, i32 0)
  %t1 = call i32 @"?S@P@@SAHH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?g@@YAHH@Z"(i32 5)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Resolve@H@P@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v15, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Resolve@H@P@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$S@H@P@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 1000
  ret i32 %t1
}

$"??$S@H@P@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$g@H@@YAHH@Z" = comdat any

