target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lg@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr @"?k@@3UK@@A", i32 1)
  ret void
}

@"?k@@3UK@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr @"?k3@@3UK3@@A", i32 1)
  ret void
}

@"?k3@@3UK3@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr @"?k4@@3UK4@@A", i32 5)
  ret void
}

@"?k4@@3UK4@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = load i32, ptr @"?lg@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr @"?lg@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

define dso_local i32 @"?t@@YAHH@Z"(i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr %v43, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v45, align 4
  store i32 0, ptr @"?lg@@3HA", align 4
  %t4 = load i32, ptr %v45, align 4
  ret i32 %t4
}

define dso_local i32 @"?x@@YAH$$QEAUC@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?y@@YAHAEBUC@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?z@@YAHUC@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v59 = alloca ptr, align 8
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  store ptr %m0, ptr %v59, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  %t1 = call i32 @"?x@@YAH$$QEAUC@@@Z"(ptr %m0)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %v63 = alloca ptr, align 8
  %t0 = call ptr @"??BK@@QEBAAEAUC@@XZ"(ptr @"?k@@3UK@@A")
  store ptr %t0, ptr %v63, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %v65 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %v65, ptr @"?k@@3UK@@A")
  %t1 = load i32, ptr %v65, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %v67 = alloca ptr, align 8
  %t0 = call ptr @"??BK3@@QEBA$$QEAUC@@XZ"(ptr @"?k3@@3UK3@@A")
  store ptr %t0, ptr %v67, align 8
  %t1 = load ptr, ptr %v67, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %t0 = call ptr @"??BK3@@QEBA$$QEAUC@@XZ"(ptr @"?k3@@3UK3@@A")
  %t1 = call i32 @"?x@@YAH$$QEAUC@@@Z"(ptr %t0)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %t0 = call ptr @"??BK@@QEBAAEAUC@@XZ"(ptr @"?k@@3UK@@A")
  %t1 = call i32 @"?y@@YAHAEBUC@@@Z"(ptr %t0)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b2@@YAHXZ"() {
L0:
  %t0 = call ptr @"??BK4@@QEBAAEBUC@@XZ"(ptr @"?k4@@3UK4@@A")
  %t1 = call i32 @"?y@@YAHAEBUC@@@Z"(ptr %t0)
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v73 = alloca ptr, align 8
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  store ptr %m0, ptr %v73, align 8
  %t1 = load ptr, ptr %v73, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?b6@@YAHXZ"() {
L0:
  %v75 = alloca ptr, align 8
  %t0 = call ptr @"??BK@@QEBAAEAUC@@XZ"(ptr @"?k@@3UK@@A")
  store ptr %t0, ptr %v75, align 8
  %t1 = load ptr, ptr %v75, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?b7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?t@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?b8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v78 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v78, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0C@@QEAA@AEBUK@@@Z"(ptr %m0, ptr @"?k@@3UK@@A")
  store ptr %m0, ptr %v78, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?t@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?m2@@YAHXZ"() {
L0:
  %v147 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v147, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v147, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0NC@@QEAA@H@Z"(ptr %v147, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v147, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call i32 @"??$mv@UM2@@@@YAHAEAUM2@@@Z"(ptr %v147)
  ret i32 %t2
}

define dso_local i32 @"?m3@@YAHXZ"() {
L0:
  %v149 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v149, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0NC@@QEAA@H@Z"(ptr %v149, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v149, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = call i32 @"??$mv@UM3@@@@YAHAEAUM3@@@Z"(ptr %v149)
  ret i32 %t2
}

define dso_local i32 @"?m4@@YAHXZ"() {
L0:
  %v151 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v151, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v151, i8 0, i64 4, i1 false)
  store i32 3, ptr %v151, align 4
  %t0 = getelementptr inbounds i8, ptr %v151, i64 4
  %t1 = call ptr @"??0NC@@QEAA@H@Z"(ptr %t0, i32 1)
  %t2 = call i32 @"??$mv@UM4@@@@YAHAEAUM4@@@Z"(ptr %v151)
  ret i32 %t2
}

