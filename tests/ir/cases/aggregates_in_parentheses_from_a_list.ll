target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [2 x [4 x i8]], align 4
  %v40 = alloca [2 x [16 x i8]], align 8
  %v41 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0X@@QEAA@HH@Z"(ptr %t0, i32 4, i32 5)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr null, ptr %t2, align 8
  store ptr %t0, ptr %v33, align 8
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = call ptr @"??0X@@QEAA@HH@Z"(ptr %t3, i32 4, i32 5)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  store ptr null, ptr %t5, align 8
  store ptr %t3, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 16, i1 false)
  %t6 = call ptr @"??0X@@QEAA@HH@Z"(ptr %v35, i32 4, i32 5)
  %t7 = getelementptr inbounds i8, ptr %v35, i64 8
  store ptr null, ptr %t7, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 16, i1 false)
  %t8 = call ptr @"??0X@@QEAA@HH@Z"(ptr %v36, i32 6, i32 7)
  %t9 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr null, ptr %t9, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0X@@QEAA@H@Z"(ptr %v37, i32 4)
  %t11 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 5, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0X@@QEAA@HH@Z"(ptr %v38, i32 4, i32 5)
  %t13 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 6, ptr %t13, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  %t14 = call ptr @"??0X@@QEAA@HH@Z"(ptr %v39, i32 4, i32 5)
  %t15 = getelementptr inbounds i8, ptr %v39, i64 4
  %t16 = call ptr @"??0X@@QEAA@HH@Z"(ptr %t15, i32 6, i32 7)
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 16, i1 false)
  %t17 = call ptr @"??0X@@QEAA@HH@Z"(ptr %v40, i32 4, i32 5)
  %t18 = getelementptr inbounds i8, ptr %v40, i64 8
  store ptr null, ptr %t18, align 8
  %t19 = getelementptr inbounds i8, ptr %v40, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t19, i8 0, i64 16, i1 false)
  %t20 = call ptr @"??0X@@QEAA@HH@Z"(ptr %t19, i32 6, i32 7)
  %t21 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr null, ptr %t21, align 8
  %t22 = load ptr, ptr %v33, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = load ptr, ptr %v34, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = add nsw i32 %t23, %t26
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t28 = call ptr @"??0X@@QEAA@HH@Z"(ptr %m0, i32 2, i32 9)
  %t29 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t29, align 8
  %t30 = load i32, ptr %m0, align 4
  %t31 = mul nsw i32 %t30, 3
  %t32 = add nsw i32 %t27, %t31
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t33 = call ptr @"??0X@@QEAA@HH@Z"(ptr %m1, i32 2, i32 8)
  %t34 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr null, ptr %t34, align 8
  %t35 = load i32, ptr %m1, align 4
  %t36 = mul nsw i32 %t35, 5
  %t37 = add nsw i32 %t32, %t36
  %t38 = load i32, ptr %v35, align 4
  %t39 = mul nsw i32 %t38, 7
  %t40 = add nsw i32 %t37, %t39
  %t41 = load i32, ptr %v36, align 4
  %t42 = mul nsw i32 %t41, 11
  %t43 = add nsw i32 %t40, %t42
  store i32 %t43, ptr %v41, align 4
  call void @"??1X@@QEAA@XZ"(ptr %m1)
  call void @"??1X@@QEAA@XZ"(ptr %m0)
  %t44 = load ptr, ptr %v33, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L1, label %L2
L1:
  call void @"??1X@@QEAA@XZ"(ptr %t44)
  call void @"??3@YAXPEAX_K@Z"(ptr %t44, i64 16)
  br label %L2
L2:
  %t46 = load ptr, ptr %v34, align 8
  %t47 = icmp ne ptr %t46, null
  br i1 %t47, label %L3, label %L4
L3:
  call void @"??1X@@QEAA@XZ"(ptr %t46)
  call void @"??3@YAXPEAX_K@Z"(ptr %t46, i64 16)
  br label %L4
L4:
  %t48 = load i32, ptr %v41, align 4
  %t49 = load i32, ptr %v37, align 4
  %t50 = mul nsw i32 %t49, 100
  %t51 = getelementptr inbounds i8, ptr %v37, i64 4
  %t52 = load i32, ptr %t51, align 4
  %t53 = add nsw i32 %t50, %t52
  %t54 = mul nsw i32 %t53, 13
  %t55 = add nsw i32 %t48, %t54
  %t56 = load i32, ptr %v38, align 4
  %t57 = mul nsw i32 %t56, 100
  %t58 = getelementptr inbounds i8, ptr %v38, i64 4
  %t59 = load i32, ptr %t58, align 4
  %t60 = add nsw i32 %t57, %t59
  %t61 = mul nsw i32 %t60, 17
  %t62 = add nsw i32 %t55, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %v39, i64 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 19
  %t68 = add nsw i32 %t62, %t67
  %t69 = sext i32 0 to i64
  %t70 = mul i64 %t69, 16
  %t71 = getelementptr inbounds i8, ptr %v40, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  %t73 = mul nsw i32 %t72, 23
  %t74 = add nsw i32 %t68, %t73
  %t75 = sext i32 1 to i64
  %t76 = mul i64 %t75, 16
  %t77 = getelementptr inbounds i8, ptr %v40, i64 %t76
  %t78 = load i32, ptr %t77, align 4
  %t79 = mul nsw i32 %t78, 29
  %t80 = add nsw i32 %t74, %t79
  %t81 = getelementptr inbounds i8, ptr %v40, i64 16
  call void @"??1X@@QEAA@XZ"(ptr %t81)
  call void @"??1X@@QEAA@XZ"(ptr %v40)
  %t82 = getelementptr inbounds i8, ptr %v39, i64 4
  call void @"??1X@@QEAA@XZ"(ptr %t82)
  call void @"??1X@@QEAA@XZ"(ptr %v39)
  call void @"??1X@@QEAA@XZ"(ptr %v38)
  call void @"??1X@@QEAA@XZ"(ptr %v37)
  call void @"??1X@@QEAA@XZ"(ptr %v36)
  call void @"??1X@@QEAA@XZ"(ptr %v35)
  ret i32 %t80
}

define linkonce_odr dso_local ptr @"??0X@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = load i32, ptr %v18, align 4
  %t4 = mul nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0X@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0X@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1X@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

