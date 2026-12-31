target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

define dso_local i32 @"??Sn0@@YAHAEBUD@0@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  %t0 = call i32 @"??$kinds@UB@n0@@@n0@@YAHAEBUB@0@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  %t1 = call i32 @"??$kinds@UQ@n0@@@n0@@YAHAEBUQ@0@@Z"(ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 4, ptr %m2, align 4
  %t2 = call i32 @"??$kinds@UP@n0@@@n0@@YAHAEBUP@0@@Z"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 3, ptr %m3, align 4
  %t3 = call i32 @"??$kinds@US@n0@@@n0@@YAHAEBUS@0@@Z"(ptr %m3)
  %t4 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.0, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  store i32 6, ptr %v70, align 4
  %t5 = call zeroext i1 @"??$?B_N@B@n0@@QEBA_NXZ"(ptr %v70)
  %t6 = xor i1 %t5, true
  %t7 = call zeroext i1 @"??$?B_N@B@n0@@QEBA_NXZ"(ptr %v70)
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = icmp ne i32 1, 0
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 5, ptr %m5, align 4
  %t10 = load i32, ptr %m5, align 4
  %t11 = call ptr @"??0D@n0@@QEAA@UQ@1@@Z"(ptr %m4, i32 %t10)
  %t12 = call i32 @"??Sn0@@YAHAEBUD@0@@Z"(ptr %m4)
  %t13 = call i32 @"??BB@n0@@QEBAHXZ"(ptr %v70)
  %t14 = mul nsw i32 %t13, 2
  %t15 = call i32 @"??$printf@HH_N_N@n0@@YAHPEBDHH_N1@Z"(ptr @.str.1, i32 %t14, i32 %t12, i1 zeroext %t9, i1 zeroext %t6)
  ret i32 0
}

define dso_local i32 @"?w@n1@@YAHH@Z"(i32 %a0) {
L0:
  %v109 = alloca i32, align 4
  store i32 %a0, ptr %v109, align 4
  ret i32 1
}

define dso_local i32 @"?w@n1@@YAHUC@1@@Z"(i8 %a0) {
L0:
  %v111 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v111, align 1
  ret i32 2
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?w@n1@@YAHH@Z"(i32 1)
  call void @"?note@n1@@YAXH@Z"(i32 %t0)
  ret i32 0
}

define dso_local i32 @"?w@n2@@YAHAEBUI@1@@Z"(ptr %a0) {
L0:
  %v152 = alloca ptr, align 8
  store ptr %a0, ptr %v152, align 8
  ret i32 1
}

define dso_local i32 @"?w@n2@@YAHUC@1@@Z"(i8 %a0) {
L0:
  %v154 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v154, align 1
  ret i32 2
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0I@n2@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call i32 @"?w@n2@@YAHAEBUI@1@@Z"(ptr %m0)
  call void @"?note@n2@@YAXH@Z"(i32 %t1)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v158 = alloca i32, align 4
  store i32 7, ptr %v158, align 4
  %t0 = load i32, ptr %v158, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v158, align 4
  %t4 = load i32, ptr %v158, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v158, align 4
  %t8 = load i32, ptr %v158, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v158, align 4
  %t12 = load i32, ptr %v158, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v158, align 4
  %t16 = load i32, ptr %v158, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v158, align 4
  %t20 = load i32, ptr %v158, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v158, align 4
  %t24 = load i32, ptr %v158, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$kinds@UB@n0@@@n0@@YAHAEBUB@0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v68, align 4
  %t2 = load i32, ptr %v68, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v68, align 4
  %t6 = load i32, ptr %v68, align 4
  %t7 = or i32 %t6, 16
  store i32 %t7, ptr %v68, align 4
  %t8 = load i32, ptr %v68, align 4
  %t9 = or i32 %t8, 32
  store i32 %t9, ptr %v68, align 4
  %t10 = load i32, ptr %v68, align 4
  ret i32 %t10
}

$"??$kinds@UB@n0@@@n0@@YAHAEBUB@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kinds@UQ@n0@@@n0@@YAHAEBUQ@0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = or i32 %t0, 2
  store i32 %t1, ptr %v68, align 4
  %t2 = load i32, ptr %v68, align 4
  %t3 = or i32 %t2, 4
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  %t5 = or i32 %t4, 8
  store i32 %t5, ptr %v68, align 4
  %t6 = load i32, ptr %v68, align 4
  %t7 = or i32 %t6, 32
  store i32 %t7, ptr %v68, align 4
  %t8 = load i32, ptr %v68, align 4
  ret i32 %t8
}

$"??$kinds@UQ@n0@@@n0@@YAHAEBUQ@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kinds@UP@n0@@@n0@@YAHAEBUP@0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = or i32 %t0, 4
  store i32 %t1, ptr %v68, align 4
  %t2 = load i32, ptr %v68, align 4
  %t3 = or i32 %t2, 32
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  ret i32 %t4
}

$"??$kinds@UP@n0@@@n0@@YAHAEBUP@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kinds@US@n0@@@n0@@YAHAEBUS@0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  ret i32 %t0
}

$"??$kinds@US@n0@@@n0@@YAHAEBUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  %v162 = alloca i32, align 4
  %v163 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v160, align 4
  store i32 %a2, ptr %v161, align 4
  store i32 %a3, ptr %v162, align 4
  store i32 %a4, ptr %v163, align 4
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
  %t8 = load i32, ptr %v160, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v161, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v162, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v163, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@HHHH@n0@@YAHPEBDHHHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B_N@B@n0@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??$?B_N@B@n0@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n0@@QEAA@UQ@1@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@n0@@QEAA@UQ@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BB@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BB@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HH_N_N@n0@@YAHPEBDHH_N1@Z"(ptr %a0, i32 %a1, i32 %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  %v162 = alloca i8, align 1
  %v163 = alloca i8, align 1
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v160, align 4
  store i32 %a2, ptr %v161, align 4
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v162, align 1
  %t1 = zext i1 %a4 to i8
  store i8 %t1, ptr %v163, align 1
  br label %L1
L1:
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v16, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v16, align 8
  %t8 = load i8, ptr %t6, align 1
  %t9 = sext i8 %t8 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  br label %L1
L3:
  %t10 = load i32, ptr %v160, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v161, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  %t12 = load i8, ptr %v162, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v163, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t17)
  ret i32 0
}

$"??$printf@HH_N_N@n0@@YAHPEBDHH_N1@Z" = comdat any

define internal void @"?note@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = call i32 @"??$printf@H@n1@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  ret void
}

define linkonce_odr dso_local ptr @"??0I@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v142 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v142, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0I@n2@@QEAA@H@Z" = comdat any

define internal void @"?note@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v131 = alloca i32, align 4
  store i32 %a0, ptr %v131, align 4
  %t0 = load i32, ptr %v131, align 4
  %t1 = call i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  ret void
}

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

define linkonce_odr dso_local i32 @"??$printf@H@n1@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v76 = alloca ptr, align 8
  %v160 = alloca i32, align 4
  store ptr %a0, ptr %v76, align 8
  store i32 %a1, ptr %v160, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v76, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v76, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v160, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n1@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v119 = alloca ptr, align 8
  %v160 = alloca i32, align 4
  store ptr %a0, ptr %v119, align 8
  store i32 %a1, ptr %v160, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v119, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v119, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v119, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v160, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n2@@YAHPEBDH@Z" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v73, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v116 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v116, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [13 x i8] c"%d %d %d %d \00", align 1

@.str.1 = private unnamed_addr constant [12 x i8] c"%d %d %d %d\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

