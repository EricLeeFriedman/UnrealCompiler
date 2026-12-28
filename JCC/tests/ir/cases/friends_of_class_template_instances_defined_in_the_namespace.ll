target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$S@$01@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v23, align 8
  ret ptr %t5
}

define dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$S@$02@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v26, align 8
  ret ptr %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 0, ptr %v35, align 4
  %t0 = call ptr @"??0?$S@$01@@QEAA@XZ"(ptr %v36)
  %t1 = call ptr @"??0?$S@$02@@QEAA@XZ"(ptr %v37)
  call void @"??$ser@V?$S@$01@@@@YAXAEAUAr@@AEAV?$S@$01@@@Z"(ptr %v35, ptr %v36)
  call void @"??$ser@V?$S@$02@@@@YAXAEAUAr@@AEAV?$S@$02@@@Z"(ptr %v35, ptr %v37)
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$S@$01@@@Z"(ptr %v35, ptr %v36)
  %t3 = load i32, ptr %v35, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0?$S@$01@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$S@$01@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$S@$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$ser@V?$S@$01@@@@YAXAEAUAr@@AEAV?$S@$01@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$S@$01@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$ser@V?$S@$01@@@@YAXAEAUAr@@AEAV?$S@$01@@@Z" = comdat any

define linkonce_odr dso_local void @"??$ser@V?$S@$02@@@@YAXAEAUAr@@AEAV?$S@$02@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$S@$02@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$ser@V?$S@$02@@@@YAXAEAUAr@@AEAV?$S@$02@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

