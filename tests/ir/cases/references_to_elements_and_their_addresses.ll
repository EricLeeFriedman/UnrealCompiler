target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3PAUE@@A" = dso_local global [36 x i8] c"\01\00\00\00\01\00\02\00\03\00\04\00\02\00\00\00\05\00\06\00\07\00\08\00\03\00\00\00\09\00\0A\00\0B\00\0C\00", align 4

@"?a@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 24), align 8

@"?b@@3AEAFEA" = dso_local constant ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 22), align 8

@"?c@@3AEAY03FEA" = dso_local constant ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 16), align 8

@"?d@@3PEAFEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 16) }>, align 8

@"?e@@3PEAFEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 20) }>, align 8

@"?f@@3AEBUE@@EB" = dso_local constant ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 12), align 8

@"?g@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 12) }>, align 8

@"?cc@@3AEBHEB" = dso_local constant ptr @"?table@@3PAUE@@A", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?ex@@3PAHA", i64 %t1
  store ptr %t2, ptr @"?x1@@3AEAHEA", align 8
  ret void
}

@"?x1@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?ex@@3PAHA" = dso_local global [2 x i32] [i32 3, i32 4], align 4

define internal void @"global.init.1"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t1
  store ptr %t2, ptr @"?rv@@3$$QEAHEA", align 8
  ret void
}

@"?rv@@3$$QEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?rv@@3$$QEAHEA", align 8
  store ptr %t0, ptr @"?prv@@3PEAHEA", align 8
  ret void
}

@"?prv@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?str@@3AEAY03$$CBDEB" = dso_local constant ptr @.str.0, align 8

@"?ps@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?ps1@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @.str.0, i64 1) }>, align 8

@"?cv@@3AEDHED" = dso_local constant ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 12), align 8

define internal void @"global.init.3"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t1
  br label %L3
L2:
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t4
  br label %L3
L3:
  %t6 = phi ptr [ %t2, %L1 ], [ %t5, %L2 ]
  store ptr %t6, ptr @"?cond@@3AEAHEA", align 8
  ret void
}

@"?cond@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t1
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t4
  store ptr %t5, ptr @"?comma@@3AEAHEA", align 8
  ret void
}

@"?comma@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t1
  store ptr %t2, ptr @"?deref@@3AEAHEA", align 8
  ret void
}

@"?deref@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?pt@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUE@@A", i64 12) }>, align 8

define internal void @"global.init.6"() {
L0:
  %t0 = load ptr, ptr @"?pt@@3PEAHEA", align 8
  store ptr %t0, ptr @"?dp@@3AEAHEA", align 8
  ret void
}

@"?dp@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  %t0 = load ptr, ptr @"?pt@@3PEAHEA", align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr @"?idx@@3AEAHEA", align 8
  ret void
}

@"?idx@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?a@@3AEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 3
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr @"?b@@3AEAFEA", align 8
  %t4 = load i16, ptr %t3, align 2
  %t5 = sext i16 %t4 to i32
  %t6 = icmp ne i32 %t5, 8
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = load ptr, ptr @"?d@@3PEAFEA", align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 12
  %t11 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = icmp ne ptr %t8, %t12
  br label %L4
