target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3US@@B" = internal constant [24 x i8] c"\06\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@"?two@@3US@@B" = internal constant [24 x i8] c"\06\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@"?rows@@3QBUS@@B" = internal constant [48 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00", align 16

@"?grid@@3QAY02$$CBHA" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?made@@3US@@A" = dso_local global [24 x i8] c"\06\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@"?entry@@3UEntry@@B" = internal constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?two@@3US@@B", i64 4) }>, align 8

@"?table@@3QBQEBHB" = internal constant <{ ptr, ptr, ptr, ptr, ptr, ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?one@@3US@@B", i64 8), ptr getelementptr (i8, ptr @"?two@@3US@@B", i64 8), ptr getelementptr (i8, ptr @"?grid@@3QAY02$$CBHA", i64 12), ptr @"?h@?$Held@H@@2HA", ptr @"?l@?$Held@D@@2PAHA", ptr getelementptr (i8, ptr @"?rows@@3QBUS@@B", i64 4), ptr getelementptr (i8, ptr @"?made@@3US@@A", i64 8) }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$which@$C61?one@@3US@@Ba@@00@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 332
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"??$which@$C61?one@@3US@@Ba@@00@@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 332
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = call i32 @"??$which@$C61?two@@3US@@Ba@@00@@@YAHXZ"()
  %t6 = icmp ne i32 %t5, 342
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = call i32 @"??$which@$C61?two@@3US@@Ba@@00@@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 342
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t11 = call i32 @"??$which@$CC1?grid@@3QAY02$$CBHA00@00@@@YAHXZ"()
  %t12 = icmp ne i32 %t11, 365
  br i1 %t12, label %L10, label %L9
L9:
  %t13 = call i32 @"??$which@$C6C1?rows@@3QBUS@@B00@a@@01@@@YAHXZ"()
  %t14 = icmp ne i32 %t13, 405
  br label %L10
L10:
  %t15 = phi i1 [ true, %L8 ], [ %t14, %L9 ]
  br i1 %t15, label %L12, label %L11
L11:
  %t16 = call i32 @"??$which@$1?l@?$Held@D@@2PAHA@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 484
  br label %L12
L12:
  %t18 = phi i1 [ true, %L10 ], [ %t17, %L11 ]
  br i1 %t18, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t19 = call i32 @"??$which@$C61?made@@3US@@Aa@@00@@@YAHXZ"()
  %t20 = icmp ne i32 %t19, 322
  br i1 %t20, label %L16, label %L15
L15:
  %t21 = call i32 @"??$which@$1?h@?$Held@H@@2HA@@YAHXZ"()
  %t22 = icmp ne i32 %t21, 324
  br label %L16
L16:
  %t23 = phi i1 [ true, %L14 ], [ %t22, %L15 ]
  br i1 %t23, label %L18, label %L17
L17:
  %t24 = call i32 @"??$which@$C6C1?rows@@3QBUS@@B0A@@a@@0A@@@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 322
  br label %L18
L18:
  %t26 = phi i1 [ true, %L16 ], [ %t25, %L17 ]
  br i1 %t26, label %L19, label %L20
L19:
  ret i32 3
L20:
  %t27 = call ptr @"??$at@$C61?two@@3US@@Ba@@01@@@YAPEBHXZ"()
  %t28 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 4
  %t29 = sext i32 2 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = icmp ne ptr %t27, %t31
  br i1 %t32, label %L22, label %L21
L21:
  %t33 = call ptr @"??$at@$C6C1?rows@@3QBUS@@B0A@@a@@00@@@YAPEBHXZ"()
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 24
  %t36 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 %t35
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = icmp ne ptr %t33, %t40
  br label %L22
L22:
  %t42 = phi i1 [ true, %L20 ], [ %t41, %L21 ]
  br i1 %t42, label %L24, label %L23
L23:
  %t43 = call ptr @"??$at@$C61?two@@3US@@Ba@@00@@@YAPEBHXZ"()
  %t44 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 4
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = icmp ne ptr %t43, %t47
  br label %L24
L24:
  %t49 = phi i1 [ true, %L22 ], [ %t48, %L23 ]
  br i1 %t49, label %L25, label %L26
L25:
  ret i32 4
L26:
  %t50 = call i32 @"??$parts@$C1?rows@@3QBUS@@B00@@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 104
  br i1 %t51, label %L28, label %L27
L27:
  %t52 = call i32 @"??$parts@$1?two@@3US@@B@@YAHXZ"()
  %t53 = icmp ne i32 %t52, 202
  br label %L28
L28:
  %t54 = phi i1 [ true, %L26 ], [ %t53, %L27 ]
  br i1 %t54, label %L30, label %L29
L29:
  %t55 = call i32 @"??$parts@$1?one@@3US@@B@@YAHXZ"()
  %t56 = icmp ne i32 %t55, 2
  br label %L30
L30:
  %t57 = phi i1 [ true, %L28 ], [ %t56, %L29 ]
  br i1 %t57, label %L31, label %L32
L31:
  ret i32 5
L32:
  switch i32 3, label %L35 [
    i32 3, label %L34
  ]
L34:
  br label %L33
L35:
  ret i32 6
L33:
  %t58 = getelementptr inbounds i8, ptr @"?one@@3US@@B", i64 4
  %t59 = icmp eq ptr getelementptr inbounds (i8, ptr @"?one@@3US@@B", i64 4), %t58
  br i1 %t59, label %L36, label %L37
L36:
  %t60 = sext i32 1 to i64
  %t61 = mul i64 %t60, 8
  %t62 = getelementptr inbounds i8, ptr @"?table@@3QBQEBHB", i64 %t61
  %t63 = load ptr, ptr %t62, align 8
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %t63, i64 %t65
  %t67 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 4
  %t68 = sext i32 2 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %t67, i64 %t69
  %t71 = icmp eq ptr %t66, %t70
  br label %L37
L37:
  %t72 = phi i1 [ false, %L33 ], [ %t71, %L36 ]
  br i1 %t72, label %L38, label %L39
L38:
  %t73 = getelementptr inbounds i8, ptr @"?one@@3US@@B", i64 4
  %t74 = sext i32 1 to i64
  %t75 = mul i64 %t74, 4
  %t76 = getelementptr inbounds i8, ptr %t73, i64 %t75
  %t77 = icmp ne ptr getelementptr inbounds (i8, ptr @"?two@@3US@@B", i64 8), %t76
  br label %L39
L39:
  %t78 = phi i1 [ false, %L37 ], [ %t77, %L38 ]
  br i1 %t78, label %L40, label %L41
L40:
  br label %L42
L41:
  br label %L42
L42:
  %t79 = phi i32 [ 0, %L40 ], [ 7, %L41 ]
  ret i32 %t79
}

