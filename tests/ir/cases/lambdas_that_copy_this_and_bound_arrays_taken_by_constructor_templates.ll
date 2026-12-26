target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lg@@3HA" = dso_local global i32 0, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?t@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v14, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  %t4 = load i32, ptr %v14, align 4
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v86, ptr %v85)
  %t1 = call i32 @"lambda.0"(ptr %v86)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v88 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v89, ptr %v88)
  %t1 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v90, ptr %v89)
  %t2 = call i32 @"lambda.1"(ptr %v90)
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v93, ptr align 4 %v92, i64 4, i1 false)
  %t0 = call ptr @"??$mv@V<lambda_1>@?1??a3@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v93)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v94, ptr %t0)
  %t2 = call i32 @"lambda.2"(ptr %v94)
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v98 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v96)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v97, ptr %t0)
  %t2 = call i32 @"lambda.3"(ptr %v97)
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v100 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %v100 = alloca [4 x i8], align 4
  %v101 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v101, ptr %v100)
  %t1 = call i32 @"lambda.4"(ptr %v101)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v103 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v103, align 8
  %t0 = load ptr, ptr %v103, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v103, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v104, ptr %v103)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v105, ptr align 4 %v104, i64 4, i1 false)
  %t1 = call i32 @"lambda.5"(ptr %v105)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v107 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v107, align 8
  %t0 = load ptr, ptr %v107, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %v107 = alloca [4 x i8], align 4
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v107, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z"(ptr %v108, ptr %v107)
  %t1 = call ptr @"??$mv@V<lambda_1>@?1??a7@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a7@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v108)
  %t2 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v109, ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v110, ptr align 4 %v109, i64 4, i1 false)
  %t3 = call i32 @"lambda.6"(ptr %v110)
  %t4 = call i32 @"?t@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %v112 = alloca [4 x i8], align 4
  %v113 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v112, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UC@@@@YA$$QEAUC@@AEAU0@@Z"(ptr %v112)
  %t1 = call ptr @"??$?0UCF@@@CF@@QEAA@$$QEBU0@@Z"(ptr %v113, ptr %t0)
  %t2 = load i32, ptr %v113, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v115, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@$$CBUC@@@@YA$$QEBUC@@AEBU0@@Z"(ptr %v115)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v116, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v116, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %v118 = alloca [4 x i8], align 4
  %v119 = alloca [4 x i8], align 4
  %v120 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v118, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v119, ptr align 4 %v118, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UCF@@@@YA$$QEAUCF@@AEAU0@@Z"(ptr %v118)
  %t1 = call ptr @"??$?0UCF@@@CF@@QEAA@$$QEBU0@@Z"(ptr %v120, ptr %t0)
  %t2 = load i32, ptr %v119, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v120, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?t@@YAHH@Z"(i32 %t5)
  ret i32 %t6
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v122 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v122, align 8
  %t0 = load ptr, ptr %v122, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?b2@@YAHXZ"() {
L0:
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v122, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v123, ptr align 4 %v122, i64 4, i1 false)
  %t0 = call ptr @"??$mv@V<lambda_1>@?1??b2@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??b2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v123)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v124, ptr align 4 %t0, i64 4, i1 false)
  %t1 = call ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %v122)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v125, ptr align 4 %t1, i64 4, i1 false)
  %t2 = call i32 @"lambda.7"(ptr %v124)
  %t3 = load i32, ptr %v125, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i64 4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t@@YAHH@Z"(i32 %t7)
  ret i32 %t8
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v127 = alloca ptr, align 8
  %v129 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v129, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v129, align 4
  ret i32 %t1
}

define dso_local i32 @"?b3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v127 = alloca [4 x i8], align 4
  %v128 = alloca [4 x i8], align 4
  %v130 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v127, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v127, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v128, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v130, ptr align 4 %v128, i64 4, i1 false)
  %t0 = call i32 @"lambda.8"(ptr %v130)
  %t1 = call i32 @"?t@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v132 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v132, align 8
  %t0 = load ptr, ptr %v132, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?b6@@YAHXZ"() {
