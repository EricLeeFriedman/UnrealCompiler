target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@n0@@3HA" = dso_local global i32 2, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = load i32, ptr @"?n@n0@@3HA", align 4
  %t1 = sitofp i32 %t0 to double
  %t2 = fmul double %t1, 0x4004000000000000
  store double %t2, ptr @"?x@n0@@3NB", align 8
  ret void
}

@"?x@n0@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call double @"?f@n1@@YANXZ"()
  store double %t0, ptr @"?x@n1@@3NB", align 8
  ret void
}

@"?x@n1@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call double @"?f@n1@@YANXZ"()
  %t1 = fptrunc double %t0 to float
  %t2 = sitofp i32 2 to float
  %t3 = fmul float %t1, %t2
  store float %t3, ptr @"?y@n1@@3MB", align 4
  ret void
}

@"?y@n1@@3MB" = internal global [4 x i8] zeroinitializer, align 4

@"?g@n2@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"?f@n2@@YAPEAHXZ"()
  store ptr %t0, ptr @"?p@n2@@3QEAHEA", align 8
  ret void
}

@"?p@n2@@3QEAHEA" = internal global [8 x i8] zeroinitializer, align 8

@"?names@n2@@3PAPEBDA" = dso_local global <{ ptr, ptr }> <{ ptr @.str.0, ptr @.str.1 }>, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?names@n2@@3PAPEBDA", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr @"?q@n2@@3QEBDEB", align 8
  ret void
}

@"?q@n2@@3QEBDEB" = internal global [8 x i8] zeroinitializer, align 8

@"?g@n3@@3HA" = dso_local global i32 4, align 4

@"?q@n3@@3AEBQEAHEB" = dso_local constant ptr @"?a@n3@@3QEAHEA", align 8

@"?s@n4@@3US@1@A" = dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"?p@n4@@3QEAHEA" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@n4@@3US@1@A", i64 4) }>, align 8

define internal void @"global.init.5"() {
L0:
  %t0 = load ptr, ptr @"?p@n4@@3QEAHEA", align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr @"?e@n4@@3QEAHEA", align 8
  ret void
}

@"?e@n4@@3QEAHEA" = internal global [8 x i8] zeroinitializer, align 8

@"?pp@n4@@3PEBQEBHEB" = dso_local global ptr null, align 8

define internal void @"global.init.6"() {
L0:
  %t0 = sitofp i32 2 to double
  %t1 = call double @"?ext@n5@@YANN@Z"(double %t0)
  store double %t1, ptr @"?k@n5@@3NB", align 8
  ret void
}

@"?k@n5@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  %t0 = call i32 @"?g@n6@@YA?AW4E@1@XZ"()
  store i32 %t0, ptr @"?e@n6@@3W4E@1@B", align 4
  ret void
}

@"?e@n6@@3W4E@1@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.8"() {
L0:
  %t0 = call i32 @"?g@n6@@YA?AW4E@1@XZ"()
  %t1 = icmp eq i32 %t0, 1
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr @"?b@n6@@3_NB", align 1
  ret void
}

@"?b@n6@@3_NB" = internal global [1 x i8] zeroinitializer, align 1

@"?pe@n6@@3PEBW4E@1@EB" = dso_local global <{ ptr }> <{ ptr @"?e@n6@@3W4E@1@B" }>, align 8

@"?pb@n6@@3PEB_NEB" = dso_local global <{ ptr }> <{ ptr @"?b@n6@@3_NB" }>, align 8

@"?calls@n7@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.9"() {
L0:
  %t0 = call double @"?now@n7@@YANXZ"()
  store double %t0, ptr @"?x@n7@@3NB", align 8
  ret void
}

@"?x@n7@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.10"() {
L0:
  %t0 = call double @"?now@n7@@YANXZ"()
  %t1 = fptrunc double %t0 to float
  store float %t1, ptr @"?y@n7@@3MB", align 4
  ret void
}

@"?y@n7@@3MB" = internal global [4 x i8] zeroinitializer, align 4

