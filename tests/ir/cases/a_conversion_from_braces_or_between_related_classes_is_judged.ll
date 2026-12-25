target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

@"?the_other@@3UOther@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?by_number@@YAHAEBUHeld@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  call void @"?note@@YAXH@Z"(i32 702)
  ret i32 3
}

define dso_local i32 @"?by_number@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  call void @"?note@@YAXH@Z"(i32 721)
  %t0 = load i32, ptr %v38, align 4
  ret i32 %t0
}

define dso_local i32 @"?by_any@@YAHH@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  call void @"?note@@YAXH@Z"(i32 700)
  ret i32 1
}

define dso_local i32 @"?by_any@@YAHAEBUAny@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  call void @"?note@@YAXH@Z"(i32 701)
  ret i32 2
}

define dso_local i32 @"?list_or_bool@@YAHU?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  call void @"?note@@YAXH@Z"(i32 710)
  ret i32 1
}

define dso_local i32 @"?list_or_bool@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v46 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v46, align 1
  call void @"?note@@YAXH@Z"(i32 711)
  ret i32 3
}

define dso_local i32 @"?beside_explicit@@YAHH@Z"(i32 %a0) {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  call void @"?note@@YAXH@Z"(i32 720)
  ret i32 1
}

define dso_local i32 @"?beside_explicit@@YAHUExplicit@@@Z"(i32 %a0) {
L0:
  %v55 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v55, align 4
  call void @"?note@@YAXH@Z"(i32 721)
  ret i32 2
}

define dso_local i32 @"?by_base@@YAHUTakes@@@Z"(i32 %a0) {
L0:
  %v67 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v67, align 4
  call void @"?note@@YAXH@Z"(i32 730)
  ret i32 1
}

define dso_local i32 @"?by_base@@YAHAEBUPlain@@@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  call void @"?note@@YAXH@Z"(i32 731)
  ret i32 4
}

define dso_local i32 @"?by_double@@YAHN@Z"(double %a0) {
L0:
  %v88 = alloca double, align 8
  store double %a0, ptr %v88, align 8
  call void @"?note@@YAXH@Z"(i32 740)
  ret i32 1
}

define dso_local i32 @"?by_other@@YAHUOther@@@Z"(i8 %a0) {
L0:
  %v96 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v96, align 1
  call void @"?note@@YAXH@Z"(i32 750)
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %v131 = alloca [4 x i8], align 4
  %v132 = alloca [1 x i8], align 1
  %v133 = alloca [1 x i8], align 1
  %v134 = alloca ptr, align 8
  %v135 = alloca [4 x i8], align 4
  %v136 = alloca [4 x i8], align 4
  %v137 = alloca [1 x i8], align 1
  %v138 = alloca [1 x i8], align 1
  %v139 = alloca [4 x i8], align 4
  %v140 = alloca [4 x i8], align 4
  %v141 = alloca [4 x i8], align 4
  store i32 5, ptr %v131, align 4
  %t0 = call i32 @"?by_number@@YAHAEBUHeld@@@Z"(ptr %v131)
  call void @"?note@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?by_any@@YAHAEBUAny@@@Z"(ptr %v132)
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??BHeld@@QEGAAHXZ"(ptr %v131)
  store i32 %t2, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t4, ptr %t3, align 8
  %t5 = call i32 @"?list_or_bool@@YAHU?$initializer_list@H@std@@@Z"(ptr %m0)
  call void @"?note@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??BHeld@@QEGAAHXZ"(ptr %v131)
  %t7 = call i32 @"?beside_explicit@@YAHH@Z"(i32 %t6)
  call void @"?note@@YAXH@Z"(i32 %t7)
  store i32 1, ptr %m4, align 4
  %t8 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %m4, i64 8
  store i32 3, ptr %t9, align 4
  store ptr %m4, ptr %m3, align 8
  %t10 = getelementptr inbounds i8, ptr %m3, i64 8
  %t11 = getelementptr inbounds i8, ptr %m4, i64 12
  store ptr %t11, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t12 = call ptr @"??0FromList@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m2, ptr %m5)
  %t13 = load i32, ptr %m2, align 4
  %t14 = call i32 @"?by_base@@YAHUTakes@@@Z"(i32 %t13)
  call void @"?note@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??BGiver@@QEBAHXZ"(ptr %v133)
  store i32 %t15, ptr %m8, align 4
  store ptr %m8, ptr %m7, align 8
  %t16 = getelementptr inbounds i8, ptr %m7, i64 8
  %t17 = getelementptr inbounds i8, ptr %m8, i64 4
  store ptr %t17, ptr %t16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t18 = call ptr @"??0Item@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m6, ptr %m9)
  store ptr %m6, ptr %v134, align 8
  %t19 = load ptr, ptr %v134, align 8
  %t20 = load i32, ptr %t19, align 4
  call void @"?note@@YAXH@Z"(i32 %t20)
  store i32 1, ptr %v135, align 4
  store i32 1, ptr %v136, align 4
  br i1 true, label %L1, label %L2
L1:
  %t21 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v135)
  br label %L3
