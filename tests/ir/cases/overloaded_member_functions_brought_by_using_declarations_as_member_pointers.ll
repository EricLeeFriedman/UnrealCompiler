target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v101 = alloca [80 x i8], align 8
  %v103 = alloca { ptr, i32 }, align 8
  %v105 = alloca { ptr, i32 }, align 8
  %v107 = alloca { ptr, i32 }, align 8
  %v109 = alloca { ptr, i32 }, align 8
  %v110 = alloca i32, align 4
  %v112 = alloca { ptr, i32 }, align 8
  %v114 = alloca { ptr, i32 }, align 8
  %v116 = alloca { ptr, i32 }, align 8
  %v119 = alloca ptr, align 8
  %v120 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v101, i8 0, i64 80, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v101, i64 32
  store ptr @"??_7?$Bt@H@@6B@", ptr %v101, align 8
  store ptr @"??_7D@@6B@", ptr %v101, align 8
  %t1 = getelementptr inbounds i8, ptr %v101, i64 32
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 100, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v101, i64 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store i32 200, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v101, i64 48
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store i32 300, ptr %t12, align 4
  store { ptr, i32 } { ptr @"?m@B@@QEAAHPEAUS@@@Z", i32 32 }, ptr %v103, align 8
  store { ptr, i32 } { ptr @"?m@B@@QEBAHPEAD@Z", i32 32 }, ptr %v105, align 8
  store { ptr, i32 } { ptr @"??_9?$Bt@H@@$BA@AA", i32 0 }, ptr %v107, align 8
  store { ptr, i32 } { ptr @"?m@D@@QEAAHD@Z", i32 0 }, ptr %v109, align 8
  %t13 = load { ptr, i32 }, ptr %v103, align 8
  %t14 = extractvalue { ptr, i32 } %t13, 0
  %t15 = extractvalue { ptr, i32 } %t13, 1
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %v101, i64 %t16
  %t18 = call i32 %t14(ptr %t17, ptr null)
  %t19 = load { ptr, i32 }, ptr %v105, align 8
  %t20 = extractvalue { ptr, i32 } %t19, 0
  %t21 = extractvalue { ptr, i32 } %t19, 1
  %t22 = sext i32 %t21 to i64
  %t23 = getelementptr inbounds i8, ptr %v101, i64 %t22
  %t24 = call i32 %t20(ptr %t23, ptr null)
  %t25 = mul nsw i32 %t24, 3
  %t26 = add nsw i32 %t18, %t25
  %t27 = load { ptr, i32 }, ptr %v107, align 8
  %t28 = extractvalue { ptr, i32 } %t27, 0
  %t29 = extractvalue { ptr, i32 } %t27, 1
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr %v101, i64 %t30
  %t32 = call i32 %t28(ptr %t31, i32 1)
  %t33 = mul nsw i32 %t32, 5
  %t34 = add nsw i32 %t26, %t33
  %t35 = load { ptr, i32 }, ptr %v109, align 8
  %t36 = extractvalue { ptr, i32 } %t35, 0
  %t37 = extractvalue { ptr, i32 } %t35, 1
  %t38 = sext i32 %t37 to i64
  %t39 = getelementptr inbounds i8, ptr %v101, i64 %t38
  %t40 = call i32 %t36(ptr %t39, i8 97)
  %t41 = mul nsw i32 %t40, 7
  %t42 = add nsw i32 %t34, %t41
  store i32 %t42, ptr %v110, align 4
  store { ptr, i32 } { ptr @"??$t@H@D@@QEAAHH@Z", i32 0 }, ptr %v112, align 8
  store { ptr, i32 } { ptr @"??$o@US@@J@D@@QEAAHPEAUS@@@Z", i32 0 }, ptr %v114, align 8
  store { ptr, i32 } { ptr @"?o@?$Bt@H@@QEAAHAEBH@Z", i32 0 }, ptr %v116, align 8
  %t43 = load i32, ptr %v110, align 4
  %t44 = mul nsw i32 %t43, 3
  %t45 = load { ptr, i32 }, ptr %v112, align 8
  %t46 = extractvalue { ptr, i32 } %t45, 0
  %t47 = extractvalue { ptr, i32 } %t45, 1
  %t48 = sext i32 %t47 to i64
  %t49 = getelementptr inbounds i8, ptr %v101, i64 %t48
  %t50 = call i32 %t46(ptr %t49, i32 1)
  %t51 = add nsw i32 %t44, %t50
  %t52 = load { ptr, i32 }, ptr %v114, align 8
  %t53 = extractvalue { ptr, i32 } %t52, 0
  %t54 = extractvalue { ptr, i32 } %t52, 1
  %t55 = sext i32 %t54 to i64
  %t56 = getelementptr inbounds i8, ptr %v101, i64 %t55
  %t57 = call i32 %t53(ptr %t56, ptr null)
  %t58 = mul nsw i32 %t57, 3
  %t59 = add nsw i32 %t51, %t58
  %t60 = load { ptr, i32 }, ptr %v116, align 8
  %t61 = extractvalue { ptr, i32 } %t60, 0
  %t62 = extractvalue { ptr, i32 } %t60, 1
  %t63 = sext i32 %t62 to i64
  %t64 = getelementptr inbounds i8, ptr %v101, i64 %t63
  store i32 1, ptr %m0, align 4
  %t65 = call i32 %t61(ptr %t64, ptr %m0)
  %t66 = mul nsw i32 %t65, 5
  %t67 = add nsw i32 %t59, %t66
  %t68 = extractvalue { ptr, i32 } { ptr @"??$o@US@@J@D@@QEAAHPEAUS@@@Z", i32 0 }, 0
  %t69 = extractvalue { ptr, i32 } { ptr @"??$o@US@@J@D@@QEAAHPEAUS@@@Z", i32 0 }, 1
  %t70 = sext i32 %t69 to i64
  %t71 = getelementptr inbounds i8, ptr %v101, i64 %t70
  %t72 = call i32 %t68(ptr %t71, ptr null)
  %t73 = mul nsw i32 %t72, 7
  %t74 = add nsw i32 %t67, %t73
  store i32 %t74, ptr %v110, align 4
  store ptr @"?s@?$Bt@H@@SAHJ@Z", ptr %v119, align 8
  %t75 = load i32, ptr %v110, align 4
  %t76 = mul nsw i32 %t75, 3
  %t77 = load ptr, ptr %v119, align 8
  %t78 = call i32 %t77(i32 1)
  %t79 = add nsw i32 %t76, %t78
  %t80 = call i32 @"??$call@F@@YAHP6AHF@Z@Z"(ptr @"?s@D@@SAHF@Z")
  %t81 = mul nsw i32 %t80, 3
  %t82 = add nsw i32 %t79, %t81
  %t83 = call i32 @"??$call@PEAUS@@@@YAHP6AHPEAUS@@@Z@Z"(ptr @"?s@?$Bt@H@@SAHPEAUS@@@Z")
  %t84 = mul nsw i32 %t83, 5
  %t85 = add nsw i32 %t82, %t84
  %t86 = call i32 @"??$call@D@@YAHP6AHD@Z@Z"(ptr @"?s@B@@SAHD@Z")
  %t87 = mul nsw i32 %t86, 7
  %t88 = add nsw i32 %t85, %t87
  store i32 %t88, ptr %v110, align 4
  %t89 = call ptr @"??0Holds@@QEAA@P6AHJ@Z@Z"(ptr %v120, ptr @"?s@?$Bt@H@@SAHJ@Z")
  %t90 = load i32, ptr %v110, align 4
  %t91 = mul nsw i32 %t90, 3
  %t92 = call i32 @"??$size_of_class@PEAUS@@UB@@@@YAHP8B@@EAAHPEAUS@@@Z@Z"(ptr @"?m@B@@QEAAHPEAUS@@@Z")
  %t93 = add nsw i32 %t91, %t92
  %t94 = call i32 @"??$size_of_class@HU?$Bt@H@@@@YAHP8?$Bt@H@@EAAHH@Z@Z"(ptr @"?m@?$Bt@H@@QEAAHH@Z")
  %t95 = mul nsw i32 %t94, 3
  %t96 = add nsw i32 %t93, %t95
  store { ptr, i32 } { ptr @"?m@D@@QEAAHD@Z", i32 0 }, ptr %m1, align 8
  %t97 = call i32 @"??$size_of_class@DUD@@@@YAHP8D@@EAAHD@Z@Z"(ptr %m1)
  %t98 = mul nsw i32 %t97, 5
  %t99 = add nsw i32 %t96, %t98
  %t100 = load i32, ptr %v120, align 4
  %t101 = add nsw i32 %t99, %t100
  store i32 %t101, ptr %v110, align 4
  %t102 = load i32, ptr %v110, align 4
  %t103 = mul nsw i32 %t102, 3
  store { ptr, i32 } { ptr @"?m@?$Bt@H@@QEAAHH@Z", i32 0 }, ptr %m2, align 8
  %t104 = call i32 @"??$apply@UD@@HH@@YAHAEAUD@@P80@EAAHH@ZH@Z"(ptr %v101, ptr %m2, i32 1)
  %t105 = add nsw i32 %t103, %t104
  store { ptr, i32 } { ptr @"?m@B@@QEAAHPEAUS@@@Z", i32 32 }, ptr %m3, align 8
  %t106 = call i32 @"??$apply@UD@@HPEAUS@@@@YAHAEAUD@@P80@EAAHPEAUS@@@Z1@Z"(ptr %v101, ptr %m3, ptr null)
  %t107 = mul nsw i32 %t106, 3
  %t108 = add nsw i32 %t105, %t107
  ret i32 %t108
}

