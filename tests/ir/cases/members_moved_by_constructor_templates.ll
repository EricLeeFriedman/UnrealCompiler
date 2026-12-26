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

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v69)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v70, ptr %t0)
  %t2 = load i32, ptr %v70, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  store i32 0, ptr %v72, align 4
  %t0 = call ptr @"??$mv@UC@@@@YA$$QEAUC@@AEAU0@@Z"(ptr %v72)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v73, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v73, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr %v73, align 4
  %t6 = load i32, ptr %v72, align 4
  %t7 = sub nsw i32 %t5, %t6
  %t8 = call i32 @"?t@@YAHH@Z"(i32 %t7)
  ret i32 %t8
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %v75)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v76, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v76, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UE@@@@YA$$QEAUE@@AEAU0@@Z"(ptr %v78)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v79, ptr %t0)
  %t2 = load i32, ptr %v79, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UG@@@@YA$$QEAUG@@AEAU0@@Z"(ptr %v81)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v82, ptr %t0)
  %t2 = load i32, ptr %v82, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v84, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UH@@@@YA$$QEAUH@@AEAU0@@Z"(ptr %v84)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v85, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v85, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UFW@@@@YA$$QEAUFW@@AEAU0@@Z"(ptr %v87)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %v88, ptr %t0)
  %t2 = load i32, ptr %v88, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?mk@@YA?AUA@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v90)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?mk@@YA?AUA@@XZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?mk2@@YA?AUA@@_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v92 = alloca i8, align 1
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v92, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  %t1 = load i8, ptr %v92, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v94)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
L2:
  %t5 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %v95)
  %t6 = load i32, ptr %m1, align 4
  ret i32 %t6
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = icmp eq i32 %t0, 0
  %t2 = call i32 @"?mk2@@YA?AUA@@_N@Z"(i1 zeroext %t1)
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?t@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v100 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?b2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v98)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v99, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v99)
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?by@@YAHUA@@@Z"(i32 %a0) {
L0:
  %v101 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  ret i32 %t0
}

define dso_local i32 @"?b3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v104)
  %t1 = call ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?by@@YAHUA@@@Z"(i32 %t2)
  %t4 = call i32 @"?t@@YAHH@Z"(i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?b5@@YAHXZ"() {
L0:
  %v106 = alloca [4 x i8], align 4
  %v107 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v106, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@$$CBUA@@@@YA$$QEBUA@@AEBU0@@Z"(ptr %v106)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v107, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v107, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b6@@YAHXZ"() {
L0:
  %v109 = alloca [2 x [4 x i8]], align 4
  %v110 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v109, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??$mv@$$BY01UA@@@@YA$$QEAY01UA@@AEAY01U0@@Z"(ptr %v109)
  store ptr %t0, ptr %v110, align 8
  %t1 = load ptr, ptr %v110, align 8
  store ptr %t1, ptr %v111, align 8
  %t2 = load ptr, ptr %v110, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v112, align 8
  %t4 = load ptr, ptr %v111, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"?t@@YAHH@Z"(i32 %t5)
  ret i32 %t6
}

define dso_local i32 @"?b7@@YAHXZ"() {
L0:
  %v114 = alloca [4 x i8], align 4
  %v115 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v115, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v114)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v115, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v115, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UFW@@@FW@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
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

define linkonce_odr dso_local ptr @"??$mv@UC@@@@YA$$QEAUC@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UC@@@@YA$$QEAUC@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UE@@@@YA$$QEAUE@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UE@@@@YA$$QEAUE@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UG@@@@YA$$QEAUG@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UG@@@@YA$$QEAUG@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UH@@@@YA$$QEAUH@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UH@@@@YA$$QEAUH@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UFW@@@@YA$$QEAUFW@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@UFW@@@@YA$$QEAUFW@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@$$CBUA@@@@YA$$QEBUA@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@$$CBUA@@@@YA$$QEBUA@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@$$BY01UA@@@@YA$$QEAY01UA@@AEAY01U0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$mv@$$BY01UA@@@@YA$$QEAY01UA@@AEAY01U0@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?a3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?a4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?a5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?a6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?a7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?a8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?a9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?b1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?b2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?b3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?b5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?b6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?b7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v117, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

