target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0R@n0@@QEAA@XZ"(ptr @"?r@n0@@3UR@1@A")
  ret void
}

@"?r@n0@@3UR@1@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?ic@n1@@YAHXZ"()
  store i32 %t0, ptr @"?ma@n1@@3PAUM@1@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?ma@n1@@3PAUM@1@A", i64 8
  %t2 = call i32 @"?ic@n1@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  ret void
}

@"?ma@n1@@3PAUM@1@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?said@n2@@3IA" = internal global i32 0, align 4

@"?said@n3@@3IA" = internal global i32 0, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0R@n3@@QEAA@H@Z"(ptr @"?r@n3@@3UR@1@A", i32 1)
  ret void
}

@"?r@n3@@3UR@1@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?q@n3@@3PAUR@1@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0R@n3@@QEAA@H@Z"(ptr @"?q@n3@@3PAUR@1@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?q@n3@@3PAUR@1@A", i64 8
  %t2 = call ptr @"??0R@n3@@QEAA@H@Z"(ptr %t1, i32 2)
  ret void
}

@"?q@n3@@3PAUR@1@A" = dso_local global [16 x i8] zeroinitializer, align 16

define internal void @"global.init.4"() {
L0:
  %t0 = call ptr @"??0R@n3@@QEAA@H@Z"(ptr @"?u@n3@@3UR@1@A", i32 3)
  ret void
}

@"?u@n3@@3UR@1@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %t0 = call ptr @"??0R@n3@@QEAA@H@Z"(ptr @"?w@n3@@3UR@1@A", i32 4)
  ret void
}

@"?w@n3@@3UR@1@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?said@n4@@3IA" = internal global i32 0, align 4

define internal void @"global.init.6"() {
L0:
  %t0 = call ptr @"??0R@n4@@QEAA@H@Z"(ptr @"?x@n4@@3UX@1@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?x@n4@@3UX@1@A", i64 8
  %t2 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  ret void
}

@"?x@n4@@3UX@1@A" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.7"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?y@n4@@3UX@1@A", i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0R@n4@@QEAA@H@Z"(ptr @"?y@n4@@3UX@1@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?y@n4@@3UX@1@A", i64 8
  %t2 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  ret void
}

@"?y@n4@@3UX@1@A" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.8"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?z@n4@@3UX@1@A", i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0R@n4@@QEAA@H@Z"(ptr @"?z@n4@@3UX@1@A", i32 2)
  %t1 = getelementptr inbounds i8, ptr @"?z@n4@@3UX@1@A", i64 8
  %t2 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  ret void
}

@"?z@n4@@3UX@1@A" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.9"() {
L0:
  %t0 = call ptr @"??0R@n4@@QEAA@H@Z"(ptr @"?v@n4@@3PAUX@1@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?v@n4@@3PAUX@1@A", i64 8
  %t2 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr @"?v@n4@@3PAUX@1@A", i64 12
  %t4 = call ptr @"??0R@n4@@QEAA@H@Z"(ptr %t3, i32 1)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  ret void
}

@"?v@n4@@3PAUX@1@A" = dso_local global [24 x i8] zeroinitializer, align 16

define internal void @"global.init.10"() {
L0:
  %t0 = call ptr @"??0Y@n4@@QEAA@XZ"(ptr @"?yy@n4@@3UY@1@A")
  ret void
}

@"?yy@n4@@3UY@1@A" = dso_local global [12 x i8] zeroinitializer, align 4

@"?said@n5@@3IA" = internal global i32 0, align 4

