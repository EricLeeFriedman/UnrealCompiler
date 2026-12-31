target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Bar@@QEAA@XZ"(ptr %v27)
  %t1 = call ptr @"??0Bar@@QEAA@AEBU0@@Z"(ptr %v28, ptr %v27)
  %t2 = call ptr @"??4Bar@@QEAAAEAU0@AEBU0@@Z"(ptr %v27, ptr %v28)
  %t3 = load i32, ptr %v28, align 4
  call void @"??1Bar@@QEAA@XZ"(ptr %v28)
  call void @"??1Bar@@QEAA@XZ"(ptr %v27)
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0Bar@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 4
  %t4 = getelementptr inbounds i8, ptr %other, i64 4
  %t5 = getelementptr inbounds i8, ptr %this, i64 4
  %t6 = getelementptr inbounds i8, ptr %other, i64 4
  ret ptr %this
}

$"??0Bar@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Bar@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 4
  %t4 = getelementptr inbounds i8, ptr %other, i64 4
  %t5 = getelementptr inbounds i8, ptr %this, i64 4
  %t6 = getelementptr inbounds i8, ptr %other, i64 4
  ret ptr %this
}

$"??4Bar@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Bar@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %this, i64 4
  ret void
}

$"??1Bar@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Bar@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Bar@@QEAA@XZ" = comdat any

