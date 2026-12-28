target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  store i32 1, ptr %v60, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v60, i64 4, i1 false)
  %t2 = load i32, ptr %m2, align 4
  %t3 = call i32 @"??$run@UB@N@@@@YAHUB@N@@UF@@U?$Box@UA@N@@@1@@Z"(i32 %t2, i32 %t1, i32 %t0)
  ret i32 %t3
}

define internal i32 @"??$run@UB@N@@@@YAHUB@N@@UF@@U?$Box@UA@N@@@1@@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [2 x [4 x i8]], align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca [2 x [4 x i8]], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  store i32 %a2, ptr %v41, align 4
  store i32 1, ptr %v45, align 4
  store i32 1, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  store i32 1, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 1, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %v47, i64 8, i1 false)
  store ptr %v48, ptr %v49, align 8
  %t1 = getelementptr inbounds i8, ptr %v48, i64 4
  store ptr %t1, ptr %v50, align 8
  store i32 1, ptr %v51, align 4
  %t2 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 1, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v45, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 (...) @"?g@@YAHZZ"(i32 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v46, i64 4, i1 false)
  %t5 = load i32, ptr %m1, align 4
  %t6 = call i32 (...) @"?g@@YAHZZ"(i32 %t5)
  %t7 = mul nsw i32 %t6, 3
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t9, i64 4, i1 false)
  %t10 = load i32, ptr %m2, align 4
  %t11 = call i32 (...) @"?g@@YAHZZ"(i32 %t10)
  %t12 = mul nsw i32 %t11, 9
  %t13 = add nsw i32 %t8, %t12
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v40, i64 4, i1 false)
  %t14 = load i32, ptr %m3, align 4
  %t15 = call i32 (...) @"?g@@YAHZZ"(i32 %t14)
  %t16 = mul nsw i32 %t15, 27
  %t17 = add nsw i32 %t13, %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v41, i64 4, i1 false)
  %t18 = load i32, ptr %m4, align 4
  %t19 = call i32 (...) @"?g@@YAHZZ"(i32 %t18)
  %t20 = mul nsw i32 %t19, 81
  %t21 = add nsw i32 %t17, %t20
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v41, i64 4, i1 false)
  %t22 = load i32, ptr %m5, align 4
  %t23 = call i32 (...) @"?g@@YAHZZ"(i32 %t22)
  %t24 = mul nsw i32 %t23, 243
  %t25 = add nsw i32 %t21, %t24
  store i32 %t25, ptr %v52, align 4
  store ptr %v51, ptr %m6, align 8
  %t26 = getelementptr inbounds i8, ptr %v51, i64 8
  store ptr %t26, ptr %m7, align 8
  br label %L1
L1:
  %t27 = load ptr, ptr %m6, align 8
  %t28 = load ptr, ptr %m7, align 8
  %t29 = icmp ne ptr %t27, %t28
  br i1 %t29, label %L2, label %L4
L2:
  %t30 = load ptr, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %t30, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v53, i64 4, i1 false)
  %t31 = load i32, ptr %m8, align 4
  %t32 = call i32 (...) @"?g@@YAHZZ"(i32 %t31)
  %t33 = mul nsw i32 %t32, 729
  %t34 = load i32, ptr %v52, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v52, align 4
  br label %L3
L3:
  %t36 = load ptr, ptr %m6, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  store ptr %t37, ptr %m6, align 8
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v39, i64 4, i1 false)
  %t38 = load i32, ptr %m9, align 4
  %t39 = call i32 (...) @"?g@@YAHZZ"(i32 %t38)
  %t40 = mul nsw i32 %t39, 2187
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v39, i64 4, i1 false)
  %t41 = load i32, ptr %m10, align 4
  %t42 = call i32 (...) @"?g@@YAHZZ"(i32 %t41)
  %t43 = mul nsw i32 %t42, 6561
  %t44 = add nsw i32 %t40, %t43
  %t45 = load i32, ptr %v52, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v52, align 4
  %t47 = load i32, ptr %v52, align 4
  %t48 = mul nsw i32 %t47, 1000
  %t49 = call i32 @"?g@N@@YAHAEBUA@1@@Z"(ptr %v39)
  %t50 = mul nsw i32 %t49, 100
  %t51 = add nsw i32 %t48, %t50
  %t52 = load i32, ptr @"?st@?$Box@UA@N@@@N@@2HA", align 4
  %t53 = call i32 (...) @"?g@@YAHZZ"(i32 %t52)
  %t54 = mul nsw i32 %t53, 10
  %t55 = add nsw i32 %t51, %t54
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  store i32 1, ptr %m11, align 4
  %t56 = call i32 @"?run@?$H@UB@N@@@@QEAAHXZ"(ptr %m11)
  %t57 = add nsw i32 %t55, %t56
  ret i32 %t57
}

define internal i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 1
}

define internal i32 @"?g@N@@YAHAEBUA@1@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 2
}

define linkonce_odr dso_local i32 @"?run@?$H@UB@N@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v37 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 1, ptr %v37, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v37, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 (...) @"?g@@YAHZZ"(i32 %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 (...) @"?g@@YAHZZ"(i32 %t3)
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"?run@?$H@UB@N@@@@QEAAHXZ" = comdat any

$"?st@?$Box@UA@N@@@N@@2HA" = comdat any

@"?st@?$Box@UA@N@@@N@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

