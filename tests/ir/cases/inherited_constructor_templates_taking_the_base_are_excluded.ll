target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 7, ptr %v47, align 4
  call void @"??$make@UArr@@@@YA?AU?$Ref@UArr@@@@PEAUArr@@@Z"(ptr sret([8 x i8]) align 8 %m0, ptr %v47)
  %t0 = call ptr @"??$?0UArr@@@?$Shared@UArr@@@@QEAA@AEBU?$Ref@UArr@@@@@Z"(ptr %v48, ptr %m0)
  call void @"??$make@UArr@@@@YA?AU?$Ref@UArr@@@@PEAUArr@@@Z"(ptr sret([8 x i8]) align 8 %v49, ptr %v47)
  %t1 = call ptr @"??$?0UArr@@@?$Shared@UArr@@@@QEAA@AEBU?$Ref@UArr@@@@@Z"(ptr %v50, ptr %v49)
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v50, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$make@UArr@@@@YA?AU?$Ref@UArr@@@@PEAUArr@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call ptr @"??0?$Ref@UArr@@@@QEAA@PEAUArr@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$make@UArr@@@@YA?AU?$Ref@UArr@@@@PEAUArr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UArr@@@?$Shared@UArr@@@@QEAA@AEBU?$Ref@UArr@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call ptr @"??0?$Ref@UArr@@@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UArr@@@?$Shared@UArr@@@@QEAA@AEBU?$Ref@UArr@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@UArr@@@@QEAA@PEAUArr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Ref@UArr@@@@QEAA@PEAUArr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@UArr@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Ref@UArr@@@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

