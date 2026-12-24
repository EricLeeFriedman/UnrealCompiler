target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?j@n0@@3QEBDEB" = dso_local constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?k@n0@@3AEBQEBDEB" = dso_local constant ptr @"?j@n0@@3QEBDEB", align 8

@"?k@n1@@3AEBQEBDEB" = dso_local constant ptr @"?j@n1@@3QEBDEB", align 8

@"?k@n2@@3AEBQEAHEB" = dso_local constant ptr @"?j@n2@@3QEAHEA", align 8

@"?y@n2@@3AEBHEB" = dso_local constant ptr @"?z@n2@@3HB", align 8

@"?w@n2@@3QBHB" = internal constant [2 x i32] [i32 1, i32 2], align 4

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?w@n2@@3QBHB", i64 %t1
  store ptr %t2, ptr @"?v@n2@@3AEBHEB", align 8
  ret void
}

@"?v@n2@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?de@n2@@3AEBNEB" = dso_local constant ptr @"?dd@n2@@3NB", align 8

@"?p@n4@@3PEBQEBDEB" = dso_local global <{ ptr }> <{ ptr @"?j@n4@@3QEBDEB" }>, align 8

@"?q@n4@@3AEBQEBDEB" = dso_local constant ptr @"?l@n4@@3QEBDEB", align 8

@"?g@n5@@3HA" = dso_local global i32 4, align 4

@"?p@n5@@3PEBQEAHEB" = dso_local global <{ ptr }> <{ ptr @"?a@n5@@3QEAHEA" }>, align 8

@"?q@n5@@3AEBQEAHEB" = dso_local constant ptr @"?a@n5@@3QEAHEA", align 8

@"?k@n5@@3PEBQ6AXXZEB" = dso_local global <{ ptr }> <{ ptr @"?h@n5@@3Q6AXXZEA" }>, align 8

@"?n@n6@@3HA" = dso_local global i32 2, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load i32, ptr @"?n@n6@@3HA", align 4
  %t1 = sitofp i32 %t0 to double
  %t2 = fmul double %t1, 0x4004000000000000
  store double %t2, ptr @"?x@n6@@3NB", align 8
  ret void
}

@"?x@n6@@3NB" = internal global [8 x i8] zeroinitializer, align 8

@"?p@n6@@3PEBNEB" = dso_local global <{ ptr }> <{ ptr @"?x@n6@@3NB" }>, align 8

@"?z@n6@@3AEBMEB" = dso_local constant ptr @"?y@n6@@3MB", align 8

@"?zz@n6@@3PEBMEB" = dso_local global <{ ptr }> <{ ptr @"?y@n6@@3MB" }>, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?f@n7@@YAHXZ"()
  store i32 %t0, ptr @"?x@n7@@3HB", align 4
  ret void
}

@"?x@n7@@3HB" = internal global [4 x i8] zeroinitializer, align 4

@"?p@n7@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?x@n7@@3HB" }>, align 8

@"?r@n7@@3AEBHEB" = dso_local constant ptr @"?x@n7@@3HB", align 8

@"?t@n8@@3QBUT@1@B" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @"?a@n8@@3QEBDEB", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?b@n8@@3QEBDEB", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"?w@B@n9@@2QEBDEB" = dso_local constant <{ ptr }> <{ ptr @.str.6 }>, align 8

@"?t@n10@@3HA" = dso_local thread_local global i32 3, align 4

@"?t@v1@A@n11@@3QEBDEB" = dso_local constant <{ ptr }> <{ ptr @.str.7 }>, align 8

@"?all@A@n11@@3PAPEBQEBDA" = dso_local global [2 x ptr] [ptr @"?s@?A0x74C3D617@A@n11@@3QEBDEB", ptr @"?t@v1@A@n11@@3QEBDEB"], align 8

@"?pm@n12@@3PEBQEQS@1@HEB" = dso_local global <{ ptr }> <{ ptr @"?m@n12@@3QEQS@1@HEQ21@" }>, align 8

@"?rf@n12@@3AEBQ8S@1@EAAHXZEB" = dso_local constant ptr @"?f@n12@@3Q8S@1@EAAHXZEQ21@", align 8

@"?pe@n13@@3PEBW4E@1@EB" = dso_local global <{ ptr }> <{ ptr @"?e@n13@@3W4E@1@B" }>, align 8

