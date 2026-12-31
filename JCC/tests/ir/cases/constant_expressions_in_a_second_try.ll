target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?z@n0@@3HA" = dso_local global i32 0, align 4

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?o@n0@@3HA" = dso_local global i32 5, align 4

@"?a@n0@@3HA" = dso_local global [4 x i8] c"\0D\00\00\00", align 4

@"?b@n0@@3HA" = dso_local global [4 x i8] c",\00\00\00", align 4

@"?c@n0@@3HA" = dso_local global [4 x i8] c"g\00\00\00", align 4

@"?d@n0@@3HA" = dso_local global [4 x i8] c"\07\00\00\00", align 4

@"?e@n0@@3HA" = dso_local global [4 x i8] c"5\00\00\00", align 4

@"?f@n0@@3HA" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?z@n1@@3HA" = dso_local global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?o@n1@@3HA" = dso_local global i32 5, align 4

@"?cc@n1@@3UC@1@B" = internal constant [4 x i8] c"\1F\00\00\00", align 4

@"?a@n1@@3HA" = dso_local global [4 x i8] c"g\00\00\00", align 4

@"?b@n1@@3HA" = dso_local global [4 x i8] c"O\04\00\00", align 4

@"?c@n1@@3HA" = dso_local global [4 x i8] c"+\A0\00\00", align 4

@"?d@n1@@3HA" = dso_local global [4 x i8] c"\03}\00\00", align 4

@"?e@n1@@3HA" = dso_local global [4 x i8] c"\C3\C2\04\00", align 4

@"?f@n1@@3HA" = dso_local global [4 x i8] c"\FB*\00\00", align 4

@"?z@n2@@3HA" = dso_local global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

@"?o@n2@@3HA" = dso_local global i32 5, align 4

@"?cs@n2@@3US@1@B" = internal constant [8 x i8] c"\01\00\00\00\0B\00\00\00", align 4

@"?s1@n2@@3US@1@A" = dso_local global [8 x i8] c"\01\00\00\00\15\00\00\00", align 4

@"?s2@n2@@3US@1@B" = internal constant [8 x i8] c"\01\00\00\00\1F\00\00\00", align 4

@"?a@n2@@3HA" = dso_local global [4 x i8] c"\D3\07\00\00", align 4

@"?b@n2@@3HA" = dso_local global [4 x i8] c"\EB\03\00\00", align 4

@"?c@n2@@3HA" = dso_local global [4 x i8] c"\9B\B1\01\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?ic@n2@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?o@n2@@3HA", align 4
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ %t2, %L1 ], [ 3, %L2 ]
  %t4 = call i32 @"?sum@S@n2@@QEBAHXZ"(ptr @"?s1@n2@@3US@1@A")
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?d@n2@@3HA", align 4
  ret void
}

@"?d@n2@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?e@n2@@3HA" = dso_local global [4 x i8] c"\BB\FF\01\00", align 4

@"?f@n2@@3HA" = dso_local global [4 x i8] c"S\B1\03\00", align 4

@"?z@n3@@3HA" = dso_local global i32 0, align 4

@"?said@n3@@3IA" = internal global i32 0, align 4

@"?o@n3@@3HA" = dso_local global i32 4, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?pick@n3@@YAH_NH@Z"(i1 zeroext false, i32 1)
  store i32 %t0, ptr @"?m1@n3@@3UM@1@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?m1@n3@@3UM@1@A", i64 8
  store ptr @"?o@n3@@3HA", ptr %t1, align 8
  ret void
}

@"?m1@n3@@3UM@1@A" = dso_local global [24 x i8] zeroinitializer, align 8

@"?m2@n3@@3UM@1@A" = dso_local global <{ [8 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?o@n3@@3HA", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?m3@n3@@3UM@1@A", i8 0, i64 24, i1 false)
  store i32 5, ptr @"?m3@n3@@3UM@1@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?m3@n3@@3UM@1@A", i64 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi ptr [ @"?o@n3@@3HA", %L1 ], [ null, %L2 ]
  store ptr %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr @"?m3@n3@@3UM@1@A", i64 16
  %t3 = load i32, ptr @"?o@n3@@3HA", align 4
  store i32 %t3, ptr %t2, align 4
  ret void
}