@"?m@n5@@3UM@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?n@n5@@3UM@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?o@n5@@3UM@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?mm@n5@@3PAUM@1@A" = dso_local global [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", align 16

@"?mn@n5@@3PAUM@1@A" = dso_local global [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", align 16

@"?mo@n5@@3PAUM@1@A" = dso_local global [16 x i8] c"\01\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00", align 16

@"?said@n6@@3IA" = internal global i32 0, align 4

define internal void @"global.init.11"() {
L0:
  %t0 = call ptr @"??0R@n6@@QEAA@XZ"(ptr @"?r@n6@@3UR@1@A")
  ret void
}

@"?r@n6@@3UR@1@A" = dso_local global [12 x i8] zeroinitializer, align 4

@"?q@n6@@3UQ@1@A" = dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", align 4

@"?qa@n6@@3PAUQ@1@A" = dso_local global [16 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\01\00\00\00", align 16

@"?said@n7@@3IA" = internal global i32 0, align 4

@"?said@n8@@3IA" = internal global i32 0, align 4

@"?m@n8@@3UM@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?b@n8@@3UB@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?u@n8@@3UU@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?u2@n8@@3UU2@1@A" = dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", align 4

@"?said@n9@@3IA" = internal global i32 0, align 4

@"?v@n9@@3UC@1@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"?said@n10@@3IA" = internal global i32 0, align 4

@"?v@n10@@3UC@1@A" = dso_local global [8 x i8] c"\00\00\00\00\01\00\00\00", align 4

@"?s@n14@@3US@1@B" = internal constant [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?a@n15@@3PAHA" = dso_local global [1 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r@n0@@3UR@1@A", align 4
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?ma@n1@@3PAUM@1@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??$printf@H@n1@@YAHPEBDH@Z"(ptr @.str.0, i32 %t3)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.59.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.59.0.guard")
  %t4 = load atomic i32, ptr @"static.59.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v59 = getelementptr inbounds i8, ptr @"static.59.0", i64 0
  %t6 = call i32 @"?ic@n2@@YAHXZ"()
  store i32 %t6, ptr %v59, align 4
  %t7 = getelementptr inbounds i8, ptr %v59, i64 8
  %t8 = call i32 @"?ic@n2@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  call void @_Init_thread_footer(ptr @"static.59.0.guard")
  br label %L3
L3:
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr @"static.59.0", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = call i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr @.str.0, i32 %t12)
  ret i32 0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?w@n3@@3UR@1@A", align 4
  %t1 = load i32, ptr @"?u@n3@@3UR@1@A", align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr @"?q@n3@@3PAUR@1@A", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr @"?r@n3@@3UR@1@A", align 4
  %t7 = call i32 @"??$printf@HHHH@n3@@YAHPEBDHHHH@Z"(ptr @.str.1, i32 %t6, i32 %t5, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?yy@n4@@3UY@1@A", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 12
  %t4 = getelementptr inbounds i8, ptr @"?v@n4@@3PAUX@1@A", i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr @"?z@n4@@3UX@1@A", i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr @"?y@n4@@3UX@1@A", i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr @"?x@n4@@3UX@1@A", i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = call i32 @"??$printf@HHHHH@n4@@YAHPEBDHHHHH@Z"(ptr @.str.2, i32 %t12, i32 %t10, i32 %t8, i32 %t6, i32 %t1)
  ret i32 0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.132.1", align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?mo@n5@@3PAUM@1@A", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr @"?mn@n5@@3PAUM@1@A", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr @"?mm@n5@@3PAUM@1@A", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr @"?o@n5@@3UM@1@A", align 4
  %t14 = load i32, ptr @"?n@n5@@3UM@1@A", align 4
  %t15 = load i32, ptr @"?m@n5@@3UM@1@A", align 4
  %t16 = call i32 @"??$printf@HHHHHHH@n5@@YAHPEBDHHHHHHH@Z"(ptr @.str.3, i32 %t15, i32 %t14, i32 %t13, i32 %t12, i32 %t8, i32 %t4, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.157.2", align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?qa@n6@@3PAUQ@1@A", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr @"?q@n6@@3UQ@1@A", align 4
  %t6 = load i32, ptr @"?r@n6@@3UR@1@A", align 4
  %t7 = call i32 @"??$printf@HHHH@n6@@YAHPEBDHHHH@Z"(ptr @.str.1, i32 %t6, i32 %t5, i32 %t4, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@n7@@YAHXZ"()
  %t1 = load i32, ptr @"??$v@H@n7@@3UR@0@A", align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr @"?t@?$H@H@n7@@2PAUR@2@A", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr @"?s@?$H@H@n7@@2UR@2@A", align 4
  %t7 = load i32, ptr @"?r@?$H@H@n7@@2UR@2@A", align 4
  %t8 = call i32 @"??$printf@HHHHH@n7@@YAHPEBDHHHHH@Z"(ptr @.str.2, i32 %t7, i32 %t6, i32 %t5, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?u2@n8@@3UU2@1@A", align 4
  %t1 = load i32, ptr @"?u@n8@@3UU@1@A", align 4
  %t2 = load i32, ptr @"?b@n8@@3UB@1@A", align 4
  %t3 = load i32, ptr @"?m@n8@@3UM@1@A", align 4
  %t4 = call i32 @"??$printf@HHHH@n8@@YAHPEBDHHHH@Z"(ptr @.str.1, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n9@@3UC@1@A", align 4
  %t1 = call i32 @"??$printf@H@n9@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?v@n10@@3UC@1@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n10@@YAHPEBDH@Z"(ptr @.str.0, i32 %t1)
  ret i32 0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?t@?$H@H@n11@@2PAUR@2@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t3, 4
  ret i32 %t4
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?t@H@n12@@2PAUR@2@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t3, 1
  ret i32 %t4
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$H@H@n13@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = sub nsw i32 %t0, 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v316 = alloca i32, align 4
  store i32 7, ptr %v316, align 4
  %t0 = load i32, ptr %v316, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v316, align 4
  %t4 = load i32, ptr %v316, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v316, align 4
  %t8 = load i32, ptr %v316, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v316, align 4
  %t12 = load i32, ptr %v316, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v316, align 4
  %t16 = load i32, ptr %v316, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v316, align 4
  %t20 = load i32, ptr %v316, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v316, align 4
  %t24 = load i32, ptr %v316, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n3@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v316, align 4
  %t28 = load i32, ptr %v316, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n3@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v316, align 4
  %t32 = load i32, ptr %v316, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n4@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v316, align 4
  %t36 = load i32, ptr %v316, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n4@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v316, align 4
  %t40 = load i32, ptr %v316, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n5@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v316, align 4
  %t44 = load i32, ptr %v316, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n5@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v316, align 4
  %t48 = load i32, ptr %v316, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n6@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v316, align 4
  %t52 = load i32, ptr %v316, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?said@n6@@3IA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v316, align 4
  %t56 = load i32, ptr %v316, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n7@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v316, align 4
  %t60 = load i32, ptr %v316, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?said@n7@@3IA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v316, align 4
  %t64 = load i32, ptr %v316, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n8@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v316, align 4
  %t68 = load i32, ptr %v316, align 4
  %t69 = mul i32 %t68, 31
  %t70 = load i32, ptr @"?said@n8@@3IA", align 4
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v316, align 4
  %t72 = load i32, ptr %v316, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n9@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v316, align 4
  %t76 = load i32, ptr %v316, align 4
  %t77 = mul i32 %t76, 31
  %t78 = load i32, ptr @"?said@n9@@3IA", align 4
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v316, align 4
  %t80 = load i32, ptr %v316, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?run@n10@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v316, align 4
  %t84 = load i32, ptr %v316, align 4
  %t85 = mul i32 %t84, 31
  %t86 = load i32, ptr @"?said@n10@@3IA", align 4
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v316, align 4
  %t88 = load i32, ptr %v316, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?run@n11@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v316, align 4
  %t92 = load i32, ptr %v316, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?run@n12@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v316, align 4
  %t96 = load i32, ptr %v316, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?run@n13@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v316, align 4
  %t100 = load i32, ptr %v316, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?run@n14@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v316, align 4
  %t104 = load i32, ptr %v316, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?run@n15@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v316, align 4
  %t108 = load i32, ptr %v316, align 4
  ret i32 %t108
}

define linkonce_odr dso_local ptr @"??0R@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?ic@n0@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?ic@n1@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@n3@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?ic@n3@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@n3@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@n4@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v95, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@n4@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?ic@n4@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Y@n4@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0R@n4@@QEAA@H@Z"(ptr %t0, i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = call i32 @"?ic@n4@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Y@n4@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@n6@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?ic@n6@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0R@n6@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v318, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v16, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v16, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n0@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n1@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v318, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v33, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n1@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?ic@n2@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v318, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v49, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v49, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n2@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHH@n3@@YAHPEBDHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  store i32 %a3, ptr %v320, align 4
  store i32 %a4, ptr %v321, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v65, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v65, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v319, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v320, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v321, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@HHHH@n3@@YAHPEBDHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHH@n4@@YAHPEBDHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5) comdat {
L0:
  %v86 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  %v322 = alloca i32, align 4
  store ptr %a0, ptr %v86, align 8
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  store i32 %a3, ptr %v320, align 4
  store i32 %a4, ptr %v321, align 4
  store i32 %a5, ptr %v322, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v86, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v86, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v319, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v320, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v321, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v322, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t12)
  ret i32 0
}

$"??$printf@HHHHH@n4@@YAHPEBDHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHHH@n5@@YAHPEBDHHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7) comdat {
L0:
  %v116 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  %v322 = alloca i32, align 4
  %v323 = alloca i32, align 4
  %v324 = alloca i32, align 4
  store ptr %a0, ptr %v116, align 8
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  store i32 %a3, ptr %v320, align 4
  store i32 %a4, ptr %v321, align 4
  store i32 %a5, ptr %v322, align 4
  store i32 %a6, ptr %v323, align 4
  store i32 %a7, ptr %v324, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v116, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v116, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v116, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v319, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v320, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v321, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v322, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v323, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr %v324, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t14)
  ret i32 0
}

$"??$printf@HHHHHHH@n5@@YAHPEBDHHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHH@n6@@YAHPEBDHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v138 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  store ptr %a0, ptr %v138, align 8
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  store i32 %a3, ptr %v320, align 4
  store i32 %a4, ptr %v321, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v138, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v138, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v138, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v319, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v320, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v321, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@HHHH@n6@@YAHPEBDHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n7@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$f@H@n7@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$f@H@n7@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$f@H@n7@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v188 = getelementptr inbounds i8, ptr @"?x@?1???$f@H@n7@@YAHXZ@4UR@1@A", i64 0
  %t6 = call ptr @"??0R@n7@@QEAA@XZ"(ptr %v188)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$f@H@n7@@YAHXZ@4HA")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"?$TSS1@?1???$f@H@n7@@YAHXZ@4HA" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"?$TSS1@?1???$f@H@n7@@YAHXZ@4HA")
  %t11 = load atomic i32, ptr @"?$TSS1@?1???$f@H@n7@@YAHXZ@4HA" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v189 = getelementptr inbounds i8, ptr @"?y@?1???$f@H@n7@@YAHXZ@4PAUR@1@A", i64 0
  %t13 = call ptr @"??0R@n7@@QEAA@XZ"(ptr %v189)
  %t14 = getelementptr inbounds i8, ptr %v189, i64 8
  %t15 = call ptr @"??0R@n7@@QEAA@XZ"(ptr %t14)
  call void @_Init_thread_footer(ptr @"?$TSS1@?1???$f@H@n7@@YAHXZ@4HA")
  br label %L6
L6:
  %t16 = load i32, ptr @"?x@?1???$f@H@n7@@YAHXZ@4UR@1@A", align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr @"?y@?1???$f@H@n7@@YAHXZ@4PAUR@1@A", i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t17, %t21
  ret i32 %t22
}

$"??$f@H@n7@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@n7@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?ic@n7@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@n7@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHH@n7@@YAHPEBDHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5) comdat {
L0:
  %v163 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  %v322 = alloca i32, align 4
  store ptr %a0, ptr %v163, align 8
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  store i32 %a3, ptr %v320, align 4
  store i32 %a4, ptr %v321, align 4
  store i32 %a5, ptr %v322, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v163, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v163, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v163, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v319, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v320, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v321, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v322, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t12)
  ret i32 0
}

