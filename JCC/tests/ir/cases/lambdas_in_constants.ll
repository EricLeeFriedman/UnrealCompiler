target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?told@@3IA" = dso_local global i32 0, align 4

@"?tab@n2@@3UTab@1@B" = internal constant [20 x i8] c"0a1b2c3d4e5f6g7h8i9j", align 1

@"?tt@n2@@3QBUTab@1@B" = internal constant [40 x i8] c"0a1b2c3d4e5f6g7h8i9j0a1b2c3d4e5f6g7h8i9j", align 16

@"?tab@n5@@3UTab@1@B" = internal constant [20 x i8] c"0a1b2c3d4e5f6g7h8i9j", align 1

@"?r1@n12@@3HB" = dso_local constant i32 3, align 4

@"?r1@n15@@3HB" = dso_local constant i32 5, align 4

@"?r1@n16@@3HB" = dso_local constant i32 1, align 4

@"?r1@n17@@3HB" = dso_local constant i32 3, align 4

@"?r1@n18@@3HB" = dso_local constant i32 3, align 4

@"?g@n20@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?l@n21@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?w@n21@@3UW@1@B", i8 0, i64 12, i1 false)
  store i32 5, ptr @"?w@n21@@3UW@1@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?w@n21@@3UW@1@B", i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @"?l@n21@@3V<lambda_1>@0?A0x74C3D617@1@B", i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?w@n21@@3UW@1@B", i64 8
  store i32 7, ptr %t1, align 4
  ret void
}

@"?w@n21@@3UW@1@B" = internal global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?v@n21@@3UW@1@A", i8 0, i64 12, i1 false)
  store i32 5, ptr @"?v@n21@@3UW@1@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?v@n21@@3UW@1@A", i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @"?l@n21@@3V<lambda_1>@0?A0x74C3D617@1@B", i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?v@n21@@3UW@1@A", i64 8
  store i32 8, ptr %t1, align 4
  ret void
}

@"?v@n21@@3UW@1@A" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?z@n21@@3UW@1@B", i8 0, i64 12, i1 false)
  store i32 1, ptr @"?z@n21@@3UW@1@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?z@n21@@3UW@1@B", i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @"?l@n21@@3V<lambda_1>@0?A0x74C3D617@1@B", i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?z@n21@@3UW@1@B", i64 8
  store i32 2, ptr %t1, align 4
  ret void
}

@"?z@n21@@3UW@1@B" = dso_local global [12 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v290 = alloca i32, align 4
  store i32 %a0, ptr %v290, align 4
  %t0 = load i32, ptr %v290, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$C@V<lambda_1>@c@?A0x74C3D617@n22@@@n22@@QEAA@V<lambda_1>@c@?A0x74C3D617@1@D@Z"(ptr @"?c@n22@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n22@@@1@B", i8 %t0, i8 99)
  ret void
}

@"?c@n22@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n22@@@1@B" = internal global [2 x i8] zeroinitializer, align 1

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v292 = alloca i32, align 4
  store i32 %a0, ptr %v292, align 4
  %t0 = load i32, ptr %v292, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$C@V<lambda_1>@d@?A0x74C3D617@n22@@@n22@@QEAA@V<lambda_1>@d@?A0x74C3D617@1@D@Z"(ptr @"?d@n22@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n22@@@1@A", i8 %t0, i8 100)
  ret void
}

@"?d@n22@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n22@@@1@A" = dso_local global [2 x i8] zeroinitializer, align 1

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v308 = alloca i32, align 4
  store i32 %a0, ptr %v308, align 4
  %t0 = load i32, ptr %v308, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 @"?c@n23@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n23@@@1@B", i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?c@n23@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n23@@@1@B", ptr align 1 %m0, i64 1, i1 false)
  store i32 6, ptr @"?c@n23@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n23@@@1@B", align 4
  ret void
}

@"?c@n23@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n23@@@1@B" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v310 = alloca i32, align 4
  store i32 %a0, ptr %v310, align 4
  %t0 = load i32, ptr %v310, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.6"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 @"?d@n23@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n23@@@1@A", i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?d@n23@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n23@@@1@A", ptr align 1 %m0, i64 1, i1 false)
  store i32 7, ptr @"?d@n23@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n23@@@1@A", align 4
  ret void
}