L0:
  %v132 = alloca [2 x [4 x i8]], align 4
  %v133 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v132, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z"(ptr %v133, ptr %v132)
  %t1 = getelementptr inbounds i8, ptr %v133, i64 4
  %t2 = getelementptr inbounds i8, ptr %v132, i64 4
  %t3 = call ptr @"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = call i32 @"lambda.9"(ptr %v133)
  %t5 = call i32 @"?t@@YAHH@Z"(i32 %t4)
  ret i32 %t5
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v135 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?b7@@YAHXZ"() {
L0:
  %v135 = alloca [2 x [4 x i8]], align 4
  %v136 = alloca [8 x i8], align 4
  %v137 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v135, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z"(ptr %v136, ptr %v135)
  %t1 = getelementptr inbounds i8, ptr %v136, i64 4
  %t2 = getelementptr inbounds i8, ptr %v135, i64 4
  %t3 = call ptr @"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = call ptr @"??$mv@V<lambda_1>@?1??b7@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??b7@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v136)
  %t5 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v137, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %v137, i64 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %t6, ptr %t7)
  %t9 = call i32 @"lambda.10"(ptr %v137)
  %t10 = call i32 @"?t@@YAHH@Z"(i32 %t9)
  ret i32 %t10
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v139 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v139, align 8
  %t0 = load ptr, ptr %v139, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"lambda.11"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v139 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v139, align 8
  %t0 = load ptr, ptr %v139, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?b8@@YAHXZ"() {
L0:
  %v139 = alloca [4 x i8], align 4
  %v140 = alloca [4 x i8], align 4
  %v141 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v139, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v140, ptr align 4 %v139, i64 4, i1 false)
  call void @"lambda.11"(ptr %v140, ptr sret([4 x i8]) align 4 %v141)
  %t0 = call i32 @"lambda.12"(ptr %v141)
  %t1 = call i32 @"?t@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v145 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v145, align 8
  %t0 = load ptr, ptr %v145, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v143 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v143, align 8
  %t0 = load ptr, ptr %v143, align 8
  %t1 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t1)
  %t3 = call i32 @"lambda.14"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?b9@@YAHXZ"() {
L0:
  %v143 = alloca [4 x i8], align 4
  %v144 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v143, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v144, ptr align 4 %v143, i64 4, i1 false)
  %t0 = call i32 @"lambda.13"(ptr %v144)
  %t1 = call i32 @"?t@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v151 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v151, align 8
  %t0 = load ptr, ptr %v151, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?e1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v151 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v151, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v151)
  %t1 = call i32 @"??$cl@V<lambda_1>@?1??e1@@YAHXZ@@@YAHV<lambda_1>@?1??e1@@YAHXZ@@Z"(ptr %m0)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v153 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v153, align 8
  %t0 = load ptr, ptr %v153, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?e2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v153 = alloca [4 x i8], align 4
  %v154 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v153, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v154, ptr %v153)
  %t1 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v154)
  %t2 = call i32 @"??$cl@V<lambda_1>@?1??e2@@YAHXZ@@@YAHV<lambda_1>@?1??e2@@YAHXZ@@Z"(ptr %m0)
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v156 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v156, align 8
  %t0 = load ptr, ptr %v156, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?e3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v156 = alloca [4 x i8], align 4
  %v157 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v156, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v157, ptr %v156)
  %t1 = call ptr @"??$mv@V<lambda_1>@?1??e3@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??e3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v157)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = call i32 @"??$cl@V<lambda_1>@?1??e3@@YAHXZ@@@YAHV<lambda_1>@?1??e3@@YAHXZ@@Z"(ptr %m0)
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?e4@@YAHXZ"() {
L0:
  %v165 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v165, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?f@Z@@QEAAHXZ"(ptr %v165)
  %t1 = call i32 @"?t@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v167 = alloca ptr, align 8
  %v168 = alloca ptr, align 8
  %v170 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v167, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v168, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v170, align 8
  %t0 = load ptr, ptr %v167, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v168, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v170, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?e5@@YAHXZ"() {
L0:
  %v167 = alloca i32, align 4
  %v168 = alloca [4 x i8], align 4
  %v169 = alloca [16 x i8], align 8
  %v171 = alloca [16 x i8], align 8
  store i32 3, ptr %v167, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v168, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v167, align 4
  store i32 %t0, ptr %v169, align 4
  %t1 = getelementptr inbounds i8, ptr %v169, i64 4
  %t2 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %t1, ptr %v168)
  %t3 = getelementptr inbounds i8, ptr %v169, i64 8
  store ptr %v167, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v171, ptr align 1 %v169, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v171, i64 4
  %t5 = getelementptr inbounds i8, ptr %v169, i64 4
  %t6 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v171, i64 8
  %t8 = getelementptr inbounds i8, ptr %v169, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t7, ptr align 1 %t8, i64 8, i1 false)
  %t9 = call i32 @"lambda.18"(ptr %v171)
  %t10 = trunc i64 16 to i32
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?t@@YAHH@Z"(i32 %t12)
  %t14 = getelementptr inbounds i8, ptr %v171, i64 4
  %t15 = getelementptr inbounds i8, ptr %v169, i64 4
  ret i32 %t13
}