$"??$printf@HHHHH@n7@@YAHPEBDHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHH@n8@@YAHPEBDHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v196 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 %a1, ptr %v318, align 4
  store i32 %a2, ptr %v319, align 4
  store i32 %a3, ptr %v320, align 4
  store i32 %a4, ptr %v321, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v196, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v196, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v196, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v319, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v320, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v321, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@HHHH@n8@@YAHPEBDHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n9@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v235 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  store ptr %a0, ptr %v235, align 8
  store i32 %a1, ptr %v318, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v235, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v235, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v235, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n9@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n9@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n10@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v253 = alloca ptr, align 8
  %v318 = alloca i32, align 4
  store ptr %a0, ptr %v253, align 8
  store i32 %a1, ptr %v318, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v253, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v253, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v253, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v318, align 4
  call void @"?say@n10@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n10@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@n11@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@n11@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$H@H@n13@@SAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?t@?$H@H@n13@@2PAUR@12@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t3, 1
  ret i32 %t4
}

$"?f@?$H@H@n13@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ic@n0@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ic@n3@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n3@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ic@n6@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n6@@YAHXZ" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v13, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v30, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v46, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define internal void @"?say@n3@@YAXH@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr @"?said@n3@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v62, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n3@@3IA", align 4
  ret void
}

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v83 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v83, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v113 = alloca i32, align 4
  store i32 %a0, ptr %v113, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v113, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v135 = alloca i32, align 4
  store i32 %a0, ptr %v135, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v135, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?ic@n7@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?ic@n7@@YAHXZ" = comdat any