define linkonce_odr dso_local i32 @"?m@B@@QEAAHPEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"?m@B@@QEAAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@B@@QEBAHPEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 2
  ret i32 %t5
}

$"?m@B@@QEBAHPEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@D@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v47, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 11
  ret i32 %t6
}

$"?m@D@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@D@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 13
  ret i32 %t6
}

$"??$t@H@D@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$o@US@@J@D@@QEAAHPEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 14
  ret i32 %t6
}

$"??$o@US@@J@D@@QEAAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?o@?$Bt@H@@QEAAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 10
  ret i32 %t6
}

$"?o@?$Bt@H@@QEAAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@?$Bt@H@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  ret i32 9
}

$"?s@?$Bt@H@@SAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@D@@SAHF@Z"(i16 %a0) comdat {
L0:
  %v49 = alloca i16, align 2
  store i16 %a0, ptr %v49, align 2
  ret i32 12
}

$"?s@D@@SAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@F@@YAHP6AHF@Z@Z"(ptr %a0) comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call i32 %t0(i16 0)
  ret i32 %t1
}

$"??$call@F@@YAHP6AHF@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@?$Bt@H@@SAHPEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 8
}

$"?s@?$Bt@H@@SAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@PEAUS@@@@YAHP6AHPEAUS@@@Z@Z"(ptr %a0) comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call i32 %t0(ptr null)
  ret i32 %t1
}