L2:
  %t22 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v136)
  br label %L3
L3:
  %t23 = phi i32 [ %t21, %L1 ], [ %t22, %L2 ]
  %t24 = sitofp i32 %t23 to double
  %t25 = call i32 @"?by_double@@YAHN@Z"(double %t24)
  call void @"?note@@YAXH@Z"(i32 %t25)
  %t26 = load i32, ptr @"?h@@3IA", align 4
  %t27 = and i32 %t26, 1
  %t28 = icmp ne i32 %t27, 0
  br i1 %t28, label %L4, label %L5
L4:
  %t29 = call ptr @"??BRefers@@QEBAAEAUOther@@XZ"(ptr %v137)
  br label %L6
L5:
  br label %L6
L6:
  %t30 = phi ptr [ %t29, %L4 ], [ %v138, %L5 ]
  %t31 = load i8, ptr %m10, align 1
  %t32 = call i32 @"?by_other@@YAHUOther@@@Z"(i8 %t31)
  call void @"?note@@YAXH@Z"(i32 %t32)
  %t33 = load i32, ptr @"?h@@3IA", align 4
  %t34 = and i32 %t33, 2
  %t35 = icmp ne i32 %t34, 0
  br i1 %t35, label %L7, label %L8
L7:
  %t36 = call ptr @"??BRefers@@QEBAAEAUOther@@XZ"(ptr %v137)
  br label %L9
L8:
  br label %L9
L9:
  %t37 = phi ptr [ %t36, %L7 ], [ %v138, %L8 ]
  %t38 = load i8, ptr %m11, align 1
  %t39 = call i32 @"?by_other@@YAHUOther@@@Z"(i8 %t38)
  call void @"?note@@YAXH@Z"(i32 %t39)
  %t40 = call ptr @"??0Compared@@QEAA@XZ"(ptr %v139)
  %t41 = sitofp i32 3 to double
  %t42 = call ptr @"??0Compared@@QEAA@N@Z"(ptr %m12, double %t41)
  %t43 = call zeroext i1 @"??8Compared@@QEBA_NAEBU0@@Z"(ptr %v139, ptr %m12)
  %t44 = zext i1 %t43 to i32
  call void @"?note@@YAXH@Z"(i32 %t44)
  store i32 1, ptr %v140, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 4, i1 false)
  store i32 1, ptr %m13, align 4
  %t45 = call i32 @"??$?BH@Anything@@QEBAHXZ"(ptr %m13)
  %t46 = call zeroext i1 @"??8@YA_NAEBUFriendly@@H@Z"(ptr %v140, i32 %t45)
  %t47 = zext i1 %t46 to i32
  call void @"?note@@YAXH@Z"(i32 %t47)
  store i32 4, ptr %v141, align 4
  %t48 = load i32, ptr %v141, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 4, i1 false)
  store i32 4, ptr %m14, align 4
  %t49 = load i32, ptr %m14, align 4
  %t50 = add nsw i32 %t48, %t49
  call void @"?note@@YAXH@Z"(i32 %t50)
  %t51 = load i32, ptr @"?h@@3IA", align 4
  %t52 = urem i32 %t51, 100000007
  ret i32 %t52
}

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 131
  %t2 = load i32, ptr %v22, align 4
  %t3 = add i32 %t1, %t2
  %t4 = add i32 %t3, 1
  store i32 %t4, ptr @"?h@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??BHeld@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 20)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BHeld@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0FromList@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 7
  store i32 %t5, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 7)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0FromList@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BGiver@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 120)
  ret i32 3
}

$"??BGiver@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 8, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 7)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Item@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNumber@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 20)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BNumber@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRefers@@QEBAAEAUOther@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 126)
  ret ptr @"?the_other@@3UOther@@A"
}

$"??BRefers@@QEBAAEAUOther@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Compared@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Compared@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Compared@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v107, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v107, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 105)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Compared@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Compared@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v109, align 8
  call void @"?note@@YAXH@Z"(i32 150)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v109, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Compared@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@Anything@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 124)
  ret i32 0
}

$"??$?BH@Anything@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUFriendly@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v114 = alloca ptr, align 8
  %v115 = alloca i32, align 4
  store ptr %a0, ptr %v114, align 8
  store i32 %a1, ptr %v115, align 4
  call void @"?note@@YAXH@Z"(i32 51)
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v115, align 4
  %t3 = icmp eq i32 %t1, %t2
  ret i1 %t3
}

$"??8@YA_NAEBUFriendly@@H@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

