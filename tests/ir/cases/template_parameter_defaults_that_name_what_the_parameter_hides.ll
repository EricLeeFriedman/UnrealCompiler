target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 7, ptr %v56, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 8, i1 false)
  store ptr %v56, ptr %v57, align 8
  call void @"??$create@UAlloc@@$0A@@?$Factory@UVal@@@@SA?AUVal@@AEBUAlloc@@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v57)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$create@UAlloc@@$0A@@?$Factory@UVal@@@@SA?AUVal@@AEBUAlloc@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = call ptr @"?getMemoryResource@Alloc@@QEBAPEAURes@@XZ"(ptr %t0)
  %t2 = call ptr @"??0Val@@QEAA@PEAURes@@@Z"(ptr %ret, ptr %t1)
  ret void
}

$"??$create@UAlloc@@$0A@@?$Factory@UVal@@@@SA?AUVal@@AEBUAlloc@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?getMemoryResource@Alloc@@QEBAPEAURes@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?getMemoryResource@Alloc@@QEBAPEAURes@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Val@@QEAA@PEAURes@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Val@@QEAA@PEAURes@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