@"?ppf@n13@@3PEBQEBMEB" = dso_local global <{ ptr }> <{ ptr @"?pf@n13@@3QEBMEB" }>, align 8

@"?rb@n13@@3AEB_NEB" = dso_local constant ptr @"?b@n13@@3_NB", align 8

@"?pl@n13@@3PEBOEB" = dso_local global <{ ptr }> <{ ptr @"?ld@n13@@3OB" }>, align 8

@"?v@n14@@3HD" = dso_local constant i32 3, align 4

@"?w@n14@@3HC" = dso_local global i32 4, align 4

@"?pv@n14@@3PEDHED" = dso_local global <{ ptr }> <{ ptr @"?v@n14@@3HD" }>, align 8

@"?n@n15@@3QBQEBDB" = internal constant <{ ptr, ptr, ptr }> <{ ptr @.str.9, ptr @.str.10, ptr @.str.11 }>, align 8

@"?e@n15@@3QEBQEBDEB" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?n@n15@@3QBQEBDB", i64 24) }>, align 8

@"?pe@n15@@3PEBQEBQEBDEB" = dso_local global <{ ptr }> <{ ptr @"?e@n15@@3QEBQEBDEB" }>, align 8

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?k@n0@@3AEBQEBDEB", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?k@n1@@3AEBQEBDEB", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr @"?k@n1@@3AEBQEBDEB", align 8
  %t6 = icmp eq ptr %t5, @"?j@n1@@3QEBDEB"
  %t7 = sext i8 %t4 to i32
  %t8 = zext i1 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?k@n2@@3AEBQEAHEB", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = load ptr, ptr @"?y@n2@@3AEBHEB", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = zext i1 %t2 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = load ptr, ptr @"?v@n2@@3AEBHEB", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr @"?de@n2@@3AEBNEB", align 8
  %t11 = load double, ptr %t10, align 8
  %t12 = fptosi double %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr @"?j@n3@@3QEBDEB", ptr %v35, align 8
  store ptr @"?l@n3@@3QEBDEB", ptr %v36, align 8
  store ptr @"?m@n3@@3QEBDEB", ptr %v37, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %v36, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t2 to i32
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v37, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v35, align 8
  %t15 = icmp eq ptr %t14, @"?j@n3@@3QEBDEB"
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@n4@@3PEBQEBDEB", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr @"?q@n4@@3AEBQEBDEB", align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t2 to i32
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr @"?p@n4@@3PEBQEBDEB", align 8
  %t10 = icmp eq ptr %t9, @"?j@n4@@3QEBDEB"
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local void @"?f@n5@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@n5@@3PEBQEAHEB", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr @"?q@n5@@3AEBQEAHEB", align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr @"?k@n5@@3PEBQ6AXXZEB", align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp eq ptr %t8, @"?f@n5@@YAXXZ"
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr @"?p@n5@@3PEBQEAHEB", align 8
  %t13 = load ptr, ptr @"?q@n5@@3AEBQEAHEB", align 8
  %t14 = icmp eq ptr %t12, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@n6@@3PEBNEB", align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = load ptr, ptr @"?z@n6@@3AEBMEB", align 8
  %t6 = load float, ptr %t5, align 4
  %t7 = sitofp i32 10 to float
  %t8 = fmul float %t6, %t7
  %t9 = fptosi float %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr @"?zz@n6@@3PEBMEB", align 8
  %t12 = load ptr, ptr @"?z@n6@@3AEBMEB", align 8
  %t13 = icmp eq ptr %t11, %t12
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define dso_local i32 @"?f@n7@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@n7@@3PEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?r@n7@@3AEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?p@n7@@3PEBHEB", align 8
  %t6 = load ptr, ptr @"?r@n7@@3AEBHEB", align 8
  %t7 = icmp eq ptr %t5, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = load ptr, ptr @"?p@n7@@3PEBHEB", align 8
  %t11 = icmp eq ptr @"?x@n7@@3HB", %t10
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?t@n8@@3QBUT@1@B", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 16
  %t10 = getelementptr inbounds i8, ptr @"?t@n8@@3QBUT@1@B", i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i8 %t7 to i32
  %t14 = add nsw i32 %t13, %t12
  ret i32 %t14
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr @"?n@?$A@H@n9@@2QEBDEB", ptr %v90, align 8
  store ptr @"?n@?$A@H@n9@@2QEBDEB", ptr %v91, align 8
  store ptr @"?n@B@n9@@2QEBDEB", ptr %v92, align 8
  store ptr @"?v@?$A@H@n9@@2HB", ptr %v93, align 8
  store ptr @"?d@?$A@H@n9@@2NB", ptr %v94, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %v91, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t2 to i32
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v90, align 8
  %t10 = load ptr, ptr %v91, align 8
  %t11 = icmp eq ptr %t9, %t10
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v92, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v93, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = load ptr, ptr %v94, align 8
  %t23 = load double, ptr %t22, align 8
  %t24 = sitofp i32 2 to double
  %t25 = fmul double %t23, %t24
  %t26 = fptosi double %t25 to i32
  %t27 = add nsw i32 %t21, %t26
  %t28 = load ptr, ptr @"?w@B@n9@@2QEBDEB", align 8
  %t29 = load i8, ptr %t28, align 1
  %t30 = sext i8 %t29 to i32
  %t31 = add nsw i32 %t27, %t30
  ret i32 %t31
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %v99 = alloca ptr, align 8
  store ptr @"?p@n10@@3QEAHEA", ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?all@A@n11@@3PAPEBQEBDA", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr @"?all@A@n11@@3PAPEBQEBDA", i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t5 to i32
  %t13 = sext i8 %t11 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %v120 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v120, i8 0, i64 8, i1 false)
  store i32 1, ptr %v120, align 4
  %t0 = getelementptr inbounds i8, ptr %v120, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = sext i32 4 to i64
  %t2 = getelementptr inbounds i8, ptr %v120, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr @"?pm@n12@@3PEBQEQS@1@HEB", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v120, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t3, %t9
  %t11 = load ptr, ptr @"?rf@n12@@3AEBQ8S@1@EAAHXZEB", align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %v120)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  %t16 = load ptr, ptr @"?f@n12@@3Q8S@1@EAAHXZEQ21@", align 8
  %t17 = call i32 %t16(ptr %v120)
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?pe@n13@@3PEBW4E@1@EB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?ppf@n13@@3PEBQEBMEB", align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load float, ptr %t3, align 4
  %t5 = sitofp i32 2 to float
  %t6 = fmul float %t4, %t5
  %t7 = fptosi float %t6 to i32
  %t8 = add nsw i32 %t1, %t7
  %t9 = load ptr, ptr @"?rb@n13@@3AEB_NEB", align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr @"?pl@n13@@3PEBOEB", align 8
  %t15 = load double, ptr %t14, align 8
  %t16 = fptosi double %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %t0 = load atomic volatile i32, ptr @"?w@n14@@3HC" acquire, align 4
  %t1 = add nsw i32 %t0, 1
  store atomic volatile i32 %t1, ptr @"?w@n14@@3HC" release, align 4
  %t2 = load ptr, ptr @"?pv@n14@@3PEDHED", align 8
  %t3 = load atomic volatile i32, ptr %t2 acquire, align 4
  %t4 = load atomic volatile i32, ptr @"?w@n14@@3HC" acquire, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 3
  ret i32 %t6
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %v144 = alloca i32, align 4
  %v145 = alloca ptr, align 8
  store i32 0, ptr %v144, align 4
  store ptr @"?n@n15@@3QBQEBDB", ptr %v145, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v145, align 8
  %t1 = load ptr, ptr @"?pe@n15@@3PEBQEBQEBDEB", align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t0, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v144, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v145, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = add nsw i32 %t5, %t11
  store i32 %t12, ptr %v144, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %v145, align 8
  %t14 = mul i64 1, 8
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  store ptr %t15, ptr %v145, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v144, align 4
  %t17 = load ptr, ptr @"?e@n15@@3QEBQEBDEB", align 8
  %t18 = ptrtoint ptr %t17 to i64
  %t19 = ptrtoint ptr @"?n@n15@@3QBQEBDB" to i64
  %t20 = sub i64 %t18, %t19
  %t21 = sdiv exact i64 %t20, 8
  %t22 = trunc i64 %t21 to i32
  %t23 = add nsw i32 %t16, %t22
  ret i32 %t23
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v147 = alloca i32, align 4
  store i32 0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v147, align 4
  %t4 = load i32, ptr %v147, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v147, align 4
  %t8 = load i32, ptr %v147, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v147, align 4
  %t12 = load i32, ptr %v147, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v147, align 4
  %t16 = load i32, ptr %v147, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v147, align 4
  %t20 = load i32, ptr %v147, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v147, align 4
  %t24 = load i32, ptr %v147, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v147, align 4
  %t28 = load i32, ptr %v147, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v147, align 4
  %t32 = load i32, ptr %v147, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v147, align 4
  %t36 = load i32, ptr %v147, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v147, align 4
  %t40 = load i32, ptr %v147, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v147, align 4
  %t44 = load i32, ptr %v147, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v147, align 4
  %t48 = load i32, ptr %v147, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v147, align 4
  %t52 = load i32, ptr %v147, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v147, align 4
  %t56 = load i32, ptr %v147, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v147, align 4
  %t60 = load i32, ptr %v147, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v147, align 4
  %t64 = load i32, ptr %v147, align 4
  ret i32 %t64
}

