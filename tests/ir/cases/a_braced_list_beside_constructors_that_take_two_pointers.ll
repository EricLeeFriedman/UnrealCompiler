target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  store i32 1, ptr %v89, align 4
  store i32 2, ptr %v90, align 4
  %t0 = call i32 @"??$get@$$V@ST@@SAHPEAUType@@@Z"(ptr %v89)
  %t1 = call i32 @"??$get@UAT@@@ST@@SAHPEAUType@@PEAUAT@@@Z"(ptr %v89, ptr %v90)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$get@UAT@@UIT@@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@@ST@@SAHPEAUType@@PEAUAT@@PEAUIT@@2222222222222222@Z"(ptr %v89, ptr %v90, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89, ptr %v89)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$get@$$V@ST@@SAHPEAUType@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  store ptr %t0, ptr %m2, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0?$ArrayRef@PEAUType@@@@QEAA@V?$initializer_list@PEAUType@@@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = call i32 @"?get@ST@@SAHU?$ArrayRef@PEAUType@@@@_N@Z"(ptr %m0, i1 zeroext false)
  ret i32 %t4
}

$"??$get@$$V@ST@@SAHPEAUType@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@UAT@@@ST@@SAHPEAUType@@PEAUAT@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v82 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v92, align 8
  %t0 = load ptr, ptr %v82, align 8
  store ptr %t0, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  %t2 = load ptr, ptr %v92, align 8
  store ptr %t2, ptr %t1, align 8
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 16
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??0?$ArrayRef@PEAUType@@@@QEAA@V?$initializer_list@PEAUType@@@std@@@Z"(ptr %m0, ptr %m3)
  %t6 = call i32 @"?get@ST@@SAHU?$ArrayRef@PEAUType@@@@_N@Z"(ptr %m0, i1 zeroext false)
  ret i32 %t6
}

