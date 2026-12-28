target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Early@@QEAA@XZ"(ptr @"?early@@3UEarly@@A")
  ret void
}

@"?early@@3UEarly@@A" = dso_local global [80 x i8] zeroinitializer, align 8

@"?table@@3QB_KB" = dso_local constant <{ ptr, ptr }> <{ ptr @"?pair@@3UPair@@A", ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4) }>, align 16

@"?member@Holder@@2_KB" = dso_local constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4) }>, align 8

@"?added@@3_KA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4), i64 4) }>, align 8

@"?taken@@3_KA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 12), i64 -4) }>, align 8

@"?called@@3_KA" = dso_local global <{ ptr }> <{ ptr @"?function@@YAHH@Z" }>, align 8

@"?key@@3W4Key@@A" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4) }>, align 8

@"?base@@3_JA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?both@@3UBoth@@A", i64 4) }>, align 8

@"?back@@3PEAXEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?items@@3PAHA", i64 4), i64 4) }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = ptrtoint ptr @"?pair@@3UPair@@A" to i64
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, ptr @"?narrow@@3HA", align 4
  ret void
}

@"?narrow@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = ptrtoint ptr @"?pair@@3UPair@@A" to i64
  %t1 = xor i64 7, -1
  %t2 = and i64 %t0, %t1
  store i64 %t2, ptr @"?masked@@3_KA", align 8
  ret void
}

@"?masked@@3_KA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?pair@@3UPair@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?items@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 16

@"?both@@3UBoth@@A" = dso_local global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?function@@YAHH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local ptr @"??0Early@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr @"?table@@3QB_KB", i64 %t3
  %t5 = load i64, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store i64 %t5, ptr %t9, align 8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr @"?table@@3QB_KB", i64 %t11
  %t13 = load i64, ptr %t12, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  store i64 %t13, ptr %t17, align 8
  %t18 = load i64, ptr @"?member@Holder@@2_KB", align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  store i64 %t18, ptr %t22, align 8
  %t23 = load i64, ptr @"?added@@3_KA", align 8
  %t24 = load ptr, ptr %this.addr, align 8
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  store i64 %t23, ptr %t27, align 8
  %t28 = load i64, ptr @"?taken@@3_KA", align 8
  %t29 = load ptr, ptr %this.addr, align 8
  %t30 = sext i32 4 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  store i64 %t28, ptr %t32, align 8
  %t33 = load i64, ptr @"?called@@3_KA", align 8
  %t34 = load ptr, ptr %this.addr, align 8
  %t35 = sext i32 5 to i64
  %t36 = mul i64 %t35, 8
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  store i64 %t33, ptr %t37, align 8
  %t38 = load i64, ptr @"?key@@3W4Key@@A", align 8
  %t39 = load ptr, ptr %this.addr, align 8
  %t40 = sext i32 6 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  store i64 %t38, ptr %t42, align 8
  %t43 = load i64, ptr @"?base@@3_JA", align 8
  %t44 = load ptr, ptr %this.addr, align 8
  %t45 = sext i32 7 to i64
  %t46 = mul i64 %t45, 8
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  store i64 %t43, ptr %t47, align 8
  %t48 = load ptr, ptr @"?back@@3PEAXEA", align 8
  %t49 = ptrtoint ptr %t48 to i64
  %t50 = load ptr, ptr %this.addr, align 8
  %t51 = sext i32 8 to i64
  %t52 = mul i64 %t51, 8
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  store i64 %t49, ptr %t53, align 8
  %t54 = load i64, ptr @"?at@?$Each@H@@2_KA", align 8
  %t55 = load ptr, ptr %this.addr, align 8
  %t56 = sext i32 9 to i64
  %t57 = mul i64 %t56, 8
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  store i64 %t54, ptr %t58, align 8
  %t59 = load ptr, ptr %this.addr, align 8
  ret ptr %t59
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca ptr, align 8
  %v67 = alloca [10 x i64], align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store ptr @"static.65.0", ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 80, i1 false)
  %t0 = ptrtoint ptr @"?pair@@3UPair@@A" to i64
  store i64 %t0, ptr %v67, align 8
  %t1 = getelementptr inbounds i8, ptr %v67, i64 8
  %t2 = getelementptr inbounds i8, ptr @"?pair@@3UPair@@A", i64 4
  %t3 = ptrtoint ptr %t2 to i64
  store i64 %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %v67, i64 16
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t6
  %t8 = ptrtoint ptr %t7 to i64
  store i64 %t8, ptr %t4, align 8
  %t9 = getelementptr inbounds i8, ptr %v67, i64 24
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t11
  %t13 = ptrtoint ptr %t12 to i64
  store i64 %t13, ptr %t9, align 8
  %t14 = getelementptr inbounds i8, ptr %v67, i64 32
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t16
  %t18 = ptrtoint ptr %t17 to i64
  store i64 %t18, ptr %t14, align 8
  %t19 = getelementptr inbounds i8, ptr %v67, i64 40
  %t20 = ptrtoint ptr @"?function@@YAHH@Z" to i64
  store i64 %t20, ptr %t19, align 8
  %t21 = getelementptr inbounds i8, ptr %v67, i64 48
  %t22 = getelementptr inbounds i8, ptr @"?pair@@3UPair@@A", i64 4
  %t23 = ptrtoint ptr %t22 to i64
  store i64 %t23, ptr %t21, align 8
  %t24 = getelementptr inbounds i8, ptr %v67, i64 56
  %t25 = icmp eq ptr @"?both@@3UBoth@@A", null
  %t26 = getelementptr inbounds i8, ptr @"?both@@3UBoth@@A", i64 4
  %t27 = select i1 %t25, ptr null, ptr %t26
  %t28 = ptrtoint ptr %t27 to i64
  store i64 %t28, ptr %t24, align 8
  %t29 = getelementptr inbounds i8, ptr %v67, i64 64
  %t30 = sext i32 2 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr @"?items@@3PAHA", i64 %t31
  %t33 = ptrtoint ptr %t32 to i64
  store i64 %t33, ptr %t29, align 8
  %t34 = getelementptr inbounds i8, ptr %v67, i64 72
  %t35 = ptrtoint ptr @"?it@?$Each@H@@2HA" to i64
  store i64 %t35, ptr %t34, align 8
  store i32 0, ptr %v68, align 4
  store i32 0, ptr %v69, align 4
  br label %L1