define dso_local i32 @"?m5@@YAHXZ"() {
L0:
  %v153 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v153, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0NC@@QEAA@H@Z"(ptr %v153, i32 1)
  %t1 = call i32 @"??$mv@UM5@@@@YAHAEAUM5@@@Z"(ptr %v153)
  ret i32 %t1
}

define dso_local i32 @"?m6@@YAHXZ"() {
L0:
  %v155 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v155, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0NC@@QEAA@H@Z"(ptr %v155, i32 1)
  %t1 = call i32 @"??$mv@UM6@@@@YAHAEAUM6@@@Z"(ptr %v155)
  ret i32 %t1
}

define dso_local i32 @"?m7@@YAHXZ"() {
L0:
  %v157 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v157, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v157, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v157, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0NC@@QEAA@H@Z"(ptr %v157, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v157, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = call i32 @"??$mv@UM7@@@@YAHAEAUM7@@@Z"(ptr %v157)
  %t3 = getelementptr inbounds i8, ptr %v157, i64 4
  call void @"??1UD@@QEAA@XZ"(ptr %t3)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BK@@QEBAAEAUC@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BK@@QEBAAEAUC@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BK3@@QEBA$$QEAUC@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BK3@@QEBA$$QEAUC@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BK4@@QEBAAEBUC@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BK4@@QEBAAEBUC@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0NC@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v89, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v89, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0NC@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mv@UM2@@@@YAHAEAUM2@@@Z"(ptr %a0) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v145 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call ptr @"??0NC@@QEAA@$$QEAU0@@Z"(ptr %v145, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v145, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr %v145, align 4
  ret i32 %t5
}

$"??$mv@UM2@@@@YAHAEAUM2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mv@UM3@@@@YAHAEAUM3@@@Z"(ptr %a0) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v145 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call ptr @"??0NC@@QEAA@$$QEAU0@@Z"(ptr %v145, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v145, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr %v145, align 4
  ret i32 %t5
}

$"??$mv@UM3@@@@YAHAEAUM3@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mv@UM4@@@@YAHAEAUM4@@@Z"(ptr %a0) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v145 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v145, ptr align 4 %t0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v145, i64 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = call ptr @"??0NC@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %v145, i64 4
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$mv@UM4@@@@YAHAEAUM4@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mv@UM5@@@@YAHAEAUM5@@@Z"(ptr %a0) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v145 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call ptr @"??0NC@@QEAA@$$QEAU0@@Z"(ptr %v145, ptr %t0)
  %t2 = load i32, ptr %v145, align 4
  ret i32 %t2
}

$"??$mv@UM5@@@@YAHAEAUM5@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mv@UM6@@@@YAHAEAUM6@@@Z"(ptr %a0) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v145 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call ptr @"??0NC@@QEAA@AEBU0@@Z"(ptr %v145, ptr %t0)
  %t2 = load i32, ptr %v145, align 4
  ret i32 %t2
}

$"??$mv@UM6@@@@YAHAEAUM6@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mv@UM7@@@@YAHAEAUM7@@@Z"(ptr %a0) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v145 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call ptr @"??0NC@@QEAA@$$QEAU0@@Z"(ptr %v145, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v145, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr %v145, align 4
  %t6 = getelementptr inbounds i8, ptr %v145, i64 4
  call void @"??1UD@@QEAA@XZ"(ptr %t6)
  ret i32 %t5
}

$"??$mv@UM7@@@@YAHAEAUM7@@@Z" = comdat any

