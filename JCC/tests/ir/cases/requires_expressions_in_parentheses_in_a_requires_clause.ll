target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?make@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 200
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  store ptr %v45, ptr %v48, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 8, i1 false)
  store ptr %v46, ptr %v49, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 8, i1 false)
  store ptr %v47, ptr %v50, align 8
  %t0 = call ptr @"??0NoDefault@@QEAA@H@Z"(ptr %v51, i32 1)
  %t1 = call i32 @"?Same@?$Ptr@UDerived@@@@QEBAHAEBU1@@Z"(ptr %v48, ptr %v48)
  %t2 = call i32 @"??$Same@UDerived@@@?$Ptr@UBase@@@@QEBAHAEBU?$Ptr@UDerived@@@@@Z"(ptr %v49, ptr %v48)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$Same@UOther@@@?$Ptr@UBase@@@@QEBAHAEBU?$Ptr@UOther@@@@@Z"(ptr %v49, ptr %v50)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"??$make@UDerived@@@@YAHPEAUDerived@@@Z"(ptr %v45)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?make@@YAHPEAX@Z"(ptr %v51)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0NoDefault@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0NoDefault@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?Same@?$Ptr@UDerived@@@@QEBAHAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t5
}

$"?Same@?$Ptr@UDerived@@@@QEBAHAEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Same@UDerived@@@?$Ptr@UBase@@@@QEBAHAEBU?$Ptr@UDerived@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  ret i32 %t5
}

$"??$Same@UDerived@@@?$Ptr@UBase@@@@QEBAHAEBU?$Ptr@UDerived@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Same@UOther@@@?$Ptr@UBase@@@@QEBAHAEBU?$Ptr@UOther@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 30
}

$"??$Same@UOther@@@?$Ptr@UBase@@@@QEBAHAEBU?$Ptr@UOther@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make@UDerived@@@@YAHPEAUDerived@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 100
}

$"??$make@UDerived@@@@YAHPEAUDerived@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