define dso_local i32 @"?e6@@YAHXZ"() {
L0:
  %v173 = alloca [4 x i8], align 4
  %v174 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v173, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v174, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v174, ptr align 4 %v173, i64 4, i1 false)
  %t0 = load i32, ptr %v174, align 4
  %t1 = call i32 @"?t@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?e7@@YAHXZ"() {
L0:
  %v176 = alloca [2 x [4 x i8]], align 4
  %v177 = alloca [2 x [4 x i8]], align 4
  %v178 = alloca ptr, align 8
  %v179 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v176, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v177, ptr %v176)
  %t1 = getelementptr inbounds i8, ptr %v177, i64 4
  %t2 = getelementptr inbounds i8, ptr %v176, i64 4
  %t3 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %t1, ptr %t2)
  store ptr %v177, ptr %v178, align 8
  %t4 = getelementptr inbounds i8, ptr %v177, i64 4
  store ptr %t4, ptr %v179, align 8
  %t5 = load ptr, ptr %v178, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v179, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?t@@YAHH@Z"(i32 %t9)
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 7
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?lg@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 3
  store i32 %t7, ptr @"?lg@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0UTF@@@TF@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?1??a3@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?1??a3@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?lg@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr @"?lg@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?lg@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr @"?lg@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0AEAUFW@@@FW@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?1??a7@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a7@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?1??a7@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a7@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UC@@@@YA$$QEAUC@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@UC@@@@YA$$QEAUC@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UCF@@@CF@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?lg@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t6, 4
  store i32 %t7, ptr @"?lg@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0UCF@@@CF@@QEAA@$$QEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@$$CBUC@@@@YA$$QEBUC@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@$$CBUC@@@@YA$$QEBUC@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UCF@@@@YA$$QEAUCF@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@UCF@@@@YA$$QEAUCF@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?1??b2@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??b2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?1??b2@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??b2@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?1??b7@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??b7@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?1??b7@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??b7@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cl@V<lambda_1>@?1??e1@@YAHXZ@@@YAHV<lambda_1>@?1??e1@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v147 = alloca ptr, align 8
  store ptr %a0, ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call i32 @"lambda.15"(ptr %t0)
  ret i32 %t1
}

$"??$cl@V<lambda_1>@?1??e1@@YAHXZ@@@YAHV<lambda_1>@?1??e1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cl@V<lambda_1>@?1??e2@@YAHXZ@@@YAHV<lambda_1>@?1??e2@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v147 = alloca ptr, align 8
  store ptr %a0, ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call i32 @"lambda.16"(ptr %t0)
  ret i32 %t1
}

$"??$cl@V<lambda_1>@?1??e2@@YAHXZ@@@YAHV<lambda_1>@?1??e2@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?1??e3@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??e3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?1??e3@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??e3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cl@V<lambda_1>@?1??e3@@YAHXZ@@@YAHV<lambda_1>@?1??e3@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v147 = alloca ptr, align 8
  store ptr %a0, ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call i32 @"lambda.17"(ptr %t0)
  ret i32 %t1
}

$"??$cl@V<lambda_1>@?1??e3@@YAHXZ@@@YAHV<lambda_1>@?1??e3@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@Z@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v162 = alloca [4 x i8], align 4
  %v163 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v162, ptr %t0)
  %t2 = call ptr @"??$?0UTF@@@TF@@QEAA@AEAU0@@Z"(ptr %v163, ptr %v162)
  %t3 = call i32 @"lambda.19"(ptr %v163)
  ret i32 %t3
}

$"?f@Z@@QEAAHXZ" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?a2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?a3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?a4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?a5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?a6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?a7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?a8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?a9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?b1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?b2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?b3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?b6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?b8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?b9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?e1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?e2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"?e3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"?e4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"?e5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"?e6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"?e7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v181 = alloca i32, align 4
  store i32 %a0, ptr %v181, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v181, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