@"?calls@n8@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.11"() {
L0:
  %t0 = call double @"?now@n8@@YANXZ"()
  store double %t0, ptr @"?s@T@n8@@2NB", align 8
  ret void
}

@"?s@T@n8@@2NB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.12"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?q@n8@@3QBNB", i8 0, i64 16, i1 false)
  %t0 = call double @"?now@n8@@YANXZ"()
  store double %t0, ptr @"?q@n8@@3QBNB", align 8
  %t1 = getelementptr inbounds i8, ptr @"?q@n8@@3QBNB", i64 8
  %t2 = sitofp i32 1 to double
  store double %t2, ptr %t1, align 8
  ret void
}

@"?q@n8@@3QBNB" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.13"() {
L0:
  %t0 = call double @"?now@n8@@YANXZ"()
  %t1 = fptrunc double %t0 to float
  store float %t1, ptr @"?z@A@n8@@3MB", align 4
  ret void
}

@"?z@A@n8@@3MB" = internal global [4 x i8] zeroinitializer, align 4

@"?c@n9@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.14"() {
L0:
  %t0 = call i32 @"?f@n9@@YAHXZ"()
  store i32 %t0, ptr @"?a@n9@@3HB", align 4
  ret void
}

@"?a@n9@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.15"() {
L0:
  %t0 = call i32 @"?f@n9@@YAHXZ"()
  store i32 %t0, ptr @"?b@n9@@3HB", align 4
  ret void
}

@"?b@n9@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.16"() {
L0:
  %t0 = call double @"?g@n9@@YANXZ"()
  store double %t0, ptr @"?d@n9@@3NB", align 8
  ret void
}

@"?d@n9@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.17"() {
L0:
  %t0 = call double @"?g@n9@@YANXZ"()
  store double %t0, ptr @"?e@n9@@3NB", align 8
  ret void
}

@"?e@n9@@3NB" = internal global [8 x i8] zeroinitializer, align 8

@"?m@n9@@3MB" = internal constant [4 x i8] c"\00\00\00\00", align 4

@"?c@n10@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.18"() {
L0:
  %t0 = load i32, ptr @"?c@n10@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  store i32 %t1, ptr @"?x1@n10@@3HA", align 4
  ret void
}

@"?x1@n10@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.19"() {
L0:
  %t0 = call double @"?g@n10@@YANXZ"()
  store double %t0, ptr @"?d@n10@@3NB", align 8
  ret void
}

@"?d@n10@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.20"() {
L0:
  %t0 = load i32, ptr @"?c@n10@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  store i32 %t1, ptr @"?x2@n10@@3HA", align 4
  ret void
}

@"?x2@n10@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?c@n11@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.21"() {
L0:
  %t0 = call double @"?g@n11@@YANXZ"()
  store double %t0, ptr @"?d@N@n11@@3NB", align 8
  ret void
}

@"?d@N@n11@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.22"() {
L0:
  %t0 = call double @"?g@n11@@YANXZ"()
  store double %t0, ptr @"?e@?A0x74C3D617@N@n11@@3NB", align 8
  ret void
}

@"?e@?A0x74C3D617@N@n11@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.23"() {
L0:
  %t0 = call double @"?sq@n12@@YANN@Z"(double 0x4008000000000000)
  store double %t0, ptr @"?a@n12@@3NB", align 8
  ret void
}

@"?a@n12@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.24"() {
L0:
  %t0 = load double, ptr @"?a@n12@@3NB", align 8
  %t1 = fdiv double 0x3FF0000000000000, %t0
  store double %t1, ptr @"?b@n12@@3NB", align 8
  ret void
}

@"?b@n12@@3NB" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.25"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?t@n12@@3QBMB", i8 0, i64 8, i1 false)
  %t0 = load double, ptr @"?a@n12@@3NB", align 8
  %t1 = fptrunc double %t0 to float
  store float %t1, ptr @"?t@n12@@3QBMB", align 4
  %t2 = getelementptr inbounds i8, ptr @"?t@n12@@3QBMB", i64 4
  %t3 = sitofp i32 2 to float
  store float %t3, ptr %t2, align 4
  ret void
}