@"?m3@n3@@3UM@1@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?m4@n3@@3PAUM@1@A", i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?m4@n3@@3PAUM@1@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?m4@n3@@3PAUM@1@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?m4@n3@@3PAUM@1@A", i64 8
  store ptr @"?o@n3@@3HA", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?m4@n3@@3PAUM@1@A", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 24, i1 false)
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load i32, ptr @"?o@n3@@3HA", align 4
  store i32 %t4, ptr %t3, align 4
  ret void
}

@"?m4@n3@@3PAUM@1@A" = dso_local global [48 x i8] zeroinitializer, align 16

@"?pp@n3@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?o@n3@@3HA" }>, align 8

@"?dd@n3@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\F8?", align 8

@"?said@n4@@3IA" = internal global i32 0, align 4

@"?o@n4@@3HA" = dso_local global i32 5, align 4

@"?f@n4@@3HA" = dso_local global [4 x i8] c"\FB*\00\00", align 4

@"?said@n5@@3IA" = internal global i32 0, align 4

@"?o@n5@@3HA" = dso_local global i32 5, align 4

@"?L@n5@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?f@n5@@3HA" = dso_local global [4 x i8] c"\FB*\00\00", align 4

@"?said@n6@@3IA" = internal global i32 0, align 4

@"?o@n6@@3HA" = dso_local global i32 5, align 4

@"?f@n6@@3HA" = dso_local global [4 x i8] c"\F3U\00\00", align 4

@"?said@n7@@3IA" = internal global i32 0, align 4

define internal void @"global.init.6"() {
L0:
  %t0 = call i32 @"?f@n7@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?k@n7@@3HA", align 4
  ret void
}

@"?k@n7@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?said@n8@@3IA" = internal global i32 0, align 4

define linkonce_odr dso_local void @"??__E??$s@H@S@n8@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n8@@YAHH@Z"(i32 104)
  store i32 %t0, ptr @"??$s@H@S@n8@@2HA", align 4
  ret void
}

$"??__E??$s@H@S@n8@@2HA@@YAXXZ" = comdat any

$"??$s@H@S@n8@@2HA" = comdat any

@"??$s@H@S@n8@@2HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal void @"global.init.10"() {
L0:
  %t0 = call i32 @"?f@n8@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?k@n8@@3HA", align 4
  ret void
}

@"?k@n8@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?said@n9@@3IA" = internal global i32 0, align 4

define linkonce_odr dso_local void @"??__E??$s@H@S@n9@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n9@@YAHH@Z"(i32 104)
  store i32 %t0, ptr @"??$s@H@S@n9@@2HB", align 4
  ret void
}

$"??__E??$s@H@S@n9@@2HB@@YAXXZ" = comdat any

$"??$s@H@S@n9@@2HB" = comdat any

@"??$s@H@S@n9@@2HB" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??$s@D@S@n9@@2HB" = comdat any

@"??$s@D@S@n9@@2HB" = weak_odr dso_local constant [4 x i8] c"i\00\00\00", comdat, align 4

define linkonce_odr dso_local void @"??__E??$t@D@S@n9@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n9@@YAHH@Z"(i32 3)
  store i32 %t0, ptr @"??$t@D@S@n9@@2HA", align 4
  ret void
}

$"??__E??$t@D@S@n9@@2HA@@YAXXZ" = comdat any

$"??$t@D@S@n9@@2HA" = comdat any

@"??$t@D@S@n9@@2HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??$u@H@S@n9@@2HB" = comdat any

@"??$u@H@S@n9@@2HB" = weak_odr dso_local constant [4 x i8] c"\06\00\00\00", comdat, align 4

define internal void @"global.init.13"() {
L0:
  %t0 = call i32 @"?f@n9@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?k@n9@@3HA", align 4
  ret void
}

@"?k@n9@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.41.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.41.0.guard")
  %t4 = load atomic i32, ptr @"static.41.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v41 = getelementptr inbounds i8, ptr @"static.41.0", i64 0
  %t6 = call i32 @"?ic@n0@@YAHXZ"()
  %t7 = icmp eq i32 %t6, 1
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load i32, ptr @"?o@n0@@3HA", align 4
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ %t8, %L4 ], [ 3, %L5 ]
  %t10 = add nsw i32 %t9, 80
  store i32 %t10, ptr %v41, align 4
  call void @_Init_thread_footer(ptr @"static.41.0.guard")
  br label %L3
