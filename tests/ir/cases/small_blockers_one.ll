target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?differ@@YA_NAEBUKey@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUKey@@0@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

define dso_local zeroext i1 @"?id_differs@@YA_NAEBUId@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call zeroext i1 @"??8Id@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

define dso_local zeroext i1 @"?swapped@@YA_NHAEBUId@@@Z"(i32 %a0, ptr %a1) {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  store i32 %a0, ptr %v35, align 4
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = call zeroext i1 @"??8Id@@QEBA_NH@Z"(ptr %t0, i32 %t1)
  ret i1 %t2
}

define dso_local zeroext i1 @"?swapped_differs@@YA_NHAEBUId@@@Z"(i32 %a0, ptr %a1) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %v38, align 4
  %t2 = call zeroext i1 @"??8Id@@QEBA_NH@Z"(ptr %t0, i32 %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

define dso_local zeroext i1 @"?other_first@@YA_NAEBUId@@AEBUWide@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = call zeroext i1 @"??8Wide@@QEBA_NAEBUId@@@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

define dso_local i32 @"?down@@YAHAEAUBase@@@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v93, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 -4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca [4 x i8], align 4
  %v112 = alloca [4 x i8], align 4
  %v113 = alloca [8 x i8], align 8
  %v114 = alloca [20 x i8], align 4
  %v115 = alloca [32 x i8], align 4
  %v116 = alloca i32, align 4
  %v117 = alloca [12 x i8], align 4
  %v118 = alloca [8 x i8], align 4
  %v119 = alloca [16 x i8], align 8
  %v120 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v109, i8 0, i64 4, i1 false)
  store i32 1, ptr %v109, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 4, i1 false)
  store i32 2, ptr %v110, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v111, i8 0, i64 4, i1 false)
  store i32 7, ptr %v111, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v112, i8 0, i64 4, i1 false)
  store i32 7, ptr %v112, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v113, i8 0, i64 8, i1 false)
  %t0 = sext i32 7 to i64
  store i64 %t0, ptr %v113, align 8
  store i32 40, ptr %v114, align 4
  %t1 = getelementptr inbounds i8, ptr %v114, i64 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 4294967295, ptr %t4, align 4
  call void @"?clear_slack@?$Bits@H@@QEAAXXZ"(ptr %v114)
  %t5 = call ptr @"?at@?$Sparse@UElem@@@@QEAAAEAUElem@@H@Z"(ptr %v115, i32 1)
  store i32 9, ptr %t5, align 4
  %t6 = call ptr @"?at@?$Sparse@UElem@@@@QEAAAEAUElem@@H@Z"(ptr %v115, i32 1)
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = sext i32 3 to i64
  store i64 %t8, ptr %t7, align 8
  %t9 = call i32 @"?raw@?$Sparse@UElem@@@@QEAAHH@Z"(ptr %v115, i32 1)
  store i32 %t9, ptr %v116, align 4
  call void @"?destroy@?$Sparse@UElem@@@@QEAAXH@Z"(ptr %v115, i32 1)
  %t10 = getelementptr inbounds i8, ptr %v117, i64 4
  %t11 = getelementptr inbounds i8, ptr %v117, i64 4
  store i32 4, ptr %t11, align 4
  store i32 5, ptr %v117, align 4
  %t12 = getelementptr inbounds i8, ptr %v117, i64 8
  store i32 6, ptr %t12, align 4
  %t13 = call ptr @"??0?$V2@M@@QEAA@MM@Z"(ptr %v118, float 0x3FF8000000000000, float 0x4004000000000000)
  %t14 = call ptr @"??$?0M@?$V2@N@@QEAA@AEBU?$V2@M@@@Z"(ptr %v119, ptr %v118)
  %t15 = call ptr @"??$?0N@?$V2@H@@QEAA@AEBU?$V2@N@@@Z"(ptr %v120, ptr %v119)
  %t16 = call zeroext i1 @"?differ@@YA_NAEBUKey@@0@Z"(ptr %v109, ptr %v110)
  %t17 = call zeroext i1 @"?differ@@YA_NAEBUKey@@0@Z"(ptr %v109, ptr %v109)
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 2
  %t20 = zext i1 %t16 to i32
  %t21 = add nsw i32 %t20, %t19
  %t22 = call zeroext i1 @"?id_differs@@YA_NAEBUId@@0@Z"(ptr %v111, ptr %v112)
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 4
  %t25 = add nsw i32 %t21, %t24
  %t26 = call zeroext i1 @"?swapped@@YA_NHAEBUId@@@Z"(i32 7, ptr %v111)
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 8
  %t29 = add nsw i32 %t25, %t28
  %t30 = call zeroext i1 @"?swapped_differs@@YA_NHAEBUId@@@Z"(i32 8, ptr %v111)
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 16
  %t33 = add nsw i32 %t29, %t32
  %t34 = call zeroext i1 @"?other_first@@YA_NAEBUId@@AEBUWide@@@Z"(ptr %v111, ptr %v113)
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 32
  %t37 = add nsw i32 %t33, %t36
  %t38 = getelementptr inbounds i8, ptr %v114, i64 4
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t37, %t42
  %t44 = call i32 @"?word_of@?$Bits@H@@QEBAHH@Z"(ptr %v114, i32 70)
  %t45 = mul nsw i32 %t44, 1000
  %t46 = add nsw i32 %t43, %t45
  %t47 = load i32, ptr %v116, align 4
  %t48 = mul nsw i32 %t47, 3
  %t49 = add nsw i32 %t46, %t48
  %t50 = call ptr @"?at@?$Sparse@UElem@@@@QEAAAEAUElem@@H@Z"(ptr %v115, i32 1)
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t49, %t51
  %t53 = getelementptr inbounds i8, ptr %v117, i64 4
  %t54 = call i32 @"?down@@YAHAEAUBase@@@Z"(ptr %t53)
  %t55 = mul nsw i32 %t54, 100
  %t56 = add nsw i32 %t52, %t55
  %t57 = load i32, ptr %v120, align 4
  %t58 = add nsw i32 %t56, %t57
  %t59 = getelementptr inbounds i8, ptr %v120, i64 4
  %t60 = load i32, ptr %t59, align 4
  %t61 = mul nsw i32 %t60, 10
  %t62 = add nsw i32 %t58, %t61
  %t63 = getelementptr inbounds i8, ptr %v119, i64 8
  %t64 = load double, ptr %t63, align 8
  %t65 = sitofp i32 4 to double
  %t66 = fmul double %t64, %t65
  %t67 = fptosi double %t66 to i32
  %t68 = add nsw i32 %t62, %t67
  ret i32 %t68
}

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUKey@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8@YA_NAEBUKey@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Id@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Id@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Id@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = icmp eq i32 %t1, %t2
  ret i1 %t3
}

