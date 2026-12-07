target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i8 @"?r1@@YA?AUS1@@U1@@Z"(i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v58 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v58, align 1
  %t0 = load i8, ptr %v58, align 1
  %t1 = add i8 %t0, 1
  store i8 %t1, ptr %v58, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v58, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define dso_local i16 @"?r2@@YA?AUS2@@U1@@Z"(i16 %a0) {
L0:
  %m0 = alloca [2 x i8], align 2
  %v60 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v60, align 2
  %t0 = load i16, ptr %v60, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = trunc i32 %t2 to i16
  store i16 %t3, ptr %v60, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %m0, ptr align 2 %v60, i64 2, i1 false)
  %t4 = load i16, ptr %m0, align 2
  ret i16 %t4
}

define dso_local void @"?r3@@YA?AUS3@@U1@@Z"(ptr sret([3 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v62, align 8
  %t5 = sext i32 2 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t3 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v62, align 8
  %t12 = sext i32 1 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = trunc i32 %t10 to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = load ptr, ptr %v62, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t15, i64 3, i1 false)
  ret void
}

define dso_local i32 @"?r4@@YA?AUS4@@U1@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = sub nsw i32 0, %t0
  store i32 %t1, ptr %v64, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v64, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local void @"?r5@@YA?AUS5@@U1@@Z"(ptr sret([5 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v66, align 8
  %t5 = sext i32 4 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store i8 %t3, ptr %t6, align 1
  %t7 = load ptr, ptr %v66, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t7, i64 5, i1 false)
  ret void
}

define dso_local i64 @"?r8@@YA?AUS8@@U1@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v70 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v70, align 4
  %t2 = getelementptr inbounds i8, ptr %v70, i64 4
  %t3 = load i32, ptr %v68, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v70, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i64 @"?r8d@@YA?AUS8d@@U1@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v71 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v71, align 8
  %t0 = load double, ptr %v71, align 8
  %t1 = sitofp i32 4 to double
  %t2 = fdiv double %t0, %t1
  store double %t2, ptr %v71, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v71, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  ret i64 %t3
}

define dso_local void @"?r12@@YA?AUS12@@U1@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v73, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %ret, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 4
  %t4 = load ptr, ptr %v73, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = getelementptr inbounds i8, ptr %ret, i64 8
  %t8 = load ptr, ptr %v73, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t7, align 4
  ret void
}

define dso_local void @"?r16@@YA?AUS16@@U1@H@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %a0, ptr %v75, align 8
  store i32 %a1, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = load ptr, ptr %v75, align 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = sext i32 %t0 to i64
  %t4 = add nsw i64 %t2, %t3
  store i64 %t4, ptr %t1, align 8
  %t5 = load i32, ptr %v76, align 4
  %t6 = load ptr, ptr %v75, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = sext i32 %t5 to i64
  %t10 = sub nsw i64 %t8, %t9
  store i64 %t10, ptr %t7, align 8
  %t11 = load ptr, ptr %v75, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t11, i64 16, i1 false)
  ret void
}

define dso_local void @"?rb@@YA?AUSB@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v78 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr %v78, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v78, i64 4, i1 false)
  ret void
}

define dso_local void @"?rp@@YA?AUSP@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v80 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v80, align 4
  %t0 = call i32 @"?get@SP@@QEBAHXZ"(ptr %v80)
  %t1 = mul nsw i32 %t0, 3
  call void @"?set@SP@@QEAAXH@Z"(ptr %v80, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v80, i64 4, i1 false)
  ret void
}

define dso_local i64 @"?ru@@YA?ATU8@@T1@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v82 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v82, align 8
  %t0 = load i64, ptr %v82, align 8
  %t1 = sext i32 1 to i64
  %t2 = add nsw i64 %t0, %t1
  store i64 %t2, ptr %v82, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v82, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  ret i64 %t3
}

