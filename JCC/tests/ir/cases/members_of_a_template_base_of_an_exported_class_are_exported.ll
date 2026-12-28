target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Single@UTracker@@@@QEAA@XZ"(ptr %v26)
  %t1 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = call i32 @"?get@?$Single@UTracker@@@@QEBAHXZ"(ptr %v26)
  %t3 = getelementptr inbounds i8, ptr %v26, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define weak_odr dso_local dllexport ptr @"??0Tracker@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$Single@UTracker@@@@QEAA@XZ"(ptr %this)
  ret ptr %this
}

$"??0Tracker@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??4Tracker@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 8, i1 false)
  ret ptr %this
}

$"??4Tracker@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Tracker@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 8, i1 false)
  ret ptr %this
}

$"??4Tracker@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Single@UTracker@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4?$Single@UTracker@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Single@UTracker@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4?$Single@UTracker@@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

$"?made@?$Single@UTracker@@@@2PEAUTracker@@EA" = comdat any

@"?made@?$Single@UTracker@@@@2PEAUTracker@@EA" = weak_odr dso_local dllexport global [8 x i8] zeroinitializer, comdat, align 8

define weak_odr dso_local dllexport ptr @"??0?$Single@UTracker@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Single@UTracker@@@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"?get@?$Single@UTracker@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Single@UTracker@@@@QEBAHXZ" = comdat any

define weak_odr dso_local dllexport void @"?unused@?$Single@UTracker@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  ret void
}

$"?unused@?$Single@UTracker@@@@QEAAXXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

