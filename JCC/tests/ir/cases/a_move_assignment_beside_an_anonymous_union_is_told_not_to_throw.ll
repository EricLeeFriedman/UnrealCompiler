target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Storage@@QEAA@XZ"(ptr %v40)
  %t1 = call i32 @"??$quiet@UHeld@@@@YAHXZ"()
  %t2 = call i32 @"??$given@$00@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Storage@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t2, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Storage@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$quiet@UHeld@@@@YAHXZ"() comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr null, ptr %v35, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$quiet@UHeld@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$given@$00@@YAHXZ" = comdat any