$"??8Id@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Wide@@QEBA_NAEBUId@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = icmp eq i64 %t1, %t4
  ret i1 %t5
}

$"??8Wide@@QEBA_NAEBUId@@@Z" = comdat any

define linkonce_odr dso_local void @"?clear_slack@?$Bits@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = srem i32 %t1, 32
  store i32 %t2, ptr %v57, align 4
  %t3 = load i32, ptr %v57, align 4
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sdiv i32 %t6, 32
  store i32 %t7, ptr %v58, align 4
  %t8 = load i32, ptr %v57, align 4
  %t9 = sub nsw i32 32, %t8
  %t10 = lshr i32 4294967295, %t9
  store i32 %t10, ptr %v59, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %v58, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = load i32, ptr %v59, align 4
  %t19 = and i32 %t17, %t18
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = load i32, ptr %v58, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t21, i64 %t24
  store i32 %t19, ptr %t25, align 4
  br label %L2
L2:
  ret void
}

$"?clear_slack@?$Bits@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?at@?$Sparse@UElem@@@@QEAAAEAUElem@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v80, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"?at@?$Sparse@UElem@@@@QEAAAEAUElem@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?raw@?$Sparse@UElem@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v82, align 4
  %t2 = call ptr @"?at@?$Sparse@UElem@@@@QEAAAEAUElem@@H@Z"(ptr %t0, i32 %t1)
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?raw@?$Sparse@UElem@@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$Sparse@UElem@@@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v78, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  call void @"??1Elem@@QEAA@XZ"(ptr %t4)
  ret void
}

$"?destroy@?$Sparse@UElem@@@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V2@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca float, align 4
  %v102 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v101, align 4
  store float %a1, ptr %v102, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v101, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v102, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@M@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0M@?$V2@N@@QEAA@AEBU?$V2@M@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v105, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v105, align 8
  %t2 = load float, ptr %t1, align 4
  %t3 = fpext float %t2 to double
  %t4 = load ptr, ptr %v105, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load float, ptr %t5, align 4
  %t7 = fpext float %t6 to double
  %t8 = call ptr @"??0?$V2@N@@QEAA@NN@Z"(ptr %t0, double %t3, double %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0M@?$V2@N@@QEAA@AEBU?$V2@M@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@?$V2@H@@QEAA@AEBU?$V2@N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v105, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v105, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = load ptr, ptr %v105, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fptosi double %t6 to i32
  %t8 = call ptr @"??0?$V2@H@@QEAA@HH@Z"(ptr %t0, i32 %t3, i32 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0N@?$V2@H@@QEAA@AEBU?$V2@N@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?word_of@?$Bits@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = ashr i32 %t0, 5
  ret i32 %t1
}

$"?word_of@?$Bits@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1Elem@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Elem@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$V2@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca double, align 8
  %v102 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v101, align 8
  store double %a1, ptr %v102, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v101, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v102, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@N@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V2@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  store i32 %a1, ptr %v102, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v101, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v102, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V2@H@@QEAA@HH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

