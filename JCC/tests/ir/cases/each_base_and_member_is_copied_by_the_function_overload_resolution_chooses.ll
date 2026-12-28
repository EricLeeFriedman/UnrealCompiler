target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@n0@@3HA" = dso_local global i32 0, align 4

@"?g@n1@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?lg@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?g@n0@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v13, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?g@n0@@3HA", align 4
  ret void
}

define dso_local void @"?lg@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr @"?g@n1@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v86, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?g@n1@@3HA", align 4
  ret void
}

define dso_local void @"?fa@n1@@YA?AUA@1@U21@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = call ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %ret, ptr %t0)
  call void @"??1L@n1@@QEAA@XZ"(ptr %a0)
  ret void
}

define dso_local void @"?fb@n1@@YA?AUB@1@U21@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = call ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %a0, i64 4
  call void @"??1L@n1@@QEAA@XZ"(ptr %t5)
  call void @"??1L@n1@@QEAA@XZ"(ptr %a0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v121 = alloca i32, align 4
  store i32 7, ptr %v121, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v121, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v121, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v121, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v121, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v121, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v121, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v121, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v121, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v121, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v121, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v121, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v121, align 4
  %t18 = call i32 @"?t1@n1@@YAHXZ"()
  %t19 = load i32, ptr %v121, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v121, align 4
  %t21 = call i32 @"?t2@n1@@YAHXZ"()
  %t22 = load i32, ptr %v121, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v121, align 4
  %t24 = load i32, ptr %v121, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  call void @"?lg@n1@@YAXH@Z"(i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@n1@@QEAA@AEAU01@@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?lg@n1@@YAXH@Z"(i32 3)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n1@@QEAA@XZ" = comdat any

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v66 = alloca [12 x i8], align 4
  %v67 = alloca [12 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0C@n0@@QEAA@XZ"(ptr %v66)
  %t1 = load i32, ptr %v66, align 4
  store i32 %t1, ptr %v67, align 4
  %t2 = getelementptr inbounds i8, ptr %v67, i64 4
  %t3 = getelementptr inbounds i8, ptr %v66, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v67, i64 8
  %t6 = getelementptr inbounds i8, ptr %v66, i64 8
  %t7 = call ptr @"??0T@n0@@QEAA@AEBU01@@Z"(ptr %t5, ptr %t6)
  %t8 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t8
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v117 = alloca i32, align 4
  %v118 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  store i32 %a1, ptr %v118, align 4
  %t0 = load i32, ptr %v117, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v118, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v69 = alloca [12 x i8], align 4
  %v70 = alloca [12 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0C@n0@@QEAA@XZ"(ptr %v69)
  %t1 = call ptr @"??0L@n0@@QEAA@AEAU01@@Z"(ptr %v70, ptr %v69)
  %t2 = getelementptr inbounds i8, ptr %v70, i64 4
  %t3 = getelementptr inbounds i8, ptr %v69, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v70, i64 8
  %t6 = getelementptr inbounds i8, ptr %v69, i64 8
  %t7 = call ptr @"??$?0AEAUT@n0@@@T@n0@@QEAA@AEAU01@@Z"(ptr %t5, ptr %t6)
  %t8 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t8
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v72)
  %t1 = getelementptr inbounds i8, ptr %v72, i64 4
  %t2 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t1)
  %t3 = load i32, ptr %v72, align 4
  store i32 %t3, ptr %v73, align 4
  %t4 = getelementptr inbounds i8, ptr %v73, i64 4
  %t5 = getelementptr inbounds i8, ptr %v72, i64 4
  %t6 = call ptr @"??0T@n0@@QEAA@AEBU01@@Z"(ptr %t4, ptr %t5)
  %t7 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t7
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v75 = alloca [8 x i8], align 4
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [8 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v75)
  %t1 = getelementptr inbounds i8, ptr %v75, i64 4
  %t2 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v76)
  %t4 = getelementptr inbounds i8, ptr %v76, i64 4
  %t5 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t4)
  %t6 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v77)
  %t7 = getelementptr inbounds i8, ptr %v77, i64 4
  %t8 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t7)
  %t9 = call ptr @"??4L@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %v75, ptr %v77)
  %t10 = getelementptr inbounds i8, ptr %v75, i64 4
  %t11 = getelementptr inbounds i8, ptr %v77, i64 4
  %t12 = call ptr @"??4T@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %t10, ptr %t11)
  %t13 = call ptr @"??4L@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %v76, ptr %v75)
  %t14 = getelementptr inbounds i8, ptr %v76, i64 4
  %t15 = getelementptr inbounds i8, ptr %v75, i64 4
  %t16 = call ptr @"??4T@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %t14, ptr %t15)
  %t17 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t17
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v79 = alloca [8 x i8], align 4
  %v80 = alloca [8 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v79)
  %t1 = getelementptr inbounds i8, ptr %v79, i64 4
  %t2 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v80)
  %t4 = getelementptr inbounds i8, ptr %v80, i64 4
  %t5 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t4)
  %t6 = call ptr @"??4L@n0@@QEAAAEAU01@$$QEBU01@@Z"(ptr %v80, ptr %v79)
  %t7 = getelementptr inbounds i8, ptr %v80, i64 4
  %t8 = getelementptr inbounds i8, ptr %v79, i64 4
  %t9 = call ptr @"??$?4UT@n0@@@T@n0@@QEAAAEAU01@$$QEAU01@@Z"(ptr %t7, ptr %t8)
  %t10 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t10
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %v82 = alloca [8 x i8], align 4
  %v83 = alloca [8 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %v82)
  %t1 = getelementptr inbounds i8, ptr %v82, i64 4
  store i32 0, ptr %t1, align 4
  %t2 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %v83)
  %t3 = getelementptr inbounds i8, ptr %v83, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v83, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = call ptr @"??4T@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %v82, ptr %v83)
  %t6 = getelementptr inbounds i8, ptr %v82, i64 4
  %t7 = getelementptr inbounds i8, ptr %v83, i64 4
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %v82, i64 4
  %t10 = load i32, ptr %t9, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 %t10)
  call void @"??1E@n0@@QEAA@XZ"(ptr %v83)
  call void @"??1E@n0@@QEAA@XZ"(ptr %v82)
  %t11 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t11
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v114 = alloca [4 x i8], align 4
  store i32 0, ptr @"?g@n1@@3HA", align 4
  %t0 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v114)
  %t1 = call ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %m0, ptr %v114)
  call void @"?fa@n1@@YA?AUA@1@U21@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  call void @"??1L@n1@@QEAA@XZ"(ptr %m1)
  call void @"??1L@n1@@QEAA@XZ"(ptr %v114)
  %t2 = load i32, ptr @"?g@n1@@3HA", align 4
  ret i32 %t2
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v116 = alloca [8 x i8], align 4
  store i32 0, ptr @"?g@n1@@3HA", align 4
  %t0 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v116)
  %t1 = getelementptr inbounds i8, ptr %v116, i64 4
  %t2 = call ptr @"??0L@n1@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %m0, ptr %v116)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = getelementptr inbounds i8, ptr %v116, i64 4
  %t6 = call ptr @"??0L@n1@@QEAA@AEAU01@@Z"(ptr %t4, ptr %t5)
  call void @"?fb@n1@@YA?AUB@1@U21@@Z"(ptr sret([8 x i8]) align 4 %m1, ptr %m0)
  %t7 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1L@n1@@QEAA@XZ"(ptr %t7)
  call void @"??1L@n1@@QEAA@XZ"(ptr %m1)
  %t8 = getelementptr inbounds i8, ptr %v116, i64 4
  call void @"??1L@n1@@QEAA@XZ"(ptr %t8)
  call void @"??1L@n1@@QEAA@XZ"(ptr %v116)
  %t9 = load i32, ptr @"?g@n1@@3HA", align 4
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0C@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 6)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@n0@@QEAA@AEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0L@n0@@QEAA@AEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUT@n0@@@T@n0@@QEAA@AEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 7)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUT@n0@@@T@n0@@QEAA@AEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4L@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 4)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4L@n0@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4T@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 8)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4T@n0@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4L@n0@@QEAAAEAU01@$$QEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 5)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4L@n0@@QEAAAEAU01@$$QEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4UT@n0@@@T@n0@@QEAAAEAU01@$$QEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  call void @"?lg@n0@@YAXH@Z"(i32 9)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$?4UT@n0@@@T@n0@@QEAAAEAU01@$$QEAU01@@Z" = comdat any

define linkonce_odr dso_local void @"??1E@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?lg@n0@@YAXH@Z"(i32 10)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@n1@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@n1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@n1@@QEAA@XZ" = comdat any

