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

define dso_local i32 @"?by_value@@YAHUListed@@@Z"(ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  ret i32 1
}

define dso_local void @"?made@@YA?AUListed@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = call ptr @"??0Listed@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?by_double@@YAHN@Z"(double %a0) {
L0:
  %v103 = alloca double, align 8
  store double %a0, ptr %v103, align 8
  call void @"?note@@YAXH@Z"(i32 740)
  ret i32 1
}

define dso_local i32 @"?by_other@@YAHUOther@@@Z"(i8 %a0) {
L0:
  %v111 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v111, align 1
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
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca [1 x i8], align 1
  %v148 = alloca [4 x i8], align 4
  %v149 = alloca [4 x i8], align 4
  %v150 = alloca [4 x i8], align 4
  %v151 = alloca [4 x i8], align 4
  %v152 = alloca [4 x i8], align 4
  %v153 = alloca [1 x i8], align 1
  %v154 = alloca ptr, align 8
  %v155 = alloca [4 x i8], align 4
  %v156 = alloca [4 x i8], align 4
  %v157 = alloca [1 x i8], align 1
  %v158 = alloca [1 x i8], align 1
  %v159 = alloca [4 x i8], align 4
  %v160 = alloca [4 x i8], align 4
  %v161 = alloca [4 x i8], align 4
  store i32 5, ptr %v146, align 4
  %t0 = call i32 @"?by_number@@YAHAEBUHeld@@@Z"(ptr %v146)
  call void @"?note@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?by_any@@YAHAEBUAny@@@Z"(ptr %v147)
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??BHeld@@QEGAAHXZ"(ptr %v146)
  store i32 %t2, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t4, ptr %t3, align 8
  %t5 = call i32 @"?list_or_bool@@YAHU?$initializer_list@H@std@@@Z"(ptr %m0)
  call void @"?note@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??BHeld@@QEGAAHXZ"(ptr %v146)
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
  %t15 = call ptr @"??0Listed@@QEAA@XZ"(ptr %v148)
  %t16 = call ptr @"??0Listed@@QEAA@XZ"(ptr %v149)
  %t17 = call ptr @"??0Listed@@QEAA@AEBU0@@Z"(ptr %v150, ptr %v148)
  %t18 = call ptr @"??0Listed@@QEAA@AEBU0@@Z"(ptr %v151, ptr %v148)
  %t19 = call ptr @"??0Listed@@QEAA@AEBU0@@Z"(ptr %v152, ptr %v149)
  %t20 = call ptr @"??0Listed@@QEAA@AEBU0@@Z"(ptr %m6, ptr %v148)
  %t21 = call i32 @"?by_value@@YAHUListed@@@Z"(ptr %m6)
  call void @"?note@@YAXH@Z"(i32 %t21)
  call void @"?made@@YA?AUListed@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m7, ptr %v148)
  %t22 = load i32, ptr %m7, align 4
  call void @"?note@@YAXH@Z"(i32 %t22)
  %t23 = load i32, ptr %v150, align 4
  %t24 = load i32, ptr %v151, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr %v152, align 4
  %t27 = add nsw i32 %t25, %t26
  call void @"?note@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"??BGiver@@QEBAHXZ"(ptr %v153)
  store i32 %t28, ptr %m10, align 4
  store ptr %m10, ptr %m9, align 8
  %t29 = getelementptr inbounds i8, ptr %m9, i64 8
  %t30 = getelementptr inbounds i8, ptr %m10, i64 4
  store ptr %t30, ptr %t29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t31 = call ptr @"??0Item@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m8, ptr %m11)
  store ptr %m8, ptr %v154, align 8
  %t32 = load ptr, ptr %v154, align 8
  %t33 = load i32, ptr %t32, align 4
  call void @"?note@@YAXH@Z"(i32 %t33)
  store i32 1, ptr %v155, align 4
  store i32 1, ptr %v156, align 4
  br i1 true, label %L1, label %L2
L1:
  %t34 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v155)
  br label %L3