define internal void @"?say@n7@@YAXH@Z"(i32 %a0) {
L0:
  %v160 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  %t0 = load i32, ptr @"?said@n7@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v160, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n7@@3IA", align 4
  ret void
}

define internal void @"?say@n8@@YAXH@Z"(i32 %a0) {
L0:
  %v193 = alloca i32, align 4
  store i32 %a0, ptr %v193, align 4
  %t0 = load i32, ptr @"?said@n8@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v193, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n8@@3IA", align 4
  ret void
}

define internal void @"?say@n9@@YAXH@Z"(i32 %a0) {
L0:
  %v232 = alloca i32, align 4
  store i32 %a0, ptr %v232, align 4
  %t0 = load i32, ptr @"?said@n9@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v232, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n9@@3IA", align 4
  ret void
}

define internal void @"?say@n10@@YAXH@Z"(i32 %a0) {
L0:
  %v250 = alloca i32, align 4
  store i32 %a0, ptr %v250, align 4
  %t0 = load i32, ptr @"?said@n10@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v250, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n10@@3IA", align 4
  ret void
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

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
  call void @"global.init.8"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  call void @"global.init.11"()
  ret void
}

@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$v@H@n7@@3UR@0@A@@YAXXZ", ptr @"??$v@H@n7@@3UR@0@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?t@?$H@H@n7@@2PAUR@2@A@@YAXXZ", ptr @"?t@?$H@H@n7@@2PAUR@2@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?s@?$H@H@n7@@2UR@2@A@@YAXXZ", ptr @"?s@?$H@H@n7@@2UR@2@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?r@?$H@H@n7@@2UR@2@A@@YAXXZ", ptr @"?r@?$H@H@n7@@2UR@2@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?t@?$H@H@n11@@2PAUR@2@A@@YAXXZ", ptr @"?t@?$H@H@n11@@2PAUR@2@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [5 x ptr] [ptr @"??$v@H@n7@@3UR@0@A", ptr @"?t@?$H@H@n7@@2PAUR@2@A", ptr @"?s@?$H@H@n7@@2UR@2@A", ptr @"?r@?$H@H@n7@@2UR@2@A", ptr @"?t@?$H@H@n11@@2PAUR@2@A"], section "llvm.metadata"

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

