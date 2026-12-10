target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal ptr @"lambda.1"(ptr %closure, i64 %a0, i32 %a1, ptr %a2) {
L0:
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  %v60 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store i64 %a0, ptr %v52, align 8
  store i32 %a1, ptr %v53, align 4
  store ptr %a2, ptr %v60, align 8
  store ptr null, ptr %v55, align 8
  %t0 = call ptr @"??C?$NN@PEAUData@@@@QEBAPEAUData@@XZ"(ptr %v52)
  %t1 = load ptr, ptr %v60, align 8
  %t2 = call ptr @"??$AddGlobalTask@FAEAY01$$CBD@Data@@QEAAAEAUNode@@AEAY01$$CBD@Z"(ptr %t0, ptr %t1)
  store ptr %t2, ptr %v55, align 8
  %t3 = load i32, ptr %v53, align 4
  %t4 = load ptr, ptr %v55, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v55, align 8
  ret ptr %t7
}

define internal ptr @"lambda.2"(ptr %closure, i64 %a0, i32 %a1, ptr %a2, ptr %a3) {
L0:
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store i64 %a0, ptr %v52, align 8
  store i32 %a1, ptr %v53, align 4
  store ptr %a2, ptr %v60, align 8
  store ptr %a3, ptr %v61, align 8
  store ptr null, ptr %v55, align 8
  %t0 = call ptr @"??C?$NN@PEAUState@@@@QEBAPEAUState@@XZ"(ptr %v52)
  %t1 = load ptr, ptr %v60, align 8
  %t2 = load ptr, ptr %v61, align 8
  %t3 = call ptr @"??$AddTask@DAEAY01$$CBDAEAH@State@@QEAAAEAUNode@@AEAY01$$CBDAEAH@Z"(ptr %t0, ptr %t1, ptr %t2)
  store ptr %t3, ptr %v55, align 8
  %t4 = load i32, ptr %v53, align 4
  %t5 = load ptr, ptr %v55, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %v55, align 8
  ret ptr %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v49 = alloca [1 x i8], align 1
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$NN@PEAUData@@@@QEAA@PEAUData@@@Z"(ptr %m1, ptr %v57)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"lambda.1"(ptr %v49, i64 %t1, i32 1, ptr @.str.0)
  %t3 = call ptr @"??0?$NN@PEAUState@@@@QEAA@PEAUState@@@Z"(ptr %m2, ptr %v56)
  %t4 = load i64, ptr %m2, align 8
  store i32 3, ptr %m3, align 4
  %t5 = call ptr @"lambda.2"(ptr %v49, i64 %t4, i32 2, ptr @.str.1, ptr %m3)
  store ptr %t5, ptr %v58, align 8
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v57, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??C?$NN@PEAUData@@@@QEBAPEAUData@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$NN@PEAUData@@@@QEBAPEAUData@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$AddGlobalTask@FAEAY01$$CBD@Data@@QEAAAEAUNode@@AEAY01$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = sext i32 100 to i64
  %t1 = mul i64 1, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t4, %t1
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t2, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$AddGlobalTask@FAEAY01$$CBD@Data@@QEAAAEAUNode@@AEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$NN@PEAUData@@@@QEAA@PEAUData@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$NN@PEAUData@@@@QEAA@PEAUData@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??C?$NN@PEAUState@@@@QEBAPEAUState@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$NN@PEAUState@@@@QEBAPEAUState@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$AddTask@DAEAY01$$CBDAEAH@State@@QEAAAEAUNode@@AEAY01$$CBDAEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v61, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = trunc i64 1 to i32
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, %t4
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t5, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??$AddTask@DAEAY01$$CBDAEAH@State@@QEAAAEAUNode@@AEAY01$$CBDAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$NN@PEAUState@@@@QEAA@PEAUState@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$NN@PEAUState@@@@QEAA@PEAUState@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

