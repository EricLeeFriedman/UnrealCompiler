target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %v104 = alloca [8 x i8], align 8
  %v105 = alloca [8 x i8], align 8
  %v106 = alloca [8 x i8], align 8
  %v107 = alloca [8 x i8], align 4
  %v108 = alloca [8 x i8], align 4
  %v109 = alloca ptr, align 8
  %v110 = alloca [16 x i8], align 8
  %v111 = alloca [16 x i8], align 8
  %v112 = alloca float, align 4
  %v113 = alloca [8 x i8], align 4
  %v114 = alloca [8 x i8], align 4
  %v115 = alloca [8 x i8], align 4
  %v116 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"??0Handle@?$Store@H@@QEAA@_K@Z"(ptr %v104, i64 %t0)
  %t2 = sext i32 3 to i64
  %t3 = call ptr @"??0Handle@?$Store@H@@QEAA@_K@Z"(ptr %v105, i64 %t2)
  %t4 = sext i32 4 to i64
  %t5 = call ptr @"??0Handle@?$Store@H@@QEAA@_K@Z"(ptr %v106, i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %v107, i8 0, i64 8, i1 false)
  store i32 1, ptr %v107, align 4
  %t6 = getelementptr inbounds i8, ptr %v107, i64 4
  %t7 = trunc i32 2 to i16
  store i16 %t7, ptr %t6, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 8, i1 false)
  store i32 1, ptr %v108, align 4
  %t8 = getelementptr inbounds i8, ptr %v108, i64 4
  %t9 = trunc i32 3 to i16
  store i16 %t9, ptr %t8, align 2
  store ptr @.str.0, ptr %v109, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v110, i8 0, i64 16, i1 false)
  store i32 1, ptr %v110, align 4
  %t10 = getelementptr inbounds i8, ptr %v110, i64 8
  %t11 = load ptr, ptr %v109, align 8
  store ptr %t11, ptr %t10, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v111, i8 0, i64 16, i1 false)
  store i32 1, ptr %v111, align 4
  %t12 = getelementptr inbounds i8, ptr %v111, i64 8
  %t13 = load ptr, ptr %v109, align 8
  %t14 = sext i32 1 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  store ptr %t15, ptr %t12, align 8
  store float 0x0000000000000000, ptr %v112, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v113, i8 0, i64 8, i1 false)
  store float 0x3FF0000000000000, ptr %v113, align 4
  %t16 = getelementptr inbounds i8, ptr %v113, i64 4
  store float 0x4000000000000000, ptr %t16, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 8, i1 false)
  store float 0x3FF0000000000000, ptr %v114, align 4
  %t17 = getelementptr inbounds i8, ptr %v114, i64 4
  store float 0x3FF0000000000000, ptr %t17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v115, i8 0, i64 8, i1 false)
  %t18 = load float, ptr %v112, align 4
  %t19 = load float, ptr %v112, align 4
  %t20 = fdiv float %t18, %t19
  store float %t20, ptr %v115, align 4
  %t21 = getelementptr inbounds i8, ptr %v115, i64 4
  store float 0x0000000000000000, ptr %t21, align 4
  store i32 0, ptr %v116, align 4
  %t22 = load i64, ptr %v104, align 8
  %t23 = load i64, ptr %v105, align 8
  %t24 = icmp eq i64 %t22, %t23
  br i1 %t24, label %L3, label %L1
L3:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t25 = load i8, ptr %m0, align 1
  %t26 = icmp ne i8 %t25, 0
  br i1 %t26, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t27 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t28 = load i32, ptr %v116, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v116, align 4
  %t30 = call i8 @"??__M@YA@AEBVHandle@?$Store@H@@0@Z"(ptr %v104, ptr %v106)
  store i8 %t30, ptr %m1, align 1
  %t32 = load i8, ptr %m1, align 1
  %t31 = icmp eq i8 %t32, -1
  br i1 %t31, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t33 = phi i32 [ 2, %L7 ], [ 0, %L8 ]
  %t34 = load i32, ptr %v116, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v116, align 4
  %t36 = call i8 @"??__M@YA@AEBVHandle@?$Store@H@@0@Z"(ptr %v106, ptr %v104)
  store i8 %t36, ptr %m2, align 1
  %t38 = load i8, ptr %m2, align 1
  %t37 = icmp eq i8 %t38, 1
  br i1 %t37, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t39 = phi i32 [ 4, %L10 ], [ 0, %L11 ]
  %t40 = load i32, ptr %v116, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v116, align 4
  %t42 = call i8 @"??__M@YA@AEBVHandle@?$Store@H@@0@Z"(ptr %v104, ptr %v105)
  store i8 %t42, ptr %m3, align 1
  %t44 = load i8, ptr %m3, align 1
  %t45 = add i8 %t44, 1
  %t43 = icmp ult i8 %t45, 2
  br i1 %t43, label %L13, label %L14
