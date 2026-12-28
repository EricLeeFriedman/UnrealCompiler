target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 3, ptr %v49, align 4
  %t0 = call i32 @"??$c3@UStr@@USmall@@@@YAHAEAUSmall@@@Z"(ptr %v49)
  %t1 = call i32 @"??$c4@UStr@@USmall@@@@YAHAEAUSmall@@@Z"(ptr %v49)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @"??$c5@UStr@@USmall@@@@YA?AUStr@@AEAUSmall@@@Z"(ptr sret([8 x i8]) align 4 %m0, ptr %v49)
  %t4 = load i32, ptr %m0, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$c6@UStr@@USmall@@@@YAHAEAUSmall@@@Z"(ptr %v49)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$c3@UStr@@USmall@@@@YAHAEAUSmall@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

$"??$c3@UStr@@USmall@@@@YAHAEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c4@UStr@@USmall@@@@YAHAEAUSmall@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

$"??$c4@UStr@@USmall@@@@YAHAEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local void @"??$c5@UStr@@USmall@@@@YA?AUStr@@AEAUSmall@@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %ret)
  ret void
}

$"??$c5@UStr@@USmall@@@@YA?AUStr@@AEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c6@UStr@@USmall@@@@YAHAEAUSmall@@@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %v47)
  %t1 = load i32, ptr %v47, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %v47)
  ret i32 %t1
}

$"??$c6@UStr@@USmall@@@@YAHAEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0Str@@QEAA@HH@Z"(ptr %ret, i32 %t1, i32 2)
  ret void
}

$"??BSmall@@QEBA?AUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Str@@QEAA@HH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

