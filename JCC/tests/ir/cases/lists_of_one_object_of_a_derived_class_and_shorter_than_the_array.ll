target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@n1@@3HA" = dso_local global i32 0, align 4

@"?gi@n1@@3HA" = dso_local global i32 5, align 4

@"?gi@n2@@3HA" = dso_local global i32 0, align 4

@"?gp@n2@@3PEAHEA" = dso_local global ptr null, align 8

define dso_local i32 @"?g2@n0@@YAHAEAY03$$CBUD@1@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

define dso_local i32 @"?g2@n0@@YAHUB@1@@Z"(i32 %a0) {
L0:
  %v38 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  ret i32 %t0
}

define dso_local i32 @"?h@n0@@YAHUS@1@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?k@n0@@YAHAEBUS@1@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?l@n0@@YAH$$QEAUS@1@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?l@n0@@YAHUFB@1@@Z"(i32 %a0) {
L0:
  %v48 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v48, align 4
  ret i32 90
}

define dso_local i32 @"?m@n0@@YAHUB@1@@Z"(i32 %a0) {
L0:
  %v52 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v52, align 4
  ret i32 1
}

define dso_local i32 @"?m@n0@@YAHUFB@1@@Z"(i32 %a0) {
L0:
  %v54 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 2
}

define dso_local i32 @"?n@n0@@YAHUP@1@@Z"(i8 %a0) {
L0:
  %v64 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v64, align 1
  ret i32 1
}

define dso_local i32 @"?n@n0@@YAHJ@Z"(i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  ret i32 2
}

define dso_local i32 @"?o@n0@@YAHAEBUB@1@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  ret i32 1
}

define dso_local i32 @"?o@n0@@YAH$$QEAUB@1@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  ret i32 2
}

define dso_local i32 @"?p@n0@@YAHAEAY01$$CBUD@1@@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  ret i32 1
}

define dso_local i32 @"?p@n0@@YAHAEAY00$$CBUD@1@@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  ret i32 2
}

define dso_local ptr @"?gt@n1@@YAAEBUS@1@AEAUT@1@@Z"(ptr %a0) {
L0:
  %v149 = alloca ptr, align 8
  store ptr %a0, ptr %v149, align 8
  %t0 = load ptr, ptr %v149, align 8
  ret ptr %t0
}

define dso_local ptr @"?ri@n1@@YAAEAHAEAH@Z"(ptr %a0) {
L0:
  %v162 = alloca ptr, align 8
  store ptr %a0, ptr %v162, align 8
  %t0 = load ptr, ptr %v162, align 8
  ret ptr %t0
}

define dso_local ptr @"?rs@n1@@YAAEBUS@1@AEAU21@@Z"(ptr %a0) {
L0:
  %v164 = alloca ptr, align 8
  store ptr %a0, ptr %v164, align 8
  %t0 = load ptr, ptr %v164, align 8
  ret ptr %t0
}

define dso_local void @"?fnv@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v178 = alloca i32, align 4
  store i32 %a0, ptr %v178, align 4
  ret void
}

define dso_local i32 @"?g@n2@@YAH$$QEAPEBX@Z"(ptr %a0) {
L0:
  %v182 = alloca ptr, align 8
  store ptr %a0, ptr %v182, align 8
  ret i32 2
}

define dso_local i32 @"?g@n2@@YAHAEBQEAX@Z"(ptr %a0) {
L0:
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v184, align 8
  ret i32 4
}

define dso_local i32 @"?h@n2@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v186 = alloca ptr, align 8
  store ptr %a0, ptr %v186, align 8
  ret i32 2
}