L3:
  %t11 = load i32, ptr @"static.41.0", align 4
  %t12 = load i32, ptr @"?f@n0@@3HA", align 4
  %t13 = load i32, ptr @"?e@n0@@3HA", align 4
  %t14 = load i32, ptr @"?d@n0@@3HA", align 4
  %t15 = load i32, ptr @"?c@n0@@3HA", align 4
  %t16 = load i32, ptr @"?b@n0@@3HA", align 4
  %t17 = load i32, ptr @"?a@n0@@3HA", align 4
  %t18 = call i32 @"??$printf@HHHHHHH@n0@@YAHPEBDHHHHHHH@Z"(ptr @.str.0, i32 %t17, i32 %t16, i32 %t15, i32 %t14, i32 %t13, i32 %t12, i32 %t11)
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.75.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.75.1.guard")
  %t4 = load atomic i32, ptr @"static.75.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v75 = getelementptr inbounds i8, ptr @"static.75.1", i64 0
  %t6 = call i32 @"?ic@n1@@YAHXZ"()
  %t7 = icmp eq i32 %t6, 1
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = load i32, ptr @"?o@n1@@3HA", align 4
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ %t8, %L4 ], [ 3, %L5 ]
  %t10 = add nsw i32 %t9, 11
  store i32 %t10, ptr %v75, align 4
  call void @_Init_thread_footer(ptr @"static.75.1.guard")
  br label %L3
L3:
  %t11 = load i32, ptr @"static.75.1", align 4
  %t12 = load i32, ptr @"?f@n1@@3HA", align 4
  %t13 = load i32, ptr @"?e@n1@@3HA", align 4
  %t14 = load i32, ptr @"?d@n1@@3HA", align 4
  %t15 = load i32, ptr @"?c@n1@@3HA", align 4
  %t16 = load i32, ptr @"?b@n1@@3HA", align 4
  %t17 = load i32, ptr @"?a@n1@@3HA", align 4
  %t18 = call i32 @"??$printf@HHHHHHH@n1@@YAHPEBDHHHHHHH@Z"(ptr @.str.0, i32 %t17, i32 %t16, i32 %t15, i32 %t14, i32 %t13, i32 %t12, i32 %t11)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?f@n2@@3HA", align 4
  %t1 = load i32, ptr @"?e@n2@@3HA", align 4
  %t2 = load i32, ptr @"?d@n2@@3HA", align 4
  %t3 = load i32, ptr @"?c@n2@@3HA", align 4
  %t4 = load i32, ptr @"?b@n2@@3HA", align 4
  %t5 = load i32, ptr @"?a@n2@@3HA", align 4
  %t6 = call i32 @"??$printf@HHHHHH@n2@@YAHPEBDHHHHHH@Z"(ptr @.str.1, i32 %t5, i32 %t4, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.135.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.135.2.guard")
  %t4 = load atomic i32, ptr @"static.135.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v135 = getelementptr inbounds i8, ptr @"static.135.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v135, i8 0, i64 24, i1 false)
  %t6 = call i32 @"?pick@n3@@YAH_NH@Z"(i1 zeroext false, i32 1)
  store i32 %t6, ptr %v135, align 4
  %t7 = getelementptr inbounds i8, ptr %v135, i64 8
  store ptr @"?o@n3@@3HA", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %v135, i64 16
  %t9 = load i32, ptr @"?o@n3@@3HA", align 4
  store i32 %t9, ptr %t8, align 4
  call void @_Init_thread_footer(ptr @"static.135.2.guard")
  br label %L3
L3:
  %t10 = load atomic i32, ptr @"static.136.3.guard" unordered, align 4
  %t11 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp sgt i32 %t10, %t12
  br i1 %t13, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.136.3.guard")
  %t14 = load atomic i32, ptr @"static.136.3.guard" unordered, align 4
  %t15 = icmp eq i32 %t14, -1
  br i1 %t15, label %L5, label %L6
