target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pair@@3UPair@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?items@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

@"?member@@3_KA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4) }>, align 8

@"?whole@@3_KA" = dso_local global <{ ptr }> <{ ptr @"?pair@@3UPair@@A" }>, align 8

@"?element@@3_KA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4) }>, align 8

@"?moved@@3_KA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4), i64 1) }>, align 8

@"?decayed@@3_JA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4) }>, align 8

@"?key@@3W4Key@@A" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4) }>, align 8

@"?entries@@3PAUEntry@@A" = dso_local global <{ ptr, ptr, ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4), ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4), ptr @"?items@@3PAHA", ptr @"?items@@3PAHA" }>, align 16

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t1
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t5
  %t7 = ptrtoint ptr %t6 to i64
  %t8 = sub i64 %t3, %t7
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr @"?apart@@3HA", align 4
  ret void
}

@"?apart@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr null, i64 4
  %t1 = ptrtoint ptr %t0 to i64
  store i64 %t1, ptr @"?field@@3_KA", align 8
  ret void
}

@"?field@@3_KA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %t0 = load i64, ptr @"?member@@3_KA", align 8
  %t1 = getelementptr inbounds i8, ptr @"?pair@@3UPair@@A", i64 4
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = icmp eq i64 %t0, %t2
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %v34, align 4
  %t5 = load i64, ptr @"?whole@@3_KA", align 8
  %t6 = ptrtoint ptr @"?pair@@3UPair@@A" to i64
  %t7 = icmp eq i64 %t5, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = load i64, ptr @"?element@@3_KA", align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t12
  %t14 = ptrtoint ptr %t13 to i64
  %t15 = icmp eq i64 %t10, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 4
  %t18 = add nsw i32 %t9, %t17
  %t19 = load i64, ptr @"?moved@@3_KA", align 8
  %t20 = load i64, ptr @"?element@@3_KA", align 8
  %t21 = sext i32 1 to i64
  %t22 = add i64 %t20, %t21
  %t23 = icmp eq i64 %t19, %t22
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 8
  %t26 = add nsw i32 %t18, %t25
  %t27 = load i32, ptr %v34, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v34, align 4
  %t29 = load i64, ptr @"?decayed@@3_JA", align 8
  %t30 = load i64, ptr @"?element@@3_KA", align 8
  %t31 = icmp eq i64 %t29, %t30
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 16
  %t34 = load i64, ptr @"?key@@3W4Key@@A", align 8
  %t35 = load i64, ptr @"?member@@3_KA", align 8
  %t36 = icmp eq i64 %t34, %t35
  %t37 = zext i1 %t36 to i32
  %t38 = mul nsw i32 %t37, 32
  %t39 = add nsw i32 %t33, %t38
  %t40 = load i32, ptr %v34, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v34, align 4
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 16
  %t44 = getelementptr inbounds i8, ptr @"?entries@@3PAUEntry@@A", i64 %t43
  %t45 = load i64, ptr %t44, align 8
  %t46 = load i64, ptr @"?member@@3_KA", align 8
  %t47 = icmp eq i64 %t45, %t46
  br i1 %t47, label %L1, label %L2
L1:
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 16
  %t50 = getelementptr inbounds i8, ptr @"?entries@@3PAUEntry@@A", i64 %t49
  %t51 = load i64, ptr %t50, align 8
  %t52 = ptrtoint ptr @"?items@@3PAHA" to i64
  %t53 = icmp eq i64 %t51, %t52
  br label %L2
L2:
  %t54 = phi i1 [ false, %L0 ], [ %t53, %L1 ]
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 64
  %t57 = load i32, ptr @"?apart@@3HA", align 4
  %t58 = icmp eq i32 %t57, 8
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 %t59, 128
  %t61 = add nsw i32 %t56, %t60
  %t62 = load i64, ptr @"?field@@3_KA", align 8
  %t63 = sext i32 4 to i64
  %t64 = icmp eq i64 %t62, %t63
  %t65 = zext i1 %t64 to i32
  %t66 = mul nsw i32 %t65, 256
  %t67 = add nsw i32 %t61, %t66
  %t68 = load i32, ptr %v34, align 4
  %t69 = add nsw i32 %t68, %t67
  store i32 %t69, ptr %v34, align 4
  %t70 = load i32, ptr %v34, align 4
  ret i32 %t70
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