@"?t@n12@@3QBMB" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.26"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?t@n12@@3QBMB", i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = load double, ptr @"?a@n12@@3NB", align 8
  %t5 = fpext float %t3 to double
  %t6 = fadd double %t5, %t4
  store double %t6, ptr @"?w@n12@@3NB", align 8
  ret void
}

@"?w@n12@@3NB" = internal global [8 x i8] zeroinitializer, align 8

@"?c@n13@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.27"() {
L0:
  %t0 = call double @"?g@n13@@YANXZ"()
  store double %t0, ptr @"?d@n13@@3NB", align 8
  ret void
}

@"?d@n13@@3NB" = internal global [8 x i8] zeroinitializer, align 8

@"?t1@n14@@3UT@1@A" = dso_local global [16 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?t2@n14@@3UT@1@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?t1@n14@@3UT@1@A" }>, align 8

define internal void @"global.init.28"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?t2@n14@@3UT@1@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr @"?second@n14@@3QEAUT@1@EA", align 8
  ret void
}

@"?second@n14@@3QEAUT@1@EA" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.29"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?t2@n14@@3UT@1@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr @"?third@n14@@3QEBUT@1@EB", align 8
  ret void
}

@"?third@n14@@3QEBUT@1@EB" = internal global [8 x i8] zeroinitializer, align 8

@"?arr@n14@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 4

@"?mid@n14@@3QEAHEA" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?arr@n14@@3PAHA", i64 8) }>, align 8

@"?beg@n14@@3QEAHEA" = internal constant <{ ptr }> <{ ptr @"?arr@n14@@3PAHA" }>, align 8

@"?last@n14@@3QEBHEB" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?arr@n14@@3PAHA", i64 12) }>, align 8

@"?vp@n14@@3QEAXEA" = internal constant <{ ptr }> <{ ptr @"?arr@n14@@3PAHA" }>, align 8

define internal void @"global.init.30"() {
L0:
  %t0 = load ptr, ptr @"?vp@n14@@3QEAXEA", align 8
  store ptr %t0, ptr @"?fromv@n14@@3QEAHEA", align 8
  ret void
}

@"?fromv@n14@@3QEAHEA" = internal global [8 x i8] zeroinitializer, align 8

@"?c@n15@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.31"() {
L0:
  %t0 = call double @"?g@n15@@YANXZ"()
  store double %t0, ptr @"?d@n15@@3NB", align 8
  ret void
}

@"?d@n15@@3NB" = internal global [8 x i8] zeroinitializer, align 8

@"?cv@n16@@3HD" = dso_local constant i32 5, align 4

@"?cf@n16@@3MD" = dso_local constant float 0x4004000000000000, align 4

@"?r@n16@@3AEDHED" = dso_local constant ptr @"?cv@n16@@3HD", align 8

@"?n@Reg@n17@@2HA" = dso_local global i32 0, align 4

define internal void @"global.init.32"() {
L0:
  %t0 = call ptr @"??0Reg@n17@@QEAA@XZ"(ptr @"?a@n17@@3UReg@1@B")
  ret void
}

@"?a@n17@@3UReg@1@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.33"() {
L0:
  %t0 = load i32, ptr @"?a@n17@@3UReg@1@B", align 4
  store i32 %t0, ptr @"?ida@n17@@3HB", align 4
  ret void
}

@"?ida@n17@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.34"() {
L0:
  %t0 = call ptr @"??0Reg@n17@@QEAA@XZ"(ptr @"?b@n17@@3UReg@1@B")
  ret void
}

@"?b@n17@@3UReg@1@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.35"() {
L0:
  %t0 = load i32, ptr @"?b@n17@@3UReg@1@B", align 4
  %t1 = sitofp i32 %t0 to float
  store float %t1, ptr @"?idb@n17@@3MB", align 4
  ret void
}

@"?idb@n17@@3MB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.36"() {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = load i32, ptr @"?ida@n17@@3HB", align 4
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %t0, align 4
  store ptr %t0, ptr @"?pid@n17@@3QEAHEA", align 8
  ret void
}

@"?pid@n17@@3QEAHEA" = internal global [8 x i8] zeroinitializer, align 8

