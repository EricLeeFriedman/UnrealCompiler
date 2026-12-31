target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0A@@AEAA@AEBUB@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v55)
  %t1 = call i32 @"?run@F@@SAHXZ"()
  %t2 = call i32 @"?run@D@@QEAAHXZ"(ptr %v55)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 3)
  %t6 = call i32 @"??$g@H@@YA?A_PUC@@H@Z"(ptr %m0, i32 2)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?run@F@@SAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0A@@AEAA@AEBUB@@@Z"(ptr %m0, ptr %v32)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$g@H@F@@SA?A_PUA@@H@Z"(i32 %t1, i32 1)
  ret i32 %t2
}

$"?run@F@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$g@H@D@@SA?A_PAEBUA@@H@Z"(ptr %t0, i32 1)
  ret i32 %t1
}

$"?run@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YA?A_PUC@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$g@H@@YA?A_PUC@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@F@@SA?A_PUA@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = load i32, ptr %v28, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$g@H@F@@SA?A_PUA@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@D@@SA?A_PAEBUA@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$g@H@D@@SA?A_PAEBUA@@H@Z" = comdat any