$"??$call@PEAUS@@@@YAHP6AHPEAUS@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@B@@SAHD@Z"(i8 %a0) comdat {
L0:
  %v23 = alloca i8, align 1
  store i8 %a0, ptr %v23, align 1
  ret i32 4
}

$"?s@B@@SAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@D@@YAHP6AHD@Z@Z"(ptr %a0) comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call i32 %t0(i8 0)
  ret i32 %t1
}

$"??$call@D@@YAHP6AHD@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holds@@QEAA@P6AHJ@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v98, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t3, 2000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Holds@@QEAA@P6AHJ@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_class@PEAUS@@UB@@@@YAHP8B@@EAAHPEAUS@@@Z@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"??$size_of_class@PEAUS@@UB@@@@YAHP8B@@EAAHPEAUS@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$Bt@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 6
  ret i32 %t6
}

$"?m@?$Bt@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_class@HU?$Bt@H@@@@YAHP8?$Bt@H@@EAAHH@Z@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = trunc i64 32 to i32
  ret i32 %t0
}

$"??$size_of_class@HU?$Bt@H@@@@YAHP8?$Bt@H@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_class@DUD@@@@YAHP8D@@EAAHD@Z@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = trunc i64 80 to i32
  ret i32 %t0
}

$"??$size_of_class@DUD@@@@YAHP8D@@EAAHD@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@UD@@HH@@YAHAEAUD@@P80@EAAHH@ZH@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v80 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr %a0, ptr %v80, align 8
  store ptr %a1, ptr %v82, align 8
  store i32 %a2, ptr %v83, align 4
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load ptr, ptr %v82, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = load i32, ptr %v83, align 4
  %t8 = call i32 %t3(ptr %t6, i32 %t7)
  ret i32 %t8
}

$"??$apply@UD@@HH@@YAHAEAUD@@P80@EAAHH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@UD@@HPEAUS@@@@YAHAEAUD@@P80@EAAHPEAUS@@@Z1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v80 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  store ptr %a1, ptr %v82, align 8
  store ptr %a2, ptr %v83, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load ptr, ptr %v82, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = load ptr, ptr %v83, align 8
  %t8 = call i32 %t3(ptr %t6, ptr %t7)
  ret i32 %t8
}

$"??$apply@UD@@HPEAUS@@@@YAHAEAUD@@P80@EAAHPEAUS@@@Z1@Z" = comdat any

@"??_7?$Bt@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?m@?$Bt@H@@UEAAHJ@Z"], comdat, align 8

$"??_7?$Bt@H@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?m@?$Bt@H@@UEAAHJ@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?m@?$Bt@H@@UEAAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 7
  ret i32 %t6
}

$"?m@?$Bt@H@@UEAAHJ@Z" = comdat any

$"??_9?$Bt@H@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9?$Bt@H@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

