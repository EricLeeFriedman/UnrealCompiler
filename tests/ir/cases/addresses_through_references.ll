target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?base@@3HA" = dso_local global i32 3, align 4

@"?br@@3AEAHEA" = dso_local constant ptr @"?base@@3HA", align 8

@"?rp@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?base@@3HA" }>, align 8

@"?s@@3US@@A" = dso_local global [20 x i8] c"\01\00\00\00\02\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 4

@"?rs@@3AEAUS@@EA" = dso_local constant ptr @"?s@@3US@@A", align 8

@"?px@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 4) }>, align 8

@"?pi@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 8) }>, align 8

@"?pj@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 16) }>, align 8

@"?ps@@3PEAUS@@EA" = dso_local global <{ ptr }> <{ ptr @"?s@@3US@@A" }>, align 8

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 4, i32 5, i32 6], align 4

@"?ra@@3AEAY02HEA" = dso_local constant ptr @"?arr@@3PAHA", align 8

@"?pa@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?arr@@3PAHA" }>, align 8

@"?pb@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?arr@@3PAHA", i64 4) }>, align 8

@"?pc@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?arr@@3PAHA", i64 8) }>, align 8

@"?pd@@3PEAY02HEA" = dso_local global <{ ptr }> <{ ptr @"?arr@@3PAHA" }>, align 8

@"?rrp@@3AEAPEAHEA" = dso_local constant ptr @"?rp@@3PEAHEA", align 8

@"?prp@@3PEAPEAHEA" = dso_local global <{ ptr }> <{ ptr @"?rp@@3PEAHEA" }>, align 8

@"?tbl@@3PAPEAHA" = dso_local global <{ ptr, ptr, ptr, ptr }> <{ ptr @"?base@@3HA", ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 4), ptr @"?arr@@3PAHA", ptr getelementptr (i8, ptr @"?arr@@3PAHA", i64 4) }>, align 8

@"?t@@3UT@@A" = dso_local global <{ ptr }> <{ ptr @"?base@@3HA" }>, align 8

define internal void @"global.init.0"() {
L0:
  store i32 5, ptr @"?$RT1@cr@@3AEBHEB", align 4
  store ptr @"?$RT1@cr@@3AEBHEB", ptr @"?cr@@3AEBHEB", align 8
  ret void
}

@"?$RT1@cr@@3AEBHEB" = internal global [4 x i8] zeroinitializer, align 4

@"?cr@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?cr@@3AEBHEB", align 8
  store ptr %t0, ptr @"?pcr@@3PEBHEB", align 8
  ret void
}

@"?pcr@@3PEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?chain@@3AEAHEA" = dso_local constant ptr @"?base@@3HA", align 8

@"?pch@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?base@@3HA" }>, align 8

@"?dd@@3UD@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?b2@@3AEAUB2@@EA" = dso_local constant ptr getelementptr (i8, ptr @"?dd@@3UD@@A", i64 4), align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  store ptr %t0, ptr @"?pb2@@3PEAUB2@@EA", align 8
  ret void
}

@"?pb2@@3PEAUB2@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  store ptr %t0, ptr @"?pw@@3PEAHEA", align 8
  ret void
}

