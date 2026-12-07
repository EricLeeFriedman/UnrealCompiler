target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [24 x i8], align 4
  %v50 = alloca [24 x i8], align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca [24 x i8], align 4
  %t0 = call ptr @"??0Str@@QEAA@_W00@Z"(ptr %v49, i16 97, i16 98, i16 99)
  %t1 = call ptr @"??0Str@@QEAA@XZ"(ptr %v50)
  %t2 = call ptr @"??$?4AEAUStr@@@Str@@QEAAAEAU0@AEAU0@@Z"(ptr %v50, ptr %v49)
  store ptr %v49, ptr %v51, align 8
  %t3 = call ptr @"??0Str@@QEAA@XZ"(ptr %v52)
  %t4 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v52, ptr align 4 %t4, i64 24, i1 false)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %v50, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = getelementptr inbounds i8, ptr %v50, i64 16
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = zext i16 %t8 to i32
  %t13 = add nsw i32 %t12, %t11
  %t14 = getelementptr inbounds i8, ptr %v50, i64 20
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v52, i64 20
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100000
  %t21 = add nsw i32 %t17, %t20
  %t22 = getelementptr inbounds i8, ptr %v52, i64 16
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 1000000
  %t25 = add nsw i32 %t21, %t24
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@_W00@Z"(ptr %this, i16 %a0, i16 %a1, i16 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i16, align 2
  %v29 = alloca i16, align 2
  %v30 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v28, align 2
  store i16 %a1, ptr %v29, align 2
  store i16 %a2, ptr %v30, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 20
  store i32 0, ptr %t3, align 4
  %t4 = load i16, ptr %v28, align 2
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 2
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store i16 %t4, ptr %t8, align 2
  %t9 = load i16, ptr %v29, align 2
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 2
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  store i16 %t9, ptr %t13, align 2
  %t14 = load i16, ptr %v30, align 2
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 2
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  store i16 %t14, ptr %t18, align 2
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0Str@@QEAA@_W00@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 20
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4AEAUStr@@@Str@@QEAAAEAU0@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call ptr @"?data_of@@YAPEA_WAEAUStr@@@Z"(ptr %t1)
  %t3 = load ptr, ptr %v33, align 8
  %t4 = call i32 @"?len_of@@YAHAEBUStr@@@Z"(ptr %t3)
  call void @"?assign@Str@@AEAAXPEB_WH@Z"(ptr %t0, ptr %t2, i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?4AEAUStr@@@Str@@QEAAAEAU0@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?data_of@@YAPEA_WAEAUStr@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  ret ptr %t0
}

$"?data_of@@YAPEA_WAEAUStr@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?len_of@@YAHAEBUStr@@@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?len_of@@YAHAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local void @"?assign@Str@@AEAAXPEB_WH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 %a1, ptr %v39, align 4
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v41, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v38, align 8
  %t4 = load i32, ptr %v41, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %v41, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 2
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  store i16 %t8, ptr %t13, align 2
  br label %L3
L3:
  %t14 = load i32, ptr %v41, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v41, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v39, align 4
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 16
  store i32 %t16, ptr %t18, align 4
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 20
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %t20, align 4
  ret void
}

$"?assign@Str@@AEAAXPEB_WH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

