target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fragments@@QEAA@XZ"(ptr %v39)
  store i32 3, ptr %v39, align 4
  %t1 = call ptr @"??0Elements@@QEAA@XZ"(ptr %v40)
  store i32 8, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 4, ptr %v41, align 4
  call void @"??HSet@@QEBA?AU0@AEBU0@@Z"(ptr %v39, ptr sret([4 x i8]) align 4 %m0, ptr %v40)
  %t2 = call ptr @"??0Elements@@QEAA@AEBUSet@@@Z"(ptr %v42, ptr %m0)
  call void @"??H?$SetBase@USet@@@@QEBA?AUSet@@AEBUKind@@@Z"(ptr %v39, ptr sret([4 x i8]) align 4 %v43, ptr %v41)
  %t3 = load i32, ptr %v42, align 4
  %t4 = load i32, ptr %v43, align 4
  %t5 = mul i32 %t4, 100
  %t6 = add i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0Fragments@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Fragments@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Elements@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Elements@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??HSet@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v27 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v27, i64 4, i1 false)
  ret void
}

$"??HSet@@QEBA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Elements@@QEAA@AEBUSet@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Elements@@QEAA@AEBUSet@@@Z" = comdat any

define linkonce_odr dso_local void @"??H?$SetBase@USet@@@@QEBA?AUSet@@AEBUKind@@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = shl i32 1, %t3
  %t5 = or i32 %t1, %t4
  store i32 %t5, ptr %v21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v21, i64 4, i1 false)
  ret void
}

$"??H?$SetBase@USet@@@@QEBA?AUSet@@AEBUKind@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

