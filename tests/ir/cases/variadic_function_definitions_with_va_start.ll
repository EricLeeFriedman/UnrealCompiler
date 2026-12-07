target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read_slots@@YAHPEADH@Z"(ptr %a0, i32 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  store i32 0, ptr %v17, align 4
  store i32 0, ptr %v18, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v17, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v14, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v17, align 4
  %t8 = load ptr, ptr %v14, align 8
  %t9 = sext i32 8 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  store ptr %t10, ptr %v14, align 8
  br label %L3
L3:
  %t11 = load i32, ptr %v18, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v18, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v17, align 4
  ret i32 %t13
}

define dso_local i32 @"?sum_va@@YAHHZZ"(i32 %a0, ...) {
L0:
  %v19 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  call void @llvm.va_start.p0(ptr %v21)
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = call i32 @"?read_slots@@YAHPEADH@Z"(ptr %t0, i32 %t1)
  store i32 %t2, ptr %v22, align 4
  call void @llvm.va_end.p0(ptr %v21)
  %t3 = load i32, ptr %v22, align 4
  ret i32 %t3
}

define dso_local i32 @"?sum_builtin@@YAHHZZ"(i32 %a0, ...) {
L0:
  %v23 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  call void @llvm.va_start.p0(ptr %v25)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call i32 @"?read_slots@@YAHPEADH@Z"(ptr %t0, i32 %t1)
  store i32 %t2, ptr %v26, align 4
  call void @llvm.va_end.p0(ptr %v25)
  %t3 = load i32, ptr %v26, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (i32, ...) @"?sum_va@@YAHHZZ"(i32 3, i32 1, i32 2, i32 3)
  %t1 = call i32 (i32, ...) @"?sum_builtin@@YAHHZZ"(i32 2, i32 4, i32 5)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

declare void @llvm.va_start.p0(ptr)

declare void @llvm.va_end.p0(ptr)

