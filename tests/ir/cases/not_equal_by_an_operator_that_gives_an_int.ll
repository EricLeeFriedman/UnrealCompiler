target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??8@YAHAEBUA@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

define dso_local i32 @"??8@YAHAEBUD@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v51 = alloca i64, align 8
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v51, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 1, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 2, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  store i32 1, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 1, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 2, ptr %v56, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 1, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 2, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 1, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 2, ptr %v60, align 4
  %t1 = load i64, ptr %v51, align 8
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = call i32 @"??8@YAHAEBUA@@0@Z"(ptr %v52, ptr %v52)
  %t5 = icmp ne i32 %t4, 0
  %t6 = xor i1 %t5, true
  %t7 = zext i1 %t6 to i64
  %t8 = add i64 %t3, %t7
  store i64 %t8, ptr %v51, align 8
  %t9 = load i64, ptr %v51, align 8
  %t10 = sext i32 3 to i64
  %t11 = mul i64 %t9, %t10
  %t12 = call i32 @"??8@YAHAEBUA@@0@Z"(ptr %v52, ptr %v53)
  %t13 = icmp ne i32 %t12, 0
  %t14 = xor i1 %t13, true
  %t15 = zext i1 %t14 to i64
  %t16 = add i64 %t11, %t15
  store i64 %t16, ptr %v51, align 8
  %t17 = load i64, ptr %v51, align 8
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t17, %t18
  %t20 = call i32 @"??8B@@QEBAHH@Z"(ptr %v54, i32 1)
  %t21 = icmp ne i32 %t20, 0
  %t22 = xor i1 %t21, true
  %t23 = zext i1 %t22 to i64
  %t24 = add i64 %t19, %t23
  store i64 %t24, ptr %v51, align 8
  %t25 = load i64, ptr %v51, align 8
  %t26 = sext i32 3 to i64
  %t27 = mul i64 %t25, %t26
  %t28 = call i32 @"??8B@@QEBAHH@Z"(ptr %v54, i32 2)
  %t29 = icmp ne i32 %t28, 0
  %t30 = xor i1 %t29, true
  %t31 = zext i1 %t30 to i64
  %t32 = add i64 %t27, %t31
  store i64 %t32, ptr %v51, align 8
  %t33 = load i64, ptr %v51, align 8
  %t34 = sext i32 3 to i64
  %t35 = mul i64 %t33, %t34
  %t36 = call i32 @"??8F@@QEBA?AW4E@@AEBU0@@Z"(ptr %v55, ptr %v55)
  %t37 = icmp ne i32 %t36, 0
  %t38 = xor i1 %t37, true
  %t39 = zext i1 %t38 to i64
  %t40 = add i64 %t35, %t39
  store i64 %t40, ptr %v51, align 8
  %t41 = load i64, ptr %v51, align 8
  %t42 = sext i32 3 to i64
  %t43 = mul i64 %t41, %t42
  %t44 = call i32 @"??8F@@QEBA?AW4E@@AEBU0@@Z"(ptr %v55, ptr %v56)
  %t45 = icmp ne i32 %t44, 0
  %t46 = xor i1 %t45, true
  %t47 = zext i1 %t46 to i64
  %t48 = add i64 %t43, %t47
  store i64 %t48, ptr %v51, align 8
  %t49 = load i64, ptr %v51, align 8
  %t50 = sext i32 3 to i64
  %t51 = mul i64 %t49, %t50
  %t52 = call i64 @"??8H@@QEBA_JAEBU0@@Z"(ptr %v57, ptr %v57)
  %t53 = icmp ne i64 %t52, 0
  %t54 = xor i1 %t53, true
  %t55 = zext i1 %t54 to i64
  %t56 = add i64 %t51, %t55
  store i64 %t56, ptr %v51, align 8
  %t57 = load i64, ptr %v51, align 8
  %t58 = sext i32 3 to i64
  %t59 = mul i64 %t57, %t58
  %t60 = call i64 @"??8H@@QEBA_JAEBU0@@Z"(ptr %v57, ptr %v58)
  %t61 = icmp ne i64 %t60, 0
  %t62 = xor i1 %t61, true
  %t63 = zext i1 %t62 to i64
  %t64 = add i64 %t59, %t63
  store i64 %t64, ptr %v51, align 8
  %t65 = load i64, ptr %v51, align 8
  %t66 = sext i32 3 to i64
  %t67 = mul i64 %t65, %t66
  %t68 = call i32 @"??8@YAHAEBUD@@0@Z"(ptr %v59, ptr %v59)
  %t69 = icmp ne i32 %t68, 0
  %t70 = xor i1 %t69, true
  %t71 = zext i1 %t70 to i64
  %t72 = add i64 %t67, %t71
  store i64 %t72, ptr %v51, align 8
  %t73 = load i64, ptr %v51, align 8
  %t74 = sext i32 3 to i64
  %t75 = mul i64 %t73, %t74
  %t76 = call i32 @"??8@YAHAEBUD@@0@Z"(ptr %v59, ptr %v60)
  %t77 = icmp ne i32 %t76, 0
  %t78 = xor i1 %t77, true
  %t79 = zext i1 %t78 to i64
  %t80 = add i64 %t75, %t79
  store i64 %t80, ptr %v51, align 8
  %t81 = load i64, ptr %v51, align 8
  %t82 = sext i32 64 to i64
  %t83 = mul i64 %t81, %t82
  %t84 = call i32 @"??8B@@QEBAHH@Z"(ptr %v54, i32 1)
  %t85 = sext i32 %t84 to i64
  %t86 = add i64 %t83, %t85
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v54, i64 4, i1 false)
  %t87 = load i32, ptr %m0, align 4
  %t88 = call i32 @"??$both@UB@@@@YAHUB@@@Z"(i32 %t87)
  %t89 = sext i32 %t88 to i64
  %t90 = add i64 %t86, %t89
  store i64 %t90, ptr %v51, align 8
  %t91 = load i64, ptr %v51, align 8
  %t92 = trunc i64 %t91 to i32
  ret i32 %t92
}

define linkonce_odr dso_local i32 @"??8B@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 4, %L1 ], [ 0, %L2 ]
  ret i32 %t4
}

$"??8B@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??8F@@QEBA?AW4E@@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

$"??8F@@QEBA?AW4E@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"??8H@@QEBA_JAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = sext i32 40 to i64
  %t6 = shl i64 1, %t5
  br label %L3
L2:
  %t7 = sext i32 0 to i64
  br label %L3
L3:
  %t8 = phi i64 [ %t6, %L1 ], [ %t7, %L2 ]
  ret i64 %t8
}

$"??8H@@QEBA_JAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@UB@@@@YAHUB@@@Z"(i32 %a0) comdat {
L0:
  %v47 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = call i32 @"??8B@@QEBAHH@Z"(ptr %v47, i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??8B@@QEBAHH@Z"(ptr %v47, i32 1)
  %t3 = icmp ne i32 %t2, 0
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  %t7 = call i32 @"??8B@@QEBAHH@Z"(ptr %v47, i32 2)
  %t8 = icmp ne i32 %t7, 0
  %t9 = xor i1 %t8, true
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

$"??$both@UB@@@@YAHUB@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