L2:
  %t35 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v156)
  br label %L3
L3:
  %t36 = phi i32 [ %t34, %L1 ], [ %t35, %L2 ]
  %t37 = sitofp i32 %t36 to double
  %t38 = call i32 @"?by_double@@YAHN@Z"(double %t37)
  call void @"?note@@YAXH@Z"(i32 %t38)
  %t39 = load i32, ptr @"?h@@3IA", align 4
  %t40 = and i32 %t39, 1
  %t41 = icmp ne i32 %t40, 0
  br i1 %t41, label %L4, label %L5
L4:
  %t42 = call ptr @"??BRefers@@QEBAAEAUOther@@XZ"(ptr %v157)
  br label %L6
L5:
  br label %L6
L6:
  %t43 = phi ptr [ %t42, %L4 ], [ %v158, %L5 ]
  %t44 = load i8, ptr %m12, align 1
  %t45 = call i32 @"?by_other@@YAHUOther@@@Z"(i8 %t44)
  call void @"?note@@YAXH@Z"(i32 %t45)
  %t46 = load i32, ptr @"?h@@3IA", align 4
  %t47 = and i32 %t46, 2
  %t48 = icmp ne i32 %t47, 0
  br i1 %t48, label %L7, label %L8
L7:
  %t49 = call ptr @"??BRefers@@QEBAAEAUOther@@XZ"(ptr %v157)
  br label %L9
L8:
  br label %L9
L9:
  %t50 = phi ptr [ %t49, %L7 ], [ %v158, %L8 ]
  %t51 = load i8, ptr %m13, align 1
  %t52 = call i32 @"?by_other@@YAHUOther@@@Z"(i8 %t51)
  call void @"?note@@YAXH@Z"(i32 %t52)
  %t53 = call ptr @"??0Compared@@QEAA@XZ"(ptr %v159)
  %t54 = sitofp i32 3 to double
  %t55 = call ptr @"??0Compared@@QEAA@N@Z"(ptr %m14, double %t54)
  %t56 = call zeroext i1 @"??8Compared@@QEBA_NAEBU0@@Z"(ptr %v159, ptr %m14)
  %t57 = zext i1 %t56 to i32
  call void @"?note@@YAXH@Z"(i32 %t57)
  store i32 1, ptr %v160, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 4, i1 false)
  store i32 1, ptr %m15, align 4
  %t58 = call i32 @"??$?BH@Anything@@QEBAHXZ"(ptr %m15)
  %t59 = call zeroext i1 @"??8@YA_NAEBUFriendly@@H@Z"(ptr %v160, i32 %t58)
  %t60 = zext i1 %t59 to i32
  call void @"?note@@YAXH@Z"(i32 %t60)
  store i32 4, ptr %v161, align 4
  %t61 = load i32, ptr %v161, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 4, i1 false)
  store i32 4, ptr %m16, align 4
  %t62 = load i32, ptr %m16, align 4
  %t63 = add nsw i32 %t61, %t62
  call void @"?note@@YAXH@Z"(i32 %t63)
  %t64 = load i32, ptr @"?h@@3IA", align 4
  %t65 = urem i32 %t64, 100000007
  ret i32 %t65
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

define linkonce_odr dso_local ptr @"??0Listed@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v75, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Listed@@QEAA@AEBU0@@Z" = comdat any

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

define linkonce_odr dso_local ptr @"??0Listed@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Listed@@QEAA@XZ" = comdat any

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
  %v90 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v90, align 8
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
  %v122 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v122, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v122, align 8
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
  %v124 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v124, align 8
  call void @"?note@@YAXH@Z"(i32 150)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v124, align 8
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
  %v129 = alloca ptr, align 8
  %v130 = alloca i32, align 4
  store ptr %a0, ptr %v129, align 8
  store i32 %a1, ptr %v130, align 4
  call void @"?note@@YAXH@Z"(i32 51)
  %t0 = load ptr, ptr %v129, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v130, align 4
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

