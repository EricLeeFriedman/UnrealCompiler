target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?l32@@YAHPEDH@Z"(ptr %a0) {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load volatile i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local void @"?s32@@YAXPECHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store ptr %a0, ptr %v86, align 8
  store i32 %a1, ptr %v87, align 4
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %v87, align 4
  store volatile i32 %t1, ptr %t0, align 4
  ret void
}

define dso_local i64 @"?l64@@YA_JPED_J@Z"(ptr %a0) {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load volatile i64, ptr %t0, align 8
  ret i64 %t1
}

define dso_local void @"?s8@@YAXPECDD@Z"(ptr %a0, i8 %a1) {
L0:
  %v91 = alloca ptr, align 8
  %v92 = alloca i8, align 1
  store ptr %a0, ptr %v91, align 8
  store i8 %a1, ptr %v92, align 1
  %t0 = load ptr, ptr %v91, align 8
  %t1 = load i8, ptr %v92, align 1
  store volatile i8 %t1, ptr %t0, align 1
  ret void
}

define dso_local i16 @"?l16@@YAFPEDF@Z"(ptr %a0) {
L0:
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load volatile i16, ptr %t0, align 2
  ret i16 %t1
}

define dso_local i32 @"?interlocked@@YAHXZ"() {
L0:
  %v110 = alloca i32, align 4
  %v111 = alloca i64, align 8
  %v112 = alloca i8, align 1
  %v113 = alloca i16, align 2
  %v114 = alloca i32, align 4
  %v115 = alloca i32, align 4
  %v116 = alloca ptr, align 8
  %v117 = alloca i32, align 4
  store i32 10, ptr %v110, align 4
  %t0 = sext i32 5 to i64
  store i64 %t0, ptr %v111, align 8
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %v112, align 1
  %t2 = trunc i32 300 to i16
  store i16 %t2, ptr %v113, align 2
  store i32 1, ptr %v114, align 4
  store i32 2, ptr %v115, align 4
  store ptr %v114, ptr %v116, align 8
  %t3 = atomicrmw xchg ptr %v110, i32 20 seq_cst, align 4
  %t4 = atomicrmw add ptr %v110, i32 5 seq_cst, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t3, %t5
  %t7 = cmpxchg volatile ptr %v110, i32 25, i32 7 seq_cst seq_cst, align 4
  %t8 = extractvalue { i32, i1 } %t7, 0
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t6, %t9
  %t11 = cmpxchg volatile ptr %v110, i32 1000, i32 9 seq_cst seq_cst, align 4
  %t12 = extractvalue { i32, i1 } %t11, 0
  %t13 = mul nsw i32 %t12, 5
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v117, align 4
  %t15 = atomicrmw add ptr %v110, i32 1 seq_cst, align 4
  %t16 = add i32 %t15, 1
  %t17 = mul nsw i32 %t16, 7
  %t18 = atomicrmw sub ptr %v110, i32 1 seq_cst, align 4
  %t19 = sub i32 %t18, 1
  %t20 = mul nsw i32 %t19, 11
  %t21 = add nsw i32 %t17, %t20
  %t22 = atomicrmw and ptr %v110, i32 6 seq_cst, align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = atomicrmw or ptr %v110, i32 8 seq_cst, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = atomicrmw xor ptr %v110, i32 3 seq_cst, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v110, align 4
  %t29 = mul nsw i32 %t28, 13
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr %v117, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v117, align 4
  %t33 = sext i32 40 to i64
  %t34 = shl i64 1, %t33
  %t35 = atomicrmw xchg ptr %v111, i64 %t34 seq_cst, align 8
  %t36 = trunc i64 %t35 to i32
  %t37 = sext i32 3 to i64
  %t38 = sext i32 40 to i64
  %t39 = shl i64 1, %t38
  %t40 = cmpxchg volatile ptr %v111, i64 %t39, i64 %t37 seq_cst seq_cst, align 8
  %t41 = extractvalue { i64, i1 } %t40, 0
  %t42 = sext i32 38 to i64
  %t43 = ashr i64 %t41, %t42
  %t44 = trunc i64 %t43 to i32
  %t45 = add nsw i32 %t36, %t44
  %t46 = atomicrmw add ptr %v111, i64 1 seq_cst, align 8
  %t47 = add i64 %t46, 1
  %t48 = trunc i64 %t47 to i32
  %t49 = add nsw i32 %t45, %t48
  %t50 = trunc i32 5 to i8
  %t51 = atomicrmw xchg ptr %v112, i8 %t50 seq_cst, align 1
  %t52 = sext i8 %t51 to i32
  %t53 = add nsw i32 %t49, %t52
  %t54 = load i8, ptr %v112, align 1
  %t55 = sext i8 %t54 to i32
  %t56 = add nsw i32 %t53, %t55
  %t57 = trunc i32 7 to i16
  %t58 = atomicrmw add ptr %v113, i16 %t57 seq_cst, align 2
  %t59 = sext i16 %t58 to i32
  %t60 = add nsw i32 %t56, %t59
  %t61 = load i16, ptr %v113, align 2
  %t62 = sext i16 %t61 to i32
  %t63 = add nsw i32 %t60, %t62
  %t64 = load i32, ptr %v117, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v117, align 4
  %t66 = atomicrmw xchg ptr %v116, ptr %v115 seq_cst, align 8
  %t67 = load i32, ptr %t66, align 4
  %t68 = mul nsw i32 %t67, 17
  %t69 = cmpxchg volatile ptr %v116, ptr %v115, ptr %v114 seq_cst seq_cst, align 8
  %t70 = extractvalue { ptr, i1 } %t69, 0
  %t71 = load i32, ptr %t70, align 4
  %t72 = mul nsw i32 %t71, 19
  %t73 = add nsw i32 %t68, %t72
  %t74 = load ptr, ptr %v116, align 8
  %t75 = load i32, ptr %t74, align 4
  %t76 = mul nsw i32 %t75, 23
  %t77 = add nsw i32 %t73, %t76
  %t78 = load i32, ptr %v117, align 4
  %t79 = add nsw i32 %t78, %t77
  store i32 %t79, ptr %v117, align 4
  %t80 = load i32, ptr %v117, align 4
  ret i32 %t80
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v119 = alloca i32, align 4
  %v120 = alloca i64, align 8
  %v121 = alloca i8, align 1
  %v122 = alloca i16, align 2
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca float, align 4
  %v125 = alloca [4 x i8], align 4
  %v126 = alloca i32, align 4
  %v127 = alloca i8, align 1
  %v128 = alloca i8, align 1
  %v129 = alloca [4 x i8], align 4
  store i32 5, ptr %v119, align 4
  %t0 = sext i32 40 to i64
  %t1 = shl i64 1, %t0
  store i64 %t1, ptr %v120, align 8
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %v121, align 1
  %t3 = trunc i32 300 to i16
  store i16 %t3, ptr %v122, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v123, i8 0, i64 4, i1 false)
  store i32 4, ptr %v123, align 4
  store float 0x3FF0000000000000, ptr %v124, align 4
  %t4 = call i32 @"?l32@@YAHPEDH@Z"(ptr %v119)
  %t5 = add nsw i32 %t4, 2
  call void @"?s32@@YAXPECHH@Z"(ptr %v119, i32 %t5)
  %t6 = trunc i32 7 to i8
  call void @"?s8@@YAXPECDD@Z"(ptr %v121, i8 %t6)
  call void @"?store@?$Storage@W4E@@@@QEAAXW4E@@@Z"(ptr %v125, i32 9)
  store i32 3, ptr %v126, align 4
  %t7 = call zeroext i1 @"?swap_if@?$Storage@W4E@@@@QEAA_NAEAW4E@@W42@@Z"(ptr %v125, ptr %v126, i32 3)
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %v127, align 1
  %t9 = call zeroext i1 @"?swap_if@?$Storage@W4E@@@@QEAA_NAEAW4E@@W42@@Z"(ptr %v125, ptr %v126, i32 3)
  %t10 = zext i1 %t9 to i8
  store i8 %t10, ptr %v128, align 1
  call void @"?store@?$Storage@H@@QEAAXH@Z"(ptr %v129, i32 41)
  %t11 = load i32, ptr %v119, align 4
  %t12 = call i64 @"?l64@@YA_JPED_J@Z"(ptr %v120)
  %t13 = sext i32 38 to i64
  %t14 = ashr i64 %t12, %t13
  %t15 = trunc i64 %t14 to i32
  %t16 = add nsw i32 %t11, %t15
  %t17 = load i8, ptr %v121, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i16 @"?l16@@YAFPEDF@Z"(ptr %v122)
  %t21 = sext i16 %t20 to i32
  %t22 = add nsw i32 %t19, %t21
  %t23 = call ptr @"??$addr@UOdd@@@@YAPEAUOdd@@AEAU0@@Z"(ptr %v123)
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  store i32 9, ptr %m0, align 4
  %t26 = call i32 @"??$cast@HW4E@@@@YAHAEBW4E@@@Z"(ptr %m0)
  %t27 = add nsw i32 %t25, %t26
  store i32 3, ptr %m1, align 4
  %t28 = call i32 @"??$cast@W4E@@H@@YA?AW4E@@AEBH@Z"(ptr %m1)
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"??$cast@HM@@YAHAEBM@Z"(ptr %v124)
  %t31 = ashr i32 %t30, 20
  %t32 = add nsw i32 %t29, %t31
  store i32 1073741824, ptr %m2, align 4
  %t33 = call float @"??$cast@MH@@YAMAEBH@Z"(ptr %m2)
  %t34 = fptosi float %t33 to i32
  %t35 = add nsw i32 %t32, %t34
  %t36 = call i32 @"?load@?$Storage@W4E@@@@QEBA?AW4E@@XZ"(ptr %v125)
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i8, ptr %v127, align 1
  %t40 = trunc i8 %t39 to i1
  %t41 = zext i1 %t40 to i32
  %t42 = mul nsw i32 %t41, 1000
  %t43 = add nsw i32 %t38, %t42
  %t44 = load i8, ptr %v128, align 1
  %t45 = trunc i8 %t44 to i1
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 %t46, 2000
  %t48 = add nsw i32 %t43, %t47
  %t49 = load i32, ptr %v126, align 4
  %t50 = mul nsw i32 %t49, 10000
  %t51 = add nsw i32 %t48, %t50
  %t52 = call i32 @"?load@?$Storage@H@@QEBAHXZ"(ptr %v129)
  %t53 = add nsw i32 %t51, %t52
  %t54 = call i32 @"?interlocked@@YAHXZ"()
  %t55 = add nsw i32 %t53, %t54
  ret i32 %t55
}