define internal i32 @"??$which@$C61?one@@3US@@Ba@@00@@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, 32
  store i32 %t3, ptr %v52, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = getelementptr inbounds i8, ptr @"?one@@3US@@B", i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"??$which@$C61?two@@3US@@Ba@@00@@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, 32
  store i32 %t3, ptr %v52, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"??$which@$CC1?grid@@3QAY02$$CBHA00@00@@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, 32
  store i32 %t3, ptr %v52, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = getelementptr inbounds i8, ptr @"?grid@@3QAY02$$CBHA", i64 16
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"??$which@$C6C1?rows@@3QBUS@@B00@a@@01@@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 8
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, 32
  store i32 %t3, ptr %v52, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 36
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$which@$1?l@?$Held@D@@2PAHA@@YAHXZ"() comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 16
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, 32
  store i32 %t3, ptr %v52, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr @"?l@?$Held@D@@2PAHA", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$which@$1?l@?$Held@D@@2PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$C61?made@@3US@@Aa@@00@@@YAHXZ"() comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 32
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr @"?made@@3US@@A", i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$which@$C61?made@@3US@@Aa@@00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$1?h@?$Held@H@@2HA@@YAHXZ"() comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 32
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr @"?h@?$Held@H@@2HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$which@$1?h@?$Held@H@@2HA@@YAHXZ" = comdat any

define internal i32 @"??$which@$C6C1?rows@@3QBUS@@B0A@@a@@0A@@@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 32
  store i32 %t1, ptr %v52, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal ptr @"??$at@$C61?two@@3US@@Ba@@01@@@YAPEBHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 12
  ret ptr %t0
}

define internal ptr @"??$at@$C6C1?rows@@3QBUS@@B0A@@a@@00@@@YAPEBHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 8
  ret ptr %t0
}

define internal ptr @"??$at@$C61?two@@3US@@Ba@@00@@@YAPEBHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 8
  ret ptr %t0
}

define internal i32 @"??$parts@$C1?rows@@3QBUS@@B00@@@YAHXZ"() {
L0:
  %v59 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 24
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v59, align 4
  %t6 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 24
  %t7 = icmp eq ptr %t6, getelementptr inbounds (i8, ptr @"?rows@@3QBUS@@B", i64 24)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = getelementptr inbounds i8, ptr @"?rows@@3QBUS@@B", i64 24
  %t11 = icmp eq ptr %t10, @"?two@@3US@@B"
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 200
  %t14 = add nsw i32 %t9, %t13
  %t15 = load i32, ptr %v59, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define internal i32 @"??$parts@$1?two@@3US@@B@@YAHXZ"() {
L0:
  %v59 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr @"?two@@3US@@B", i64 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v59, align 4
  %t5 = icmp eq ptr @"?two@@3US@@B", getelementptr inbounds (i8, ptr @"?rows@@3QBUS@@B", i64 24)
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = icmp eq ptr @"?two@@3US@@B", @"?two@@3US@@B"
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 200
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr %v59, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define internal i32 @"??$parts@$1?one@@3US@@B@@YAHXZ"() {
L0:
  %v59 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr @"?one@@3US@@B", i64 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v59, align 4
  %t5 = icmp eq ptr @"?one@@3US@@B", getelementptr inbounds (i8, ptr @"?rows@@3QBUS@@B", i64 24)
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = icmp eq ptr @"?one@@3US@@B", @"?two@@3US@@B"
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 200
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr %v59, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"?h@?$Held@H@@2HA" = comdat any

@"?h@?$Held@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"?l@?$Held@D@@2PAHA" = comdat any

@"?l@?$Held@D@@2PAHA" = linkonce_odr dso_local global [12 x i8] c"\04\00\00\00\05\00\00\00\01\00\00\00", comdat, align 4