@"?Tab@n18@@3QBMB" = internal constant [8 x i8] c"\DB\0FI@\DB\0F\C9@", align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  store i32 5, ptr @"?n@n0@@3HA", align 4
  %t0 = load double, ptr @"?x@n0@@3NB", align 8
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local double @"?f@n1@@YANXZ"() {
L0:
  ret double 0x4004000000000000
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?x@n1@@3NB", align 8
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  %t4 = load float, ptr @"?y@n1@@3MB", align 4
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local ptr @"?f@n2@@YAPEAHXZ"() {
L0:
  ret ptr @"?g@n2@@3HA"
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  store i32 3, ptr @"?g@n2@@3HA", align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?names@n2@@3PAPEBDA", i64 %t1
  store ptr @.str.2, ptr %t2, align 8
  %t3 = load ptr, ptr @"?p@n2@@3QEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr @"?q@n2@@3QEBDEB", align 8
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?q@n3@@3AEBQEAHEB", align 8
  %t1 = icmp eq ptr %t0, @"?a@n3@@3QEAHEA"
  %t2 = load ptr, ptr @"?q@n3@@3AEBQEAHEB", align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = zext i1 %t1 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@n4@@3QEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?e@n4@@3QEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?s@n4@@3US@1@A", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr @"?pp@n4@@3PEBQEBHEB", align 8
  %t8 = icmp eq ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local double @"?ext@n5@@YANN@Z"(double %a0) {
L0:
  %v49 = alloca double, align 8
  store double %a0, ptr %v49, align 8
  %t0 = load double, ptr %v49, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  ret double %t2
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?k@n5@@3NB", align 8
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  %t4 = sitofp i32 180 to double
  %t5 = fdiv double 0x400921F9F01B866E, %t4
  %t6 = sitofp i32 10000 to double
  %t7 = fmul double %t5, %t6
  %t8 = fptosi double %t7 to i32
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

define dso_local i32 @"?g@n6@@YA?AW4E@1@XZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n6@@3W4E@1@B", align 4
  %t1 = load i8, ptr @"?b@n6@@3_NB", align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t0, %t4
  %t6 = load ptr, ptr @"?pe@n6@@3PEBW4E@1@EB", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr @"?pb@n6@@3PEB_NEB", align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define dso_local double @"?now@n7@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@n7@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@n7@@3HA", align 4
  %t2 = load i32, ptr @"?calls@n7@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?x@n7@@3NB", align 8
  %t1 = load double, ptr @"?x@n7@@3NB", align 8
  %t2 = fadd double %t0, %t1
  %t3 = load double, ptr @"?x@n7@@3NB", align 8
  %t4 = fadd double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = load float, ptr @"?y@n7@@3MB", align 4
  %t8 = fptosi float %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?calls@n7@@3HA", align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local double @"?now@n8@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@n8@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@n8@@3HA", align 4
  %t2 = load i32, ptr @"?calls@n8@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?s@T@n8@@2NB", align 8
  %t1 = sitofp i32 10 to double
  %t2 = fmul double %t0, %t1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr @"?q@n8@@3QBNB", i64 %t4
  %t6 = load double, ptr %t5, align 8
  %t7 = sitofp i32 100 to double
  %t8 = fmul double %t6, %t7
  %t9 = fadd double %t2, %t8
  %t10 = load float, ptr @"?z@A@n8@@3MB", align 4
  %t11 = sitofp i32 1000 to float
  %t12 = fmul float %t10, %t11
  %t13 = fpext float %t12 to double
  %t14 = fadd double %t9, %t13
  %t15 = load float, ptr @"?z@A@n8@@3MB", align 4
  %t16 = fpext float %t15 to double
  %t17 = fadd double %t14, %t16
  %t18 = fptosi double %t17 to i32
  %t19 = load i32, ptr @"?calls@n8@@3HA", align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define dso_local i32 @"?f@n9@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n9@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@n9@@3HA", align 4
  %t2 = load i32, ptr @"?c@n9@@3HA", align 4
  ret i32 %t2
}

define dso_local double @"?g@n9@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n9@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@n9@@3HA", align 4
  %t2 = load i32, ptr @"?c@n9@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?a@n9@@3HB", align 4
  %t1 = load i32, ptr @"?b@n9@@3HB", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = load double, ptr @"?d@n9@@3NB", align 8
  %t5 = fptosi double %t4 to i32
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t3, %t6
  %t8 = load double, ptr @"?e@n9@@3NB", align 8
  %t9 = fptosi double %t8 to i32
  %t10 = mul nsw i32 %t9, 4
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr @"?a@n9@@3HB", align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = fptrunc double 0x3FF8000000000000 to float
  %t15 = sitofp i32 2 to float
  %t16 = fadd float %t14, %t15
  %t17 = load float, ptr @"?m@n9@@3MB", align 4
  %t18 = fadd float %t16, %t17
  %t19 = fptosi float %t18 to i32
  %t20 = add nsw i32 %t13, %t19
  %t21 = load i32, ptr @"?a@n9@@3HB", align 4
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

define dso_local double @"?g@n10@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n10@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@n10@@3HA", align 4
  %t2 = load i32, ptr @"?c@n10@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?x1@n10@@3HA", align 4
  %t1 = load i32, ptr @"?x2@n10@@3HA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load double, ptr @"?d@n10@@3NB", align 8
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local double @"?g@n11@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n11@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@n11@@3HA", align 4
  %t2 = load i32, ptr @"?c@n11@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %v108 = alloca double, align 8
  %t0 = load atomic i32, ptr @"static.107.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.107.0.guard")
  %t4 = load atomic i32, ptr @"static.107.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v107 = getelementptr inbounds i8, ptr @"static.107.0", i64 0
  %t6 = call double @"?g@n11@@YANXZ"()
  store double %t6, ptr %v107, align 8
  call void @_Init_thread_footer(ptr @"static.107.0.guard")
  br label %L3
L3:
  %t7 = call double @"?g@n11@@YANXZ"()
  store double %t7, ptr %v108, align 8
  %t8 = load double, ptr @"?d@N@n11@@3NB", align 8
  %t9 = load double, ptr @"?d@N@n11@@3NB", align 8
  %t10 = fadd double %t8, %t9
  %t11 = load double, ptr @"?e@?A0x74C3D617@N@n11@@3NB", align 8
  %t12 = sitofp i32 10 to double
  %t13 = fmul double %t11, %t12
  %t14 = fadd double %t10, %t13
  %t15 = load double, ptr @"static.107.0", align 8
  %t16 = sitofp i32 100 to double
  %t17 = fmul double %t15, %t16
  %t18 = fadd double %t14, %t17
  %t19 = load double, ptr @"static.107.0", align 8
  %t20 = fadd double %t18, %t19
  %t21 = load double, ptr %v108, align 8
  %t22 = fadd double %t20, %t21
  %t23 = load double, ptr %v108, align 8
  %t24 = fadd double %t22, %t23
  %t25 = fptosi double %t24 to i32
  ret i32 %t25
}

