target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?moved@@YAH$$QEAU?$Tup@PEAH_J@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v41, align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?number@@YAHAEBU?$Id@$02@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?same@@YAHAEBU?$Id@$00@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 4
  %v48 = alloca i32, align 4
  %v49 = alloca [8 x i8], align 4
  store i32 5, ptr %v48, align 4
  %t0 = call ptr @"??0?$Id@$00@@QEAA@H@Z"(ptr %v49, i32 7)
  %t1 = call ptr @"??0?$Tup@PEAHH@@QEAA@PEAHH@Z"(ptr %m1, ptr %v48, i32 2)
  %t2 = call ptr @"??$?0PEAHH@?$Tup@PEAH_J@@QEAA@$$QEAU?$Tup@PEAHH@@@Z"(ptr %m0, ptr %m1)
  %t3 = call i32 @"?moved@@YAH$$QEAU?$Tup@PEAH_J@@@Z"(ptr %m0)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = call ptr @"??$?0$00@?$Id@$02@@QEAA@AEBU?$Id@$00@@@Z"(ptr %m2, ptr %v49)
  %t6 = call i32 @"?number@@YAHAEBU?$Id@$02@@@Z"(ptr %m2)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?same@@YAHAEBU?$Id@$00@@@Z"(ptr %v49)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0?$Id@$00@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v35, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Id@$00@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@PEAHH@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v22, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Tup@PEAHH@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAHH@?$Tup@PEAH_J@@QEAA@$$QEAU?$Tup@PEAHH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = sext i32 %t4 to i64
  store i64 %t5, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load ptr, ptr %v26, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  store ptr %t9, ptr %t6, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??$?0PEAHH@?$Tup@PEAH_J@@QEAA@$$QEAU?$Tup@PEAHH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$00@?$Id@$02@@QEAA@AEBU?$Id@$00@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = load ptr, ptr %v38, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %t2, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0$00@?$Id@$02@@QEAA@AEBU?$Id@$00@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

