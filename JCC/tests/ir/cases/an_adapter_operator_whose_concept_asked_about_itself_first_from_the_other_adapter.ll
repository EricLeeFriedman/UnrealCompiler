target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXUSlot@@AEAVVal@@@Z"(i64 %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v75 = alloca [8 x i8], align 8
  %v76 = alloca ptr, align 8
  store i64 %a0, ptr %v75, align 8
  store ptr %a1, ptr %v76, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v75, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = load ptr, ptr %v76, align 8
  call void @"??6@YAXUSlot@@AEAVVal@@@Z"(i64 %t0, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca i32, align 4
  %v82 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 4, i1 false)
  store i32 0, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 1, ptr %v80, align 4
  store i32 2, ptr %v81, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v82, i8 0, i64 8, i1 false)
  store ptr %v79, ptr %v82, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v82, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @"?f@@YAXUSlot@@AEAVVal@@@Z"(i64 %t0, ptr %v80)
  %t1 = call ptr @"??$?6VVal@@$0A@@@YAAEAUAr@@AEAU0@AEAVVal@@@Z"(ptr %v79, ptr %v80)
  %t2 = call ptr @"??6Ar@@QEAAAEAU0@AEAH@Z"(ptr %v79, ptr %v81)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v82, i64 8, i1 false)
  %t3 = load i64, ptr %m1, align 8
  call void @"??$?6H$0A@@@YAXUSlot@@AEAH@Z"(i64 %t3, ptr %v81)
  %t4 = load i32, ptr %v79, align 4
  ret i32 %t4
}

define linkonce_odr dso_local void @"??6@YAXUSlot@@AEAVVal@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v72 = alloca [8 x i8], align 8
  %v73 = alloca ptr, align 8
  store i64 %a0, ptr %v72, align 8
  store ptr %a1, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 7, %t1
  %t3 = load ptr, ptr %v72, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??6@YAXUSlot@@AEAVVal@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6VVal@@$0A@@@YAAEAUAr@@AEAU0@AEAVVal@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v62 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v58, align 8
  store ptr %t0, ptr %v62, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v62, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = load ptr, ptr %v59, align 8
  call void @"??6@YAXUSlot@@AEAVVal@@@Z"(i64 %t1, ptr %t2)
  %t3 = load ptr, ptr %v58, align 8
  ret ptr %t3
}

$"??$?6VVal@@$0A@@@YAAEAUAr@@AEAU0@AEAVVal@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Ar@@QEAAAEAU0@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??6Ar@@QEAAAEAU0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$?6H$0A@@@YAXUSlot@@AEAH@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v65 = alloca [8 x i8], align 8
  %v66 = alloca ptr, align 8
  store i64 %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = call ptr @"??6Ar@@QEAAAEAU0@AEAH@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$?6H$0A@@@YAXUSlot@@AEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