@"?pw@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?v@@3PEAXEA" = dso_local global <{ ptr }> <{ ptr @"?base@@3HA" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?rp@@3PEAHEA", align 8
  %t1 = icmp ne ptr %t0, @"?base@@3HA"
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = load ptr, ptr @"?px@@3PEAHEA", align 8
  %t3 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t5 = load ptr, ptr @"?pi@@3PEAHEA", align 8
  %t6 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t8 = load ptr, ptr @"?pj@@3PEAHEA", align 8
  %t9 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = icmp ne ptr %t8, %t12
  br i1 %t13, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t14 = load ptr, ptr @"?ps@@3PEAUS@@EA", align 8
  %t15 = icmp ne ptr %t14, @"?s@@3US@@A"
  br i1 %t15, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t16 = load ptr, ptr @"?pa@@3PEAHEA", align 8
  %t17 = icmp ne ptr %t16, @"?arr@@3PAHA"
  br i1 %t17, label %L12, label %L11
L11:
  %t18 = load ptr, ptr @"?pb@@3PEAHEA", align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t20
  %t22 = icmp ne ptr %t18, %t21
  br label %L12
L12:
  %t23 = phi i1 [ true, %L10 ], [ %t22, %L11 ]
  br i1 %t23, label %L14, label %L13
L13:
  %t24 = load ptr, ptr @"?pc@@3PEAHEA", align 8
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t26
  %t28 = icmp ne ptr %t24, %t27
  br label %L14
L14:
  %t29 = phi i1 [ true, %L12 ], [ %t28, %L13 ]
  br i1 %t29, label %L16, label %L15
L15:
  %t30 = load ptr, ptr @"?pd@@3PEAY02HEA", align 8
  %t31 = icmp ne ptr %t30, @"?arr@@3PAHA"
  br label %L16
L16:
  %t32 = phi i1 [ true, %L14 ], [ %t31, %L15 ]
  br i1 %t32, label %L17, label %L18
L17:
  ret i32 6
L18:
  %t33 = load ptr, ptr @"?prp@@3PEAPEAHEA", align 8
  %t34 = icmp ne ptr %t33, @"?rp@@3PEAHEA"
  br i1 %t34, label %L19, label %L20
L19:
  ret i32 7
L20:
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 8
  %t37 = getelementptr inbounds i8, ptr @"?tbl@@3PAPEAHA", i64 %t36
  %t38 = load ptr, ptr %t37, align 8
  %t39 = icmp ne ptr %t38, @"?base@@3HA"
  br i1 %t39, label %L22, label %L21
L21:
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr @"?tbl@@3PAPEAHA", i64 %t41
  %t43 = load ptr, ptr %t42, align 8
  %t44 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t45 = icmp ne ptr %t43, %t44
  br label %L22
L22:
  %t46 = phi i1 [ true, %L20 ], [ %t45, %L21 ]
  br i1 %t46, label %L24, label %L23
L23:
  %t47 = sext i32 2 to i64
  %t48 = mul i64 %t47, 8
  %t49 = getelementptr inbounds i8, ptr @"?tbl@@3PAPEAHA", i64 %t48
  %t50 = load ptr, ptr %t49, align 8
  %t51 = icmp ne ptr %t50, @"?arr@@3PAHA"
  br label %L24
L24:
  %t52 = phi i1 [ true, %L22 ], [ %t51, %L23 ]
  br i1 %t52, label %L26, label %L25
L25:
  %t53 = sext i32 3 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr @"?tbl@@3PAPEAHA", i64 %t54
  %t56 = load ptr, ptr %t55, align 8
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t58
  %t60 = icmp ne ptr %t56, %t59
  br label %L26
L26:
  %t61 = phi i1 [ true, %L24 ], [ %t60, %L25 ]
  br i1 %t61, label %L27, label %L28
L27:
  ret i32 8
L28:
  %t62 = load ptr, ptr @"?t@@3UT@@A", align 8
  %t63 = icmp ne ptr %t62, @"?base@@3HA"
  br i1 %t63, label %L29, label %L30
L29:
  ret i32 9
L30:
  %t64 = load ptr, ptr @"?pcr@@3PEBHEB", align 8
  %t65 = load i32, ptr %t64, align 4
  %t66 = icmp ne i32 %t65, 5
  br i1 %t66, label %L31, label %L32
L31:
  ret i32 10
L32:
  %t67 = load ptr, ptr @"?pch@@3PEAHEA", align 8
  %t68 = icmp ne ptr %t67, @"?base@@3HA"
  br i1 %t68, label %L33, label %L34
L33:
  ret i32 11
L34:
  %t69 = load ptr, ptr @"?pb2@@3PEAUB2@@EA", align 8
  %t70 = icmp eq ptr @"?dd@@3UD@@A", null
  %t71 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  %t72 = select i1 %t70, ptr null, ptr %t71
  %t73 = icmp ne ptr %t69, %t72
  br i1 %t73, label %L36, label %L35
L35:
  %t74 = load ptr, ptr @"?pw@@3PEAHEA", align 8
  %t75 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  %t76 = icmp ne ptr %t74, %t75
  br label %L36
L36:
  %t77 = phi i1 [ true, %L34 ], [ %t76, %L35 ]
  br i1 %t77, label %L37, label %L38
L37:
  ret i32 12
L38:
  %t78 = load ptr, ptr @"?v@@3PEAXEA", align 8
  %t79 = icmp ne ptr %t78, @"?base@@3HA"
  br i1 %t79, label %L39, label %L40
L39:
  ret i32 13
L40:
  %t80 = load ptr, ptr @"static.56.0", align 8
  %t81 = icmp ne ptr %t80, @"?base@@3HA"
  br i1 %t81, label %L42, label %L41
L41:
  %t82 = load ptr, ptr @"static.57.1", align 8
  %t83 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t84 = icmp ne ptr %t82, %t83
  br label %L42
L42:
  %t85 = phi i1 [ true, %L40 ], [ %t84, %L41 ]
  br i1 %t85, label %L43, label %L44
L43:
  ret i32 14
L44:
  ret i32 0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.56.0" = internal global <{ ptr }> <{ ptr @"?base@@3HA" }>, align 8

@"static.57.1" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 4) }>, align 8