@"?d@n23@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n23@@@1@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v325 = alloca i32, align 4
  store i32 %a0, ptr %v325, align 4
  %t0 = load i32, ptr %v325, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.7"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 @"?c@n24@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n24@@@1@B", i8 0, i64 4, i1 false)
  store i32 6, ptr @"?c@n24@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n24@@@1@B", align 4
  ret void
}

@"?c@n24@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n24@@@1@B" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v327 = alloca i32, align 4
  store i32 %a0, ptr %v327, align 4
  %t0 = load i32, ptr %v327, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.8"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 @"?d@n24@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n24@@@1@A", i8 0, i64 4, i1 false)
  store i32 7, ptr @"?d@n24@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n24@@@1@A", align 4
  ret void
}

@"?d@n24@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n24@@@1@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v347 = alloca i32, align 4
  store i32 %a0, ptr %v347, align 4
  %t0 = load i32, ptr %v347, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v348 = alloca i32, align 4
  store i32 %a0, ptr %v348, align 4
  %t0 = load i32, ptr %v348, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"global.init.9"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 @"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B", i8 0, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B", ptr align 1 %m0, i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B", i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %m1, i64 1, i1 false)
  ret void
}

@"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B" = internal global [2 x i8] zeroinitializer, align 1

define internal void @"global.init.10"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?d@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@A", ptr align 1 @"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B", i64 2, i1 false)
  ret void
}

@"?d@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@A" = dso_local global [2 x i8] zeroinitializer, align 1

define internal void @"global.init.11"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 1 @"?e@n25@@3U?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@1@B", i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?e@n25@@3U?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@1@B", ptr align 1 @"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B", i64 2, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?e@n25@@3U?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@1@B", i64 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @"?c@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@B", i64 2, i1 false)
  ret void
}

@"?e@n25@@3U?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@1@B" = internal global [4 x i8] zeroinitializer, align 1

@"?l@n26@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal void @"global.init.12"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B", i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 @"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B", i8 0, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B", ptr align 1 @"?l@n26@@3V<lambda_1>@0?A0x74C3D617@1@B", i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B", i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @"?l@n26@@3V<lambda_1>@0?A0x74C3D617@1@B", i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B", i64 4
  store i32 3, ptr %t1, align 4
  ret void
}

@"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B" = internal global [8 x i8] zeroinitializer, align 4

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v375 = alloca i32, align 4
  store i32 %a0, ptr %v375, align 4
  %t0 = load i32, ptr %v375, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal void @"global.init.13"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$U@V<lambda_1>@u@?A0x74C3D617@n27@@@n27@@QEAA@V<lambda_1>@u@?A0x74C3D617@1@@Z"(ptr @"?u@n27@@3T?$U@V<lambda_1>@u@?A0x74C3D617@n27@@@1@B", i8 %t0)
  ret void
}

@"?u@n27@@3T?$U@V<lambda_1>@u@?A0x74C3D617@n27@@@1@B" = internal global [4 x i8] zeroinitializer, align 4

@"?l@n28@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal void @"global.init.14"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?c@n28@@3U?$C@$$CBV<lambda_1>@l@?A0x74C3D617@n28@@@1@B", i64 4
  store i32 3, ptr %t0, align 4
  ret void
}

@"?c@n28@@3U?$C@$$CBV<lambda_1>@l@?A0x74C3D617@n28@@@1@B" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.15"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?d@n28@@3U?$C@$$CBV<lambda_1>@l@?A0x74C3D617@n28@@@1@B", i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?d@n28@@3U?$C@$$CBV<lambda_1>@l@?A0x74C3D617@n28@@@1@B", i64 4
  store i32 3, ptr %t0, align 4
  ret void
}

@"?d@n28@@3U?$C@$$CBV<lambda_1>@l@?A0x74C3D617@n28@@@1@B" = internal global [8 x i8] zeroinitializer, align 4

