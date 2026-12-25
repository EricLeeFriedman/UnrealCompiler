target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?made@@YA?AUView@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0View@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local i32 @"?seen@@YAHUView@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v30, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local void @"?returned@@YA?AUView@@AEAU1@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  ret void
}

define dso_local void @"?chosen@@YA?AUView@@AEAU1@_N@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, i1 zeroext %a1) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i8, align 1
  store ptr %a0, ptr %v34, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v35, align 1
  %t1 = load i8, ptr %v35, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v34, align 8
  %t4 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %ret, i64 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  br label %L3
L2:
  call void @"?made@@YA?AUView@@XZ"(ptr sret([8 x i8]) align 4 %ret)
  br label %L3
L3:
  ret void
}

define dso_local void @"?either@@YA?AUView@@AEAU1@0_N@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1, i1 zeroext %a2) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i8, align 1
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v39, align 1
  %t1 = load i8, ptr %v39, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v37, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v38, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %ret, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [2 x [8 x i8]], align 4
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [8 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0View@@QEAA@XZ"(ptr %v42)
  %t1 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v42)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = getelementptr inbounds i8, ptr %v42, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = call i32 @"?seen@@YAHUView@@@Z"(ptr %m0)
  store i32 %t5, ptr %v43, align 4
  %t6 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v44, ptr %v42)
  %t7 = getelementptr inbounds i8, ptr %v44, i64 4
  %t8 = getelementptr inbounds i8, ptr %v42, i64 4
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v44)
  %t11 = getelementptr inbounds i8, ptr %m1, i64 4
  %t12 = getelementptr inbounds i8, ptr %v44, i64 4
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  %t14 = call i32 @"?seen@@YAHUView@@@Z"(ptr %m1)
  %t15 = load i32, ptr %v43, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v43, align 4
  call void @"?returned@@YA?AUView@@AEAU1@@Z"(ptr sret([8 x i8]) align 4 %m2, ptr %v42)
  %t17 = getelementptr inbounds i8, ptr %m2, i64 4
  %t18 = load i32, ptr %t17, align 4
  call void @"?chosen@@YA?AUView@@AEAU1@_N@Z"(ptr sret([8 x i8]) align 4 %m3, ptr %v42, i1 zeroext true)
  %t19 = getelementptr inbounds i8, ptr %m3, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  call void @"?chosen@@YA?AUView@@AEAU1@_N@Z"(ptr sret([8 x i8]) align 4 %m4, ptr %v42, i1 zeroext false)
  %t22 = getelementptr inbounds i8, ptr %m4, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  call void @"?either@@YA?AUView@@AEAU1@0_N@Z"(ptr sret([8 x i8]) align 4 %m5, ptr %v42, ptr %v44, i1 zeroext false)
  %t25 = getelementptr inbounds i8, ptr %m5, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = load i32, ptr %v43, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  %t30 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v45, ptr %v42)
  %t31 = getelementptr inbounds i8, ptr %v45, i64 4
  %t32 = getelementptr inbounds i8, ptr %v42, i64 4
  %t33 = load i32, ptr %t32, align 4
  store i32 %t33, ptr %t31, align 4
  %t34 = getelementptr inbounds i8, ptr %v45, i64 8
  %t35 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t34, ptr %v44)
  %t36 = getelementptr inbounds i8, ptr %t34, i64 4
  %t37 = getelementptr inbounds i8, ptr %v44, i64 4
  %t38 = load i32, ptr %t37, align 4
  store i32 %t38, ptr %t36, align 4
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 8
  %t41 = getelementptr inbounds i8, ptr %v45, i64 %t40
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %v45, i64 %t45
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t43, %t48
  %t50 = load i32, ptr %v43, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v43, align 4
  store ptr %v45, ptr %m6, align 8
  %t52 = getelementptr inbounds i8, ptr %v45, i64 16
  store ptr %t52, ptr %m7, align 8
  br label %L1
L1:
  %t53 = load ptr, ptr %m6, align 8
  %t54 = load ptr, ptr %m7, align 8
  %t55 = icmp ne ptr %t53, %t54
  br i1 %t55, label %L2, label %L4
L2:
  %t56 = load ptr, ptr %m6, align 8
  %t57 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v46, ptr %t56)
  %t58 = getelementptr inbounds i8, ptr %v46, i64 4
  %t59 = getelementptr inbounds i8, ptr %t56, i64 4
  %t60 = load i32, ptr %t59, align 4
  store i32 %t60, ptr %t58, align 4
  %t61 = getelementptr inbounds i8, ptr %v46, i64 4
  %t62 = load i32, ptr %t61, align 4
  %t63 = load i32, ptr %v46, align 4
  %t64 = add nsw i32 %t62, %t63
  %t65 = load i32, ptr %v43, align 4
  %t66 = add nsw i32 %t65, %t64
  store i32 %t66, ptr %v43, align 4
  br label %L3
L3:
  %t67 = load ptr, ptr %m6, align 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 8
  store ptr %t68, ptr %m6, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  %t69 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v47, ptr %v42)
  %t70 = getelementptr inbounds i8, ptr %v47, i64 4
  %t71 = getelementptr inbounds i8, ptr %v42, i64 4
  %t72 = load i32, ptr %t71, align 4
  store i32 %t72, ptr %t70, align 4
  %t73 = getelementptr inbounds i8, ptr %v47, i64 4
  %t74 = load i32, ptr %t73, align 4
  %t75 = load i32, ptr %v43, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v43, align 4
  %t77 = call ptr @"??$?0AEAUView@@@View@@QEAA@AEAU0@@Z"(ptr %v48, ptr %v42)
  %t78 = call ptr @"??$?0AEAUView@@@View@@QEAA@AEAU0@@Z"(ptr %v49, ptr %v42)
  %t79 = getelementptr inbounds i8, ptr %v48, i64 4
  %t80 = load i32, ptr %t79, align 4
  %t81 = getelementptr inbounds i8, ptr %v49, i64 4
  %t82 = load i32, ptr %t81, align 4
  %t83 = add nsw i32 %t80, %t82
  %t84 = call ptr @"??$?0AEAUView@@@View@@QEAA@AEAU0@@Z"(ptr %m8, ptr %v42)
  %t85 = getelementptr inbounds i8, ptr %m8, i64 4
  %t86 = load i32, ptr %t85, align 4
  %t87 = add nsw i32 %t83, %t86
  %t88 = call ptr @"??$?0AEAUView@@@View@@QEAA@AEAU0@@Z"(ptr %m9, ptr %v42)
  %t89 = getelementptr inbounds i8, ptr %m9, i64 4
  %t90 = load i32, ptr %t89, align 4
  %t91 = add nsw i32 %t87, %t90
  %t92 = load i32, ptr %v43, align 4
  %t93 = add nsw i32 %t92, %t91
  store i32 %t93, ptr %v43, align 4
  %t94 = load i32, ptr %v43, align 4
  ret i32 %t94
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Part@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0View@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Part@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUView@@@View@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Part@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1000, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAUView@@@View@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Part@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