L4:
  %t14 = phi i1 [ true, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L6, label %L5
L5:
  %t15 = load ptr, ptr @"?e@@3PEAFEA", align 8
  %t16 = load i16, ptr %t15, align 2
  %t17 = sext i16 %t16 to i32
  %t18 = icmp ne i32 %t17, 7
  br label %L6
L6:
  %t19 = phi i1 [ true, %L4 ], [ %t18, %L5 ]
  br i1 %t19, label %L8, label %L7
L7:
  %t20 = load ptr, ptr @"?g@@3PEBHEB", align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 12
  %t23 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t22
  %t24 = icmp ne ptr %t20, %t23
  br label %L8
L8:
  %t25 = phi i1 [ true, %L6 ], [ %t24, %L7 ]
  br i1 %t25, label %L10, label %L9
L9:
  %t26 = load ptr, ptr @"?cc@@3AEBHEB", align 8
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 12
  %t29 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t28
  %t30 = icmp ne ptr %t26, %t29
  br label %L10
L10:
  %t31 = phi i1 [ true, %L8 ], [ %t30, %L9 ]
  br i1 %t31, label %L11, label %L12
L11:
  ret i32 1
L12:
  %t32 = load ptr, ptr @"?x1@@3AEAHEA", align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = icmp ne i32 %t33, 4
  br i1 %t34, label %L14, label %L13
L13:
  %t35 = load ptr, ptr @"?prv@@3PEAHEA", align 8
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 12
  %t38 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t37
  %t39 = icmp ne ptr %t35, %t38
  br label %L14
L14:
  %t40 = phi i1 [ true, %L12 ], [ %t39, %L13 ]
  br i1 %t40, label %L16, label %L15
L15:
  %t41 = load ptr, ptr @"?ps@@3PEBDEB", align 8
  %t42 = sext i32 2 to i64
  %t43 = getelementptr inbounds i8, ptr %t41, i64 %t42
  %t44 = load i8, ptr %t43, align 1
  %t45 = sext i8 %t44 to i32
  %t46 = sext i8 99 to i32
  %t47 = icmp ne i32 %t45, %t46
  br label %L16
L16:
  %t48 = phi i1 [ true, %L14 ], [ %t47, %L15 ]
  br i1 %t48, label %L18, label %L17
L17:
  %t49 = load ptr, ptr @"?ps1@@3PEBDEB", align 8
  %t50 = load i8, ptr %t49, align 1
  %t51 = sext i8 %t50 to i32
  %t52 = sext i8 98 to i32
  %t53 = icmp ne i32 %t51, %t52
  br label %L18
L18:
  %t54 = phi i1 [ true, %L16 ], [ %t53, %L17 ]
  br i1 %t54, label %L19, label %L20
L19:
  ret i32 2
L20:
  %t55 = load ptr, ptr @"?cv@@3AEDHED", align 8
  %t56 = load atomic volatile i32, ptr %t55 acquire, align 4
  %t57 = icmp ne i32 %t56, 2
  br i1 %t57, label %L22, label %L21
L21:
  %t58 = load ptr, ptr @"?cond@@3AEAHEA", align 8
  %t59 = sext i32 0 to i64
  %t60 = mul i64 %t59, 12
  %t61 = getelementptr inbounds i8, ptr @"?table@@3PAUE@@A", i64 %t60
  %t62 = icmp ne ptr %t58, %t61
  br label %L22
L22:
  %t63 = phi i1 [ true, %L20 ], [ %t62, %L21 ]
  br i1 %t63, label %L24, label %L23
L23:
  %t64 = load ptr, ptr @"?comma@@3AEAHEA", align 8
  %t65 = load ptr, ptr @"?a@@3AEAHEA", align 8
  %t66 = icmp ne ptr %t64, %t65
  br label %L24
L24:
  %t67 = phi i1 [ true, %L22 ], [ %t66, %L23 ]
  br i1 %t67, label %L26, label %L25
L25:
  %t68 = load ptr, ptr @"?deref@@3AEAHEA", align 8
  %t69 = load ptr, ptr @"?pt@@3PEAHEA", align 8
  %t70 = icmp ne ptr %t68, %t69
  br label %L26
L26:
  %t71 = phi i1 [ true, %L24 ], [ %t70, %L25 ]
  br i1 %t71, label %L28, label %L27
L27:
  %t72 = load ptr, ptr @"?dp@@3AEAHEA", align 8
  %t73 = load ptr, ptr @"?pt@@3PEAHEA", align 8
  %t74 = icmp ne ptr %t72, %t73
  br label %L28
L28:
  %t75 = phi i1 [ true, %L26 ], [ %t74, %L27 ]
  br i1 %t75, label %L30, label %L29
L29:
  %t76 = load ptr, ptr @"?idx@@3AEAHEA", align 8
  %t77 = load ptr, ptr @"?pt@@3PEAHEA", align 8
  %t78 = sext i32 1 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %t77, i64 %t79
  %t81 = icmp ne ptr %t76, %t80
  br label %L30
L30:
  %t82 = phi i1 [ true, %L28 ], [ %t81, %L29 ]
  br i1 %t82, label %L31, label %L32
L31:
  ret i32 3
L32:
  ret i32 0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

