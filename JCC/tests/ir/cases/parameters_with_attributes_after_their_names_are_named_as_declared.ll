target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?g@@YAPEBDPEBD@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [16 x i8], align 8
  %v26 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$SV@D@@QEAA@PEBDH@Z"(ptr %v25, ptr @.str.0, i32 1)
  %t1 = call ptr @"??0?$SV@D@@QEAA@PEBD@Z"(ptr %v26, ptr @.str.1)
  %t2 = call ptr @"?g@@YAPEBDPEBD@Z"(ptr @.str.2)
  %t3 = getelementptr inbounds i8, ptr %v25, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v26, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = sub nsw i32 %t7, 1
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$SV@D@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v18, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$SV@D@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$SV@D@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$SV@D@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"z\00", align 1