define linkonce_odr dso_local void @"?store@?$Storage@W4E@@@@QEAAXW4E@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$addr@W4E@@@@YAPEAW4E@@AEAW40@@Z"(ptr %t0)
  %t2 = call i32 @"??$cast@JW4E@@@@YAJAEBW4E@@@Z"(ptr %v101)
  %t3 = atomicrmw xchg ptr %t1, i32 %t2 seq_cst, align 4
  ret void
}

$"?store@?$Storage@W4E@@@@QEAAXW4E@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?swap_if@?$Storage@W4E@@@@QEAA_NAEAW4E@@W42@@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  %v105 = alloca i32, align 4
  %v108 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v104, align 8
  store i32 %a1, ptr %v105, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$addr@W4E@@@@YAPEAW4E@@AEAW40@@Z"(ptr %t0)
  %t2 = call i32 @"??$cast@JW4E@@@@YAJAEBW4E@@@Z"(ptr %v105)
  %t3 = load ptr, ptr %v104, align 8
  %t4 = call i32 @"??$cast@JW4E@@@@YAJAEBW4E@@@Z"(ptr %t3)
  %t5 = cmpxchg volatile ptr %t1, i32 %t4, i32 %t2 seq_cst seq_cst, align 4
  %t6 = extractvalue { i32, i1 } %t5, 0
  store i32 %t6, ptr %v108, align 4
  %t7 = load i32, ptr %v108, align 4
  %t8 = load ptr, ptr %v104, align 8
  %t9 = call i32 @"??$cast@JW4E@@@@YAJAEBW4E@@@Z"(ptr %t8)
  %t10 = icmp eq i32 %t7, %t9
  br i1 %t10, label %L1, label %L2