L5:
  %v136 = getelementptr inbounds i8, ptr @"static.136.3", i64 0
  %t16 = call i32 @"?pick@n3@@YAH_NH@Z"(i1 zeroext false, i32 2)
  %t17 = load i32, ptr @"?o@n3@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v136, align 4
  call void @_Init_thread_footer(ptr @"static.136.3.guard")
  br label %L6
L6:
  %t19 = load i32, ptr @"static.136.3", align 4
  %t20 = load i32, ptr @"static.135.2", align 4
  %t21 = load double, ptr @"?dd@n3@@3NA", align 8
  %t22 = load ptr, ptr @"?pp@n3@@3PEAHEA", align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 24
  %t26 = getelementptr inbounds i8, ptr @"?m4@n3@@3PAUM@1@A", i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  %t28 = load ptr, ptr %t27, align 8
  %t29 = icmp eq ptr %t28, null
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 24
  %t32 = getelementptr inbounds i8, ptr @"?m4@n3@@3PAUM@1@A", i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 16
  %t34 = load i32, ptr %t33, align 4
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 24
  %t37 = getelementptr inbounds i8, ptr @"?m4@n3@@3PAUM@1@A", i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr @"?m3@n3@@3UM@1@A", i64 16
  %t40 = load i32, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr @"?m3@n3@@3UM@1@A", i64 8
  %t42 = load ptr, ptr %t41, align 8
  %t43 = icmp ne ptr %t42, null
  %t44 = load i32, ptr @"?m3@n3@@3UM@1@A", align 4
  %t45 = load i32, ptr @"?m2@n3@@3UM@1@A", align 4
  %t46 = load i32, ptr @"?m1@n3@@3UM@1@A", align 4
  %t47 = call i32 @"??$printf@HHH_NHHH_NHNHH@n3@@YAHPEBDHHH_NHHH1HNHH@Z"(ptr @.str.2, i32 %t46, i32 %t45, i32 %t44, i1 zeroext %t43, i32 %t40, i32 %t38, i32 %t34, i1 zeroext %t29, i32 %t23, double %t21, i32 %t20, i32 %t19)
  ret i32 0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?f@n4@@3HA", align 4
  %t1 = call i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr @.str.3, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?f@n5@@3HA", align 4
  %t1 = call i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr @.str.3, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?f@n6@@3HA", align 4
  %t1 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.3, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?f@n7@@YAHH@Z"(i32 %a0) {
L0:
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v189, align 4
  %t0 = load i32, ptr %v189, align 4
  %t1 = call i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr @.str.4, i32 %t0)
  %t2 = load i32, ptr %v189, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?f@n8@@YAHH@Z"(i32 %a0) {
L0:
  %v209 = alloca i32, align 4
  store i32 %a0, ptr %v209, align 4
  %t0 = load i32, ptr %v209, align 4
  %t1 = call i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr @.str.4, i32 %t0)
  %t2 = load i32, ptr %v209, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$s@D@S@n8@@2HA", align 4
  %t1 = call i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr @.str.3, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?f@n9@@YAHH@Z"(i32 %a0) {
L0:
  %v233 = alloca i32, align 4
  store i32 %a0, ptr %v233, align 4
  %t0 = load i32, ptr %v233, align 4
  %t1 = call i32 @"??$printf@H@n9@@YAHPEBDH@Z"(ptr @.str.4, i32 %t0)
  %t2 = load i32, ptr %v233, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$t@D@S@n9@@2HA", align 4
  %t1 = call i32 @"??$printf@HHH@n9@@YAHPEBDHHH@Z"(ptr @.str.5, i32 105, i32 %t0, i32 6)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v257 = alloca i32, align 4
  store i32 7, ptr %v257, align 4
  %t0 = load i32, ptr %v257, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v257, align 4
  %t4 = load i32, ptr %v257, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v257, align 4
  %t8 = load i32, ptr %v257, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v257, align 4
  %t12 = load i32, ptr %v257, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v257, align 4
  %t16 = load i32, ptr %v257, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v257, align 4
  %t20 = load i32, ptr %v257, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v257, align 4
  %t24 = load i32, ptr %v257, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n3@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v257, align 4
  %t28 = load i32, ptr %v257, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n3@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v257, align 4
  %t32 = load i32, ptr %v257, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n4@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v257, align 4
  %t36 = load i32, ptr %v257, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n4@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v257, align 4
  %t40 = load i32, ptr %v257, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n5@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v257, align 4
  %t44 = load i32, ptr %v257, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n5@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v257, align 4
  %t48 = load i32, ptr %v257, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n6@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v257, align 4
  %t52 = load i32, ptr %v257, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?said@n6@@3IA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v257, align 4
  %t56 = load i32, ptr %v257, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n7@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v257, align 4
  %t60 = load i32, ptr %v257, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?said@n7@@3IA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v257, align 4
  %t64 = load i32, ptr %v257, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n8@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v257, align 4
  %t68 = load i32, ptr %v257, align 4
  %t69 = mul i32 %t68, 31
  %t70 = load i32, ptr @"?said@n8@@3IA", align 4
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v257, align 4
  %t72 = load i32, ptr %v257, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n9@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v257, align 4
  %t76 = load i32, ptr %v257, align 4
  %t77 = mul i32 %t76, 31
  %t78 = load i32, ptr @"?said@n9@@3IA", align 4
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v257, align 4
  %t80 = load i32, ptr %v257, align 4
  ret i32 %t80
}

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

