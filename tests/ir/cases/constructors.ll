target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0Rect@@QEAA@AEBUPoint@@0@Z"(ptr %this, ptr %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sub nsw i32 %t8, %t10
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = sub nsw i32 %t15, %t18
  %t20 = mul nsw i32 %t11, %t19
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 16
  store i32 %t20, ptr %t22, align 4
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

define dso_local void @"?make@@YA?AUPoint@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = load i32, ptr %v75, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %ret, i32 %t0, i32 %t2)
  ret void
}

define dso_local void @"?small@@YA?AUSmall@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = call ptr @"??0Small@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?take@@YAHUPoint@@@Z"(i64 %a0) {
L0:
  %v79 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v79, align 4
  %t0 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v79)
  ret i32 %t0
}

define dso_local i32 @"?take_small@@YAHUSmall@@@Z"(i32 %a0) {
L0:
  %v81 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  ret i32 %t0
}

define dso_local i32 @"?ref@@YAHAEBUPoint@@@Z"(ptr %a0) {
L0:
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v83, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %v86 = alloca [8 x i8], align 4
  %v87 = alloca [8 x i8], align 4
  %v88 = alloca [8 x i8], align 4
  %v89 = alloca [8 x i8], align 4
  %v90 = alloca [8 x i8], align 4
  %v91 = alloca [8 x i8], align 4
  %v92 = alloca [48 x i8], align 8
  %v93 = alloca [48 x i8], align 8
  %v94 = alloca [20 x i8], align 4
  %v95 = alloca [20 x i8], align 4
  %v96 = alloca [16 x i8], align 4
  %v97 = alloca [16 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  %v100 = alloca [8 x i8], align 4
  %v101 = alloca i32, align 4
  %t0 = call ptr @"??0Point@@QEAA@XZ"(ptr %v86)
  %t1 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %v87, i32 3, i32 4)
  %t2 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %v88, i32 5, i32 6)
  %t3 = call ptr @"??0Point@@QEAA@H@Z"(ptr %v89, i32 7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v90, ptr align 4 %v87, i64 8, i1 false)
  call void @"?make@@YA?AUPoint@@H@Z"(ptr sret([8 x i8]) align 4 %v91, i32 8)
  store i32 7, ptr %v92, align 4
  %t4 = getelementptr inbounds i8, ptr %v92, i64 4
  %t5 = trunc i32 3 to i16
  store i16 %t5, ptr %t4, align 2
  %t6 = getelementptr inbounds i8, ptr %v92, i64 8
  store double 0x3FF8000000000000, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v92, i64 20
  %t8 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %t7, i32 4, i32 5)
  %t9 = getelementptr inbounds i8, ptr %v92, i64 28
  %t10 = call ptr @"??0Point@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %v92, i64 36
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 12, i1 false)
  store i32 1, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 2, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v93, i8 0, i64 48, i1 false)
  store i32 7, ptr %v93, align 4
  %t13 = getelementptr inbounds i8, ptr %v93, i64 4
  %t14 = trunc i32 3 to i16
  store i16 %t14, ptr %t13, align 2
  %t15 = getelementptr inbounds i8, ptr %v93, i64 8
  store double 0x3FF8000000000000, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %v93, i64 20
  %t17 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %t16, i32 4, i32 5)
  %t18 = getelementptr inbounds i8, ptr %v93, i64 28
  %t19 = call ptr @"??0Point@@QEAA@XZ"(ptr %t18)
  %t20 = getelementptr inbounds i8, ptr %v93, i64 36
  call void @llvm.memset.p0.i64(ptr align 4 %t20, i8 0, i64 12, i1 false)
  store i32 1, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  store i32 2, ptr %t21, align 4
  %t22 = call ptr @"??0Rect@@QEAA@HH@Z"(ptr %v94, i32 3, i32 4)
  %t23 = call ptr @"??0Rect@@QEAA@AEBUPoint@@0@Z"(ptr %v95, ptr %v86, ptr %v88)
  %t24 = call ptr @"??0Derived@@QEAA@XZ"(ptr %v96)
  %t25 = call ptr @"??0Derived@@QEAA@HH@Z"(ptr %v97, i32 9, i32 2)
  %t26 = call ptr @"??0Counter@@QEAA@XZ"(ptr %v98)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v99, ptr align 4 %v98, i64 4, i1 false)
  %t27 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v100)
  %t28 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v86)
  %t29 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v87)
  %t30 = mul nsw i32 %t29, 2
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v88)
  %t33 = mul nsw i32 %t32, 3
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v89)
  %t36 = add nsw i32 %t34, %t35
  %t37 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v90)
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %v91)
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v101, align 4
  %t41 = load i32, ptr %v92, align 4
  %t42 = getelementptr inbounds i8, ptr %v92, i64 4
  %t43 = load i16, ptr %t42, align 2
  %t44 = sext i16 %t43 to i32
  %t45 = add nsw i32 %t41, %t44
  %t46 = getelementptr inbounds i8, ptr %v92, i64 8
  %t47 = load double, ptr %t46, align 8
  %t48 = sitofp i32 2 to double
  %t49 = fmul double %t47, %t48
  %t50 = fptosi double %t49 to i32
  %t51 = add nsw i32 %t45, %t50
  %t52 = getelementptr inbounds i8, ptr %v92, i64 20
  %t53 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %t52)
  %t54 = add nsw i32 %t51, %t53
  %t55 = getelementptr inbounds i8, ptr %v92, i64 28
  %t56 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %t55)
  %t57 = add nsw i32 %t54, %t56
  %t58 = getelementptr inbounds i8, ptr %v92, i64 36
  %t59 = sext i32 1 to i64
  %t60 = mul i64 %t59, 4
  %t61 = getelementptr inbounds i8, ptr %t58, i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = add nsw i32 %t57, %t62
  %t64 = load i32, ptr %v93, align 4
  %t65 = add nsw i32 %t63, %t64
  %t66 = getelementptr inbounds i8, ptr %v93, i64 16
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t65, %t67
  %t69 = getelementptr inbounds i8, ptr %v93, i64 36
  %t70 = sext i32 2 to i64
  %t71 = mul i64 %t70, 4
  %t72 = getelementptr inbounds i8, ptr %t69, i64 %t71
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t68, %t73
  %t75 = load i32, ptr %v101, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v101, align 4
  %t77 = getelementptr inbounds i8, ptr %v94, i64 16
  %t78 = load i32, ptr %t77, align 4
  %t79 = load i32, ptr %v94, align 4
  %t80 = add nsw i32 %t78, %t79
  %t81 = getelementptr inbounds i8, ptr %v94, i64 8
  %t82 = getelementptr inbounds i8, ptr %t81, i64 4
  %t83 = load i32, ptr %t82, align 4
  %t84 = add nsw i32 %t80, %t83
  %t85 = getelementptr inbounds i8, ptr %v95, i64 16
  %t86 = load i32, ptr %t85, align 4
  %t87 = add nsw i32 %t84, %t86
  %t88 = load i32, ptr %v101, align 4
  %t89 = add nsw i32 %t88, %t87
  store i32 %t89, ptr %v101, align 4
  %t90 = load i32, ptr %v96, align 4
  %t91 = getelementptr inbounds i8, ptr %v96, i64 4
  %t92 = load i32, ptr %t91, align 4
  %t93 = add nsw i32 %t90, %t92
  %t94 = getelementptr inbounds i8, ptr %v96, i64 8
  %t95 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %t94)
  %t96 = add nsw i32 %t93, %t95
  %t97 = load i32, ptr %v97, align 4
  %t98 = add nsw i32 %t96, %t97
  %t99 = getelementptr inbounds i8, ptr %v97, i64 4
  %t100 = load i32, ptr %t99, align 4
  %t101 = add nsw i32 %t98, %t100
  %t102 = getelementptr inbounds i8, ptr %v97, i64 8
  %t103 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %t102)
  %t104 = add nsw i32 %t101, %t103
  %t105 = load i32, ptr %v101, align 4
  %t106 = add nsw i32 %t105, %t104
  store i32 %t106, ptr %v101, align 4
  %t107 = load i32, ptr %v98, align 4
  %t108 = load i32, ptr %v99, align 4
  %t109 = add nsw i32 %t107, %t108
  %t110 = load i32, ptr %v100, align 4
  %t111 = add nsw i32 %t109, %t110
  %t112 = getelementptr inbounds i8, ptr %v100, i64 4
  %t113 = load i32, ptr %t112, align 4
  %t114 = add nsw i32 %t111, %t113
  %t115 = load i32, ptr %v101, align 4
  %t116 = add nsw i32 %t115, %t114
  store i32 %t116, ptr %v101, align 4
  %t117 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %m0, i32 1, i32 1)
  %t118 = load i64, ptr %m0, align 4
  %t119 = call i32 @"?take@@YAHUPoint@@@Z"(i64 %t118)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v87, i64 8, i1 false)
  %t120 = load i64, ptr %m1, align 4
  %t121 = call i32 @"?take@@YAHUPoint@@@Z"(i64 %t120)
  %t122 = add nsw i32 %t119, %t121
  %t123 = call ptr @"??0Small@@QEAA@H@Z"(ptr %m2, i32 4)
  %t124 = load i32, ptr %m2, align 4
  %t125 = call i32 @"?take_small@@YAHUSmall@@@Z"(i32 %t124)
  %t126 = add nsw i32 %t122, %t125
  %t127 = call ptr @"??0Small@@QEAA@H@Z"(ptr %m3, i32 5)
  %t128 = load i32, ptr %m3, align 4
  %t129 = call i32 @"?take_small@@YAHUSmall@@@Z"(i32 %t128)
  %t130 = add nsw i32 %t126, %t129
  call void @"?small@@YA?AUSmall@@H@Z"(ptr sret([4 x i8]) align 4 %m4, i32 6)
  %t131 = load i32, ptr %m4, align 4
  %t132 = add nsw i32 %t130, %t131
  %t133 = call ptr @"??0Point@@QEAA@XZ"(ptr %m5)
  %t134 = call i32 @"?ref@@YAHAEBUPoint@@@Z"(ptr %m5)
  %t135 = add nsw i32 %t132, %t134
  %t136 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %m6, i32 2, i32 3)
  %t137 = call i32 @"?ref@@YAHAEBUPoint@@@Z"(ptr %m6)
  %t138 = add nsw i32 %t135, %t137
  %t139 = call ptr @"??0Point@@QEAA@H@Z"(ptr %m7, i32 10)
  %t140 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %m7)
  %t141 = add nsw i32 %t138, %t140
  %t142 = load i32, ptr %v101, align 4
  %t143 = add nsw i32 %t142, %t141
  store i32 %t143, ptr %v101, align 4
  %t144 = load i32, ptr %v101, align 4
  ret i32 %t144
}

define linkonce_odr dso_local ptr @"??0Point@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v17, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Point@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Small@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v68, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Small@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@Point@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@Point@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Point@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Point@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Point@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Point@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Rect@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Point@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v36, align 4
  %t5 = load i32, ptr %v37, align 4
  %t6 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %t3, i32 %t4, i32 %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 16
  %t8 = load i32, ptr %v36, align 4
  %t9 = load i32, ptr %v37, align 4
  %t10 = mul nsw i32 %t8, %t9
  store i32 %t10, ptr %t7, align 4
  %t11 = load i32, ptr %v36, align 4
  %t12 = icmp slt i32 %t11, 0
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
L2:
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = call i32 @"?sum@Point@@QEBAHXZ"(ptr %t14)
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, %t15
  store i32 %t19, ptr %t17, align 4
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??0Rect@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = call ptr @"??0Point@@QEAA@XZ"(ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v56, align 4
  %t2 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v57, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  %t7 = load i32, ptr %v57, align 4
  %t8 = call ptr @"??0Point@@QEAA@H@Z"(ptr %t6, i32 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Derived@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 10, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counter@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Small@@QEAA@H@Z"(ptr %t1, i32 21)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 100, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