$"??$get@UAT@@@ST@@SAHPEAUType@@PEAUAT@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@UAT@@UIT@@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@@ST@@SAHPEAUType@@PEAUAT@@PEAUIT@@2222222222222222@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3, ptr %a4, ptr %a5, ptr %a6, ptr %a7, ptr %a8, ptr %a9, ptr %a10, ptr %a11, ptr %a12, ptr %a13, ptr %a14, ptr %a15, ptr %a16, ptr %a17, ptr %a18) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [152 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v82 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v92, align 8
  store ptr %a2, ptr %v93, align 8
  store ptr %a3, ptr %v94, align 8
  store ptr %a4, ptr %v95, align 8
  store ptr %a5, ptr %v96, align 8
  store ptr %a6, ptr %v97, align 8
  store ptr %a7, ptr %v98, align 8
  store ptr %a8, ptr %v99, align 8
  store ptr %a9, ptr %v100, align 8
  store ptr %a10, ptr %v101, align 8
  store ptr %a11, ptr %v102, align 8
  store ptr %a12, ptr %v103, align 8
  store ptr %a13, ptr %v104, align 8
  store ptr %a14, ptr %v105, align 8
  store ptr %a15, ptr %v106, align 8
  store ptr %a16, ptr %v107, align 8
  store ptr %a17, ptr %v108, align 8
  store ptr %a18, ptr %v109, align 8
  %t0 = load ptr, ptr %v82, align 8
  store ptr %t0, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  %t2 = load ptr, ptr %v92, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 16
  %t4 = load ptr, ptr %v93, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 24
  %t6 = load ptr, ptr %v94, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 32
  %t8 = load ptr, ptr %v95, align 8
  store ptr %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %m2, i64 40
  %t10 = load ptr, ptr %v96, align 8
  store ptr %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %m2, i64 48
  %t12 = load ptr, ptr %v97, align 8
  store ptr %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %m2, i64 56
  %t14 = load ptr, ptr %v98, align 8
  store ptr %t14, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %m2, i64 64
  %t16 = load ptr, ptr %v99, align 8
  store ptr %t16, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %m2, i64 72
  %t18 = load ptr, ptr %v100, align 8
  store ptr %t18, ptr %t17, align 8
  %t19 = getelementptr inbounds i8, ptr %m2, i64 80
  %t20 = load ptr, ptr %v101, align 8
  store ptr %t20, ptr %t19, align 8
  %t21 = getelementptr inbounds i8, ptr %m2, i64 88
  %t22 = load ptr, ptr %v102, align 8
  store ptr %t22, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %m2, i64 96
  %t24 = load ptr, ptr %v103, align 8
  store ptr %t24, ptr %t23, align 8
  %t25 = getelementptr inbounds i8, ptr %m2, i64 104
  %t26 = load ptr, ptr %v104, align 8
  store ptr %t26, ptr %t25, align 8
  %t27 = getelementptr inbounds i8, ptr %m2, i64 112
  %t28 = load ptr, ptr %v105, align 8
  store ptr %t28, ptr %t27, align 8
  %t29 = getelementptr inbounds i8, ptr %m2, i64 120
  %t30 = load ptr, ptr %v106, align 8
  store ptr %t30, ptr %t29, align 8
  %t31 = getelementptr inbounds i8, ptr %m2, i64 128
  %t32 = load ptr, ptr %v107, align 8
  store ptr %t32, ptr %t31, align 8
  %t33 = getelementptr inbounds i8, ptr %m2, i64 136
  %t34 = load ptr, ptr %v108, align 8
  store ptr %t34, ptr %t33, align 8
  %t35 = getelementptr inbounds i8, ptr %m2, i64 144
  %t36 = load ptr, ptr %v109, align 8
  store ptr %t36, ptr %t35, align 8
  store ptr %m2, ptr %m1, align 8
  %t37 = getelementptr inbounds i8, ptr %m1, i64 8
  %t38 = getelementptr inbounds i8, ptr %m2, i64 152
  store ptr %t38, ptr %t37, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t39 = call ptr @"??0?$ArrayRef@PEAUType@@@@QEAA@V?$initializer_list@PEAUType@@@std@@@Z"(ptr %m0, ptr %m3)
  %t40 = call i32 @"?get@ST@@SAHU?$ArrayRef@PEAUType@@@@_N@Z"(ptr %m0, i1 zeroext false)
  ret i32 %t40
}

$"??$get@UAT@@UIT@@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@U2@@ST@@SAHPEAUType@@PEAUAT@@PEAUIT@@2222222222222222@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ArrayRef@PEAUType@@@@QEAA@V?$initializer_list@PEAUType@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v69, align 8
  %t3 = call ptr @"?begin@?$initializer_list@PEAUType@@@std@@QEBAPEBQEAUType@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v69, align 8
  %t6 = call i64 @"?size@?$initializer_list@PEAUType@@@std@@QEBA_KXZ"(ptr %t5)
  store i64 %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$ArrayRef@PEAUType@@@@QEAA@V?$initializer_list@PEAUType@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@ST@@SAHU?$ArrayRef@PEAUType@@@@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v79 = alloca i8, align 1
  %v86 = alloca i32, align 4
  %v87 = alloca i64, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v79, align 1
  store i32 0, ptr %v86, align 4
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v87, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %v87, align 8
  %t3 = load ptr, ptr %v78, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = icmp ult i64 %t2, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %v86, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = load ptr, ptr %v78, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i64, ptr %v87, align 8
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t8, %t15
  store i32 %t16, ptr %v86, align 4
  br label %L3
L3:
  %t17 = load i64, ptr %v87, align 8
  %t18 = add i64 %t17, 1
  store i64 %t18, ptr %v87, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v86, align 4
  ret i32 %t19
}

$"?get@ST@@SAHU?$ArrayRef@PEAUType@@@@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUType@@@std@@QEBAPEBQEAUType@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUType@@@std@@QEBAPEBQEAUType@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEAUType@@@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@PEAUType@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

