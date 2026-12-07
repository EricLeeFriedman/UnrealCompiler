target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?GFlag@@3HA" = dso_local global i32 5, align 4

@"?GCounter@NS@@3HA" = dso_local global i32 9, align 4

define dso_local i32 @"?read_counter@NS@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GCounter@NS@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?read_flag@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GFlag@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?enum_times@@YAIXZ"() {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store i32 3, ptr %v35, align 4
  %t0 = zext i16 2 to i64
  %t1 = mul i64 8, %t0
  %t2 = load i32, ptr %v35, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = add i64 %t3, %t1
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %v35, align 4
  %t6 = zext i16 5 to i32
  %t7 = mul nsw i32 2, %t6
  store i32 %t7, ptr %v36, align 4
  %t8 = load i32, ptr %v35, align 4
  %t9 = load i32, ptr %v36, align 4
  %t10 = add i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"?use_box@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 4, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 5, ptr %v50, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?thrice@?$Box@J@@QEBAHXZ"(ptr %v50)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?twice@?$Box@J@@QEBAHXZ"(ptr %v50)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?versions@@YAHAEAUAr@@@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  %v69 = alloca i8, align 1
  store ptr %a0, ptr %v63, align 8
  store i8 0, ptr %v69, align 1
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call ptr @"??$?6W4EVersion@?1??versions@@YAHAEAUAr@@@Z@@@YAAEAUAr@@AEAU0@AEAW4EVersion@?1??versions@@YAH0@Z@@Z"(ptr %t0, ptr %v69)
  %t2 = load i8, ptr %v69, align 1
  %t3 = call i32 @"??$size_of_it@W4EVersion@?1??versions@@YAHAEAUAr@@@Z@@@YAHW4EVersion@?1??versions@@YAHAEAUAr@@@Z@@Z"(i8 %t2)
  %t4 = call i32 @"??$size_of_it@W4Plain@?1??versions@@YAHAEAUAr@@@Z@@@YAHW4Plain@?1??versions@@YAHAEAUAr@@@Z@@Z"(i32 3)
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v63, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v81, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?versions@@YAHAEAUAr@@@Z"(ptr %v80)
  %t1 = call i32 @"?f@S@NS@@QEAAHXZ"(ptr %v81)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?read_counter@NS@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?read_flag@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?enum_times@@YAIXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?use_box@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?thrice@?$Box@J@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

$"?thrice@?$Box@J@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Box@J@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@?$Box@J@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?6W4EVersion@?1??versions@@YAHAEAUAr@@@Z@@@YAAEAUAr@@AEAU0@AEAW4EVersion@?1??versions@@YAH0@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = zext i8 %t1 to i32
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v55, align 8
  ret ptr %t6
}

$"??$?6W4EVersion@?1??versions@@YAHAEAUAr@@@Z@@@YAAEAUAr@@AEAU0@AEAW4EVersion@?1??versions@@YAH0@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_it@W4EVersion@?1??versions@@YAHAEAUAr@@@Z@@@YAHW4EVersion@?1??versions@@YAHAEAUAr@@@Z@@Z"(i8 %a0) comdat {
L0:
  %v60 = alloca i8, align 1
  store i8 %a0, ptr %v60, align 1
  %t0 = trunc i64 1 to i32
  %t1 = load i8, ptr %v60, align 1
  %t2 = zext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$size_of_it@W4EVersion@?1??versions@@YAHAEAUAr@@@Z@@@YAHW4EVersion@?1??versions@@YAHAEAUAr@@@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_it@W4Plain@?1??versions@@YAHAEAUAr@@@Z@@@YAHW4Plain@?1??versions@@YAHAEAUAr@@@Z@@Z"(i32 %a0) comdat {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = trunc i64 4 to i32
  %t1 = load i32, ptr %v60, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$size_of_it@W4Plain@?1??versions@@YAHAEAUAr@@@Z@@@YAHW4Plain@?1??versions@@YAHAEAUAr@@@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@S@NS@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = call i32 @"??$size_of_it@W4K@?1??f@S@NS@@QEAAHXZ@@@YAHW4K@?1??f@S@NS@@QEAAHXZ@@Z"(i32 %t0)
  ret i32 %t1
}

$"?f@S@NS@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_it@W4K@?1??f@S@NS@@QEAAHXZ@@@YAHW4K@?1??f@S@NS@@QEAAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = trunc i64 4 to i32
  %t1 = load i32, ptr %v60, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$size_of_it@W4K@?1??f@S@NS@@QEAAHXZ@@@YAHW4K@?1??f@S@NS@@QEAAHXZ@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