define dso_local double @"?sq@n12@@YANN@Z"(double %a0) {
L0:
  %v110 = alloca double, align 8
  store double %a0, ptr %v110, align 8
  %t0 = load double, ptr %v110, align 8
  %t1 = load double, ptr %v110, align 8
  %t2 = fmul double %t0, %t1
  ret double %t2
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?a@n12@@3NB", align 8
  %t1 = load double, ptr @"?b@n12@@3NB", align 8
  %t2 = sitofp i32 90 to double
  %t3 = fmul double %t1, %t2
  %t4 = fadd double %t0, %t3
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?t@n12@@3QBMB", i64 %t6
  %t8 = load float, ptr %t7, align 4
  %t9 = fpext float %t8 to double
  %t10 = fadd double %t4, %t9
  %t11 = load double, ptr @"?w@n12@@3NB", align 8
  %t12 = fadd double %t10, %t11
  %t13 = sitofp i32 4 to double
  %t14 = sitofp i32 2 to double
  %t15 = fmul double %t13, %t14
  %t16 = fadd double %t12, %t15
  %t17 = fptosi double %t16 to i32
  ret i32 %t17
}

define dso_local double @"?g@n13@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n13@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@n13@@3HA", align 4
  %t2 = load i32, ptr @"?c@n13@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load double, ptr @"?d@n13@@3NB", align 8
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@H@n13@@YAHXZ"()
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t1 = load double, ptr @"?d@n13@@3NB", align 8
  store double %t1, ptr %m0, align 8
  %t2 = load double, ptr %m0, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t0, %t3
  %t5 = call double @"?n@S@n13@@SANXZ"()
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.0"(ptr %m1)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v143 = alloca i32, align 4
  store i32 %a0, ptr %v143, align 4
  %t0 = load i32, ptr %v143, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"?t2@n14@@3UT@1@A", align 4
  %t1 = load ptr, ptr @"?second@n14@@3QEAUT@1@EA", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr @"?third@n14@@3QEBUT@1@EB", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"lambda.1.invoke"(i32 1)
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr @"?mid@n14@@3QEAHEA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr @"?beg@n14@@3QEAHEA", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = sext i32 3 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr @"?arr@n14@@3PAHA", i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t16, %t20
  %t22 = load ptr, ptr @"?fromv@n14@@3QEAHEA", align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr @"?vp@n14@@3QEAXEA", align 8
  %t26 = load ptr, ptr @"?beg@n14@@3QEAHEA", align 8
  %t27 = icmp eq ptr %t25, %t26
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t24, %t28
  ret i32 %t29
}

