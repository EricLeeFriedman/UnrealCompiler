target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  %v39 = alloca [16 x i8], align 8
  store i32 0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  %t0 = call ptr @"??0Sentry@?$Out@D@@QEAA@AEAV1@@Z"(ptr %v39, ptr %v37)
  %t1 = call zeroext i1 @"??BSentry@?$Out@D@@QEBA_NXZ"(ptr %v39)
  br i1 %t1, label %L1, label %L2
L1:
  store i32 1, ptr %v38, align 4
  br label %L2
L2:
  call void @"??1Sentry@?$Out@D@@QEAA@XZ"(ptr %v39)
  %t2 = load i32, ptr %v37, align 4
  %t3 = load i32, ptr %v38, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Sentry@?$Out@D@@QEAA@AEAV1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??0Base@?$Out@D@@QEAA@AEAV1@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v29, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, 0
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = zext i1 %t6 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Sentry@?$Out@D@@QEAA@AEAV1@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BSentry@?$Out@D@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  ret i1 %t3
}

$"??BSentry@?$Out@D@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1Sentry@?$Out@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"??1Base@?$Out@D@@QEAA@XZ"(ptr %t4)
  ret void
}

$"??1Sentry@?$Out@D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@?$Out@D@@QEAA@AEAV1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@?$Out@D@@QEAA@AEAV1@@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@?$Out@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@?$Out@D@@QEAA@XZ" = comdat any