define linkonce_odr dso_local void @"??1UD@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1UD@@QEAA@XZ" = comdat any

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
  %t4 = call i32 @"?a6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?a8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?a9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?b1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?b2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?b4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?b5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?b6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?b7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 8
  %t15 = zext i1 false to i32
  %t16 = mul nsw i32 %t15, 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = zext i1 true to i32
  %t19 = mul nsw i32 %t18, 2
  %t20 = add nsw i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = add nsw i32 %t20, %t21
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 8
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 %t25, 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 %t28, 2
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = zext i1 true to i32
  %t34 = mul nsw i32 %t33, 8
  %t35 = zext i1 true to i32
  %t36 = mul nsw i32 %t35, 4
  %t37 = add nsw i32 %t34, %t36
  %t38 = zext i1 true to i32
  %t39 = mul nsw i32 %t38, 2
  %t40 = add nsw i32 %t37, %t39
  %t41 = zext i1 true to i32
  %t42 = add nsw i32 %t40, %t41
  call void @"?told@@YAXH@Z"(i32 %t42)
  %t43 = zext i1 true to i32
  %t44 = mul nsw i32 %t43, 8
  %t45 = zext i1 true to i32
  %t46 = mul nsw i32 %t45, 4
  %t47 = add nsw i32 %t44, %t46
  %t48 = zext i1 true to i32
  %t49 = mul nsw i32 %t48, 2
  %t50 = add nsw i32 %t47, %t49
  %t51 = zext i1 true to i32
  %t52 = add nsw i32 %t50, %t51
  call void @"?told@@YAXH@Z"(i32 %t52)
  %t53 = zext i1 true to i32
  %t54 = mul nsw i32 %t53, 8
  %t55 = zext i1 true to i32
  %t56 = mul nsw i32 %t55, 4
  %t57 = add nsw i32 %t54, %t56
  %t58 = zext i1 true to i32
  %t59 = mul nsw i32 %t58, 2
  %t60 = add nsw i32 %t57, %t59
  %t61 = zext i1 true to i32
  %t62 = add nsw i32 %t60, %t61
  call void @"?told@@YAXH@Z"(i32 %t62)
  %t63 = zext i1 true to i32
  %t64 = mul nsw i32 %t63, 8
  %t65 = zext i1 true to i32
  %t66 = mul nsw i32 %t65, 4
  %t67 = add nsw i32 %t64, %t66
  %t68 = zext i1 true to i32
  %t69 = mul nsw i32 %t68, 2
  %t70 = add nsw i32 %t67, %t69
  %t71 = zext i1 true to i32
  %t72 = add nsw i32 %t70, %t71
  call void @"?told@@YAXH@Z"(i32 %t72)
  %t73 = zext i1 true to i32
  %t74 = mul nsw i32 %t73, 8
  %t75 = zext i1 true to i32
  %t76 = mul nsw i32 %t75, 4
  %t77 = add nsw i32 %t74, %t76
  %t78 = zext i1 true to i32
  %t79 = mul nsw i32 %t78, 2
  %t80 = add nsw i32 %t77, %t79
  %t81 = zext i1 true to i32
  %t82 = add nsw i32 %t80, %t81
  call void @"?told@@YAXH@Z"(i32 %t82)
  %t83 = zext i1 true to i32
  %t84 = mul nsw i32 %t83, 8
  %t85 = zext i1 true to i32
  %t86 = mul nsw i32 %t85, 4
  %t87 = add nsw i32 %t84, %t86
  %t88 = zext i1 true to i32
  %t89 = mul nsw i32 %t88, 2
  %t90 = add nsw i32 %t87, %t89
  %t91 = zext i1 true to i32
  %t92 = add nsw i32 %t90, %t91
  call void @"?told@@YAXH@Z"(i32 %t92)
  %t93 = zext i1 true to i32
  %t94 = mul nsw i32 %t93, 8
  %t95 = zext i1 false to i32
  %t96 = mul nsw i32 %t95, 4
  %t97 = add nsw i32 %t94, %t96
  %t98 = zext i1 false to i32
  %t99 = mul nsw i32 %t98, 2
  %t100 = add nsw i32 %t97, %t99
  %t101 = zext i1 false to i32
  %t102 = add nsw i32 %t100, %t101
  call void @"?told@@YAXH@Z"(i32 %t102)
  %t103 = call i32 @"?b8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = call i32 @"?m2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t104)
  %t105 = call i32 @"?m3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t105)
  %t106 = call i32 @"?m4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t106)
  %t107 = call i32 @"?m5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t107)
  %t108 = call i32 @"?m6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t108)
  %t109 = call i32 @"?m7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t109)
  ret void
}

define linkonce_odr dso_local ptr @"??0NC@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v93, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0NC@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NC@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v91, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0NC@@QEAA@AEBU0@@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v159 = alloca i32, align 4
  store i32 %a0, ptr %v159, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v159, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

