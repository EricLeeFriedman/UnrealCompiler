target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [16 x i8], align 8
  %v47 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v46, i64 8
  store ptr %v45, ptr %t0, align 8
  call void @"??$execute@AEAUArch@@@?$basic_executor_type@H$0A@@Ctx@@QEBAXAEAUArch@@@Z"(ptr %v46, ptr %v47)
  %t1 = load i32, ptr %v45, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$execute@AEAUArch@@@?$basic_executor_type@H$0A@@Ctx@@QEBAXAEAUArch@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v41, align 8
  call void @"??$?R$$V@Arch@@QEAAXXZ"(ptr %t5)
  ret void
}

$"??$execute@AEAUArch@@@?$basic_executor_type@H$0A@@Ctx@@QEBAXAEAUArch@@@Z" = comdat any

define linkonce_odr dso_local void @"??$?R$$V@Arch@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??$?R$$V@Arch@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