define dso_local double @"?g@n15@@YANXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n15@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@n15@@3HA", align 4
  %t2 = load i32, ptr @"?c@n15@@3HA", align 4
  %t3 = sitofp i32 %t2 to double
  ret double %t3
}

define internal double @"lambda.2"(ptr %closure) {
L0:
  %t0 = load double, ptr @"?d@n15@@3NB", align 8
  %t1 = sitofp i32 2 to double
  %t2 = fadd double %t0, %t1
  ret double %t2
}

define internal double @"lambda.3"(ptr %closure) {
L0:
  %t0 = load double, ptr @"?d@n15@@3NB", align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  %t3 = sitofp i32 2 to double
  %t4 = fadd double %t2, %t3
  ret double %t4
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v157 = alloca [1 x i8], align 1
  %v158 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v157, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v158, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call double @"lambda.2"(ptr %v157)
  %t1 = call double @"lambda.3"(ptr %v158)
  %t2 = fadd double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %t0 = sitofp i32 2 to float
  %t1 = fmul float 0x4004000000000000, %t0
  %t2 = fptosi float %t1 to i32
  %t3 = add nsw i32 5, %t2
  %t4 = load ptr, ptr @"?r@n16@@3AEDHED", align 8
  %t5 = load atomic volatile i32, ptr %t4 acquire, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr @"?r@n16@@3AEDHED", align 8
  %t8 = icmp eq ptr @"?cv@n16@@3HD", %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?a@n17@@3UReg@1@B", align 4
  %t1 = load i32, ptr @"?ida@n17@@3HB", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?b@n17@@3UReg@1@B", align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load float, ptr @"?idb@n17@@3MB", align 4
  %t8 = fptosi float %t7 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr @"?pid@n17@@3QEAHEA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local float @"?f@n18@@YAMAEBM@Z"(ptr %a0) {
L0:
  %v187 = alloca ptr, align 8
  store ptr %a0, ptr %v187, align 8
  %t0 = load ptr, ptr %v187, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %t0 = sitofp i32 2 to float
  %t1 = fmul float 0x400921FB60000000, %t0
  %t2 = sitofp i32 10 to float
  %t3 = fmul float %t1, %t2
  %t4 = fptosi float %t3 to i32
  %t5 = call float @"?f@n18@@YAMAEBM@Z"(ptr @"?Inv@n18@@3MB")
  %t6 = sitofp i32 1000 to float
  %t7 = fmul float %t5, %t6
  %t8 = fptosi float %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  %t12 = add nsw i32 %t11, 314
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr @"?Tab@n18@@3QBMB", i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = fptosi float %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = call float @"?f@n18@@YAMAEBM@Z"(ptr @"?Neg@n18@@3MB")
  %t20 = fptosi float %t19 to i32
  %t21 = add nsw i32 %t18, %t20
  %t22 = sitofp i32 1 to float
  %t23 = fadd float 0x400921FB60000000, %t22
  %t24 = fptosi float %t23 to i32
  %t25 = add nsw i32 %t21, %t24
  %t26 = sitofp i32 10 to double
  %t27 = fmul double 0x7E37E43C8800759C, %t26
  %t28 = sitofp i32 1 to double
  %t29 = fcmp ogt double %t27, %t28
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t25, %t30
  ret i32 %t31
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v191 = alloca i32, align 4
  store i32 0, ptr %v191, align 4
  %t0 = load i32, ptr %v191, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v191, align 4
  %t4 = load i32, ptr %v191, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v191, align 4
  %t8 = load i32, ptr %v191, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v191, align 4
  %t12 = load i32, ptr %v191, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v191, align 4
  %t16 = load i32, ptr %v191, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v191, align 4
  %t20 = load i32, ptr %v191, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v191, align 4
  %t24 = load i32, ptr %v191, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v191, align 4
  %t28 = load i32, ptr %v191, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v191, align 4
  %t32 = load i32, ptr %v191, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v191, align 4
  %t36 = load i32, ptr %v191, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v191, align 4
  %t40 = load i32, ptr %v191, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v191, align 4
  %t44 = load i32, ptr %v191, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v191, align 4
  %t48 = load i32, ptr %v191, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v191, align 4
  %t52 = load i32, ptr %v191, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v191, align 4
  %t56 = load i32, ptr %v191, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v191, align 4
  %t60 = load i32, ptr %v191, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v191, align 4
  %t64 = load i32, ptr %v191, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v191, align 4
  %t68 = load i32, ptr %v191, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v191, align 4
  %t72 = load i32, ptr %v191, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n18@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v191, align 4
  %t76 = load i32, ptr %v191, align 4
  ret i32 %t76
}