define dso_local i32 @"?h@n2@@YAHAEBQEAX@Z"(ptr %a0) {
L0:
  %v188 = alloca ptr, align 8
  store ptr %a0, ptr %v188, align 8
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v196 = alloca i32, align 4
  store i32 7, ptr %v196, align 4
  %t0 = call i32 @"?t2@n0@@YAHXZ"()
  %t1 = load i32, ptr %v196, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v196, align 4
  %t3 = call i32 @"?t3@n0@@YAHXZ"()
  %t4 = load i32, ptr %v196, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v196, align 4
  %t6 = call i32 @"?t4@n0@@YAHXZ"()
  %t7 = load i32, ptr %v196, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v196, align 4
  %t9 = call i32 @"?t5@n0@@YAHXZ"()
  %t10 = load i32, ptr %v196, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v196, align 4
  %t12 = call i32 @"?t6@n0@@YAHXZ"()
  %t13 = load i32, ptr %v196, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v196, align 4
  %t15 = call i32 @"?t7@n0@@YAHXZ"()
  %t16 = load i32, ptr %v196, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v196, align 4
  %t18 = call i32 @"?t1@n1@@YAHXZ"()
  %t19 = load i32, ptr %v196, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v196, align 4
  %t21 = call i32 @"?t2@n1@@YAHXZ"()
  %t22 = load i32, ptr %v196, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v196, align 4
  %t24 = call i32 @"?t3@n1@@YAHXZ"()
  %t25 = load i32, ptr %v196, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v196, align 4
  %t27 = call i32 @"?t4@n1@@YAHXZ"()
  %t28 = load i32, ptr %v196, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v196, align 4
  %t30 = call i32 @"?t5@n1@@YAHXZ"()
  %t31 = load i32, ptr %v196, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v196, align 4
  %t33 = call i32 @"?t6@n1@@YAHXZ"()
  %t34 = load i32, ptr %v196, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v196, align 4
  %t36 = call i32 @"?t7@n1@@YAHXZ"()
  %t37 = load i32, ptr %v196, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v196, align 4
  %t39 = call i32 @"?t8@n1@@YAHXZ"()
  %t40 = load i32, ptr %v196, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v196, align 4
  %t42 = call i32 @"?t9@n2@@YAHXZ"()
  %t43 = load i32, ptr %v196, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v196, align 4
  %t45 = call i32 @"?t10@n2@@YAHXZ"()
  %t46 = load i32, ptr %v196, align 4
  %t47 = call i32 @"?add@@YAIIH@Z"(i32 %t46, i32 %t45)
  store i32 %t47, ptr %v196, align 4
  %t48 = load i32, ptr %v196, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  store i32 5, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 6, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v41, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?g2@n0@@YAHUB@1@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  store i32 %a0, ptr %v192, align 4
  store i32 %a1, ptr %v193, align 4
  %t0 = load i32, ptr %v192, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v193, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0T@n0@@QEAA@H@Z"(ptr %v51, i32 10)
  %t1 = call ptr @"??0S@n0@@QEAA@AEBU01@@Z"(ptr %m0, ptr %v51)
  %t2 = call i32 @"?h@n0@@YAHUS@1@@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = call i32 @"?k@n0@@YAHAEBUS@1@@Z"(ptr %v51)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??0T@n0@@QEAA@H@Z"(ptr %m1, i32 3)
  %t8 = call i32 @"?l@n0@@YAH$$QEAUS@1@@Z"(ptr %m1)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v57, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?m@n0@@YAHUB@1@@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?n@n0@@YAHUP@1@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v75 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?o@n0@@YAHAEBUB@1@@Z"(ptr %v75)
  %t1 = mul nsw i32 %t0, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t2 = call i32 @"?o@n0@@YAH$$QEAUB@1@@Z"(ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v81 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v81, i64 8, i1 false)
  %t0 = call i32 @"?p@n0@@YAHAEAY00$$CBUD@1@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v122, i32 10)
  %t1 = call ptr @"??0W@n1@@QEAA@AEBUS@1@@Z"(ptr %v123, ptr %v122)
  %t2 = load i32, ptr %v123, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load i32, ptr @"?log@n1@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %v122)
  %t6 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t6, ptr %v124, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t7 = load i32, ptr %v124, align 4
  ret i32 %t7
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v126 = alloca [4 x i8], align 4
  %v127 = alloca [4 x i8], align 4
  %v128 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v126, i32 10)
  %t1 = call ptr @"??0S@n1@@QEAA@H@Z"(ptr %m0, i32 3)
  %t2 = call ptr @"??0W@n1@@QEAA@AEBUS@1@@Z"(ptr %v127, ptr %m0)
  call void @"??1S@n1@@QEAA@XZ"(ptr %m0)
  call void @"?m@W@n1@@QEAAXAEBUS@2@@Z"(ptr %v127, ptr %v126)
  %t3 = load i32, ptr %v127, align 4
  %t4 = mul nsw i32 %t3, 10000
  %t5 = load i32, ptr @"?log@n1@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?log@n1@@3HA", align 4
  %t7 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %m1, i32 7)
  call void @"?m@W@n1@@QEAAXAEBUS@2@@Z"(ptr %v127, ptr %m1)
  call void @"??1S@n1@@QEAA@XZ"(ptr %m1)
  %t8 = load i32, ptr %v127, align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = load i32, ptr @"?log@n1@@3HA", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %v126)
  %t12 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t12, ptr %v128, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t13 = load i32, ptr %v128, align 4
  ret i32 %t13
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v130 = alloca [4 x i8], align 4
  %v131 = alloca [4 x i8], align 4
  %v132 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v130, i32 10)
  %t1 = call ptr @"??0S@n1@@QEAA@H@Z"(ptr %m0, i32 3)
  %t2 = call ptr @"??0W@n1@@QEAA@AEBUS@1@@Z"(ptr %v131, ptr %m0)
  call void @"??1S@n1@@QEAA@XZ"(ptr %m0)
  %t3 = call i32 @"??RW@n1@@QEAAHAEBUS@1@@Z"(ptr %v131, ptr %v130)
  %t4 = mul nsw i32 %t3, 10000
  %t5 = load i32, ptr @"?log@n1@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?log@n1@@3HA", align 4
  %t7 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %m1, i32 7)
  %t8 = call i32 @"?st@W@n1@@SAH$$QEAUS@2@@Z"(ptr %m1)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = load i32, ptr @"?log@n1@@3HA", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %m1)
  call void @"??4W@n1@@QEAAXAEBUS@1@@Z"(ptr %v131, ptr %v130)
  %t12 = load i32, ptr %v131, align 4
  %t13 = mul nsw i32 %t12, 10000
  %t14 = load i32, ptr @"?log@n1@@3HA", align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %v130)
  %t16 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t16, ptr %v132, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t17 = load i32, ptr %v132, align 4
  ret i32 %t17
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v134 = alloca [4 x i8], align 4
  %v135 = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  %v137 = alloca ptr, align 8
  %v138 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v134, i32 10)
  store ptr %v134, ptr %v135, align 8
  %t1 = load ptr, ptr %v135, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load i32, ptr @"?log@n1@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?log@n1@@3HA", align 4
  store ptr %v134, ptr %v136, align 8
  %t6 = load ptr, ptr %v136, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10000
  %t9 = load i32, ptr @"?log@n1@@3HA", align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr @"?log@n1@@3HA", align 4
  %t11 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %m0, i32 4)
  store ptr %m0, ptr %v137, align 8
  %t12 = load ptr, ptr %v137, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = load i32, ptr @"?log@n1@@3HA", align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %m0)
  call void @"??1S@n1@@QEAA@XZ"(ptr %v134)
  %t17 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t17, ptr %v138, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t18 = load i32, ptr %v138, align 4
  ret i32 %t18
}

