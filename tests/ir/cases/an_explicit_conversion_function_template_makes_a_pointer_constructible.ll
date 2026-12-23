target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Title@@YAHU?$TNotNull@PEBUUField@@@@@Z"(i64 %a0) {
L0:
  %v66 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?Title@@YAHU?$TNotNull@PEBUFProperty@@@@@Z"(i64 %a0) {
L0:
  %v68 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?Use@@YAHPEBUFStructProperty@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call zeroext i1 @"??B?$TObjectPtr@UUScriptStruct@@@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v70, align 8
  %t3 = call ptr @"??$?0AEBU?$TObjectPtr@UUScriptStruct@@@@@?$TNotNull@PEBUUField@@@@QEAA@AEBU?$TObjectPtr@UUScriptStruct@@@@@Z"(ptr %m0, ptr %t2)
  %t4 = load i64, ptr %m0, align 8
  %t5 = call i32 @"?Title@@YAHU?$TNotNull@PEBUUField@@@@@Z"(i64 %t4)
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca [12 x i8], align 4
  %v74 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 12, i1 false)
  store i32 7, ptr %v73, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v74, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v74, i8 0, i64 8, i1 false)
  store ptr %v73, ptr %v74, align 8
  %t0 = call i32 @"?Use@@YAHPEBUFStructProperty@@@Z"(ptr %v74)
  ret i32 %t0
}

define linkonce_odr dso_local zeroext i1 @"??B?$TObjectPtr@UUScriptStruct@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$TObjectPtr@UUScriptStruct@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBU?$TObjectPtr@UUScriptStruct@@@@@?$TNotNull@PEBUUField@@@@QEAA@AEBU?$TObjectPtr@UUScriptStruct@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v76, align 8
  %t3 = call ptr @"??$?B$$CBUUField@@@?$TObjectPtr@UUScriptStruct@@@@QEBAPEBUUField@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEBU?$TObjectPtr@UUScriptStruct@@@@@?$TNotNull@PEBUUField@@@@QEAA@AEBU?$TObjectPtr@UUScriptStruct@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBUUField@@@?$TObjectPtr@UUScriptStruct@@@@QEBAPEBUUField@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$?B$$CBUUField@@@?$TObjectPtr@UUScriptStruct@@@@QEBAPEBUUField@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

