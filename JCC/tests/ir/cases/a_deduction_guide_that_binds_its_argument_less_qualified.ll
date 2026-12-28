target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca [4 x i8], align 2
  %v76 = alloca [6 x i8], align 2
  %v77 = alloca [16 x i8], align 8
  %v78 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 2 %v75, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v75, i8 0, i64 4, i1 false)
  %t0 = trunc i32 1 to i16
  store i16 %t0, ptr %v75, align 2
  %t1 = getelementptr inbounds i8, ptr %v75, i64 2
  %t2 = trunc i32 5 to i16
  store i16 %t2, ptr %t1, align 2
  call void @llvm.memset.p0.i64(ptr align 2 %v76, i8 0, i64 6, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v76, i8 0, i64 6, i1 false)
  %t3 = trunc i32 2 to i16
  store i16 %t3, ptr %v76, align 2
  %t4 = getelementptr inbounds i8, ptr %v76, i64 2
  %t5 = trunc i32 6 to i16
  store i16 %t5, ptr %t4, align 2
  %t6 = getelementptr inbounds i8, ptr %v76, i64 4
  %t7 = trunc i32 7 to i16
  store i16 %t7, ptr %t6, align 2
  %t8 = call ptr @"??$?0AEAU?$Array@F$01@@@?$View@F$01@@QEAA@AEAU?$Array@F$01@@@Z"(ptr %v77, ptr %v75)
  %t9 = call ptr @"??$?0AEBU?$Array@F$02@@@?$View@$$CBF$02@@QEAA@AEBU?$Array@F$02@@@Z"(ptr %v78, ptr %v76)
  %t10 = trunc i64 2 to i32
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t12 = add nsw i32 %t10, %t11
  %t13 = trunc i64 3 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t16 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t17 = add nsw i32 %t15, %t16
  %t18 = load ptr, ptr %v77, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 2
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i16, ptr %t21, align 2
  %t23 = sext i16 %t22 to i32
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t17, %t24
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??$?0AEAU?$Array@F$01@@@?$View@F$01@@QEAA@AEAU?$Array@F$01@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = udiv i64 4, 2
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAU?$Array@F$01@@@?$View@F$01@@QEAA@AEAU?$Array@F$01@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBU?$Array@F$02@@@?$View@$$CBF$02@@QEAA@AEBU?$Array@F$02@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = udiv i64 6, 2
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEBU?$Array@F$02@@@?$View@$$CBF$02@@QEAA@AEBU?$Array@F$02@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

