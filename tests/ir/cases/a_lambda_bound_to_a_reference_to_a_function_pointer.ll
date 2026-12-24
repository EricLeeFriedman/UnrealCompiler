target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?call@@YA_NH$$QEAP6A_NAEBH@Z@Z"(i32 %a0, ptr %a1) {
L0:
  %v15 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  store i32 %a0, ptr %v15, align 4
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call zeroext i1 %t1(ptr %v15)
  ret i1 %t2
}

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 3
  ret i1 %t2
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 5
  ret i1 %t2
}

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 7
  ret i1 %t2
}

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 4
  ret i1 %t2
}

define internal zeroext i1 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define internal zeroext i1 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 2
  ret i1 %t2
}

define internal zeroext i1 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 6
  ret i1 %t2
}

define internal zeroext i1 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 6
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [1 x i8], align 1
  %m21 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v45 = alloca [8 x i8], align 8
  store i32 0, ptr %v38, align 4
  store ptr @"lambda.0.invoke", ptr %m1, align 8
  %t0 = call zeroext i1 @"?call@@YA_NH$$QEAP6A_NAEBH@Z@Z"(i32 3, ptr %m1)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v38, align 4
  store ptr @"lambda.0.invoke", ptr %m3, align 8
  %t4 = call zeroext i1 @"?call@@YA_NH$$QEAP6A_NAEBH@Z@Z"(i32 4, ptr %m3)
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t6 = load i32, ptr %v38, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v38, align 4
  store ptr @"lambda.1.invoke", ptr %m5, align 8
  %t8 = call zeroext i1 @"?call@@YA_NH$$QEAP6A_NAEBH@Z@Z"(i32 5, ptr %m5)
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 2, %L7 ], [ 0, %L8 ]
  %t10 = load i32, ptr %v38, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v38, align 4
  store ptr @"lambda.2.invoke", ptr %m7, align 8
  %t12 = call zeroext i1 @"??$call_const@H@@YA_NHAEBQ6A_NAEBH@Z@Z"(i32 7, ptr %m7)
  br i1 %t12, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t13 = phi i32 [ 4, %L10 ], [ 0, %L11 ]
  %t14 = load i32, ptr %v38, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v38, align 4
  store ptr @"lambda.3.invoke", ptr %m9, align 8
  %t16 = call zeroext i1 @"??$call_forward@HP6A_NAEBH@Z@@YA_NH$$QEAP6A_NAEBH@Z@Z"(i32 9, ptr %m9)
  br i1 %t16, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t17 = phi i32 [ 8, %L13 ], [ 0, %L14 ]
  %t18 = load i32, ptr %v38, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v38, align 4
  store ptr @"lambda.4.invoke", ptr %m11, align 8
  store ptr %m11, ptr %v41, align 8
  %t20 = load ptr, ptr %v41, align 8
  %t21 = load ptr, ptr %t20, align 8
  store i32 1, ptr %m12, align 4
  %t22 = call zeroext i1 %t21(ptr %m12)
  br i1 %t22, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t23 = phi i32 [ 16, %L16 ], [ 0, %L17 ]
  %t24 = load i32, ptr %v38, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v38, align 4
  store ptr @"lambda.5.invoke", ptr %m14, align 8
  store ptr %m14, ptr %v43, align 8
  %t26 = load ptr, ptr %v43, align 8
  %t27 = load ptr, ptr %t26, align 8
  store i32 2, ptr %m15, align 4
  %t28 = call zeroext i1 %t27(ptr %m15)
  br i1 %t28, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t29 = phi i32 [ 32, %L19 ], [ 0, %L20 ]
  %t30 = load i32, ptr %v38, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v38, align 4
  %t32 = load ptr, ptr %v43, align 8
  %t33 = load ptr, ptr %t32, align 8
  store i32 3, ptr %m16, align 4
  %t34 = call zeroext i1 %t33(ptr %m16)
  br i1 %t34, label %L22, label %L23
L22:
  br label %L24
L23:
  br label %L24
L24:
  %t35 = phi i32 [ 1000, %L22 ], [ 0, %L23 ]
  %t36 = load i32, ptr %v38, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 8, i1 false)
  store ptr @"lambda.6.invoke", ptr %m18, align 8
  store ptr %m18, ptr %v45, align 8
  %t38 = load ptr, ptr %v45, align 8
  %t39 = load ptr, ptr %t38, align 8
  store i32 6, ptr %m19, align 4
  %t40 = call zeroext i1 %t39(ptr %m19)
  br i1 %t40, label %L25, label %L26
L25:
  br label %L27
L26:
  br label %L27
L27:
  %t41 = phi i32 [ 64, %L25 ], [ 0, %L26 ]
  %t42 = load i32, ptr %v38, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v38, align 4
  store i32 6, ptr %m21, align 4
  %t44 = call zeroext i1 @"lambda.7.invoke"(ptr %m21)
  br i1 %t44, label %L28, label %L29
L28:
  br label %L30
L29:
  br label %L30
L30:
  %t45 = phi i32 [ 128, %L28 ], [ 0, %L29 ]
  %t46 = load i32, ptr %v38, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v38, align 4
  %t48 = load i32, ptr %v38, align 4
  ret i32 %t48
}

define linkonce_odr dso_local zeroext i1 @"??$call_const@H@@YA_NHAEBQ6A_NAEBH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v21 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store i32 %a0, ptr %v21, align 4
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call zeroext i1 %t1(ptr %v21)
  ret i1 %t2
}

$"??$call_const@H@@YA_NHAEBQ6A_NAEBH@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$call_forward@HP6A_NAEBH@Z@@YA_NH$$QEAP6A_NAEBH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  store i32 %a0, ptr %v29, align 4
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call zeroext i1 %t1(ptr %v29)
  ret i1 %t2
}

$"??$call_forward@HP6A_NAEBH@Z@@YA_NH$$QEAP6A_NAEBH@Z@Z" = comdat any

define internal zeroext i1 @"lambda.0.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.0"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.1.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.1"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.2.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.2"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.3.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.3"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.4.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.4"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.5.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.5"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.6.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.6"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.7.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.7"(ptr null, ptr %a0)
  ret i1 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

