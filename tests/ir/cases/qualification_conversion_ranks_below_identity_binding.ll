target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3UB@@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

define dso_local ptr @"?get@@YAPEAUB@@XZ"() {
L0:
  ret ptr @"?g@@3UB@@A"
}

define dso_local i32 @"?pick@@YAH$$QEAPEBH@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 2
}

define dso_local i32 @"?pick@@YAHAEBQEAH@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  %t0 = call ptr @"?get@@YAPEAUB@@XZ"()
  store ptr %t0, ptr %m0, align 8
  %t1 = call ptr @"??$?0PEAUB@@@?$Attr@PEBUB@@@@QEAA@AEBQEAUB@@@Z"(ptr %v32, ptr %m0)
  store i32 0, ptr %v33, align 4
  store ptr %v33, ptr %v34, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"?pick@@YAHAEBQEAH@Z"(ptr %v34)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$?0PEAUB@@@?$Attr@PEBUB@@@@QEAA@AEBQEAUB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0PEAUB@@@?$Attr@PEBUB@@@@QEAA@AEBQEAUB@@@Z" = comdat any

