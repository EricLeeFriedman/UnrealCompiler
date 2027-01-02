target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?asked@@3_KA" = internal global i64 0, align 8

@"?alive@@3HA" = internal global i32 0, align 4

@"?most@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store i32 3, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 2
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = add i64 %t3, 8
  %t5 = icmp ugt i64 %t2, 4611686018427387901
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call ptr @"??_UCounted@@SAPEAX_K@Z"(i64 %t6)
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i64 %t2, ptr %t7, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t9 = load i64, ptr %m0, align 8
  %t10 = icmp ult i64 %t9, %t2
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = getelementptr inbounds [4 x i8], ptr %t8, i64 %t9
  %t12 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t11)
  %t13 = add i64 %t9, 1
  store i64 %t13, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t8, ptr %v26, align 8
  %t14 = load ptr, ptr %v26, align 8
  %t15 = sext i32 4 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  store i32 %t18, ptr %v27, align 4
  %t19 = load ptr, ptr %v26, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = getelementptr inbounds i8, ptr %t19, i64 -8
  %t22 = load i64, ptr %t21, align 8
  store i64 %t22, ptr %m1, align 8
  br label %L6
L6:
  %t23 = load i64, ptr %m1, align 8
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %L7, label %L8
L7:
  %t25 = sub i64 %t23, 1
  store i64 %t25, ptr %m1, align 8
  %t26 = getelementptr inbounds [4 x i8], ptr %t19, i64 %t25
  call void @"??1Counted@@QEAA@XZ"(ptr %t26)
  br label %L6
L8:
  %t27 = mul i64 %t22, 4
  %t28 = add i64 %t27, 8
  call void @"??_VCounted@@SAXPEAX@Z"(ptr %t21)
  br label %L5
L5:
  %t29 = load i32, ptr %v25, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = mul i64 %t30, 4
  %t32 = icmp ugt i64 %t30, 4611686018427387903
  %t33 = select i1 %t32, i64 -1, i64 %t31
  %t34 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t33)
  call void @llvm.memset.p0.i64(ptr align 1 %t34, i8 0, i64 %t31, i1 false)
  store ptr %t34, ptr %v28, align 8
  %t35 = load i32, ptr %v25, align 4
  %t36 = sext i32 %t35 to i64
  %t37 = mul i64 %t36, 2
  %t38 = mul i64 %t36, 8
  %t39 = icmp ugt i64 %t36, 2305843009213693951
  %t40 = select i1 %t39, i64 -1, i64 %t38
  %t41 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t40)
  store ptr %t41, ptr %v29, align 8
  %t42 = load ptr, ptr %v29, align 8
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  store i32 5, ptr %t48, align 4
  %t49 = load ptr, ptr %v28, align 8
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = load ptr, ptr %v28, align 8
  %t55 = sext i32 2 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t53, %t58
  %t60 = load ptr, ptr %v29, align 8
  %t61 = sext i32 2 to i64
  %t62 = mul i64 %t61, 8
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %t63, i64 %t65
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t59, %t67
  store i32 %t68, ptr %v30, align 4
  %t69 = load ptr, ptr %v28, align 8
  %t70 = icmp ne ptr %t69, null
  br i1 %t70, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t69)
  br label %L10
L10:
  %t71 = load ptr, ptr %v29, align 8
  %t72 = icmp ne ptr %t71, null
  br i1 %t72, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t71)
  br label %L12
L12:
  %t73 = load i64, ptr @"?asked@@3_KA", align 8
  %t74 = trunc i64 %t73 to i32
  %t75 = mul nsw i32 %t74, 10000
  %t76 = load i32, ptr @"?most@@3HA", align 4
  %t77 = mul nsw i32 %t76, 1000
  %t78 = add nsw i32 %t75, %t77
  %t79 = load i32, ptr @"?alive@@3HA", align 4
  %t80 = mul nsw i32 %t79, 100
  %t81 = add nsw i32 %t78, %t80
  %t82 = load i32, ptr %v27, align 4
  %t83 = mul nsw i32 %t82, 10
  %t84 = add nsw i32 %t81, %t83
  %t85 = load i32, ptr %v30, align 4
  %t86 = add nsw i32 %t84, %t85
  ret i32 %t86
}

define linkonce_odr dso_local ptr @"??_UCounted@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v20 = alloca i64, align 8
  store i64 %a0, ptr %v20, align 8
  %t0 = load i64, ptr %v20, align 8
  store i64 %t0, ptr @"?asked@@3_KA", align 8
  %t1 = load i64, ptr %v20, align 8
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  ret ptr %t2
}

$"??_UCounted@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?alive@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?alive@@3HA", align 4
  %t4 = load i32, ptr @"?alive@@3HA", align 4
  %t5 = load i32, ptr @"?most@@3HA", align 4
  %t6 = icmp sgt i32 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi ptr [ @"?alive@@3HA", %L1 ], [ @"?most@@3HA", %L2 ]
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr @"?most@@3HA", align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_VCounted@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  call void @"??_V@YAXPEAX@Z"(ptr %t0)
  ret void
}

$"??_VCounted@@SAXPEAX@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