define internal i32 @"?t5@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v140 = alloca [4 x i8], align 4
  %v141 = alloca [8 x i8], align 8
  %v142 = alloca [8 x i8], align 8
  %v143 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v140, i32 10)
  call void @llvm.memset.p0.i64(ptr align 8 %v141, i8 0, i64 8, i1 false)
  store ptr %v140, ptr %v141, align 8
  %t1 = load ptr, ptr %v141, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load i32, ptr @"?log@n1@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?log@n1@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v142, i8 0, i64 8, i1 false)
  store ptr %v140, ptr %v142, align 8
  %t6 = load ptr, ptr %v142, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10000
  %t9 = load i32, ptr @"?log@n1@@3HA", align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr @"?log@n1@@3HA", align 4
  store i32 1, ptr %m0, align 4
  %t11 = call i32 @"??$tf@H@n1@@YAHAEBHAEBUS@0@@Z"(ptr %m0, ptr %v140)
  %t12 = mul nsw i32 %t11, 10000
  %t13 = load i32, ptr @"?log@n1@@3HA", align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %v140)
  %t15 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t15, ptr %v143, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t16 = load i32, ptr %v143, align 4
  ret i32 %t16
}

define internal i32 @"?t6@n1@@YAHXZ"() {
L0:
  %v152 = alloca [4 x i8], align 4
  %v153 = alloca [8 x i8], align 8
  %v154 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v152, i32 10)
  %t1 = call ptr @"??0R@n1@@QEAA@AEBUS@1@@Z"(ptr %v153, ptr %v152)
  %t2 = load ptr, ptr %v153, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10000
  %t5 = load i32, ptr @"?log@n1@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?log@n1@@3HA", align 4
  %t7 = call ptr @"?gt@n1@@YAAEBUS@1@AEAUT@1@@Z"(ptr %v152)
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = load i32, ptr @"?log@n1@@3HA", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %v152)
  %t12 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t12, ptr %v154, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t13 = load i32, ptr %v154, align 4
  ret i32 %t13
}

