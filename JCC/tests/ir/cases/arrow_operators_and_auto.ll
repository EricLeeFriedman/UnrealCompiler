target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?address@@YAPEAHAEAH@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  ret ptr %t0
}

define dso_local i32 @"?autos@@YAHHUImp@@@Z"(i32 %a0, i32 %a1) {
L0:
  %v85 = alloca i32, align 4
  %v86 = alloca [4 x i8], align 4
  %v88 = alloca i32, align 4
  %v89 = alloca i32, align 4
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  %t0 = load i32, ptr %v85, align 4
  store i32 %t0, ptr %v88, align 4
  %t1 = load i32, ptr %v85, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v89, align 4
  store ptr %v85, ptr %v90, align 8
  store ptr %v85, ptr %v91, align 8
  store ptr %v85, ptr %v92, align 8
  %t3 = call ptr @"?address@@YAPEAHAEAH@Z"(ptr %v85)
  store ptr %t3, ptr %v93, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v94, ptr align 4 %v86, i64 4, i1 false)
  store ptr %v86, ptr %v95, align 8
  store ptr %v86, ptr %v96, align 8
  %t4 = load ptr, ptr %v90, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 5
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v91, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %v92, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 2
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %v93, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 3
  store i32 %t15, ptr %t13, align 4
  %t16 = load i32, ptr %v94, align 4
  %t17 = add nsw i32 %t16, 100
  store i32 %t17, ptr %v94, align 4
  %t18 = load ptr, ptr %v96, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, 7
  store i32 %t20, ptr %t18, align 4
  %t21 = load i32, ptr %v88, align 4
  %t22 = load i32, ptr %v89, align 4
  %t23 = mul nsw i32 %t22, 3
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr %v90, align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = load i32, ptr %v94, align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = load ptr, ptr %v95, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  %t33 = load i32, ptr %v86, align 4
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [8 x i8], align 8
  %v100 = alloca [8 x i8], align 8
  %v101 = alloca [4 x i8], align 4
  %v102 = alloca [4 x i8], align 4
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [16 x i8], align 8
  %v105 = alloca [16 x i8], align 8
  %v106 = alloca [8 x i8], align 8
  %v107 = alloca [4 x i8], align 4
  %v108 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 5, ptr %v98, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 8, i1 false)
  store ptr %v98, ptr %v99, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v100, ptr align 8 %v99, i64 8, i1 false)
  %t0 = call ptr @"??CPtr@@QEBAPEAUImp@@XZ"(ptr %v99)
  %t1 = call ptr @"??CPtr@@QEBAPEAUImp@@XZ"(ptr %v99)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  call void @"?set@Imp@@QEAAXH@Z"(ptr %t0, i32 %t3)
  %t4 = call ptr @"??COuter@@QEAAAEAUPtr@@XZ"(ptr %v100)
  %t5 = call ptr @"??CPtr@@QEBAPEAUImp@@XZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 10
  store i32 %t7, ptr %t5, align 4
  %t8 = call ptr @"??0Handle@@QEAA@H@Z"(ptr %v101, i32 4)
  %t9 = call ptr @"??0Handle@@QEAA@H@Z"(ptr %v102, i32 4)
  %t10 = call ptr @"??0Handle@@QEAA@H@Z"(ptr %v103, i32 6)
  %t11 = call ptr @"??0Derived@@QEAA@XZ"(ptr %v104)
  %t12 = call ptr @"??0Derived@@QEAA@XZ"(ptr %v105)
  %t13 = getelementptr inbounds i8, ptr %v104, i64 8
  store i32 1, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v105, i64 8
  store i32 1, ptr %t14, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v106, i8 0, i64 8, i1 false)
  %t15 = sext i32 77 to i64
  store i64 %t15, ptr %v106, align 8
  %t16 = call ptr @"??4Derived@@QEAAAEAU0@AEBUHash@@@Z"(ptr %v105, ptr %v106)
  call void @"?store@?$Store@W4E@@@@QEAAXW4E@@@Z"(ptr %v107, i32 9)
  call void @"?store@?$Store@H@@QEAAXH@Z"(ptr %v108, i32 41)
  %t17 = call ptr @"??CPtr@@QEBAPEAUImp@@XZ"(ptr %v99)
  %t18 = call i32 @"?get@Imp@@QEBAHXZ"(ptr %t17)
  %t19 = call ptr @"??COuter@@QEAAAEAUPtr@@XZ"(ptr %v100)
  %t20 = call ptr @"??CPtr@@QEBAPEAUImp@@XZ"(ptr %t19)
  %t21 = call i32 @"?get@Imp@@QEBAHXZ"(ptr %t20)
  %t22 = mul nsw i32 %t21, 3
  %t23 = add nsw i32 %t18, %t22
  %t24 = call zeroext i1 @"??8@YA_NAEBVHandle@@0@Z"(ptr %v101, ptr %v102)
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t23, %t26
  %t28 = call zeroext i1 @"??8@YA_NAEBVHandle@@0@Z"(ptr %v101, ptr %v103)
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 1000
  %t31 = add nsw i32 %t27, %t30
  %t32 = call i32 @"?hash@@YAHAEBVHandle@@@Z"(ptr %v103)
  %t33 = add nsw i32 %t31, %t32
  %t34 = call zeroext i1 @"??8@YA_NAEBUKey@@0@Z"(ptr %v104, ptr %v105)
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 5
  %t37 = add nsw i32 %t33, %t36
  %t38 = call zeroext i1 @"??8Hash@@QEBA_NAEBU0@@Z"(ptr %v104, ptr %v104)
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 %t39, 7
  %t41 = add nsw i32 %t37, %t40
  %t42 = call zeroext i1 @"??9Hash@@QEBA_NAEBU0@@Z"(ptr %v104, ptr %v105)
  %t43 = zext i1 %t42 to i32
  %t44 = mul nsw i32 %t43, 11
  %t45 = add nsw i32 %t41, %t44
  %t46 = call zeroext i1 @"??MHash@@QEBA_NAEBU0@@Z"(ptr %v104, ptr %v105)
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 %t47, 13
  %t49 = add nsw i32 %t45, %t48
  %t50 = call i32 @"?load@?$Store@W4E@@@@QEBAHXZ"(ptr %v107)
  %t51 = add nsw i32 %t49, %t50
  %t52 = call i32 @"?load@?$Store@H@@QEBAHXZ"(ptr %v108)
  %t53 = add nsw i32 %t51, %t52
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v98, i64 4, i1 false)
  %t54 = load i32, ptr %m0, align 4
  %t55 = call i32 @"?autos@@YAHHUImp@@@Z"(i32 3, i32 %t54)
  %t56 = add nsw i32 %t53, %t55
  ret i32 %t56
}

