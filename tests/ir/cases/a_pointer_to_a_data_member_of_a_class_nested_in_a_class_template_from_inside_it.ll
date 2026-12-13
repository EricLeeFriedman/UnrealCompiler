target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [16 x i8], align 8
  %t0 = call i32 @"?f@?$Q@D@@QEAAHXZ"(ptr %v31)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?f@?$Q@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0In@?$Q@D@@QEAA@H@Z"(ptr %v29, i32 5)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %v29, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 @"??$get@PEQIn@?$Q@D@@H@?$Q@D@@SAHPEAUIn@0@PEQ10@H@Z"(ptr %t9, i32 4)
  ret i32 %t10
}

$"?f@?$Q@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0In@?$Q@D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v17, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0In@?$Q@D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@PEQIn@?$Q@D@@H@?$Q@D@@SAHPEAUIn@0@PEQ10@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %v25, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@PEQIn@?$Q@D@@H@?$Q@D@@SAHPEAUIn@0@PEQ10@H@Z" = comdat any