define internal i32 @"?t7@n1@@YAHXZ"() {
L0:
  %v156 = alloca [4 x i8], align 4
  %v157 = alloca [4 x i8], align 4
  %v158 = alloca [4 x i8], align 4
  %v159 = alloca ptr, align 8
  %v160 = alloca i32, align 4
  %t0 = call ptr @"??0T@n1@@QEAA@H@Z"(ptr %v156, i32 10)
  %t1 = call ptr @"??0S@n1@@QEAA@AEBU01@@Z"(ptr %v157, ptr %v156)
  %t2 = load i32, ptr %v157, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load i32, ptr @"?log@n1@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?log@n1@@3HA", align 4
  %t6 = call ptr @"??0S@n1@@QEAA@AEBU01@@Z"(ptr %v158, ptr %v156)
  %t7 = load i32, ptr %v158, align 4
  %t8 = mul nsw i32 %t7, 10000
  %t9 = load i32, ptr @"?log@n1@@3HA", align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr @"?log@n1@@3HA", align 4
  %t11 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t12 = call ptr @"??0S@n1@@QEAA@AEBU01@@Z"(ptr %t11, ptr %v156)
  store ptr %t11, ptr %v159, align 8
  %t13 = load ptr, ptr %v159, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10000
  %t16 = load i32, ptr @"?log@n1@@3HA", align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr @"?log@n1@@3HA", align 4
  call void @"??1S@n1@@QEAA@XZ"(ptr %v158)
  call void @"??1S@n1@@QEAA@XZ"(ptr %v157)
  call void @"??1S@n1@@QEAA@XZ"(ptr %v156)
  %t18 = load i32, ptr @"?log@n1@@3HA", align 4
  store i32 %t18, ptr %v160, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t19 = load i32, ptr %v160, align 4
  ret i32 %t19
}

