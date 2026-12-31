target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0X@@QEAA@XZ"(ptr %v65)
  %t1 = call ptr @"??0Y@@QEAA@XZ"(ptr %v66)
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 false to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 8
  %t11 = add nsw i32 %t8, %t10
  %t12 = call zeroext i1 @"??$ne@UX@@@@YA_NXZ"()
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 16
  %t15 = add nsw i32 %t11, %t14
  %t16 = call zeroext i1 @"??$ne@UY@@@@YA_NXZ"()
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 32
  %t19 = add nsw i32 %t15, %t18
  %t20 = call zeroext i1 @"??$ne@UZ@@@@YA_NXZ"()
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 64
  %t23 = add nsw i32 %t19, %t22
  %t24 = zext i1 false to i32
  %t25 = mul nsw i32 %t24, 128
  %t26 = add nsw i32 %t23, %t25
  %t27 = zext i1 true to i32
  %t28 = mul nsw i32 %t27, 512
  %t29 = add nsw i32 %t26, %t28
  %t30 = zext i1 true to i32
  %t31 = mul nsw i32 %t30, 1024
  %t32 = add nsw i32 %t29, %t31
  %t33 = zext i1 false to i32
  %t34 = mul nsw i32 %t33, 2048
  %t35 = add nsw i32 %t32, %t34
  %t36 = call ptr @"??0X@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v65)
  store ptr %m2, ptr %m1, align 8
  %t37 = getelementptr inbounds i8, ptr %m1, i64 8
  %t38 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t38, ptr %t37, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t39 = call ptr @"??0X@@QEAA@V?$initializer_list@UX@@@std@@@Z"(ptr %m0, ptr %m3)
  %t40 = load i32, ptr %m0, align 4
  %t41 = mul nsw i32 %t40, 10000
  %t42 = add nsw i32 %t35, %t41
  %t43 = call ptr @"??0Any@@QEAA@XZ"(ptr %m6)
  store ptr %m6, ptr %m5, align 8
  %t44 = getelementptr inbounds i8, ptr %m5, i64 8
  %t45 = getelementptr inbounds i8, ptr %m6, i64 4
  store ptr %t45, ptr %t44, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t46 = call ptr @"??$?0UAny@@@Any@@QEAA@V?$initializer_list@UAny@@@std@@@Z"(ptr %m4, ptr %m7)
  %t47 = load i32, ptr %m4, align 4
  %t48 = mul nsw i32 %t47, 100000
  %t49 = add nsw i32 %t42, %t48
  %t50 = call zeroext i1 @"??$ne@UAny@@@@YA_NXZ"()
  %t51 = zext i1 %t50 to i32
  %t52 = mul nsw i32 %t51, 1000000
  %t53 = add nsw i32 %t49, %t52
  ret i32 %t53
}

define linkonce_odr dso_local ptr @"??0X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Y@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Y@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ne@UX@@@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"??$ne@UX@@@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ne@UY@@@@YA_NXZ"() comdat {
L0:
  ret i1 true
}

$"??$ne@UY@@@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ne@UZ@@@@YA_NXZ"() comdat {
L0:
  ret i1 true
}

$"??$ne@UZ@@@@YA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0X@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@V?$initializer_list@UX@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0X@@QEAA@V?$initializer_list@UX@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UAny@@@Any@@QEAA@V?$initializer_list@UAny@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UAny@@@Any@@QEAA@V?$initializer_list@UAny@@@std@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ne@UAny@@@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"??$ne@UAny@@@@YA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