L1:
  ret i1 true
L2:
  %t11 = load i32, ptr %v108, align 4
  %t12 = load ptr, ptr %v104, align 8
  store i32 %t11, ptr %t12, align 4
  ret i1 false
}

$"?swap_if@?$Storage@W4E@@@@QEAA_NAEAW4E@@W42@@Z" = comdat any

define linkonce_odr dso_local void @"?store@?$Storage@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$addr@H@@YAPEAHAEAH@Z"(ptr %t0)
  %t2 = call i32 @"??$cast@JH@@YAJAEBH@Z"(ptr %v101)
  %t3 = atomicrmw xchg ptr %t1, i32 %t2 seq_cst, align 4
  ret void
}

$"?store@?$Storage@H@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$addr@UOdd@@@@YAPEAUOdd@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  ret ptr %t0
}

$"??$addr@UOdd@@@@YAPEAUOdd@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@HW4E@@@@YAHAEBW4E@@@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$cast@HW4E@@@@YAHAEBW4E@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@W4E@@H@@YA?AW4E@@AEBH@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$cast@W4E@@H@@YA?AW4E@@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@HM@@YAHAEBM@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$cast@HM@@YAHAEBM@Z" = comdat any

define linkonce_odr dso_local float @"??$cast@MH@@YAMAEBH@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

$"??$cast@MH@@YAMAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?load@?$Storage@W4E@@@@QEBA?AW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$addr@$$CBW4E@@@@YAPEBW4E@@AEBW40@@Z"(ptr %t0)
  %t2 = load volatile i32, ptr %t1, align 4
  store i32 %t2, ptr %v107, align 4
  %t3 = load i32, ptr %v107, align 4
  ret i32 %t3
}

$"?load@?$Storage@W4E@@@@QEBA?AW4E@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?load@?$Storage@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$addr@$$CBH@@YAPEBHAEBH@Z"(ptr %t0)
  %t2 = load volatile i32, ptr %t1, align 4
  store i32 %t2, ptr %v107, align 4
  %t3 = load i32, ptr %v107, align 4
  ret i32 %t3
}

$"?load@?$Storage@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$addr@W4E@@@@YAPEAW4E@@AEAW40@@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  ret ptr %t0
}

$"??$addr@W4E@@@@YAPEAW4E@@AEAW40@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@JW4E@@@@YAJAEBW4E@@@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$cast@JW4E@@@@YAJAEBW4E@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$addr@H@@YAPEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  ret ptr %t0
}

$"??$addr@H@@YAPEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@JH@@YAJAEBH@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$cast@JH@@YAJAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$addr@$$CBW4E@@@@YAPEBW4E@@AEBW40@@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  ret ptr %t0
}

$"??$addr@$$CBW4E@@@@YAPEBW4E@@AEBW40@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$addr@$$CBH@@YAPEBHAEBH@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  ret ptr %t0
}

$"??$addr@$$CBH@@YAPEBHAEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