@"?r@n29@@3HB" = dso_local constant i32 233323, align 4

define dso_local void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr @"?told@@3IA", align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v12, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v12, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr @"?told@@3IA", align 4
  br label %L1
L3:
  ret void
}

define dso_local void @"?add@@YAXN@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  %t0 = load i32, ptr @"?told@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load double, ptr %v14, align 8
  %t3 = sitofp i32 8 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i64
  %t6 = trunc i64 %t5 to i32
  %t7 = add i32 %t1, %t6
  store i32 %t7, ptr @"?told@@3IA", align 4
  ret void
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 54103, ptr %v42, align 4
  store i32 53102, ptr %v43, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = load i32, ptr %v43, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store i32 54206, ptr %v55, align 4
  store i32 53204, ptr %v56, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = load i32, ptr %v56, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 54103, ptr %v80, align 4
  store i32 52101, ptr %v81, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = load i32, ptr %v81, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v96 = alloca i32, align 4
  store i32 54, ptr %v96, align 4
  %t0 = load i32, ptr %v96, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v109 = alloca i32, align 4
  store i32 54, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v124 = alloca i32, align 4
  store i32 51, ptr %v124, align 4
  %t0 = load i32, ptr %v124, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v139 = alloca i32, align 4
  store i32 51, ptr %v139, align 4
  %t0 = load i32, ptr %v139, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %v154 = alloca i32, align 4
  store i32 48, ptr %v154, align 4
  %t0 = load i32, ptr %v154, align 4
  ret i32 %t0
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v157 = alloca ptr, align 8
  %v159 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v157, align 8
  store i32 %a0, ptr %v159, align 4
  %t0 = load i32, ptr %v159, align 4
  %t1 = load ptr, ptr %v157, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v157 = alloca i32, align 4
  %v158 = alloca [4 x i8], align 4
  %v163 = alloca [4 x i8], align 4
  store i32 1, ptr %v157, align 4
  %t0 = load i32, ptr %v157, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v158, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v163, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v163, ptr align 1 %v158, i64 4, i1 false)
  %t1 = call i32 @"lambda.11"(ptr %v163, i32 2)
  ret i32 %t1
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v167 = alloca i32, align 4
  store i32 %a0, ptr %v167, align 4
  %t0 = load i32, ptr %v167, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v166 = alloca [1 x i8], align 1
  %v171 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v166, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v171, i8 0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v171, ptr align 1 %v166, i64 1, i1 false)
  %t0 = call i32 @"lambda.12"(ptr %v171, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v177 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  %t0 = load i32, ptr %v177, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v176 = alloca [1 x i8], align 1
  %v181 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v176, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v181, i8 0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v181, ptr align 1 %v176, i64 1, i1 false)
  %t0 = call i32 @"lambda.14"(ptr %v181, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v183 = alloca [4 x i8], align 4
  %t0 = call i32 @"lambda.13"(ptr %m0)
  store i32 %t0, ptr %v183, align 4
  %t1 = load i32, ptr %v183, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r1@n12@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@H@n13@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$g@J@n13@@YAHJ@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v208 = alloca i32, align 4
  store i32 %a0, ptr %v208, align 4
  %t0 = load i32, ptr %v208, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v207 = alloca [1 x i8], align 1
  %v212 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v207, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v212, i8 0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v212, ptr align 1 %v207, i64 1, i1 false)
  %t0 = call i32 @"lambda.16"(ptr %v212, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.15"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r1@n15@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r1@n16@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r1@n17@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r1@n18@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.251.0", align 4
  ret i32 %t0
}

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %v261 = alloca i32, align 4
  store i32 %a0, ptr %v261, align 4
  %t0 = load i32, ptr %v261, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v260 = alloca [1 x i8], align 1
  %v265 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v260, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v265, i8 0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v265, ptr align 1 %v260, i64 1, i1 false)
  %t0 = call i32 @"lambda.18"(ptr %v265, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  %t0 = call i32 @"lambda.17"(ptr @"?g@n20@@3V<lambda_1>@0?A0x74C3D617@1@A")
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v269 = alloca i32, align 4
  store i32 %a0, ptr %v269, align 4
  %t0 = load i32, ptr %v269, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@n21@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n21@@3UW@1@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?w@n21@@3UW@1@B", i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = getelementptr inbounds i8, ptr @"?z@n21@@3UW@1@B", i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr @"?w@n21@@3UW@1@B", i64 4
  %t10 = call i32 @"lambda.0"(ptr %t9, i32 3)
  %t11 = add nsw i32 %t8, %t10
  %t12 = sext i32 %t11 to i64
  %t13 = add i64 %t12, 12
  %t14 = trunc i64 %t13 to i32
  ret i32 %t14
}

