target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v14, align 8
  ret ptr %t5
}

define dso_local void @"?Ser@Data@Base@@QEAAXAEAUAr@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$?6H@@YAAEAUAr@@AEAU0@AEAU?$Rw@H@Base@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call ptr @"??$?6H@@YAAEAUAr@@AEAU0@AEAU?$Rw@H@Base@@@Z"(ptr %t3, ptr %t5)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 0, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 3, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  call void @"?Ser@Data@Base@@QEAAXAEAUAr@@@Z"(ptr %v41, ptr %v40)
  %t1 = load i32, ptr %v40, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?6H@@YAAEAUAr@@AEAU0@AEAU?$Rw@H@Base@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v33, align 8
  call void @"?Ser@?$Rw@H@Base@@QEAAXAEAUAr@@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %v33, align 8
  ret ptr %t2
}

$"??$?6H@@YAAEAUAr@@AEAU0@AEAU?$Rw@H@Base@@@Z" = comdat any

define linkonce_odr dso_local void @"?Ser@?$Rw@H@Base@@QEAAXAEAUAr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAH@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Ser@?$Rw@H@Base@@QEAAXAEAUAr@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