L13:
  %t46 = call i8 @"??__M@YA@AEBVHandle@?$Store@H@@0@Z"(ptr %v104, ptr %v105)
  store i8 %t46, ptr %m4, align 1
  %t48 = load i8, ptr %m4, align 1
  %t49 = add i8 %t48, 0
  %t47 = icmp ult i8 %t49, 2
  br label %L14
L14:
  %t50 = phi i1 [ false, %L12 ], [ %t47, %L13 ]
  br i1 %t50, label %L15, label %L16
L15:
  br label %L17
L16:
  br label %L17
L17:
  %t51 = phi i32 [ 8, %L15 ], [ 0, %L16 ]
  %t52 = load i32, ptr %v116, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v116, align 4
  %t54 = call i8 @"??__M@YA@AEBUPlain@@0@Z"(ptr %v107, ptr %v108)
  store i8 %t54, ptr %m5, align 1
  %t56 = load i8, ptr %m5, align 1
  %t55 = icmp eq i8 %t56, -1
  br i1 %t55, label %L18, label %L19
L18:
  br label %L20
L19:
  br label %L20
L20:
  %t57 = phi i32 [ 16, %L18 ], [ 0, %L19 ]
  %t58 = load i32, ptr %v116, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v116, align 4
  %t60 = call i8 @"??__M@YA@AEBUPlain@@0@Z"(ptr %v108, ptr %v107)
  store i8 %t60, ptr %m6, align 1
  %t62 = load i8, ptr %m6, align 1
  %t61 = icmp eq i8 %t62, 1
  br i1 %t61, label %L21, label %L22
L21:
  br label %L23
L22:
  br label %L23
L23:
  %t63 = phi i32 [ 32, %L21 ], [ 0, %L22 ]
  %t64 = load i32, ptr %v116, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v116, align 4
  call void @"??__MMem@@QEBA@AEBU0@@Z"(ptr %v110, ptr sret([1 x i8]) align 1 %m7, ptr %v111)
  %t67 = load i8, ptr %m7, align 1
  %t66 = icmp eq i8 %t67, -1
  br i1 %t66, label %L24, label %L25
L24:
  br label %L26
L25:
  br label %L26
L26:
  %t68 = phi i32 [ 64, %L24 ], [ 0, %L25 ]
  %t69 = load i32, ptr %v116, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v116, align 4
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v113, ptr sret([1 x i8]) align 1 %m8, ptr %v114)
  %t72 = load i8, ptr %m8, align 1
  %t71 = icmp eq i8 %t72, 1
  br i1 %t71, label %L27, label %L28
L27:
  br label %L29
L28:
  br label %L29
L29:
  %t73 = phi i32 [ 128, %L27 ], [ 0, %L28 ]
  %t74 = load i32, ptr %v116, align 4
  %t75 = add nsw i32 %t74, %t73
  store i32 %t75, ptr %v116, align 4
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v115, ptr sret([1 x i8]) align 1 %m9, ptr %v113)
  %t77 = load i8, ptr %m9, align 1
  %t76 = icmp eq i8 %t77, -1
  %t78 = xor i1 %t76, true
  br i1 %t78, label %L30, label %L31
L30:
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v115, ptr sret([1 x i8]) align 1 %m10, ptr %v113)
  %t80 = load i8, ptr %m10, align 1
  %t79 = icmp eq i8 %t80, 1
  %t81 = xor i1 %t79, true
  br label %L31
L31:
  %t82 = phi i1 [ false, %L29 ], [ %t81, %L30 ]
  br i1 %t82, label %L32, label %L33
L32:
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v115, ptr sret([1 x i8]) align 1 %m11, ptr %v113)
  %t84 = load i8, ptr %m11, align 1
  %t85 = add i8 %t84, 1
  %t83 = icmp ult i8 %t85, 2
  %t86 = xor i1 %t83, true
  br label %L33