define linkonce_odr dso_local i32 @"?f@S@n12@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f@S@n12@@QEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"z\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"aa\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"bc\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"s\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"m\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"k\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.10 = private unnamed_addr constant [3 x i8] c"bb\00", align 1

@.str.11 = private unnamed_addr constant [4 x i8] c"ccc\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.13 = private unnamed_addr constant [2 x i8] c"z\00", align 1

@.str.14 = private unnamed_addr constant [2 x i8] c"w\00", align 1

@.str.15 = private unnamed_addr constant [2 x i8] c"q\00", align 1

@.str.16 = private unnamed_addr constant [2 x i8] c"r\00", align 1

@"?j@n1@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?j@n2@@3QEAHEA" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?z@n2@@3HB" = internal constant [4 x i8] c"\04\00\00\00", align 4

@"?dd@n2@@3NB" = internal constant [8 x i8] c"\00\00\00\00\00\00\00@", align 8

@"?j@n4@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.2 }>, align 8

@"?l@n4@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.3 }>, align 8

@"?a@n5@@3QEAHEA" = internal constant <{ ptr }> <{ ptr @"?g@n5@@3HA" }>, align 8

@"?h@n5@@3Q6AXXZEA" = internal constant <{ ptr }> <{ ptr @"?f@n5@@YAXXZ" }>, align 8

