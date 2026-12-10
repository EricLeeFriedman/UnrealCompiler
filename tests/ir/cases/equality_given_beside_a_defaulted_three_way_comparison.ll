target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\02", comdat, align 1

define dso_local i64 @"?make@@YA?AUS@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v68 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  store i32 0, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = load i32, ptr %v68, align 4
  %t2 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 %t1, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v70, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca [16 x i8], align 8
  %v75 = alloca [16 x i8], align 8
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [8 x i8], align 4
  %v78 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 8, i1 false)
  store i32 0, ptr %v72, align 4
  %t0 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 0, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  store i32 0, ptr %v73, align 4
  %t1 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 2, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v74, i8 0, i64 16, i1 false)
  store i32 1, ptr %v74, align 4
  %t3 = getelementptr inbounds i8, ptr %v74, i64 8
  store ptr @.str.0, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 16, i1 false)
  store i32 2, ptr %v75, align 4
  %t4 = getelementptr inbounds i8, ptr %v75, i64 8
  %t5 = getelementptr inbounds i8, ptr %v74, i64 8
  %t6 = load ptr, ptr %t5, align 8
  store ptr %t6, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 8, i1 false)
  store float 0x3FF8000000000000, ptr %v76, align 4
  %t7 = getelementptr inbounds i8, ptr %v76, i64 4
  %t8 = trunc i32 3 to i16
  store i16 %t8, ptr %t7, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 8, i1 false)
  store float 0x3FF8000000000000, ptr %v77, align 4
  %t9 = getelementptr inbounds i8, ptr %v77, i64 4
  %t10 = trunc i32 3 to i16
  store i16 %t10, ptr %t9, align 2
  store i32 0, ptr %v78, align 4
  %t11 = load i32, ptr %v72, align 4
  %t12 = load i32, ptr %v73, align 4
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L3, label %L1
L3:
  %t14 = getelementptr inbounds i8, ptr %v72, i64 4
  %t15 = getelementptr inbounds i8, ptr %v73, i64 4
  %t16 = load i32, ptr %t14, align 4
  %t17 = load i32, ptr %t15, align 4
  %t18 = icmp eq i32 %t16, %t17
  br i1 %t18, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t19 = load i8, ptr %m0, align 1
  %t20 = icmp ne i8 %t19, 0
  br i1 %t20, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t21 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t22 = load i32, ptr %v78, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v78, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 0, ptr %m1, align 4
  %t24 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 0, ptr %t24, align 4
  %t25 = load i32, ptr %v72, align 4
  %t26 = load i32, ptr %m1, align 4
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L10, label %L8
L10:
  %t28 = getelementptr inbounds i8, ptr %v72, i64 4
  %t29 = getelementptr inbounds i8, ptr %m1, i64 4
  %t30 = load i32, ptr %t28, align 4
  %t31 = load i32, ptr %t29, align 4
  %t32 = icmp eq i32 %t30, %t31
  br i1 %t32, label %L11, label %L8
L11:
  store i8 1, ptr %m2, align 1
  br label %L9
  br label %L8
L8:
  store i8 0, ptr %m2, align 1
  br label %L9
  br label %L9
L9:
  %t33 = load i8, ptr %m2, align 1
  %t34 = icmp ne i8 %t33, 0
  br i1 %t34, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t35 = phi i32 [ 10, %L12 ], [ 0, %L13 ]
  %t36 = load i32, ptr %v78, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v78, align 4
  %t38 = call i64 @"?make@@YA?AUS@@H@Z"(i32 2)
  store i64 %t38, ptr %m3, align 4
  %t39 = load i32, ptr %v72, align 4
  %t40 = load i32, ptr %m3, align 4
  %t41 = icmp eq i32 %t39, %t40
  br i1 %t41, label %L17, label %L15
L17:
  %t42 = getelementptr inbounds i8, ptr %v72, i64 4
  %t43 = getelementptr inbounds i8, ptr %m3, i64 4
  %t44 = load i32, ptr %t42, align 4
  %t45 = load i32, ptr %t43, align 4
  %t46 = icmp eq i32 %t44, %t45
  br i1 %t46, label %L18, label %L15
L18:
  store i8 1, ptr %m4, align 1
  br label %L16
  br label %L15
L15:
  store i8 0, ptr %m4, align 1
  br label %L16
  br label %L16
L16:
  %t47 = load i8, ptr %m4, align 1
  %t48 = icmp eq i8 %t47, 0
  br i1 %t48, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t49 = phi i32 [ 100, %L19 ], [ 0, %L20 ]
  %t50 = load i32, ptr %v78, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v78, align 4
  %t52 = call i64 @"?make@@YA?AUS@@H@Z"(i32 2)
  store i64 %t52, ptr %m5, align 4
  %t53 = load i32, ptr %v73, align 4
  %t54 = load i32, ptr %m5, align 4
  %t55 = icmp eq i32 %t53, %t54
  br i1 %t55, label %L24, label %L22
L24:
  %t56 = getelementptr inbounds i8, ptr %v73, i64 4
  %t57 = getelementptr inbounds i8, ptr %m5, i64 4
  %t58 = load i32, ptr %t56, align 4
  %t59 = load i32, ptr %t57, align 4
  %t60 = icmp eq i32 %t58, %t59
  br i1 %t60, label %L25, label %L22
L25:
  store i8 1, ptr %m6, align 1
  br label %L23
  br label %L22