define linkonce_odr dso_local i32 @"?sum@S@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?sum@S@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pick@n3@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) comdat {
L0:
  %v120 = alloca i8, align 1
  %v121 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v120, align 1
  store i32 %a1, ptr %v121, align 4
  %t1 = load i8, ptr %v120, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v121, align 4
  br label %L3
L2:
  %t4 = load i32, ptr %v121, align 4
  %t5 = add nsw i32 %t4, 1000
  br label %L3
L3:
  %t6 = phi i32 [ %t3, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

$"?pick@n3@@YAH_NH@Z" = comdat any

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

define linkonce_odr dso_local i32 @"??$printf@HHHHHHH@n0@@YAHPEBDHHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  %v260 = alloca i32, align 4
  %v261 = alloca i32, align 4
  %v262 = alloca i32, align 4
  %v263 = alloca i32, align 4
  %v264 = alloca i32, align 4
  %v265 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v259, align 4
  store i32 %a2, ptr %v260, align 4
  store i32 %a3, ptr %v261, align 4
  store i32 %a4, ptr %v262, align 4
  store i32 %a5, ptr %v263, align 4
  store i32 %a6, ptr %v264, align 4
  store i32 %a7, ptr %v265, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v17, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v17, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v260, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v261, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v262, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v263, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v264, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr %v265, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t14)
  ret i32 0
}

$"??$printf@HHHHHHH@n0@@YAHPEBDHHHHHHH@Z" = comdat any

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

define linkonce_odr dso_local i32 @"??$printf@HHHHHHH@n1@@YAHPEBDHHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  %v260 = alloca i32, align 4
  %v261 = alloca i32, align 4
  %v262 = alloca i32, align 4
  %v263 = alloca i32, align 4
  %v264 = alloca i32, align 4
  %v265 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 %a1, ptr %v259, align 4
  store i32 %a2, ptr %v260, align 4
  store i32 %a3, ptr %v261, align 4
  store i32 %a4, ptr %v262, align 4
  store i32 %a5, ptr %v263, align 4
  store i32 %a6, ptr %v264, align 4
  store i32 %a7, ptr %v265, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v48, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v48, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v260, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v261, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v262, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v263, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v264, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr %v265, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t14)
  ret i32 0
}

$"??$printf@HHHHHHH@n1@@YAHPEBDHHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHH@n2@@YAHPEBDHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6) comdat {
L0:
  %v82 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  %v260 = alloca i32, align 4
  %v261 = alloca i32, align 4
  %v262 = alloca i32, align 4
  %v263 = alloca i32, align 4
  %v264 = alloca i32, align 4
  store ptr %a0, ptr %v82, align 8
  store i32 %a1, ptr %v259, align 4
  store i32 %a2, ptr %v260, align 4
  store i32 %a3, ptr %v261, align 4
  store i32 %a4, ptr %v262, align 4
  store i32 %a5, ptr %v263, align 4
  store i32 %a6, ptr %v264, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v82, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v82, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v260, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v261, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v262, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v263, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v264, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t13)
  ret i32 0
}

