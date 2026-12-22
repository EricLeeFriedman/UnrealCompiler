target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$Spec@$00@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  store i32 1, ptr %m1, align 4
  %t1 = call i32 @"??$fmt@I@@YAHAEBU?$Spec@$00@@AEBI@Z"(ptr %m0, ptr %m1)
  store i32 2, ptr %m2, align 4
  %t2 = call ptr @"??0?$Spec@$00@@QEAA@PEBD@Z"(ptr %m3, ptr @.str.1)
  %t3 = call i32 @"??$swapped@I@@YAHAEBIAEBU?$Spec@$00@@@Z"(ptr %m2, ptr %m3)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$Spec@$00@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Spec@$00@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fmt@I@@YAHAEBU?$Spec@$00@@AEBI@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %v23, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i8 %t4 to i32
  %t8 = add nsw i32 %t7, %t6
  ret i32 %t8
}

$"??$fmt@I@@YAHAEBU?$Spec@$00@@AEBI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$swapped@I@@YAHAEBIAEBU?$Spec@$00@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i8 %t4 to i32
  %t8 = mul nsw i32 %t7, %t6
  ret i32 %t8
}

$"??$swapped@I@@YAHAEBIAEBU?$Spec@$00@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

