target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?never@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  store i32 4, ptr %v19, align 4
  %t0 = load i32, ptr @"?never@@3HA", align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sext i32 100 to i64
  %t3 = call i8 @"?pause_until@@YAEI_K@Z"(i32 0, i64 %t2)
  %t4 = sext i32 100 to i64
  %t5 = call i8 @"?wait_on@@YAEPEAX_K@Z"(ptr @"?never@@3HA", i64 %t4)
  %t6 = zext i8 %t3 to i32
  %t7 = zext i8 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v19, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v19, align 4
  br label %L2
L2:
  %t11 = load i32, ptr %v19, align 4
  ret i32 %t11
}

define internal i8 @"?pause_until@@YAEI_K@Z"(i32 %a0, i64 %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+waitpkg" {
L0:
  %v11 = alloca i32, align 4
  %v12 = alloca i64, align 8
  store i32 %a0, ptr %v11, align 4
  store i64 %a1, ptr %v12, align 8
  %t0 = load i32, ptr %v11, align 4
  %t1 = load i64, ptr %v12, align 8
  %t2 = sext i32 32 to i64
  %t3 = lshr i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = load i64, ptr %v12, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = call i8 @llvm.x86.tpause(i32 %t0, i32 %t4, i32 %t6)
  ret i8 %t7
}

define internal i8 @"?wait_on@@YAEPEAX_K@Z"(ptr %a0, i64 %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+waitpkg" {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i64, align 8
  store ptr %a0, ptr %v14, align 8
  store i64 %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  call void @llvm.x86.umonitor(ptr %t0)
  %t1 = load i64, ptr %v15, align 8
  %t2 = sext i32 32 to i64
  %t3 = lshr i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = load i64, ptr %v15, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = call i8 @llvm.x86.umwait(i32 0, i32 %t4, i32 %t6)
  ret i8 %t7
}

declare i8 @llvm.x86.tpause(i32, i32, i32)

declare void @llvm.x86.umonitor(ptr)

declare i8 @llvm.x86.umwait(i32, i32, i32)