define dso_local i64 @"?rn@@YA?AUNest@@U1@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v84 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t2, i8 0, i64 2, i1 false)
  %t3 = trunc i32 7 to i16
  store i16 %t3, ptr %t2, align 2
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i32 @"?by_ref@@YAHAEBUS16@@AEBHAEBN@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  store ptr %a1, ptr %v98, align 8
  store ptr %a2, ptr %v99, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v98, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v99, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?chain@@YAHUS12@@US16@@US4@@@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v101, align 8
  store ptr %a1, ptr %v102, align 8
  store i32 %a2, ptr %v103, align 4
  %t0 = load ptr, ptr %v101, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v102, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  %t7 = load i32, ptr %v103, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [2 x i8], align 2
  %m3 = alloca [2 x i8], align 2
  %m4 = alloca [3 x i8], align 1
  %m5 = alloca [3 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [5 x i8], align 1
  %m9 = alloca [5 x i8], align 1
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [8 x i8], align 4
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [12 x i8], align 4
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [8 x i8], align 4
  %m25 = alloca [8 x i8], align 4
  %m26 = alloca [8 x i8], align 4
  %m27 = alloca [8 x i8], align 4
  %m28 = alloca [16 x i8], align 8
  %m29 = alloca [8 x i8], align 4
  %m30 = alloca [8 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %m32 = alloca [4 x i8], align 4
  %m33 = alloca [16 x i8], align 8
  %m34 = alloca [4 x i8], align 4
  %m35 = alloca [8 x i8], align 8
  %m36 = alloca [4 x i8], align 4
  %m37 = alloca [8 x i8], align 8
  %m38 = alloca [12 x i8], align 4
  %m39 = alloca [12 x i8], align 4
  %m40 = alloca [16 x i8], align 8
  %m41 = alloca [16 x i8], align 8
  %m42 = alloca [4 x i8], align 4
  %m43 = alloca [4 x i8], align 4
  %m44 = alloca [4 x i8], align 4
  %m45 = alloca [4 x i8], align 4
  %m46 = alloca [8 x i8], align 4
  %m47 = alloca [8 x i8], align 4
  %v106 = alloca [1 x i8], align 1
  %v107 = alloca [2 x i8], align 2
  %v108 = alloca [3 x i8], align 1
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca [5 x i8], align 1
  %v111 = alloca [8 x i8], align 4
  %v112 = alloca [8 x i8], align 8
  %v113 = alloca [12 x i8], align 4
  %v114 = alloca [16 x i8], align 8
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca [4 x i8], align 4
  %v117 = alloca [8 x i8], align 8
  %v118 = alloca [8 x i8], align 4
  %v119 = alloca i32, align 4
  %v120 = alloca [12 x i8], align 4
  %v121 = alloca [16 x i8], align 8
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [16 x i8], align 8
  %v124 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v106, i8 0, i64 1, i1 false)
  store i8 97, ptr %v106, align 1
  call void @llvm.memset.p0.i64(ptr align 2 %v107, i8 0, i64 2, i1 false)
  %t0 = trunc i32 300 to i16
  store i16 %t0, ptr %v107, align 2
  call void @llvm.memset.p0.i64(ptr align 1 %v108, i8 0, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v108, i8 0, i64 3, i1 false)
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %v108, align 1
  %t2 = getelementptr inbounds i8, ptr %v108, i64 1
  %t3 = trunc i32 2 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %v108, i64 2
  %t5 = trunc i32 3 to i8
  store i8 %t5, ptr %t4, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v109, i8 0, i64 4, i1 false)
  store i32 40, ptr %v109, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v110, i8 0, i64 5, i1 false)
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %v110, i64 %t6
  %t8 = trunc i32 9 to i8
  store i8 %t8, ptr %t7, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v111, i8 0, i64 8, i1 false)
  store i32 1, ptr %v111, align 4
  %t9 = getelementptr inbounds i8, ptr %v111, i64 4
  store i32 2, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v112, i8 0, i64 8, i1 false)
  store double 0x4024000000000000, ptr %v112, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v113, i8 0, i64 12, i1 false)
  store i32 1, ptr %v113, align 4
  %t10 = getelementptr inbounds i8, ptr %v113, i64 4
  store i32 2, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v113, i64 8
  store i32 3, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v114, i8 0, i64 16, i1 false)
  %t12 = sext i32 34 to i64
  %t13 = shl i64 1, %t12
  store i64 %t13, ptr %v114, align 8
  %t14 = getelementptr inbounds i8, ptr %v114, i64 8
  %t15 = sext i32 5 to i64
  store i64 %t15, ptr %t14, align 8
  store i32 6, ptr %v115, align 4
  call void @"?set@SP@@QEAAXH@Z"(ptr %v116, i32 7)
  %t16 = sext i32 99 to i64
  store i64 %t16, ptr %v117, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v118, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v118, i8 0, i64 4, i1 false)
  store i32 21, ptr %v118, align 4
  %t17 = getelementptr inbounds i8, ptr %v118, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t17, i8 0, i64 2, i1 false)
  %t18 = trunc i32 3 to i16
  store i16 %t18, ptr %t17, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v106, i64 1, i1 false)
  %t19 = load i8, ptr %m0, align 1
  %t20 = call i8 @"?r1@@YA?AUS1@@U1@@Z"(i8 %t19)
  store i8 %t20, ptr %m1, align 1
  %t21 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %m2, ptr align 2 %v107, i64 2, i1 false)
  %t22 = load i16, ptr %m2, align 2
  %t23 = call i16 @"?r2@@YA?AUS2@@U1@@Z"(i16 %t22)
  store i16 %t23, ptr %m3, align 2
  %t24 = load i16, ptr %m3, align 2
  %t25 = sext i8 %t21 to i32
  %t26 = sext i16 %t24 to i32
  %t27 = add nsw i32 %t25, %t26
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %v108, i64 3, i1 false)
  call void @"?r3@@YA?AUS3@@U1@@Z"(ptr sret([3 x i8]) align 1 %m5, ptr %m4)
  %t28 = sext i32 1 to i64
  %t29 = getelementptr inbounds i8, ptr %m5, i64 %t28
  %t30 = load i8, ptr %t29, align 1
  %t31 = sext i8 %t30 to i32
  %t32 = add nsw i32 %t27, %t31
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v109, i64 4, i1 false)
  %t33 = load i32, ptr %m6, align 4
  %t34 = call i32 @"?r4@@YA?AUS4@@U1@@Z"(i32 %t33)
  store i32 %t34, ptr %m7, align 4
  %t35 = load i32, ptr %m7, align 4
  %t36 = add nsw i32 %t32, %t35
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %v110, i64 5, i1 false)
  call void @"?r5@@YA?AUS5@@U1@@Z"(ptr sret([5 x i8]) align 1 %m9, ptr %m8)
  %t37 = sext i32 4 to i64
  %t38 = getelementptr inbounds i8, ptr %m9, i64 %t37
  %t39 = load i8, ptr %t38, align 1
  %t40 = sext i8 %t39 to i32
  %t41 = add nsw i32 %t36, %t40
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v111, i64 8, i1 false)
  %t42 = load i64, ptr %m10, align 4
  %t43 = call i64 @"?r8@@YA?AUS8@@U1@@Z"(i64 %t42)
  store i64 %t43, ptr %m11, align 4
  %t44 = load i32, ptr %m11, align 4
  %t45 = mul nsw i32 %t44, 10
  %t46 = add nsw i32 %t41, %t45
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %v111, i64 8, i1 false)
  %t47 = load i64, ptr %m12, align 4
  %t48 = call i64 @"?r8@@YA?AUS8@@U1@@Z"(i64 %t47)
  store i64 %t48, ptr %m13, align 4
  %t49 = getelementptr inbounds i8, ptr %m13, i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t46, %t50
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %v112, i64 8, i1 false)
  %t52 = load i64, ptr %m14, align 8
  %t53 = call i64 @"?r8d@@YA?AUS8d@@U1@@Z"(i64 %t52)
  store i64 %t53, ptr %m15, align 8
  %t54 = load double, ptr %m15, align 8
  %t55 = sitofp i32 4 to double
  %t56 = fmul double %t54, %t55
  %t57 = fptosi double %t56 to i32
  %t58 = add nsw i32 %t51, %t57
  store i32 %t58, ptr %v119, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m16, ptr align 4 %v113, i64 12, i1 false)
  call void @"?r12@@YA?AUS12@@U1@@Z"(ptr sret([12 x i8]) align 4 %v120, ptr %m16)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m17, ptr align 8 %v114, i64 16, i1 false)
  call void @"?r16@@YA?AUS16@@U1@H@Z"(ptr sret([16 x i8]) align 8 %v121, ptr %m17, i32 3)
  %t59 = load i32, ptr %v120, align 4
  %t60 = mul nsw i32 %t59, 100
  %t61 = getelementptr inbounds i8, ptr %v120, i64 8
  %t62 = load i32, ptr %t61, align 4
  %t63 = add nsw i32 %t60, %t62
  %t64 = load i64, ptr %v121, align 8
  %t65 = sext i32 30 to i64
  %t66 = ashr i64 %t64, %t65
  %t67 = trunc i64 %t66 to i32
  %t68 = add nsw i32 %t63, %t67
  %t69 = getelementptr inbounds i8, ptr %v121, i64 8
  %t70 = load i64, ptr %t69, align 8
  %t71 = trunc i64 %t70 to i32
  %t72 = add nsw i32 %t68, %t71
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 %v115, i64 4, i1 false)
  %t73 = load i32, ptr %m18, align 4
  call void @"?rb@@YA?AUSB@@U1@@Z"(ptr sret([4 x i8]) align 4 %m19, i32 %t73)
  %t74 = load i32, ptr %m19, align 4
  %t75 = add nsw i32 %t72, %t74
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 %v116, i64 4, i1 false)
  %t76 = load i32, ptr %m20, align 4
  call void @"?rp@@YA?AUSP@@U1@@Z"(ptr sret([4 x i8]) align 4 %m21, i32 %t76)
  %t77 = call i32 @"?get@SP@@QEBAHXZ"(ptr %m21)
  %t78 = add nsw i32 %t75, %t77
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m22, ptr align 8 %v117, i64 8, i1 false)
  %t79 = load i64, ptr %m22, align 8
  %t80 = call i64 @"?ru@@YA?ATU8@@T1@@Z"(i64 %t79)
  store i64 %t80, ptr %m23, align 8
  %t81 = load i64, ptr %m23, align 8
  %t82 = trunc i64 %t81 to i32
  %t83 = add nsw i32 %t78, %t82
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m24, ptr align 4 %v118, i64 8, i1 false)
  %t84 = load i64, ptr %m24, align 4
  %t85 = call i64 @"?rn@@YA?AUNest@@U1@@Z"(i64 %t84)
  store i64 %t85, ptr %m25, align 4
  %t86 = load i32, ptr %m25, align 4
  %t87 = add nsw i32 %t83, %t86
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m26, ptr align 4 %v118, i64 8, i1 false)
  %t88 = load i64, ptr %m26, align 4
  %t89 = call i64 @"?rn@@YA?AUNest@@U1@@Z"(i64 %t88)
  store i64 %t89, ptr %m27, align 4
  %t90 = getelementptr inbounds i8, ptr %m27, i64 4
  %t91 = load i16, ptr %t90, align 2
  %t92 = sext i16 %t91 to i32
  %t93 = add nsw i32 %t87, %t92
  %t94 = load i32, ptr %v119, align 4
  %t95 = add nsw i32 %t94, %t93
  store i32 %t95, ptr %v119, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v122, i8 0, i64 4, i1 false)
  store i32 50, ptr %v122, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m28, ptr align 8 %v114, i64 16, i1 false)
  call void @"?m16@M@@QEBA?AUS16@@U2@@Z"(ptr %v122, ptr sret([16 x i8]) align 8 %v123, ptr %m28)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m29, ptr align 4 %v111, i64 8, i1 false)
  %t96 = load i64, ptr %m29, align 4
  call void @"?m8@M@@QEAA?AUS8@@U2@@Z"(ptr %v122, ptr sret([8 x i8]) align 4 %m30, i64 %t96)
  %t97 = load i32, ptr %m30, align 4
  %t98 = load i64, ptr %v123, align 8
  %t99 = trunc i64 %t98 to i32
  %t100 = add nsw i32 %t97, %t99
  %t101 = getelementptr inbounds i8, ptr %v123, i64 8
  %t102 = load i64, ptr %t101, align 8
  %t103 = sext i32 30 to i64
  %t104 = ashr i64 %t102, %t103
  %t105 = trunc i64 %t104 to i32
  %t106 = add nsw i32 %t100, %t105
  call void @"?m4@M@@QEAA?AUS4@@XZ"(ptr %v122, ptr sret([4 x i8]) align 4 %m31)
  %t107 = load i32, ptr %m31, align 4
  %t108 = add nsw i32 %t106, %t107
  %t109 = call i32 @"?s4@M@@SA?AUS4@@H@Z"(i32 8)
  store i32 %t109, ptr %m32, align 4
  %t110 = load i32, ptr %m32, align 4
  %t111 = add nsw i32 %t108, %t110
  %t112 = load i32, ptr %v119, align 4
  %t113 = add nsw i32 %t112, %t111
  store i32 %t113, ptr %v119, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m33, i8 0, i64 16, i1 false)
  %t114 = sext i32 4 to i64
  store i64 %t114, ptr %m33, align 8
  %t115 = getelementptr inbounds i8, ptr %m33, i64 8
  %t116 = sext i32 5 to i64
  store i64 %t116, ptr %t115, align 8
  store i32 6, ptr %m34, align 4
  store double 0x401E000000000000, ptr %m35, align 8
  %t117 = call i32 @"?by_ref@@YAHAEBUS16@@AEBHAEBN@Z"(ptr %m33, ptr %m34, ptr %m35)
  %t118 = load i32, ptr %v119, align 4
  %t119 = srem i32 %t118, 10
  store i32 %t119, ptr %m36, align 4
  %t120 = sitofp i32 1 to double
  store double %t120, ptr %m37, align 8
  %t121 = call i32 @"?by_ref@@YAHAEBUS16@@AEBHAEBN@Z"(ptr %v121, ptr %m36, ptr %m37)
  %t122 = add nsw i32 %t117, %t121
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m39, ptr align 4 %v113, i64 12, i1 false)
  call void @"?r12@@YA?AUS12@@U1@@Z"(ptr sret([12 x i8]) align 4 %m38, ptr %m39)
  call void @llvm.memset.p0.i64(ptr align 8 %m41, i8 0, i64 16, i1 false)
  %t123 = sext i32 1 to i64
  store i64 %t123, ptr %m41, align 8
  %t124 = getelementptr inbounds i8, ptr %m41, i64 8
  %t125 = sext i32 2 to i64
  store i64 %t125, ptr %t124, align 8
  call void @"?r16@@YA?AUS16@@U1@H@Z"(ptr sret([16 x i8]) align 8 %m40, ptr %m41, i32 1)
  %t126 = call i32 @"?s4@M@@SA?AUS4@@H@Z"(i32 3)
  store i32 %t126, ptr %m42, align 4
  %t127 = load i32, ptr %m42, align 4
  %t128 = call i32 @"?chain@@YAHUS12@@US16@@US4@@@Z"(ptr %m38, ptr %m40, i32 %t127)
  %t129 = add nsw i32 %t122, %t128
  %t130 = load i32, ptr %v119, align 4
  %t131 = add nsw i32 %t130, %t129
  store i32 %t131, ptr %v119, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m44, ptr align 4 %v109, i64 4, i1 false)
  %t132 = load i32, ptr %m44, align 4
  %t133 = call i32 @"?r4@@YA?AUS4@@U1@@Z"(i32 %t132)
  store i32 %t133, ptr %m43, align 4
  %t134 = load i32, ptr %m43, align 4
  %t135 = call i32 @"?r4@@YA?AUS4@@U1@@Z"(i32 %t134)
  store i32 %t135, ptr %m45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v109, ptr align 4 %m45, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m46, ptr align 4 %v111, i64 8, i1 false)
  %t136 = load i64, ptr %m46, align 4
  %t137 = call i64 @"?r8@@YA?AUS8@@U1@@Z"(i64 %t136)
  store i64 %t137, ptr %m47, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v124, ptr align 4 %m47, i64 8, i1 false)
  %t138 = load i32, ptr %v119, align 4
  %t139 = load i32, ptr %v109, align 4
  %t140 = add nsw i32 %t138, %t139
  %t141 = load i32, ptr %v124, align 4
  %t142 = add nsw i32 %t140, %t141
  %t143 = getelementptr inbounds i8, ptr %v114, i64 8
  %t144 = load i64, ptr %t143, align 8
  %t145 = sext i32 %t142 to i64
  %t146 = add nsw i64 %t145, %t144
  %t147 = trunc i64 %t146 to i32
  ret i32 %t147
}

define linkonce_odr dso_local i32 @"?get@SP@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@SP@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?set@SP@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@SP@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?m16@M@@QEBA?AUS16@@U2@@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v91, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  store i64 %t2, ptr %ret, align 8
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = load ptr, ptr %v91, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t5, %t8
  store i64 %t9, ptr %t3, align 8
  ret void
}

$"?m16@M@@QEBA?AUS16@@U2@@Z" = comdat any

define linkonce_odr dso_local void @"?m8@M@@QEAA?AUS8@@U2@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v89, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v89, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v89, i64 8, i1 false)
  ret void
}

$"?m8@M@@QEAA?AUS8@@U2@@Z" = comdat any

define linkonce_odr dso_local void @"?m4@M@@QEAA?AUS4@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"?m4@M@@QEAA?AUS4@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?s4@M@@SA?AUS4@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v94 = alloca i32, align 4
  %v96 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v94, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v94, align 4
  store i32 %t0, ptr %v96, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v96, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?s4@M@@SA?AUS4@@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

