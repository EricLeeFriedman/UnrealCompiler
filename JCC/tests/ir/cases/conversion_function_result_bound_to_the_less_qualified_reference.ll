target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  store i32 0, ptr %v40, align 4
  store i32 0, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  %t0 = call ptr @"??BGivesConst@@QEBAAEBUTarget@@XZ"(ptr %v41)
  %t1 = call ptr @"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@AEBU0@@Z"(ptr %v40, ptr %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t2 = call ptr @"??BGivesConst@@QEBAAEBUTarget@@XZ"(ptr %m0)
  %t3 = call ptr @"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@AEBU0@@Z"(ptr %v40, ptr %t2)
  %t4 = call ptr @"??BGivesRvalue@@QEAA$$QEAUTarget@@XZ"(ptr %v42)
  %t5 = call ptr @"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t6 = call ptr @"??BGivesRvalue@@QEAA$$QEAUTarget@@XZ"(ptr %m1)
  %t7 = call ptr @"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %t6)
  %t8 = load i32, ptr %v40, align 4
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??BGivesConst@@QEBAAEBUTarget@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BGivesConst@@QEBAAEBUTarget@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BGivesRvalue@@QEAA$$QEAUTarget@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BGivesRvalue@@QEAA$$QEAUTarget@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?4UTarget@@$0A@@Target@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

