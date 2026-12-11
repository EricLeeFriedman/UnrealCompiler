target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %v51 = alloca [2 x [8 x i8]], align 4
  %v52 = alloca float, align 4
  %v53 = alloca float, align 4
  %v54 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v51, align 4
  %t1 = getelementptr inbounds i8, ptr %v51, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v51, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  %t7 = sitofp i32 1 to float
  store float %t7, ptr %v52, align 4
  %t8 = sitofp i32 2 to float
  store float %t8, ptr %v53, align 4
  store ptr %v51, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %v51, i64 16
  store ptr %t9, ptr %m1, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = load ptr, ptr %m1, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %m0, align 8
  store ptr %t13, ptr %v54, align 8
  %t14 = load ptr, ptr %v54, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t15 = load float, ptr %v52, align 4
  store float %t15, ptr %m2, align 4
  %t16 = getelementptr inbounds i8, ptr %m2, i64 4
  %t17 = load float, ptr %v53, align 4
  store float %t17, ptr %t16, align 4
  call void @"??YPt@@QEAAXAEBU0@@Z"(ptr %t14, ptr %m2)
  br label %L3
L3:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  store ptr %t19, ptr %m0, align 8
  br label %L1
L4:
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %v51, i64 %t21
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store float 0x3FE0000000000000, ptr %m3, align 4
  %t23 = getelementptr inbounds i8, ptr %m3, i64 4
  store float 0x3FE0000000000000, ptr %t23, align 4
  %t24 = load i64, ptr %m3, align 4
  %t25 = call ptr @"??ZPt@@QEAAAEAU0@U0@@Z"(ptr %t22, i64 %t24)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store float 0x3FD0000000000000, ptr %m4, align 4
  %t26 = getelementptr inbounds i8, ptr %m4, i64 4
  %t27 = sitofp i32 0 to float
  store float %t27, ptr %t26, align 4
  %t28 = load i64, ptr %m4, align 4
  %t29 = call ptr @"??ZPt@@QEAAAEAU0@U0@@Z"(ptr %t25, i64 %t28)
  %t30 = sext i32 0 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %v51, i64 %t31
  %t33 = load float, ptr %t32, align 4
  %t34 = sitofp i32 100 to float
  %t35 = fmul float %t33, %t34
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr %v51, i64 %t37
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load float, ptr %t39, align 4
  %t41 = fadd float %t35, %t40
  %t42 = fptosi float %t41 to i32
  %t43 = call i32 @"??$size_of_value@UIter@@@@YAHXZ"()
  %t44 = mul nsw i32 %t43, 1000
  %t45 = add nsw i32 %t42, %t44
  %t46 = call i32 @"??$size_of_value@UPtr@@@@YAHXZ"()
  %t47 = mul nsw i32 %t46, 10000
  %t48 = add nsw i32 %t45, %t47
  %t49 = call i32 @"??$size_of_value@PEAD@@YAHXZ"()
  %t50 = mul nsw i32 %t49, 100000
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

define linkonce_odr dso_local void @"??YPt@@QEAAXAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fadd float %t3, %t1
  store float %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v15, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load float, ptr %t9, align 4
  %t11 = fadd float %t10, %t7
  store float %t11, ptr %t9, align 4
  ret void
}

$"??YPt@@QEAAXAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??ZPt@@QEAAAEAU0@U0@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v17, align 4
  %t0 = load float, ptr %v17, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %t1, align 4
  %t3 = fsub float %t2, %t0
  store float %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v17, i64 4
  %t5 = load float, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load float, ptr %t7, align 4
  %t9 = fsub float %t8, %t5
  store float %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??ZPt@@QEAAAEAU0@U0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_value@UIter@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$size_of_value@UIter@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_value@UPtr@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$size_of_value@UPtr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_value@PEAD@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$size_of_value@PEAD@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