define linkonce_odr dso_local ptr @"??0Reg@n17@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?n@Reg@n17@@2HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?n@Reg@n17@@2HA", align 4
  %t4 = load i32, ptr @"?n@Reg@n17@@2HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Reg@n17@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n13@@YAHXZ"() comdat {
L0:
  %t0 = load double, ptr @"?d@n13@@3NB", align 8
  %t1 = load double, ptr @"?d@n13@@3NB", align 8
  %t2 = fadd double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

$"??$f@H@n13@@YAHXZ" = comdat any

define linkonce_odr dso_local double @"?n@S@n13@@SANXZ"() comdat {
L0:
  %t0 = load double, ptr @"?d@n13@@3NB", align 8
  ret double %t0
}

$"?n@S@n13@@SANXZ" = comdat any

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
  call void @"global.init.12"()
  call void @"global.init.13"()
  call void @"global.init.14"()
  call void @"global.init.15"()
  call void @"global.init.16"()
  call void @"global.init.17"()
  call void @"global.init.18"()
  call void @"global.init.19"()
  call void @"global.init.20"()
  call void @"global.init.21"()
  call void @"global.init.22"()
  call void @"global.init.23"()
  call void @"global.init.24"()
  call void @"global.init.25"()
  call void @"global.init.26"()
  call void @"global.init.27"()
  call void @"global.init.28"()
  call void @"global.init.29"()
  call void @"global.init.30"()
  call void @"global.init.31"()
  call void @"global.init.32"()
  call void @"global.init.33"()
  call void @"global.init.34"()
  call void @"global.init.35"()
  call void @"global.init.36"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"zz\00", align 1

@"?a@n3@@3QEAHEA" = internal constant <{ ptr }> <{ ptr @"?g@n3@@3HA" }>, align 8

@"static.107.0" = internal global double 0.0, align 8

@"static.107.0.guard" = internal global i32 0, align 4

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

@"?Inv@n18@@3MB" = internal constant [4 x i8] c"\83\F9\22>", align 4

@"?Neg@n18@@3MB" = internal constant [4 x i8] c"\DB\0FI\C0", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