@.str.1 = private unnamed_addr constant [12 x i8] c"%d %d %d %d\00", align 1

@.str.2 = private unnamed_addr constant [15 x i8] c"%d %d %d %d %d\00", align 1

@.str.3 = private unnamed_addr constant [21 x i8] c"%d %d %d %d %d %d %d\00", align 1

@"static.59.0" = internal global [16 x i8] zeroinitializer, align 16

@"static.59.0.guard" = internal global i32 0, align 4

@"static.132.1" = internal global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

@"static.157.2" = internal global [8 x i8] c"\01\00\00\00\01\00\00\00", align 4

define linkonce_odr dso_local void @"??__E?$v@H@n7@@3UR@0@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@n7@@QEAA@XZ"(ptr @"??$v@H@n7@@3UR@0@A")
  ret void
}

$"??__E?$v@H@n7@@3UR@0@A@@YAXXZ" = comdat any

$"??$v@H@n7@@3UR@0@A" = comdat any

@"??$v@H@n7@@3UR@0@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?t@?$H@H@n7@@2PAUR@2@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@n7@@QEAA@XZ"(ptr @"?t@?$H@H@n7@@2PAUR@2@A")
  %t1 = getelementptr inbounds i8, ptr @"?t@?$H@H@n7@@2PAUR@2@A", i64 8
  %t2 = call ptr @"??0R@n7@@QEAA@XZ"(ptr %t1)
  ret void
}