define internal i32 @"?t8@n1@@YAHXZ"() {
L0:
  %v174 = alloca [12 x i8], align 4
  %v175 = alloca [4 x i8], align 4
  %v176 = alloca i32, align 4
  %t0 = call ptr @"?ri@n1@@YAAEAHAEAH@Z"(ptr @"?gi@n1@@3HA")
  store i32 7, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v174, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v174, i8 0, i64 8, i1 false)
  store i32 1, ptr %v174, align 4
  %t1 = getelementptr inbounds i8, ptr %v174, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v174, i64 8
  %t3 = call ptr @"??0S@n1@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = call ptr @"??AV2@n1@@QEAAAEAHH@Z"(ptr %v174, i32 1)
  store i32 9, ptr %t4, align 4
  %t5 = call ptr @"??0S@n1@@QEAA@H@Z"(ptr %v175, i32 3)
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t6 = call ptr @"?rs@n1@@YAAEBUS@1@AEAU21@@Z"(ptr %v175)
  %t7 = icmp eq ptr %t6, %v175
  %t8 = zext i1 %t7 to i32
  store i32 %t8, ptr %v176, align 4
  %t9 = call ptr @"?get@V2@n1@@QEBAAEBUS@2@XZ"(ptr %v174)
  %t10 = getelementptr inbounds i8, ptr %v174, i64 8
  %t11 = icmp eq ptr %t9, %t10
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v176, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v176, align 4
  store i32 0, ptr @"?log@n1@@3HA", align 4
  %t16 = load i32, ptr @"?gi@n1@@3HA", align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v174, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = add nsw i32 %t17, %t22
  %t24 = load i32, ptr %v176, align 4
  %t25 = add nsw i32 %t23, %t24
  call void @"??1S@n1@@QEAA@XZ"(ptr %v175)
  %t26 = getelementptr inbounds i8, ptr %v174, i64 8
  call void @"??1S@n1@@QEAA@XZ"(ptr %t26)
  ret i32 %t25
}

define internal i32 @"?t9@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  store ptr @"?fnv@n2@@YAXH@Z", ptr %m0, align 8
  %t0 = call i32 @"?g@n2@@YAHAEBQEAX@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  store ptr @"?gi@n2@@3HA", ptr %m1, align 8
  %t2 = call i32 @"?g@n2@@YAHAEBQEAX@Z"(ptr %m1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?gp@n2@@3PEAHEA", align 8
  store ptr %t5, ptr %m2, align 8
  %t6 = call i32 @"?g@n2@@YAHAEBQEAX@Z"(ptr %m2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"?t10@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  store ptr @"?gi@n2@@3HA", ptr %m0, align 8
  %t0 = call i32 @"?h@n2@@YAHAEBQEAX@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr @"?gp@n2@@3PEAHEA", align 8
  store ptr %t2, ptr %m1, align 8
  %t3 = call i32 @"?h@n2@@YAHAEBQEAX@Z"(ptr %m1)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0T@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = call ptr @"??0S@n0@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v96, align 4
  %t2 = call ptr @"??0S@n1@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@n1@@QEAA@AEBUS@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v101, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v101, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0W@n1@@QEAA@AEBUS@1@@Z" = comdat any

define linkonce_odr dso_local void @"??1S@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@n1@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?log@n1@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@n1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v87, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?m@W@n1@@QEAAXAEBUS@2@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %v103, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"?m@W@n1@@QEAAXAEBUS@2@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RW@n1@@QEAAHAEBUS@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v107, align 8
  %t0 = load ptr, ptr %v107, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??RW@n1@@QEAAHAEBUS@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?st@W@n1@@SAH$$QEAUS@2@@Z"(ptr %a0) comdat {
L0:
  %v105 = alloca ptr, align 8
  store ptr %a0, ptr %v105, align 8
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?st@W@n1@@SAH$$QEAUS@2@@Z" = comdat any

define linkonce_odr dso_local void @"??4W@n1@@QEAAXAEBUS@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??4W@n1@@QEAAXAEBUS@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tf@H@n1@@YAHAEBHAEBUS@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v117 = alloca ptr, align 8
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v117, align 8
  store ptr %a1, ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$tf@H@n1@@YAHAEBHAEBUS@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@n1@@QEAA@AEBUS@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v147, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v147, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@n1@@QEAA@AEBUS@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@n1@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v89, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?log@n1@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?log@n1@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@n1@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??AV2@n1@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v169 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v169, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v169, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??AV2@n1@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@V2@n1@@QEBAAEBUS@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?get@V2@n1@@QEBAAEBUS@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@n0@@QEAA@H@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

