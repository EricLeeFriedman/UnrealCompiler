target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0CR@@QEAA@I_N@Z"(ptr %this, i32 %a0, i1 zeroext %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = sext i32 1 to i64
  %t4 = load i32, ptr %v36, align 4
  %t5 = call ptr @"??0AP@@QEAA@I_K_N@Z"(ptr %t2, i32 %t4, i64 %t3, i1 zeroext false)
  %t6 = getelementptr inbounds i8, ptr %t2, i64 4
  %t7 = sext i32 2 to i64
  %t8 = load i32, ptr %v36, align 4
  %t9 = call ptr @"??0AP@@QEAA@I_K_N@Z"(ptr %t6, i32 %t8, i64 %t7, i1 zeroext false)
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@UPA@@$$V@@YAHXZ"()
  %t1 = call i32 @"??$f@UCall@PA@@$$V@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f@U?$Vec@H@@$$V@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0AP@@QEAA@I_K_N@Z"(ptr %this, i32 %a0, i64 %a1, i1 zeroext %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i64, align 8
  %v25 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store i64 %a1, ptr %v24, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i64, ptr %v24, align 8
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0AP@@QEAA@I_K_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UPA@@$$V@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@UPA@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UCall@PA@@$$V@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$f@UCall@PA@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@U?$Vec@H@@$$V@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@U?$Vec@H@@$$V@@YAHXZ" = comdat any