define dso_local i32 @"?run@n22@@YAHXZ"() {
L0:
  %v294 = alloca i32, align 4
  store i32 4, ptr %v294, align 4
  %t0 = getelementptr inbounds i8, ptr @"?c@n22@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n22@@@1@B", i64 1
  %t1 = load i8, ptr %t0, align 1
  %t2 = getelementptr inbounds i8, ptr @"?d@n22@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n22@@@1@A", i64 1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t1 to i32
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v294, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@n23@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?c@n23@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n23@@@1@B", align 4
  %t1 = load i32, ptr @"?d@n23@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n23@@@1@A", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t4, 4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@n24@@YAHXZ"() {
L0:
  %v329 = alloca i32, align 4
  %t0 = call i32 @"lambda.5"(ptr @"?c@n24@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n24@@@1@B", i32 1)
  store i32 %t0, ptr %v329, align 4
  %t1 = load i32, ptr @"?c@n24@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n24@@@1@B", align 4
  %t2 = load i32, ptr @"?d@n24@@3U?$C@V<lambda_1>@d@?A0x74C3D617@n24@@@1@A", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 4
  %t7 = load i32, ptr %v329, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  ret i32 %t10
}

define dso_local i32 @"?run@n25@@YAHXZ"() {
L0:
  %v352 = alloca i32, align 4
  %t0 = call i32 @"??R?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@n25@@QEBAHH@Z"(ptr @"?e@n25@@3U?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@1@B", i32 1)
  store i32 %t0, ptr %v352, align 4
  %t1 = load i32, ptr %v352, align 4
  %t2 = call i32 @"??R?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@QEBAHH@Z"(ptr @"?d@n25@@3U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@1@A", i32 4)
  %t3 = add nsw i32 %t1, %t2
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t4, 4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@n26@@YAHXZ"() {
L0:
  %v364 = alloca i32, align 4
  store i32 4, ptr %v364, align 4
  %t0 = load i32, ptr %v364, align 4
  %t1 = getelementptr inbounds i8, ptr @"?a@n26@@3U?$A@$$CBV<lambda_1>@l@?A0x74C3D617@n26@@@1@B", i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n27@@YAHXZ"() {
L0:
  %v377 = alloca i32, align 4
  %t0 = call i32 @"lambda.10"(ptr @"?u@n27@@3T?$U@V<lambda_1>@u@?A0x74C3D617@n27@@@1@B", i32 3)
  store i32 %t0, ptr %v377, align 4
  %t1 = load i32, ptr %v377, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n28@@YAHXZ"() {
L0:
  %v390 = alloca i32, align 4
  store i32 9, ptr %v390, align 4
  %t0 = load i32, ptr %v390, align 4
  %t1 = getelementptr inbounds i8, ptr @"?c@n28@@3U?$C@$$CBV<lambda_1>@l@?A0x74C3D617@n28@@@1@B", i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n29@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?r@n29@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v459 = alloca i32, align 4
  %v460 = alloca [29 x i32], align 4
  %v461 = alloca i32, align 4
  store i32 0, ptr %v459, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v460, i8 0, i64 116, i1 false)
  %t0 = call i32 @"?run@n1@@YAHXZ"()
  store i32 %t0, ptr %v460, align 4
  %t1 = getelementptr inbounds i8, ptr %v460, i64 4
  %t2 = call i32 @"?run@n2@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v460, i64 8
  %t4 = call i32 @"?run@n3@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v460, i64 12
  %t6 = call i32 @"?run@n4@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v460, i64 16
  %t8 = call i32 @"?run@n5@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v460, i64 20
  %t10 = call i32 @"?run@n6@@YAHXZ"()
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v460, i64 24
  %t12 = call i32 @"?run@n7@@YAHXZ"()
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v460, i64 28
  %t14 = call i32 @"?run@n8@@YAHXZ"()
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v460, i64 32
  %t16 = call i32 @"?run@n9@@YAHXZ"()
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v460, i64 36
  %t18 = call i32 @"?run@n10@@YAHXZ"()
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v460, i64 40
  %t20 = call i32 @"?run@n11@@YAHXZ"()
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v460, i64 44
  %t22 = call i32 @"?run@n12@@YAHXZ"()
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v460, i64 48
  %t24 = call i32 @"?run@n13@@YAHXZ"()
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v460, i64 52
  %t26 = call i32 @"?run@n14@@YAHXZ"()
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v460, i64 56
  %t28 = call i32 @"?run@n15@@YAHXZ"()
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v460, i64 60
  %t30 = call i32 @"?run@n16@@YAHXZ"()
  store i32 %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %v460, i64 64
  %t32 = call i32 @"?run@n17@@YAHXZ"()
  store i32 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v460, i64 68
  %t34 = call i32 @"?run@n18@@YAHXZ"()
  store i32 %t34, ptr %t33, align 4
  %t35 = getelementptr inbounds i8, ptr %v460, i64 72
  %t36 = call i32 @"?run@n19@@YAHXZ"()
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v460, i64 76
  %t38 = call i32 @"?run@n20@@YAHXZ"()
  store i32 %t38, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr %v460, i64 80
  %t40 = call i32 @"?run@n21@@YAHXZ"()
  store i32 %t40, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr %v460, i64 84
  %t42 = call i32 @"?run@n22@@YAHXZ"()
  store i32 %t42, ptr %t41, align 4
  %t43 = getelementptr inbounds i8, ptr %v460, i64 88
  %t44 = call i32 @"?run@n23@@YAHXZ"()
  store i32 %t44, ptr %t43, align 4
  %t45 = getelementptr inbounds i8, ptr %v460, i64 92
  %t46 = call i32 @"?run@n24@@YAHXZ"()
  store i32 %t46, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %v460, i64 96
  %t48 = call i32 @"?run@n25@@YAHXZ"()
  store i32 %t48, ptr %t47, align 4
  %t49 = getelementptr inbounds i8, ptr %v460, i64 100
  %t50 = call i32 @"?run@n26@@YAHXZ"()
  store i32 %t50, ptr %t49, align 4
  %t51 = getelementptr inbounds i8, ptr %v460, i64 104
  %t52 = call i32 @"?run@n27@@YAHXZ"()
  store i32 %t52, ptr %t51, align 4
  %t53 = getelementptr inbounds i8, ptr %v460, i64 108
  %t54 = call i32 @"?run@n28@@YAHXZ"()
  store i32 %t54, ptr %t53, align 4
  %t55 = getelementptr inbounds i8, ptr %v460, i64 112
  %t56 = call i32 @"?run@n29@@YAHXZ"()
  store i32 %t56, ptr %t55, align 4
  store ptr %v460, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %v460, i64 116
  store ptr %t57, ptr %m1, align 8
  br label %L1
