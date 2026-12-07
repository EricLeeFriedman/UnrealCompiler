target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?pick@@YA?AUBig@@_NAEBU1@1@Z"(ptr sret([24 x i8]) align 8 %ret, i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v30 = alloca i8, align 1
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v30, align 1
  store ptr %a1, ptr %v31, align 8
  store ptr %a2, ptr %v32, align 8
  %t1 = load i8, ptr %v30, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v31, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v32, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t5, i64 24, i1 false)
  ret void
}

define dso_local i64 @"?pick_member@@YA_J_NAEAUBig@@1@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v34 = alloca i8, align 1
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v34, align 1
  store ptr %a1, ptr %v35, align 8
  store ptr %a2, ptr %v36, align 8
  %t1 = load i8, ptr %v34, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v35, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v36, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i64, ptr %t6, align 8
  ret i64 %t7
}

define dso_local void @"?set_member@@YAX_NAEAUBig@@1@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v38 = alloca i8, align 1
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v38, align 1
  store ptr %a1, ptr %v39, align 8
  store ptr %a2, ptr %v40, align 8
  %t1 = load i8, ptr %v38, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v39, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v40, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = sext i32 99 to i64
  store i64 %t7, ptr %t6, align 8
  ret void
}

define dso_local void @"?made@@YA?AUBig@@_N_J@Z"(ptr sret([24 x i8]) align 8 %ret, i1 zeroext %a0, i64 %a1) {
L0:
  %v42 = alloca i8, align 1
  %v43 = alloca i64, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v42, align 1
  store i64 %a1, ptr %v43, align 8
  %t1 = load i8, ptr %v42, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t3 = load i64, ptr %v43, align 8
  store i64 %t3, ptr %ret, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load i64, ptr %v43, align 8
  %t6 = sext i32 1 to i64
  %t7 = add nsw i64 %t5, %t6
  store i64 %t7, ptr %t4, align 8
  %t8 = getelementptr inbounds i8, ptr %ret, i64 16
  %t9 = load i64, ptr %v43, align 8
  %t10 = sext i32 2 to i64
  %t11 = add nsw i64 %t9, %t10
  store i64 %t11, ptr %t8, align 8
  br label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t12 = load i64, ptr %v43, align 8
  %t13 = sub nsw i64 0, %t12
  store i64 %t13, ptr %ret, align 8
  %t14 = getelementptr inbounds i8, ptr %ret, i64 8
  %t15 = sext i32 0 to i64
  store i64 %t15, ptr %t14, align 8
  %t16 = getelementptr inbounds i8, ptr %ret, i64 16
  %t17 = sext i32 5 to i64
  store i64 %t17, ptr %t16, align 8
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [24 x i8], align 8
  %v49 = alloca [24 x i8], align 8
  %v50 = alloca [24 x i8], align 8
  %v51 = alloca [24 x i8], align 8
  %v52 = alloca [24 x i8], align 8
  %v53 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Frame@@QEAA@H@Z"(ptr %v46, i32 10)
  %t1 = getelementptr inbounds i8, ptr %v46, i64 4
  store float 0x3FD0000000000000, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0Frame@@QEAA@H@Z"(ptr %v47, i32 20)
  %t3 = getelementptr inbounds i8, ptr %v47, i64 4
  store float 0x0000000000000000, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 24, i1 false)
  %t4 = sext i32 1 to i64
  store i64 %t4, ptr %v48, align 8
  %t5 = getelementptr inbounds i8, ptr %v48, i64 8
  %t6 = sext i32 2 to i64
  store i64 %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %v48, i64 16
  %t8 = sext i32 3 to i64
  store i64 %t8, ptr %t7, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 24, i1 false)
  %t9 = sext i32 10 to i64
  store i64 %t9, ptr %v49, align 8
  %t10 = getelementptr inbounds i8, ptr %v49, i64 8
  %t11 = sext i32 20 to i64
  store i64 %t11, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %v49, i64 16
  %t13 = sext i32 30 to i64
  store i64 %t13, ptr %t12, align 8
  call void @"?pick@@YA?AUBig@@_NAEBU1@1@Z"(ptr sret([24 x i8]) align 8 %v50, i1 zeroext true, ptr %v48, ptr %v49)
  call void @"?pick@@YA?AUBig@@_NAEBU1@1@Z"(ptr sret([24 x i8]) align 8 %v51, i1 zeroext false, ptr %v48, ptr %v49)
  call void @"?set_member@@YAX_NAEAUBig@@1@Z"(i1 zeroext false, ptr %v48, ptr %v49)
  %t14 = sext i32 7 to i64
  call void @"?made@@YA?AUBig@@_N_J@Z"(ptr sret([24 x i8]) align 8 %v52, i1 zeroext true, i64 %t14)
  %t15 = sext i32 7 to i64
  call void @"?made@@YA?AUBig@@_N_J@Z"(ptr sret([24 x i8]) align 8 %v53, i1 zeroext false, i64 %t15)
  call void @"?ceil@Time@@QEBA?AUFrame@@XZ"(ptr %v46, ptr sret([4 x i8]) align 4 %m0)
  %t16 = load i32, ptr %m0, align 4
  call void @"?round@Time@@QEBA?AUFrame@@XZ"(ptr %v46, ptr sret([4 x i8]) align 4 %m1)
  %t17 = load i32, ptr %m1, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = add nsw i32 %t16, %t18
  call void @"?ceil@Time@@QEBA?AUFrame@@XZ"(ptr %v47, ptr sret([4 x i8]) align 4 %m2)
  %t20 = load i32, ptr %m2, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = add nsw i32 %t19, %t21
  call void @"?round@Time@@QEBA?AUFrame@@XZ"(ptr %v47, ptr sret([4 x i8]) align 4 %m3)
  %t23 = load i32, ptr %m3, align 4
  %t24 = mul nsw i32 %t23, 5
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i64, ptr %v50, align 8
  %t27 = load i64, ptr %v51, align 8
  %t28 = sext i32 7 to i64
  %t29 = mul nsw i64 %t27, %t28
  %t30 = add nsw i64 %t26, %t29
  %t31 = call i64 @"?pick_member@@YA_J_NAEAUBig@@1@Z"(i1 zeroext true, ptr %v48, ptr %v49)
  %t32 = add nsw i64 %t30, %t31
  %t33 = call i64 @"?pick_member@@YA_J_NAEAUBig@@1@Z"(i1 zeroext false, ptr %v48, ptr %v49)
  %t34 = sext i32 11 to i64
  %t35 = mul nsw i64 %t33, %t34
  %t36 = add nsw i64 %t32, %t35
  %t37 = trunc i64 %t36 to i32
  %t38 = add nsw i32 %t25, %t37
  %t39 = getelementptr inbounds i8, ptr %v49, i64 16
  %t40 = load i64, ptr %t39, align 8
  %t41 = getelementptr inbounds i8, ptr %v48, i64 16
  %t42 = load i64, ptr %t41, align 8
  %t43 = add nsw i64 %t40, %t42
  %t44 = trunc i64 %t43 to i32
  %t45 = add nsw i32 %t38, %t44
  %t46 = load i64, ptr %v52, align 8
  %t47 = getelementptr inbounds i8, ptr %v52, i64 8
  %t48 = load i64, ptr %t47, align 8
  %t49 = add nsw i64 %t46, %t48
  %t50 = getelementptr inbounds i8, ptr %v52, i64 16
  %t51 = load i64, ptr %t50, align 8
  %t52 = add nsw i64 %t49, %t51
  %t53 = load i64, ptr %v53, align 8
  %t54 = add nsw i64 %t52, %t53
  %t55 = getelementptr inbounds i8, ptr %v53, i64 16
  %t56 = load i64, ptr %t55, align 8
  %t57 = add nsw i64 %t54, %t56
  %t58 = trunc i64 %t57 to i32
  %t59 = add nsw i32 %t45, %t58
  ret i32 %t59
}

define linkonce_odr dso_local ptr @"??0Frame@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Frame@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?ceil@Time@@QEBA?AUFrame@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = fcmp oeq float %t2, 0x0000000000000000
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t4, i64 4, i1 false)
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"??HFrame@@QEBA?AU0@H@Z"(ptr %t5, ptr sret([4 x i8]) align 4 %ret, i32 1)
  br label %L3
L3:
  ret void
}

$"?ceil@Time@@QEBA?AUFrame@@XZ" = comdat any

define linkonce_odr dso_local void @"?round@Time@@QEBA?AUFrame@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = fcmp olt float %t2, 0x3FE0000000000000
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t4, i64 4, i1 false)
  br label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"??HFrame@@QEBA?AU0@H@Z"(ptr %t5, ptr sret([4 x i8]) align 4 %ret, i32 1)
  br label %L3
L3:
  ret void
}

$"?round@Time@@QEBA?AUFrame@@XZ" = comdat any

define linkonce_odr dso_local void @"??HFrame@@QEBA?AU0@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = call ptr @"??0Frame@@QEAA@H@Z"(ptr %ret, i32 %t3)
  ret void
}

$"??HFrame@@QEBA?AU0@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