L33:
  %t87 = phi i1 [ false, %L31 ], [ %t86, %L32 ]
  br i1 %t87, label %L34, label %L35
L34:
  br label %L36
L35:
  br label %L36
L36:
  %t88 = phi i32 [ 256, %L34 ], [ 0, %L35 ]
  %t89 = load i32, ptr %v116, align 4
  %t90 = add nsw i32 %t89, %t88
  store i32 %t90, ptr %v116, align 4
  %t91 = call i8 @"??__M@YA@AEBUPlain@@0@Z"(ptr %v107, ptr %v108)
  store i8 %t91, ptr %m12, align 1
  %t92 = load i8, ptr %m12, align 1
  %t93 = sub nsw i32 0, 1
  %t94 = sext i8 %t92 to i32
  %t95 = icmp eq i32 %t94, %t93
  br i1 %t95, label %L37, label %L38
L37:
  br label %L39
L38:
  br label %L39
L39:
  %t96 = phi i32 [ 512, %L37 ], [ 0, %L38 ]
  %t97 = load i32, ptr %v116, align 4
  %t98 = add nsw i32 %t97, %t96
  store i32 %t98, ptr %v116, align 4
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v115, ptr sret([1 x i8]) align 1 %m13, ptr %v113)
  %t99 = load i8, ptr %m13, align 1
  %t100 = sub nsw i32 0, 128
  %t101 = sext i8 %t99 to i32
  %t102 = icmp eq i32 %t101, %t100
  br i1 %t102, label %L40, label %L41
L40:
  br label %L42
L41:
  br label %L42
L42:
  %t103 = phi i32 [ 1024, %L40 ], [ 0, %L41 ]
  %t104 = load i32, ptr %v116, align 4
  %t105 = add nsw i32 %t104, %t103
  store i32 %t105, ptr %v116, align 4
  %t106 = load i32, ptr %v116, align 4
  ret i32 %t106
}

define linkonce_odr dso_local ptr @"??0Handle@?$Store@H@@QEAA@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v78, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Handle@?$Store@H@@QEAA@_K@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA@AEBVHandle@?$Store@H@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  store ptr %a1, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load ptr, ptr %v80, align 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = load i64, ptr %t0, align 8
  %t4 = icmp ult i64 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp ugt i64 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  ret i8 0
L1:
  ret i8 -1
L2:
  ret i8 1
L3:
  ret i8 -128
}

$"??__M@YA@AEBVHandle@?$Store@H@@0@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA@AEBUPlain@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load ptr, ptr %v88, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  %t8 = load i16, ptr %t6, align 2
  %t9 = load i16, ptr %t7, align 2
  %t10 = icmp slt i16 %t8, %t9
  br i1 %t10, label %L1, label %L6
L6:
  %t11 = icmp sgt i16 %t8, %t9
  br i1 %t11, label %L2, label %L7
L7:
  ret i8 0
L1:
  ret i8 -1
L2:
  ret i8 1
L3:
  ret i8 -128
}

$"??__M@YA@AEBUPlain@@0@Z" = comdat any

define linkonce_odr dso_local void @"??__MMem@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = load ptr, ptr %t6, align 8
  %t9 = load ptr, ptr %t7, align 8
  %t10 = icmp ult ptr %t8, %t9
  br i1 %t10, label %L1, label %L6
L6:
  %t11 = icmp ugt ptr %t8, %t9
  br i1 %t11, label %L2, label %L7
L7:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MMem@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %t1, align 4
  %t3 = load float, ptr %t0, align 4
  %t4 = fcmp olt float %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = fcmp ogt float %t2, %t3
  br i1 %t5, label %L2, label %L6
L6:
  %t6 = fcmp oeq float %t2, %t3
  br i1 %t6, label %L5, label %L3
L5:
  %t7 = getelementptr inbounds i8, ptr %t1, i64 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 4
  %t9 = load float, ptr %t7, align 4
  %t10 = load float, ptr %t8, align 4
  %t11 = fcmp olt float %t9, %t10
  br i1 %t11, label %L1, label %L7
L7:
  %t12 = fcmp ogt float %t9, %t10
  br i1 %t12, label %L2, label %L9
L9:
  %t13 = fcmp oeq float %t9, %t10
  br i1 %t13, label %L8, label %L3
L8:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MFl@@QEBA@AEBU0@@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