L22:
  store i8 0, ptr %m6, align 1
  br label %L23
  br label %L23
L23:
  %t61 = load i8, ptr %m6, align 1
  %t62 = icmp ne i8 %t61, 0
  br i1 %t62, label %L26, label %L27
L26:
  br label %L28
L27:
  br label %L28
L28:
  %t63 = phi i32 [ 1000, %L26 ], [ 0, %L27 ]
  %t64 = load i32, ptr %v78, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v78, align 4
  %t66 = load i32, ptr %v74, align 4
  %t67 = load i32, ptr %v75, align 4
  %t68 = icmp eq i32 %t66, %t67
  br i1 %t68, label %L31, label %L29
L31:
  %t69 = getelementptr inbounds i8, ptr %v74, i64 8
  %t70 = getelementptr inbounds i8, ptr %v75, i64 8
  %t71 = load ptr, ptr %t69, align 8
  %t72 = load ptr, ptr %t70, align 8
  %t73 = icmp eq ptr %t71, %t72
  br i1 %t73, label %L32, label %L29
L32:
  store i8 1, ptr %m7, align 1
  br label %L30
  br label %L29
L29:
  store i8 0, ptr %m7, align 1
  br label %L30
  br label %L30
L30:
  %t74 = load i8, ptr %m7, align 1
  %t75 = icmp ne i8 %t74, 0
  br i1 %t75, label %L33, label %L34
L33:
  br label %L35
L34:
  br label %L35
L35:
  %t76 = phi i32 [ 0, %L33 ], [ 10000, %L34 ]
  %t77 = load i32, ptr %v78, align 4
  %t78 = add nsw i32 %t77, %t76
  store i32 %t78, ptr %v78, align 4
  store i32 1, ptr %v75, align 4
  %t79 = load i32, ptr %v74, align 4
  %t80 = load i32, ptr %v75, align 4
  %t81 = icmp eq i32 %t79, %t80
  br i1 %t81, label %L38, label %L36
L38:
  %t82 = getelementptr inbounds i8, ptr %v74, i64 8
  %t83 = getelementptr inbounds i8, ptr %v75, i64 8
  %t84 = load ptr, ptr %t82, align 8
  %t85 = load ptr, ptr %t83, align 8
  %t86 = icmp eq ptr %t84, %t85
  br i1 %t86, label %L39, label %L36
L39:
  store i8 1, ptr %m8, align 1
  br label %L37
  br label %L36
L36:
  store i8 0, ptr %m8, align 1
  br label %L37
  br label %L37
L37:
  %t87 = load i8, ptr %m8, align 1
  %t88 = icmp ne i8 %t87, 0
  br i1 %t88, label %L40, label %L41
L40:
  br label %L42
L41:
  br label %L42
L42:
  %t89 = phi i32 [ 100000, %L40 ], [ 0, %L41 ]
  %t90 = load i32, ptr %v78, align 4
  %t91 = add nsw i32 %t90, %t89
  store i32 %t91, ptr %v78, align 4
  %t92 = load float, ptr %v76, align 4
  %t93 = load float, ptr %v77, align 4
  %t94 = fcmp oeq float %t92, %t93
  br i1 %t94, label %L45, label %L43
L45:
  %t95 = getelementptr inbounds i8, ptr %v76, i64 4
  %t96 = getelementptr inbounds i8, ptr %v77, i64 4
  %t97 = load i16, ptr %t95, align 2
  %t98 = load i16, ptr %t96, align 2
  %t99 = icmp eq i16 %t97, %t98
  br i1 %t99, label %L46, label %L43
L46:
  store i8 1, ptr %m9, align 1
  br label %L44
  br label %L43
L43:
  store i8 0, ptr %m9, align 1
  br label %L44
  br label %L44
L44:
  %t100 = load i8, ptr %m9, align 1
  %t101 = icmp ne i8 %t100, 0
  br i1 %t101, label %L47, label %L48
L47:
  %t102 = load float, ptr %v76, align 4
  %t103 = load float, ptr %v77, align 4
  %t104 = fcmp oeq float %t102, %t103
  br i1 %t104, label %L51, label %L49
L51:
  %t105 = getelementptr inbounds i8, ptr %v76, i64 4
  %t106 = getelementptr inbounds i8, ptr %v77, i64 4
  %t107 = load i16, ptr %t105, align 2
  %t108 = load i16, ptr %t106, align 2
  %t109 = icmp eq i16 %t107, %t108
  br i1 %t109, label %L52, label %L49
L52:
  store i8 1, ptr %m10, align 1
  br label %L50
  br label %L49
L49:
  store i8 0, ptr %m10, align 1
  br label %L50
  br label %L50
L50:
  %t110 = load i8, ptr %m10, align 1
  %t111 = icmp eq i8 %t110, 0
  %t112 = xor i1 %t111, true
  br label %L48
L48:
  %t113 = phi i1 [ false, %L44 ], [ %t112, %L50 ]
  br i1 %t113, label %L53, label %L54
L53:
  br label %L55
L54:
  br label %L55
L55:
  %t114 = phi i32 [ 1000000, %L53 ], [ 0, %L54 ]
  %t115 = load i32, ptr %v78, align 4
  %t116 = add nsw i32 %t115, %t114
  store i32 %t116, ptr %v78, align 4
  %t117 = load i32, ptr %v78, align 4
  ret i32 %t117
}

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

