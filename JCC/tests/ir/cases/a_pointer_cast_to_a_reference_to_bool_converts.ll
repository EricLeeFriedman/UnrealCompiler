target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?some@@3PAHA" = dso_local global [1 x i32] [i32 3], align 4

@"?others@@3QBHB" = dso_local constant [1 x i32] [i32 4], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca [2 x i32], align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store i32 1, ptr %v28, align 4
  store ptr %v28, ptr %v29, align 8
  store ptr null, ptr %v30, align 8
  store i32 0, ptr %v31, align 4
  store i32 -1, ptr %v32, align 4
  store ptr @"?f@S@@QEAAHXZ", ptr %v33, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v29, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %m0, align 1
  store ptr %m0, ptr %v36, align 8
  %t3 = load ptr, ptr %v30, align 8
  %t4 = icmp ne ptr %t3, null
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %m1, align 1
  store ptr %m1, ptr %v37, align 8
  %t6 = load i32, ptr %v31, align 4
  %t7 = icmp ne i32 %t6, -1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %m2, align 1
  store ptr %m2, ptr %v38, align 8
  %t9 = load i32, ptr %v32, align 4
  %t10 = icmp ne i32 %t9, -1
  %t11 = zext i1 %t10 to i8
  store i8 %t11, ptr %m3, align 1
  store ptr %m3, ptr %v39, align 8
  %t12 = load ptr, ptr %v33, align 8
  %t13 = icmp ne ptr %t12, null
  %t14 = zext i1 %t13 to i8
  store i8 %t14, ptr %m4, align 1
  store ptr %m4, ptr %v40, align 8
  %t15 = icmp ne ptr %v34, null
  %t16 = zext i1 %t15 to i8
  store i8 %t16, ptr %m5, align 1
  store ptr %m5, ptr %v41, align 8
  %t17 = load ptr, ptr %v29, align 8
  %t18 = icmp ne ptr %t17, null
  %t19 = zext i1 %t18 to i8
  store i8 %t19, ptr %m6, align 1
  store ptr %m6, ptr %v42, align 8
  store ptr null, ptr %v29, align 8
  %t20 = load i32, ptr %v28, align 4
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t22 = phi ptr [ @"?some@@3PAHA", %L1 ], [ @"?others@@3QBHB", %L2 ]
  store ptr %t22, ptr %v43, align 8
  %t23 = load ptr, ptr %v36, align 8
  %t24 = load i8, ptr %t23, align 1
  %t25 = trunc i8 %t24 to i1
  br i1 %t25, label %L4, label %L5
L4:
  %t26 = load ptr, ptr %v37, align 8
  %t27 = load i8, ptr %t26, align 1
  %t28 = trunc i8 %t27 to i1
  %t29 = xor i1 %t28, true
  br label %L5
L5:
  %t30 = phi i1 [ false, %L3 ], [ %t29, %L4 ]
  br i1 %t30, label %L6, label %L7
L6:
  %t31 = load ptr, ptr %v38, align 8
  %t32 = load i8, ptr %t31, align 1
  %t33 = trunc i8 %t32 to i1
  br label %L7
L7:
  %t34 = phi i1 [ false, %L5 ], [ %t33, %L6 ]
  br i1 %t34, label %L8, label %L9
L8:
  %t35 = load ptr, ptr %v39, align 8
  %t36 = load i8, ptr %t35, align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = xor i1 %t37, true
  br label %L9
L9:
  %t39 = phi i1 [ false, %L7 ], [ %t38, %L8 ]
  br i1 %t39, label %L10, label %L11
L10:
  %t40 = load ptr, ptr %v40, align 8
  %t41 = load i8, ptr %t40, align 1
  %t42 = trunc i8 %t41 to i1
  br label %L11
L11:
  %t43 = phi i1 [ false, %L9 ], [ %t42, %L10 ]
  br i1 %t43, label %L12, label %L13
L12:
  %t44 = load ptr, ptr %v41, align 8
  %t45 = load i8, ptr %t44, align 1
  %t46 = trunc i8 %t45 to i1
  br label %L13
L13:
  %t47 = phi i1 [ false, %L11 ], [ %t46, %L12 ]
  br i1 %t47, label %L14, label %L15
L14:
  %t48 = load ptr, ptr %v42, align 8
  %t49 = load i8, ptr %t48, align 1
  %t50 = trunc i8 %t49 to i1
  br label %L15
L15:
  %t51 = phi i1 [ false, %L13 ], [ %t50, %L14 ]
  br i1 %t51, label %L16, label %L17
L16:
  %t52 = icmp ne i32 1, 0
  br label %L17
L17:
  %t53 = phi i1 [ false, %L15 ], [ %t52, %L16 ]
  br i1 %t53, label %L18, label %L19
L18:
  %t54 = load ptr, ptr %v43, align 8
  %t55 = sext i32 0 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = sub nsw i32 %t58, 3
  br label %L20
L19:
  br label %L20
L20:
  %t60 = phi i32 [ %t59, %L18 ], [ 1, %L19 ]
  ret i32 %t60
}

define linkonce_odr dso_local i32 @"?f@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@S@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

