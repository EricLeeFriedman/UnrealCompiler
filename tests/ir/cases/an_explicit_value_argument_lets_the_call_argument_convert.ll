target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?edges@@YAHAEBU?$ConstRef@M$01@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v44 = alloca [2 x float], align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca [16 x i8], align 8
  %v47 = alloca [16 x i8], align 8
  %v48 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store ptr %v44, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v45, align 8
  store ptr %t0, ptr %v46, align 8
  %t1 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 4, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 16, i1 false)
  %t2 = load ptr, ptr %v45, align 8
  store ptr %t2, ptr %v47, align 8
  %t3 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v48, i8 0, i64 1, i1 false)
  %t4 = call ptr @"??0?$ConstRef@M$02@@QEAA@AEBU?$Ref@M$02@@@Z"(ptr %m0, ptr %v46)
  %t5 = call i32 @"??$edges@$02@@YAHAEBU?$ConstRef@M$02@@@Z"(ptr %m0)
  %t6 = call ptr @"??0?$ConstRef@M$02@@QEAA@AEBU?$Ref@M$02@@@Z"(ptr %m1, ptr %v46)
  %t7 = call i32 @"??$protect@$02@Corrector@@QEAAHAEBU?$ConstRef@M$02@@@Z"(ptr %v48, ptr %m1)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 @"??$forward@$02@@YAHAEBU?$Ref@M$02@@@Z"(ptr %v46)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = call ptr @"??0?$ConstRef@M$01@@QEAA@AEBU?$Ref@M$01@@@Z"(ptr %m2, ptr %v47)
  %t14 = call i32 @"?edges@@YAHAEBU?$ConstRef@M$01@@@Z"(ptr %m2)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  %t17 = call ptr @"??0?$ConstRef@M$01@@QEAA@AEBU?$Ref@M$01@@@Z"(ptr %m3, ptr %v47)
  %t18 = call i32 @"??$edges@$01@@YAHAEBU?$ConstRef@M$01@@@Z"(ptr %m3)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0?$ConstRef@M$02@@QEAA@AEBU?$Ref@M$02@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v25, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$ConstRef@M$02@@QEAA@AEBU?$Ref@M$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$edges@$02@@YAHAEBU?$ConstRef@M$02@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  ret i32 %t3
}

$"??$edges@$02@@YAHAEBU?$ConstRef@M$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$protect@$02@Corrector@@QEAAHAEBU?$ConstRef@M$02@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

$"??$protect@$02@Corrector@@QEAAHAEBU?$ConstRef@M$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$forward@$02@@YAHAEBU?$Ref@M$02@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??0?$ConstRef@M$02@@QEAA@AEBU?$Ref@M$02@@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"??$edges@$02@@YAHAEBU?$ConstRef@M$02@@@Z"(ptr %m0)
  ret i32 %t2
}

$"??$forward@$02@@YAHAEBU?$Ref@M$02@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ConstRef@M$01@@QEAA@AEBU?$Ref@M$01@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v25, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$ConstRef@M$01@@QEAA@AEBU?$Ref@M$01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$edges@$01@@YAHAEBU?$ConstRef@M$01@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  ret i32 %t3
}

$"??$edges@$01@@YAHAEBU?$ConstRef@M$01@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