$"??__E?t@?$H@H@n7@@2PAUR@2@A@@YAXXZ" = comdat any

$"?t@?$H@H@n7@@2PAUR@2@A" = comdat any

@"?t@?$H@H@n7@@2PAUR@2@A" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 16

define linkonce_odr dso_local void @"??__E?s@?$H@H@n7@@2UR@2@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@n7@@QEAA@XZ"(ptr @"?s@?$H@H@n7@@2UR@2@A")
  ret void
}

$"??__E?s@?$H@H@n7@@2UR@2@A@@YAXXZ" = comdat any

$"?s@?$H@H@n7@@2UR@2@A" = comdat any

@"?s@?$H@H@n7@@2UR@2@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?r@?$H@H@n7@@2UR@2@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@n7@@QEAA@XZ"(ptr @"?r@?$H@H@n7@@2UR@2@A")
  ret void
}

$"??__E?r@?$H@H@n7@@2UR@2@A@@YAXXZ" = comdat any

$"?r@?$H@H@n7@@2UR@2@A" = comdat any

@"?r@?$H@H@n7@@2UR@2@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?t@?$H@H@n11@@2PAUR@2@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@n11@@QEAA@XZ"(ptr @"?t@?$H@H@n11@@2PAUR@2@A")
  %t1 = getelementptr inbounds i8, ptr @"?t@?$H@H@n11@@2PAUR@2@A", i64 4
  %t2 = call ptr @"??0R@n11@@QEAA@XZ"(ptr %t1)
  ret void
}

$"??__E?t@?$H@H@n11@@2PAUR@2@A@@YAXXZ" = comdat any

$"?t@?$H@H@n11@@2PAUR@2@A" = comdat any

@"?t@?$H@H@n11@@2PAUR@2@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"?t@H@n12@@2PAUR@2@A" = comdat any

@"?t@H@n12@@2PAUR@2@A" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", comdat, align 4

$"?x@?1???$f@H@n7@@YAHXZ@4UR@1@A" = comdat any

@"?x@?1???$f@H@n7@@YAHXZ@4UR@1@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$f@H@n7@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$f@H@n7@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?y@?1???$f@H@n7@@YAHXZ@4PAUR@1@A" = comdat any

@"?y@?1???$f@H@n7@@YAHXZ@4PAUR@1@A" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 16

$"?$TSS1@?1???$f@H@n7@@YAHXZ@4HA" = comdat any

@"?$TSS1@?1???$f@H@n7@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?t@?$H@H@n13@@2PAUR@12@A" = comdat any

@"?t@?$H@H@n13@@2PAUR@12@A" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