$"??$printf@HHHHHH@n2@@YAHPEBDHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHH_NHHH_NHNHH@n3@@YAHPEBDHHH_NHHH1HNHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i1 zeroext %a4, i32 %a5, i32 %a6, i32 %a7, i1 zeroext %a8, i32 %a9, double %a10, i32 %a11, i32 %a12) comdat {
L0:
  %v115 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  %v260 = alloca i32, align 4
  %v261 = alloca i32, align 4
  %v262 = alloca i8, align 1
  %v263 = alloca i32, align 4
  %v264 = alloca i32, align 4
  %v265 = alloca i32, align 4
  %v266 = alloca i8, align 1
  %v267 = alloca i32, align 4
  %v268 = alloca double, align 8
  %v269 = alloca i32, align 4
  %v270 = alloca i32, align 4
  store ptr %a0, ptr %v115, align 8
  store i32 %a1, ptr %v259, align 4
  store i32 %a2, ptr %v260, align 4
  store i32 %a3, ptr %v261, align 4
  %t0 = zext i1 %a4 to i8
  store i8 %t0, ptr %v262, align 1
  store i32 %a5, ptr %v263, align 4
  store i32 %a6, ptr %v264, align 4
  store i32 %a7, ptr %v265, align 4
  %t1 = zext i1 %a8 to i8
  store i8 %t1, ptr %v266, align 1
  store i32 %a9, ptr %v267, align 4
  store double %a10, ptr %v268, align 8
  store i32 %a11, ptr %v269, align 4
  store i32 %a12, ptr %v270, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v115, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v115, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v115, align 8
  %t8 = load i8, ptr %t6, align 1
  %t9 = sext i8 %t8 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t9)
  br label %L1
L3:
  %t10 = load i32, ptr %v259, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v260, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v261, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr %v262, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t15)
  %t16 = load i32, ptr %v263, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t16)
  %t17 = load i32, ptr %v264, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t17)
  %t18 = load i32, ptr %v265, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v266, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t21)
  %t22 = load i32, ptr %v267, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t22)
  %t23 = load double, ptr %v268, align 8
  %t24 = fptosi double %t23 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t24)
  %t25 = load i32, ptr %v269, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t25)
  %t26 = load i32, ptr %v270, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t26)
  ret i32 0
}

$"??$printf@HHH_NHHH_NHNHH@n3@@YAHPEBDHHH_NHHH1HNHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v259, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v142, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v142, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n4@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v156 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %a0, ptr %v156, align 8
  store i32 %a1, ptr %v259, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v156, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v156, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v156, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n5@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v171 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %a0, ptr %v171, align 8
  store i32 %a1, ptr %v259, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v171, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v171, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v171, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n6@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v185 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %a0, ptr %v185, align 8
  store i32 %a1, ptr %v259, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v185, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v185, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v185, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n7@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v205 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %a0, ptr %v205, align 8
  store i32 %a1, ptr %v259, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v205, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v205, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v205, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n8@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n9@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v229 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %a0, ptr %v229, align 8
  store i32 %a1, ptr %v259, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v229, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v229, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v229, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n9@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n9@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHH@n9@@YAHPEBDHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v229 = alloca ptr, align 8
  %v259 = alloca i32, align 4
  %v260 = alloca i32, align 4
  %v261 = alloca i32, align 4
  store ptr %a0, ptr %v229, align 8
  store i32 %a1, ptr %v259, align 4
  store i32 %a2, ptr %v260, align 4
  store i32 %a3, ptr %v261, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v229, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v229, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v229, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v259, align 4
  call void @"?say@n9@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v260, align 4
  call void @"?say@n9@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v261, align 4
  call void @"?say@n9@@YAXH@Z"(i32 %t10)
  ret i32 0
}

$"??$printf@HHH@n9@@YAHPEBDHHH@Z" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v14, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v45, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v79, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define internal void @"?say@n3@@YAXH@Z"(i32 %a0) {
L0:
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v112, align 4
  %t0 = load i32, ptr @"?said@n3@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v112, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n3@@3IA", align 4
  ret void
}

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v139 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v139, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v153 = alloca i32, align 4
  store i32 %a0, ptr %v153, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v153, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v168 = alloca i32, align 4
  store i32 %a0, ptr %v168, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v168, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define internal void @"?say@n7@@YAXH@Z"(i32 %a0) {
L0:
  %v182 = alloca i32, align 4
  store i32 %a0, ptr %v182, align 4
  %t0 = load i32, ptr @"?said@n7@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v182, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n7@@3IA", align 4
  ret void
}