L1:
  %t36 = load i32, ptr %v69, align 4
  %t37 = icmp slt i32 %t36, 10
  br i1 %t37, label %L2, label %L4
L2:
  %t38 = load i32, ptr %v68, align 4
  %t39 = mul nsw i32 %t38, 2
  %t40 = load i32, ptr %v69, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr @"?early@@3UEarly@@A", i64 %t42
  %t44 = load i64, ptr %t43, align 8
  %t45 = load i32, ptr %v69, align 4
  %t46 = sext i32 %t45 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr %v67, i64 %t47
  %t49 = load i64, ptr %t48, align 8
  %t50 = icmp eq i64 %t44, %t49
  %t51 = zext i1 %t50 to i32
  %t52 = add nsw i32 %t39, %t51
  store i32 %t52, ptr %v68, align 4
  br label %L3
L3:
  %t53 = load i32, ptr %v69, align 4
  %t54 = add nsw i32 %t53, 1
  store i32 %t54, ptr %v69, align 4
  br label %L1
L4:
  %t55 = load i32, ptr %v68, align 4
  %t56 = mul nsw i32 %t55, 2
  %t57 = load ptr, ptr %v66, align 8
  %t58 = sext i32 0 to i64
  %t59 = mul i64 %t58, 8
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = load i64, ptr %t60, align 8
  %t62 = sext i32 1 to i64
  %t63 = mul i64 %t62, 8
  %t64 = getelementptr inbounds i8, ptr %v67, i64 %t63
  %t65 = load i64, ptr %t64, align 8
  %t66 = icmp eq i64 %t61, %t65
  br i1 %t66, label %L5, label %L6
L5:
  %t67 = load ptr, ptr %v66, align 8
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 8
  %t70 = getelementptr inbounds i8, ptr %t67, i64 %t69
  %t71 = load i64, ptr %t70, align 8
  %t72 = sext i32 5 to i64
  %t73 = icmp eq i64 %t71, %t72
  br label %L6
L6:
  %t74 = phi i1 [ false, %L4 ], [ %t73, %L5 ]
  %t75 = zext i1 %t74 to i32
  %t76 = add nsw i32 %t56, %t75
  store i32 %t76, ptr %v68, align 4
  %t77 = load i32, ptr %v68, align 4
  %t78 = mul nsw i32 %t77, 2
  %t79 = load i32, ptr @"?narrow@@3HA", align 4
  %t80 = ptrtoint ptr @"?pair@@3UPair@@A" to i64
  %t81 = trunc i64 %t80 to i32
  %t82 = icmp eq i32 %t79, %t81
  br i1 %t82, label %L7, label %L8
L7:
  %t83 = load i64, ptr @"?masked@@3_KA", align 8
  %t84 = ptrtoint ptr @"?pair@@3UPair@@A" to i64
  %t85 = xor i64 7, -1
  %t86 = and i64 %t84, %t85
  %t87 = icmp eq i64 %t83, %t86
  br label %L8
L8:
  %t88 = phi i1 [ false, %L6 ], [ %t87, %L7 ]
  %t89 = zext i1 %t88 to i32
  %t90 = add nsw i32 %t78, %t89
  store i32 %t90, ptr %v68, align 4
  %t91 = load i32, ptr %v68, align 4
  ret i32 %t91
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?it@?$Each@H@@2HA" = comdat any

@"?it@?$Each@H@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?at@?$Each@H@@2_KA" = comdat any

@"?at@?$Each@H@@2_KA" = linkonce_odr dso_local global <{ ptr }> <{ ptr @"?it@?$Each@H@@2HA" }>, comdat, align 8

@"static.65.0" = internal constant <{ ptr, [8 x i8] }> <{ ptr getelementptr (i8, ptr @"?pair@@3UPair@@A", i64 4), [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