L1:
  %t58 = load ptr, ptr %m0, align 8
  %t59 = load ptr, ptr %m1, align 8
  %t60 = icmp ne ptr %t58, %t59
  br i1 %t60, label %L2, label %L4
L2:
  %t61 = load ptr, ptr %m0, align 8
  %t62 = load i32, ptr %t61, align 4
  store i32 %t62, ptr %v461, align 4
  %t63 = load i32, ptr %v459, align 4
  %t64 = mul i32 %t63, 31
  %t65 = load i32, ptr %v461, align 4
  %t66 = add i32 %t64, %t65
  store i32 %t66, ptr %v459, align 4
  br label %L3
L3:
  %t67 = load ptr, ptr %m0, align 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 4
  store ptr %t68, ptr %m0, align 8
  br label %L1
L4:
  %t69 = load i32, ptr %v459, align 4
  %t70 = mul i32 %t69, 31
  %t71 = load i32, ptr @"?told@@3IA", align 4
  %t72 = add i32 %t70, %t71
  ret i32 %t72
}

define linkonce_odr dso_local ptr @"??0?$C@V<lambda_1>@c@?A0x74C3D617@n22@@@n22@@QEAA@V<lambda_1>@c@?A0x74C3D617@1@D@Z"(ptr %this, i8 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v286 = alloca [1 x i8], align 1
  %v287 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v286, align 1
  store i8 %a1, ptr %v287, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v286, i64 1, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 1
  %t3 = load i8, ptr %v287, align 1
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$C@V<lambda_1>@c@?A0x74C3D617@n22@@@n22@@QEAA@V<lambda_1>@c@?A0x74C3D617@1@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$C@V<lambda_1>@d@?A0x74C3D617@n22@@@n22@@QEAA@V<lambda_1>@d@?A0x74C3D617@1@D@Z"(ptr %this, i8 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v286 = alloca [1 x i8], align 1
  %v287 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v286, align 1
  store i8 %a1, ptr %v287, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v286, i64 1, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 1
  %t3 = load i8, ptr %v287, align 1
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$C@V<lambda_1>@d@?A0x74C3D617@n22@@@n22@@QEAA@V<lambda_1>@d@?A0x74C3D617@1@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$U@V<lambda_1>@u@?A0x74C3D617@n27@@@n27@@QEAA@V<lambda_1>@u@?A0x74C3D617@1@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v372 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v372, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v372, i64 1, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$U@V<lambda_1>@u@?A0x74C3D617@n27@@@n27@@QEAA@V<lambda_1>@u@?A0x74C3D617@1@@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v195 = alloca ptr, align 8
  %v199 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v195, align 8
  store i32 %a0, ptr %v199, align 4
  %t0 = load i32, ptr %v199, align 4
  %t1 = load ptr, ptr %v195, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$g@H@n13@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v195 = alloca i32, align 4
  %v198 = alloca [4 x i8], align 4
  %v203 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v195, align 4
  %t0 = load i32, ptr %v195, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v198, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v203, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v203, ptr align 1 %v198, i64 4, i1 false)
  %t1 = call i32 @"lambda.19"(ptr %v203, i32 2)
  ret i32 %t1
}

