target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v82 = alloca [40 x i8], align 8
  %v83 = alloca [3 x i32], align 4
  %v84 = alloca i32, align 4
  %v85 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$Vec@H$04@@QEAA@XZ"(ptr %v82)
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 12, i1 false)
  store i32 1, ptr %v83, align 4
  %t1 = getelementptr inbounds i8, ptr %v83, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v83, i64 8
  store i32 3, ptr %t2, align 4
  store i32 0, ptr %v84, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v84, align 4
  %t4 = icmp slt i32 %t3, 5
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v84, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = getelementptr inbounds i8, ptr %v82, i64 16
  %t8 = load i32, ptr %v84, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  store i32 %t6, ptr %t11, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v84, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v84, align 4
  br label %L1
L4:
  %t14 = call ptr @"??0?$Ref@H@@QEAA@AEBU?$Base@H@@@Z"(ptr %v85, ptr %v82)
  %t15 = call ptr @"??0?$Ref@H@@QEAA@AEBU?$Base@H@@@Z"(ptr %m0, ptr %v82)
  %t16 = sext i32 1 to i64
  call void @"?slice@?$Ref@H@@QEBA?AU1@_K@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i64 %t16)
  %t17 = getelementptr inbounds i8, ptr %m1, i64 8
  %t18 = load i64, ptr %t17, align 8
  %t19 = sext i32 100 to i64
  %t20 = mul i64 %t18, %t19
  %t21 = call ptr @"??$?0$02@?$Ref@H@@QEAA@AEAY02$$CBH@Z"(ptr %m2, ptr %v83)
  %t22 = sext i32 1 to i64
  call void @"?slice@?$Ref@H@@QEBA?AU1@_K@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i64 %t22)
  %t23 = getelementptr inbounds i8, ptr %m3, i64 8
  %t24 = load i64, ptr %t23, align 8
  %t25 = sext i32 10 to i64
  %t26 = mul i64 %t24, %t25
  %t27 = add i64 %t20, %t26
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v85, i64 16, i1 false)
  %t28 = getelementptr inbounds i8, ptr %m4, i64 8
  %t29 = load i64, ptr %t28, align 8
  %t30 = add i64 %t27, %t29
  %t31 = add i64 %t30, 16
  %t32 = trunc i64 %t31 to i32
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0?$Vec@H$04@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = zext i32 5 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Vec@H$04@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@H@@QEAA@AEBU?$Base@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call ptr @"?data@?$Base@H@@QEBAPEAHXZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v42, align 8
  %t6 = call i64 @"?size@?$Base@H@@QEBA_KXZ"(ptr %t5)
  store i64 %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Ref@H@@QEAA@AEBU?$Base@H@@@Z" = comdat any

define linkonce_odr dso_local void @"?slice@?$Ref@H@@QEBA?AU1@_K@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = load i64, ptr %v48, align 8
  %t4 = sub i64 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i64, ptr %v48, align 8
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = call ptr @"??0?$Ref@H@@QEAA@PEBH_K@Z"(ptr %ret, ptr %t9, i64 %t4)
  ret void
}

$"?slice@?$Ref@H@@QEBA?AU1@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$02@?$Ref@H@@QEAA@AEAY02$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 3, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$02@?$Ref@H@@QEAA@AEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local ptr @"?data@?$Base@H@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?data@?$Base@H@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$Base@H@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$Base@H@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@H@@QEAA@PEBH_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  store i64 %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v37, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Ref@H@@QEAA@PEBH_K@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

