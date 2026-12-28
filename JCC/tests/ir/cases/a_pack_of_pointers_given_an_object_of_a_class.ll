target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v95 = alloca [1 x i8], align 1
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [80 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 3, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 4, ptr %v97, align 4
  %t0 = call ptr @"??0?$SV@PEAUConstant@@$07@@QEAA@XZ"(ptr %v98)
  call void @"?push@?$SV@PEAUConstant@@$07@@QEAAXPEAUConstant@@@Z"(ptr %v98, ptr %v96)
  call void @"?push@?$SV@PEAUConstant@@$07@@QEAAXPEAUConstant@@@Z"(ptr %v98, ptr %v97)
  %t1 = call ptr @"??$?0U?$SV@PEAUConstant@@$07@@@?$ArrayRef@PEAUConstant@@@@QEAA@AEBU?$SV@PEAUConstant@@$07@@PEAX@Z"(ptr %m0, ptr %v98, ptr null)
  %t2 = call ptr @"?get@CS@@SAPEAUConstant@@PEAUST@@U?$ArrayRef@PEAUConstant@@@@@Z"(ptr %v95, ptr %m0)
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0?$SV@PEAUConstant@@$07@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 72
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$SV@PEAUConstant@@$07@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?push@?$SV@PEAUConstant@@$07@@QEAAXPEAUConstant@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 72
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = sext i32 %t6 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t3, i64 %t9
  store ptr %t0, ptr %t10, align 8
  ret void
}

$"?push@?$SV@PEAUConstant@@$07@@QEAAXPEAUConstant@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$SV@PEAUConstant@@$07@@@?$ArrayRef@PEAUConstant@@@@QEAA@AEBU?$SV@PEAUConstant@@$07@@PEAX@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v67, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %t1, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %v67, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 72
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0U?$SV@PEAUConstant@@$07@@@?$ArrayRef@PEAUConstant@@@@QEAA@AEBU?$SV@PEAUConstant@@$07@@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@CS@@SAPEAUConstant@@PEAUST@@U?$ArrayRef@PEAUConstant@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v87, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub nsw i32 %t4, 1
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  ret ptr %t9
}

$"?get@CS@@SAPEAUConstant@@PEAUST@@U?$ArrayRef@PEAUConstant@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

