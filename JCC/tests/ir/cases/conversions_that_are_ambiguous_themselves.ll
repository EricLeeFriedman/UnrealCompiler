target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C1@n0@@QEAA@H@Z"(ptr %v35, i32 3)
  %t1 = call i32 @"??$g@UC1@n0@@@n0@@YAHAEAUC1@0@@Z"(ptr %v35)
  ret i32 %t1
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v68 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0C1@n1@@QEAA@H@Z"(ptr %v68, i32 3)
  %t1 = call i32 @"??$g@UC1@n1@@@n1@@YAHAEAUC1@0@@Z"(ptr %v68)
  call void @"??1C1@n1@@UEAA@XZ"(ptr %v68)
  ret i32 %t1
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v94 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C1@n2@@QEAA@H@Z"(ptr %v94, i32 3)
  %t1 = call i32 @"??$g@UC1@n2@@@n2@@YAHAEAUC1@0@@Z"(ptr %v94)
  ret i32 %t1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v120 = alloca ptr, align 8
  store ptr null, ptr %v120, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = call i32 @"??$g@UC1@n3@@@n3@@YAHPEAUC1@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@M@n4@@YAHM@Z"(float 0x4004000000000000)
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v171 = alloca ptr, align 8
  store ptr null, ptr %v171, align 8
  %t0 = load ptr, ptr %v171, align 8
  %t1 = call i32 @"??$g@UC1@n5@@@n5@@YAHPEAUC1@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v208 = alloca [1 x i8], align 1
  %v209 = alloca [1 x i8], align 1
  %v210 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@UB@n6@@@n6@@YAHAEAUB@0@H@Z"(ptr %v208, i32 1)
  %t1 = call i32 @"??$f@$$CBUB@n6@@@n6@@YAHAEBUB@0@H@Z"(ptr %v209, i32 1)
  %t2 = mul nsw i32 1000, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v212 = alloca i32, align 4
  store i32 7, ptr %v212, align 4
  %t0 = load i32, ptr %v212, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v212, align 4
  %t4 = load i32, ptr %v212, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v212, align 4
  %t8 = load i32, ptr %v212, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v212, align 4
  %t12 = load i32, ptr %v212, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v212, align 4
  %t16 = load i32, ptr %v212, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v212, align 4
  %t20 = load i32, ptr %v212, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v212, align 4
  %t24 = load i32, ptr %v212, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v212, align 4
  %t28 = load i32, ptr %v212, align 4
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0C1@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v24, align 4
  %t2 = call ptr @"??0C0@n0@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C1@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UC1@n0@@@n0@@YAHAEAUC1@0@@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = sub nsw i32 0, 5
  ret i32 %t0
}

$"??$g@UC1@n0@@@n0@@YAHAEAUC1@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C1@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %v55, align 4
  %t3 = call ptr @"??0C0@n1@@QEAA@H@Z"(ptr %t1, i32 %t2)
  store ptr @"??_7C1@n1@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 12
  %t6 = call ptr @"??0O@n1@@QEAA@H@Z"(ptr %t5, i32 4)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C1@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UC1@n1@@@n1@@YAHAEAUC1@0@@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = sub nsw i32 0, 5
  ret i32 %t0
}

$"??$g@UC1@n1@@@n1@@YAHAEAUC1@0@@Z" = comdat any

define linkonce_odr dso_local void @"??1C1@n1@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C1@n1@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  ret void
}

$"??1C1@n1@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C1@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v79, align 4
  %t2 = call ptr @"??0C0@n2@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C1@n2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UC1@n2@@@n2@@YAHAEAUC1@0@@Z"(ptr %a0) comdat {
L0:
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = sub nsw i32 0, 5
  ret i32 %t0
}

$"??$g@UC1@n2@@@n2@@YAHAEAUC1@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UC1@n3@@@n3@@YAHPEAUC1@0@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@UC1@n3@@@n3@@YAHPEAUC1@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@M@n4@@YAHM@Z"(float %a0) comdat {
L0:
  %v143 = alloca float, align 4
  store float %a0, ptr %v143, align 4
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@M@n4@@YAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UC1@n5@@@n5@@YAHPEAUC1@0@@Z"(ptr %a0) comdat {
L0:
  %v165 = alloca ptr, align 8
  store ptr %a0, ptr %v165, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@UC1@n5@@@n5@@YAHPEAUC1@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UB@n6@@@n6@@YAHAEAUB@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v202 = alloca ptr, align 8
  %v203 = alloca i32, align 4
  %v206 = alloca i32, align 4
  store ptr %a0, ptr %v202, align 8
  store i32 %a1, ptr %v203, align 4
  store i32 0, ptr %v206, align 4
  %t0 = load ptr, ptr %v202, align 8
  %t1 = call i32 @"??$k@H@B@n6@@QECAHPEAH@Z"(ptr %t0, ptr %v203)
  %t2 = mul nsw i32 100, %t1
  %t3 = load i32, ptr %v206, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v206, align 4
  %t5 = load i32, ptr %v206, align 4
  ret i32 %t5
}

$"??$f@UB@n6@@@n6@@YAHAEAUB@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$CBUB@n6@@@n6@@YAHAEBUB@0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v202 = alloca ptr, align 8
  %v203 = alloca i32, align 4
  %v206 = alloca i32, align 4
  store ptr %a0, ptr %v202, align 8
  store i32 %a1, ptr %v203, align 4
  store i32 0, ptr %v206, align 4
  %t0 = load ptr, ptr %v202, align 8
  %t1 = load i32, ptr %v203, align 4
  %t2 = call i32 @"??$g@H@B@n6@@QEBAHH@Z"(ptr %t0, i32 %t1)
  %t3 = load i32, ptr %v206, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v206, align 4
  %t5 = load ptr, ptr %v202, align 8
  %t6 = load i32, ptr %v203, align 4
  %t7 = call i32 @"??$h@H@B@n6@@QEBAHH@Z"(ptr %t5, i32 %t6)
  %t8 = mul nsw i32 10, %t7
  %t9 = load i32, ptr %v206, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v206, align 4
  %t11 = load ptr, ptr %v202, align 8
  %t12 = call i32 @"??$k@PEAH@B@n6@@QEBAHPEAH@Z"(ptr %t11, ptr %v203)
  %t13 = mul nsw i32 100, %t12
  %t14 = load i32, ptr %v206, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v206, align 4
  %t16 = load i32, ptr %v206, align 4
  ret i32 %t16
}

$"??$f@$$CBUB@n6@@@n6@@YAHAEBUB@0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C0@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C0@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0O@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0O@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v73, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C0@n2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@B@n6@@QECAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v194 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v194, align 8
  ret i32 5
}

$"??$k@H@B@n6@@QECAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@B@n6@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v182 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v182, align 4
  ret i32 2
}

$"??$g@H@B@n6@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@B@n6@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v190 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v190, align 4
  ret i32 4
}

$"??$h@H@B@n6@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAH@B@n6@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v198 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v198, align 8
  ret i32 6
}

$"??$k@PEAH@B@n6@@QEBAHPEAH@Z" = comdat any

@"??_7C1@n1@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GC1@n1@@UEAAPEAXI@Z"], comdat, align 8

$"??_7C1@n1@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GC1@n1@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1C1@n1@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC1@n1@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

