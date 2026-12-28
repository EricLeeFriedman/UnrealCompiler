target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?level@Config@@2HA" = dso_local global i32 3, align 4

@"?total@Config@@2_JA" = dso_local global i64 8589934592, align 8

define dso_local i32 @"?add@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  store i32 %a2, ptr %v34, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?scale@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load i32, ptr %v37, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?take@@YAH$$QEAH@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?read@@YAHAEBUBase@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?through@@YAHPEAUBase@@@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v59, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

define dso_local ptr @"?base_of@@YAAEAUBase@@AEAUBoth@@@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca [16 x i8], align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %v79 = alloca [1 x i8], align 1
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca i32, align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store i32 5, ptr %v73, align 4
  %t0 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 6, ptr %t0, align 4
  store ptr %v73, ptr %v74, align 8
  %t1 = load ptr, ptr %v74, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v75, i64 8
  %t5 = getelementptr inbounds i8, ptr %v75, i64 8
  store i32 40, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v75, i64 8
  store ptr %t6, ptr %v76, align 8
  store ptr %v73, ptr %v77, align 8
  store i32 7, ptr %v78, align 4
  %t7 = load i32, ptr @"?level@Config@@2HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?level@Config@@2HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 5, ptr %v80, align 4
  %t9 = call i32 @"?read@@YAHAEBUBase@@@Z"(ptr %v73)
  %t10 = getelementptr inbounds i8, ptr %v75, i64 8
  %t11 = call i32 @"?read@@YAHAEBUBase@@@Z"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v76, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = load ptr, ptr %v77, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t15, %t18
  %t20 = call i32 @"?take@@YAH$$QEAH@Z"(ptr %v78)
  %t21 = add nsw i32 %t19, %t20
  %t22 = call ptr @"??$move_it@H@@YA$$QEAHAEAH@Z"(ptr %v78)
  %t23 = call i32 @"?take@@YAH$$QEAH@Z"(ptr %t22)
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr %v81, align 4
  %t25 = call i32 @"?add@@YAHHHH@Z"(i32 1, i32 10, i32 100)
  %t26 = call i32 @"?add@@YAHHHH@Z"(i32 1, i32 2, i32 100)
  %t27 = add nsw i32 %t25, %t26
  %t28 = call i32 @"?add@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"?scale@@YAHHH@Z"(i32 2, i32 9)
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"?run@Tool@@QEBAHHH@Z"(ptr %v80, i32 3, i32 2)
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"?run@Tool@@QEBAHHH@Z"(ptr %v80, i32 3, i32 4)
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"?twice@Tool@@SAHH@Z"(i32 21)
  %t37 = add nsw i32 %t35, %t36
  %t38 = call i32 @"?twice@Tool@@SAHH@Z"(i32 1)
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr %v81, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v81, align 4
  %t42 = call i32 @"?scaled@Config@@QEBAHH@Z"(ptr %v79, i32 2)
  %t43 = load i32, ptr @"?level@Config@@2HA", align 4
  %t44 = add nsw i32 %t42, %t43
  %t45 = add nsw i32 %t44, 9
  %t46 = load i64, ptr @"?total@Config@@2_JA", align 8
  %t47 = sext i32 30 to i64
  %t48 = ashr i64 %t46, %t47
  %t49 = trunc i64 %t48 to i32
  %t50 = add nsw i32 %t45, %t49
  %t51 = load i32, ptr @"?level@Config@@2HA", align 4
  %t52 = add nsw i32 %t50, %t51
  %t53 = load i32, ptr %v81, align 4
  %t54 = add nsw i32 %t53, %t52
  store i32 %t54, ptr %v81, align 4
  %t55 = call i32 @"??$size_class@D@@YAHXZ"()
  %t56 = call i32 @"??$size_class@F@@YAHXZ"()
  %t57 = add nsw i32 %t55, %t56
  %t58 = call i32 @"??$size_class@N@@YAHXZ"()
  %t59 = add nsw i32 %t57, %t58
  %t60 = call i32 @"??$describe@H@@YAHH@Z"(i32 5)
  %t61 = add nsw i32 %t59, %t60
  %t62 = sext i32 32 to i64
  %t63 = shl i64 7, %t62
  %t64 = call i32 @"??$describe@_J@@YAH_J@Z"(i64 %t63)
  %t65 = add nsw i32 %t61, %t64
  %t66 = load i32, ptr %v81, align 4
  %t67 = add nsw i32 %t66, %t65
  store i32 %t67, ptr %v81, align 4
  %t68 = icmp eq ptr %v75, null
  %t69 = getelementptr inbounds i8, ptr %v75, i64 8
  %t70 = select i1 %t68, ptr null, ptr %t69
  store ptr %t70, ptr %v82, align 8
  store ptr null, ptr %v83, align 8
  %t71 = load ptr, ptr %v83, align 8
  %t72 = icmp eq ptr %t71, null
  %t73 = getelementptr inbounds i8, ptr %t71, i64 8
  %t74 = select i1 %t72, ptr null, ptr %t73
  store ptr %t74, ptr %v84, align 8
  %t75 = load ptr, ptr %v82, align 8
  %t76 = icmp eq ptr %t75, null
  %t77 = getelementptr inbounds i8, ptr %t75, i64 -8
  %t78 = select i1 %t76, ptr null, ptr %t77
  store ptr %t78, ptr %v85, align 8
  %t79 = icmp eq ptr %v75, null
  %t80 = getelementptr inbounds i8, ptr %v75, i64 8
  %t81 = select i1 %t79, ptr null, ptr %t80
  %t82 = call i32 @"?through@@YAHPEAUBase@@@Z"(ptr %t81)
  %t83 = call i32 @"?through@@YAHPEAUBase@@@Z"(ptr %v73)
  %t84 = add nsw i32 %t82, %t83
  %t85 = load ptr, ptr %v83, align 8
  %t86 = icmp eq ptr %t85, null
  %t87 = getelementptr inbounds i8, ptr %t85, i64 8
  %t88 = select i1 %t86, ptr null, ptr %t87
  %t89 = call i32 @"?through@@YAHPEAUBase@@@Z"(ptr %t88)
  %t90 = add nsw i32 %t84, %t89
  %t91 = load ptr, ptr %v82, align 8
  %t92 = load i32, ptr %t91, align 4
  %t93 = add nsw i32 %t90, %t92
  %t94 = load ptr, ptr %v84, align 8
  %t95 = icmp eq ptr %t94, null
  %t96 = zext i1 %t95 to i32
  %t97 = add nsw i32 %t93, %t96
  %t98 = load ptr, ptr %v85, align 8
  %t99 = getelementptr inbounds i8, ptr %t98, i64 12
  %t100 = load i32, ptr %t99, align 4
  %t101 = mul nsw i32 %t100, 0
  %t102 = add nsw i32 %t97, %t101
  %t103 = load ptr, ptr %v85, align 8
  %t104 = icmp eq ptr %t103, %v75
  %t105 = zext i1 %t104 to i32
  %t106 = add nsw i32 %t102, %t105
  %t107 = call ptr @"?base_of@@YAAEAUBase@@AEAUBoth@@@Z"(ptr %v75)
  %t108 = load i32, ptr %t107, align 4
  %t109 = add nsw i32 %t106, %t108
  %t110 = load i32, ptr %v81, align 4
  %t111 = add nsw i32 %t110, %t109
  store i32 %t111, ptr %v81, align 4
  %t112 = load i32, ptr %v81, align 4
  ret i32 %t112
}

define linkonce_odr dso_local ptr @"??$move_it@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  ret ptr %t0
}

$"??$move_it@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@Tool@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = load i32, ptr %v43, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?run@Tool@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@Tool@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@Tool@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?scaled@Config@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr @"?level@Config@@2HA", align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 9
  ret i32 %t3
}

$"?scaled@Config@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_class@D@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$size_class@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_class@F@@YAHXZ"() comdat {
L0:
  %v66 = alloca i32, align 4
  store i32 4, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  ret i32 %t0
}

$"??$size_class@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_class@N@@YAHXZ"() comdat {
L0:
  %v67 = alloca i64, align 8
  %t0 = sext i32 8 to i64
  store i64 %t0, ptr %v67, align 8
  %t1 = load i64, ptr %v67, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$size_class@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$describe@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  ret i32 %t0
}

$"??$describe@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$describe@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v69 = alloca i64, align 8
  store i64 %a0, ptr %v69, align 8
  %t0 = load i64, ptr %v69, align 8
  %t1 = sext i32 32 to i64
  %t2 = ashr i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
L1:
  %t4 = load i64, ptr %v69, align 8
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$describe@_J@@YAH_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

