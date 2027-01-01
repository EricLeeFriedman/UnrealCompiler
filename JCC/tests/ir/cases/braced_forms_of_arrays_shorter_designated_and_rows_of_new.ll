target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sized@@YAHAEAY01$$CBUP@@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i32 2
}

define dso_local i32 @"?sized@@YAHAEAY02$$CBUP@@@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 3
}

define dso_local i32 @"?rows@@YAHXZ"() {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 40)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 7, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 8, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 4, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 8, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 9, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 6, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 32
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store ptr %t0, ptr %v34, align 8
  %t9 = load ptr, ptr %v34, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = load ptr, ptr %v34, align 8
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t16, %t25
  %t27 = load ptr, ptr %v34, align 8
  %t28 = sext i32 4 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 100
  %t36 = add nsw i32 %t26, %t35
  %t37 = load ptr, ptr %v34, align 8
  %t38 = sext i32 4 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = mul nsw i32 %t44, 1000
  %t46 = add nsw i32 %t36, %t45
  store i32 %t46, ptr %v35, align 4
  %t47 = load ptr, ptr %v34, align 8
  %t48 = icmp ne ptr %t47, null
  br i1 %t48, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t47)
  br label %L2
L2:
  %t49 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t49, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t49, i8 0, i64 12, i1 false)
  store i32 1, ptr %t49, align 4
  %t50 = getelementptr inbounds i8, ptr %t49, i64 4
  store i32 2, ptr %t50, align 4
  %t51 = getelementptr inbounds i8, ptr %t49, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t51, i8 0, i64 12, i1 false)
  store i32 3, ptr %t51, align 4
  store ptr %t49, ptr %v36, align 8
  %t52 = load ptr, ptr %v36, align 8
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 12
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = sext i32 0 to i64
  %t57 = mul i64 %t56, 4
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 100000
  %t61 = load ptr, ptr %v36, align 8
  %t62 = sext i32 0 to i64
  %t63 = mul i64 %t62, 12
  %t64 = getelementptr inbounds i8, ptr %t61, i64 %t63
  %t65 = sext i32 1 to i64
  %t66 = mul i64 %t65, 4
  %t67 = getelementptr inbounds i8, ptr %t64, i64 %t66
  %t68 = load i32, ptr %t67, align 4
  %t69 = mul nsw i32 %t68, 1000000
  %t70 = add nsw i32 %t60, %t69
  %t71 = load i32, ptr %v35, align 4
  %t72 = add nsw i32 %t71, %t70
  store i32 %t72, ptr %v35, align 4
  %t73 = load ptr, ptr %v36, align 8
  %t74 = icmp ne ptr %t73, null
  br i1 %t74, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t73)
  br label %L4
L4:
  %t75 = load i32, ptr %v35, align 4
  ret i32 %t75
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %t0 = call i32 @"?rows@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = call i32 @"?sized@@YAHAEAY01$$CBUP@@@Z"(ptr %m0)
  %t6 = add nsw i32 %t1, %t5
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 4, ptr %m2, align 4
  %t7 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 6, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 7, ptr %t9, align 4
  %t10 = call ptr @"??0Either@@QEAA@AEAY01$$CBUP@@@Z"(ptr %m1, ptr %m2)
  %t11 = load i32, ptr %m1, align 4
  %t12 = add nsw i32 %t6, %t11
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  %t13 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t13, align 4
  %t14 = call ptr @"??$?0$00@Counted@@QEAA@AEAY00$$CBUP@@@Z"(ptr %m3, ptr %m4)
  %t15 = load i32, ptr %m3, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0Either@@QEAA@AEAY01$$CBUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 20, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Either@@QEAA@AEAY01$$CBUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$00@Counted@@QEAA@AEAY00$$CBUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = mul nsw i32 1, 100
  %t3 = load ptr, ptr %v30, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t2, %t8
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??$?0$00@Counted@@QEAA@AEAY00$$CBUP@@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

