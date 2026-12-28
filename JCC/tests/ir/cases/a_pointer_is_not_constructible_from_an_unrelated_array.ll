target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0FN@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?Make@FS@@SAHUFN@@@Z"(i32 %t1)
  store ptr %v35, ptr %m2, align 8
  %t3 = call ptr @"??$?0PEAUO@@@?$NN@PEAUO@@@@QEAA@$$QEAPEAUO@@@Z"(ptr %m1, ptr %m2)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"?Make@FS@@SAHU?$NN@PEAUO@@@@@Z"(i64 %t4)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0FN@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v13, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0FN@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?Make@FS@@SAHUFN@@@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  ret i32 %t0
}

$"?Make@FS@@SAHUFN@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAUO@@@?$NN@PEAUO@@@@QEAA@$$QEAPEAUO@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0PEAUO@@@?$NN@PEAUO@@@@QEAA@$$QEAPEAUO@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Make@FS@@SAHU?$NN@PEAUO@@@@@Z"(i64 %a0) comdat {
L0:
  %v32 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v32, align 8
  ret i32 2
}

$"?Make@FS@@SAHU?$NN@PEAUO@@@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