define linkonce_odr dso_local ptr @"??CPtr@@QEBAPEAUImp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??CPtr@@QEBAPEAUImp@@XZ" = comdat any

define linkonce_odr dso_local void @"?set@Imp@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@Imp@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??COuter@@QEAAAEAUPtr@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??COuter@@QEAAAEAUPtr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Handle@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Handle@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Derived@@QEAAAEAU0@AEBUHash@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t0, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4Derived@@QEAAAEAU0@AEBUHash@@@Z" = comdat any

define linkonce_odr dso_local void @"?store@?$Store@W4E@@@@QEAAXW4E@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$as@HW4E@@@@YAPECHAEAW4E@@@Z"(ptr %t0)
  store ptr %t1, ptr %v81, align 8
  %t2 = load i32, ptr %v77, align 4
  %t3 = load ptr, ptr %v81, align 8
  store atomic volatile i32 %t2, ptr %t3 release, align 4
  ret void
}

$"?store@?$Store@W4E@@@@QEAAXW4E@@@Z" = comdat any

define linkonce_odr dso_local void @"?store@?$Store@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$as@HH@@YAPECHAEAH@Z"(ptr %t0)
  store ptr %t1, ptr %v81, align 8
  %t2 = load i32, ptr %v77, align 4
  %t3 = load ptr, ptr %v81, align 8
  store atomic volatile i32 %t2, ptr %t3 release, align 4
  ret void
}

$"?store@?$Store@H@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Imp@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Imp@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBVHandle@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??CHandle@@QEBAPEAUImp@@XZ"(ptr %t0)
  %t2 = call i32 @"?get@Imp@@QEBAHXZ"(ptr %t1)
  %t3 = load ptr, ptr %v31, align 8
  %t4 = call ptr @"??CHandle@@QEBAPEAUImp@@XZ"(ptr %t3)
  %t5 = call i32 @"?get@Imp@@QEBAHXZ"(ptr %t4)
  %t6 = icmp eq i32 %t2, %t5
  ret i1 %t6
}

$"??8@YA_NAEBVHandle@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?hash@@YAHAEBVHandle@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call ptr @"??CHandle@@QEBAPEAUImp@@XZ"(ptr %t0)
  %t2 = call i32 @"?get@Imp@@QEBAHXZ"(ptr %t1)
  %t3 = mul nsw i32 %t2, 31
  ret i32 %t3
}

$"?hash@@YAHAEBVHandle@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUKey@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = call zeroext i1 @"??8Hash@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v56, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v57, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t5, %t8
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  ret i1 %t10
}

$"??8@YA_NAEBUKey@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Hash@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = icmp eq i64 %t1, %t3
  ret i1 %t4
}

$"??8Hash@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Hash@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = icmp ne i64 %t1, %t3
  ret i1 %t4
}

$"??9Hash@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MHash@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = icmp ult i64 %t1, %t3
  ret i1 %t4
}

$"??MHash@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?load@?$Store@W4E@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$as@HW4E@@@@YAPEDHAEBW4E@@@Z"(ptr %t0)
  store ptr %t1, ptr %v79, align 8
  %t2 = load ptr, ptr %v79, align 8
  %t3 = load atomic volatile i32, ptr %t2 acquire, align 4
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr %v80, align 4
  ret i32 %t4
}

$"?load@?$Store@W4E@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?load@?$Store@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$as@HH@@YAPEDHAEBH@Z"(ptr %t0)
  store ptr %t1, ptr %v79, align 8
  %t2 = load ptr, ptr %v79, align 8
  %t3 = load atomic volatile i32, ptr %t2 acquire, align 4
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr %v80, align 4
  ret i32 %t4
}

$"?load@?$Store@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$as@HW4E@@@@YAPECHAEAW4E@@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  ret ptr %t0
}

$"??$as@HW4E@@@@YAPECHAEAW4E@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$as@HH@@YAPECHAEAH@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  ret ptr %t0
}

$"??$as@HH@@YAPECHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??CHandle@@QEBAPEAUImp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??CHandle@@QEBAPEAUImp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$as@HW4E@@@@YAPEDHAEBW4E@@@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  ret ptr %t0
}

$"??$as@HW4E@@@@YAPEDHAEBW4E@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$as@HH@@YAPEDHAEBH@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  ret ptr %t0
}

$"??$as@HH@@YAPEDHAEBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