define internal void @"?say@n8@@YAXH@Z"(i32 %a0) {
L0:
  %v202 = alloca i32, align 4
  store i32 %a0, ptr %v202, align 4
  %t0 = load i32, ptr @"?said@n8@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v202, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n8@@3IA", align 4
  ret void
}

define internal void @"?say@n9@@YAXH@Z"(i32 %a0) {
L0:
  %v226 = alloca i32, align 4
  store i32 %a0, ptr %v226, align 4
  %t0 = load i32, ptr @"?said@n9@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v226, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n9@@3IA", align 4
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
  call void @"global.init.6"()
  call void @"global.init.10"()
  call void @"global.init.13"()
  ret void
}

@llvm.global_ctors = appending global [8 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?q@S@n7@@2HA@@YAXXZ", ptr @"?q@S@n7@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E??$s@H@S@n7@@2HA@@YAXXZ", ptr @"??$s@H@S@n7@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?q@S@n8@@2HA@@YAXXZ", ptr @"?q@S@n8@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E??$s@H@S@n8@@2HA@@YAXXZ", ptr @"??$s@H@S@n8@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E??$s@D@S@n8@@2HA@@YAXXZ", ptr @"??$s@D@S@n8@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E??$s@H@S@n9@@2HB@@YAXXZ", ptr @"??$s@H@S@n9@@2HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E??$t@D@S@n9@@2HA@@YAXXZ", ptr @"??$t@D@S@n9@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [7 x ptr] [ptr @"?q@S@n7@@2HA", ptr @"??$s@H@S@n7@@2HA", ptr @"?q@S@n8@@2HA", ptr @"??$s@H@S@n8@@2HA", ptr @"??$s@D@S@n8@@2HA", ptr @"??$s@H@S@n9@@2HB", ptr @"??$t@D@S@n9@@2HA"], section "llvm.metadata"

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [22 x i8] c"%d %d %d %d %d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [19 x i8] c"%d %d %d %d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [37 x i8] c"%d %d %d %d %d %d %d %d %d %g %d %d\0A\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"f%d \00", align 1

@.str.5 = private unnamed_addr constant [9 x i8] c"%d %d %d\00", align 1

define linkonce_odr dso_local void @"??__E?q@S@n7@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n7@@YAHH@Z"(i32 70)
  store i32 %t0, ptr @"?q@S@n7@@2HA", align 4
  ret void
}

$"??__E?q@S@n7@@2HA@@YAXXZ" = comdat any

$"?q@S@n7@@2HA" = comdat any

@"?q@S@n7@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E??$s@H@S@n7@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n7@@YAHH@Z"(i32 104)
  store i32 %t0, ptr @"??$s@H@S@n7@@2HA", align 4
  ret void
}

$"??__E??$s@H@S@n7@@2HA@@YAXXZ" = comdat any

$"??$s@H@S@n7@@2HA" = comdat any

@"??$s@H@S@n7@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?q@S@n8@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n8@@YAHH@Z"(i32 70)
  store i32 %t0, ptr @"?q@S@n8@@2HA", align 4
  ret void
}

$"??__E?q@S@n8@@2HA@@YAXXZ" = comdat any

$"?q@S@n8@@2HA" = comdat any

@"?q@S@n8@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E??$s@D@S@n8@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n8@@YAHH@Z"(i32 105)
  store i32 %t0, ptr @"??$s@D@S@n8@@2HA", align 4
  ret void
}

$"??__E??$s@D@S@n8@@2HA@@YAXXZ" = comdat any

$"??$s@D@S@n8@@2HA" = comdat any

@"??$s@D@S@n8@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"static.41.0" = internal global i32 0, align 4

@"static.41.0.guard" = internal global i32 0, align 4

@"static.75.1" = internal global i32 0, align 4

@"static.75.1.guard" = internal global i32 0, align 4

@"static.135.2" = internal global [24 x i8] zeroinitializer, align 8

@"static.135.2.guard" = internal global i32 0, align 4

@"static.136.3" = internal global i32 0, align 4

@"static.136.3.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