$"??$g@H@n13@@YAHH@Z" = comdat any

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %v195 = alloca ptr, align 8
  %v199 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v195, align 8
  store i32 %a0, ptr %v199, align 4
  %t0 = load i32, ptr %v199, align 4
  %t1 = load ptr, ptr %v195, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$g@J@n13@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v195 = alloca i32, align 4
  %v198 = alloca [4 x i8], align 4
  %v203 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v195, align 4
  %t0 = load i32, ptr %v195, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v198, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v203, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v203, ptr align 1 %v198, i64 4, i1 false)
  %t1 = call i32 @"lambda.20"(ptr %v203, i32 2)
  ret i32 %t1
}

$"??$g@J@n13@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@n25@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v338 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v338, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v338, align 4
  %t4 = call i32 @"??R?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@QEBAHH@Z"(ptr %t2, i32 %t3)
  %t5 = call i32 @"??R?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@QEBAHH@Z"(ptr %t1, i32 %t4)
  ret i32 %t5
}

$"??R?$C@U?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@U12@@n25@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v338 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v338, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v338, align 4
  %t4 = call i32 @"lambda.7"(ptr %t2, i32 %t3)
  %t5 = call i32 @"lambda.8"(ptr %t1, i32 %t4)
  ret i32 %t5
}

$"??R?$C@V<lambda_1>@c@?A0x74C3D617@n25@@V<lambda_2>@2?A0x74C3D617@3@@n25@@QEBAHH@Z" = comdat any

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
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.251.0" = internal global i32 3, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