@"?y@n6@@3MB" = internal constant [4 x i8] c"\AB\AA\AA>", align 4

@"?a@n8@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.4 }>, align 8

@"?b@n8@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.5 }>, align 8

@"?s@?A0x74C3D617@A@n11@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.8 }>, align 8

@"?m@n12@@3QEQS@1@HEQ21@" = internal constant [4 x i8] c"\04\00\00\00", align 4

@"?f@n12@@3Q8S@1@EAAHXZEQ21@" = internal constant <{ ptr }> <{ ptr @"?f@S@n12@@QEAAHXZ" }>, align 8

@"?e@n13@@3W4E@1@B" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"?f@n13@@3MB" = internal constant [4 x i8] c"\00\00\C0?", align 4

@"?pf@n13@@3QEBMEB" = internal constant <{ ptr }> <{ ptr @"?f@n13@@3MB" }>, align 8

@"?b@n13@@3_NB" = internal constant [1 x i8] c"\01", align 1

@"?ld@n13@@3OB" = internal constant [8 x i8] c"\00\00\00\00\00\00\00@", align 8

@"?j@n3@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.12 }>, align 8

@"?l@n3@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.13 }>, align 8

@"?m@n3@@3QEBDEB" = internal constant <{ ptr }> <{ ptr @.str.14 }>, align 8

$"?n@?$A@H@n9@@2QEBDEB" = comdat any

@"?n@?$A@H@n9@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.15 }>, comdat, align 8

$"?n@B@n9@@2QEBDEB" = comdat any

@"?n@B@n9@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.16 }>, comdat, align 8

@"?p@n10@@3QEAHEA" = internal constant <{ ptr }> <{ ptr @"?t@n10@@3HA" }>, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"?v@?$A@H@n9@@2HB" = comdat any

@"?v@?$A@H@n9@@2HB" = linkonce_odr dso_local constant i32 5, comdat, align 4

$"?d@?$A@H@n9@@2NB" = comdat any

@"?d@?$A@H@n9@@2NB" = linkonce_odr dso_local constant double 0x4004000000000000, comdat, align 8

