target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load atomic i32, ptr @"static.35.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.35.1.guard")
  %t4 = load atomic i32, ptr @"static.35.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v35 = getelementptr inbounds i8, ptr @"static.35.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  %t6 = load i32, ptr %v31, align 4
  store i32 %t6, ptr %v35, align 4
  %t7 = getelementptr inbounds i8, ptr %v35, i64 4
  %t8 = load i32, ptr %v31, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = getelementptr inbounds i8, ptr %v35, i64 8
  store i32 7, ptr %t10, align 4
  call void @_Init_thread_footer(ptr @"static.35.1.guard")
  br label %L3
L3:
  %t11 = load i32, ptr %v30, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr @"static.34.0", i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %v31, align 4
  %t17 = call i32 %t15(i32 %t16)
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr @"static.35.1", i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t17, %t21
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr @"static.35.1", i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = sext i32 1 to i64
  call void @"?destruct@?$Lookup@DNF@@SAX_KPEAX@Z"(i64 %t0, ptr %v37)
  %t1 = sext i32 2 to i64
  call void @"?destruct@?$Lookup@DNF@@SAX_KPEAX@Z"(i64 %t1, ptr %v37)
  %t2 = load i32, ptr %v37, align 4
  %t3 = call i32 @"?pick@@YAHHH@Z"(i32 0, i32 5)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?pick@@YAHHH@Z"(i32 1, i32 9)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"?thrice@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local void @"?destruct@?$Lookup@DNF@@SAX_KPEAX@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v21 = alloca i64, align 8
  %v22 = alloca ptr, align 8
  store i64 %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load i64, ptr %v21, align 8
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?table@?1??destruct@?$Lookup@DNF@@SAX_KPEAX@Z@4QBQ6AX1@ZB", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %v22, align 8
  call void %t3(ptr %t4)
  ret void
}

$"?destruct@?$Lookup@DNF@@SAX_KPEAX@Z" = comdat any

define linkonce_odr dso_local void @"?destruct@?$Caller@D@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = trunc i64 1 to i32
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?destruct@?$Caller@D@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"?destruct@?$Caller@N@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = trunc i64 8 to i32
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?destruct@?$Caller@N@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"?destruct@?$Caller@F@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = trunc i64 2 to i32
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?destruct@?$Caller@F@@SAXPEAX@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.34.0" = internal constant <{ ptr, ptr }> <{ ptr @"?twice@@YAHH@Z", ptr @"?thrice@@YAHH@Z" }>, align 16

@"static.35.1" = internal global [12 x i8] zeroinitializer, align 4

@"static.35.1.guard" = internal global i32 0, align 4

$"?table@?1??destruct@?$Lookup@DNF@@SAX_KPEAX@Z@4QBQ6AX1@ZB" = comdat any

@"?table@?1??destruct@?$Lookup@DNF@@SAX_KPEAX@Z@4QBQ6AX1@ZB" = linkonce_odr dso_local constant <{ ptr, ptr, ptr }> <{ ptr @"?destruct@?$Caller@D@@SAXPEAX@Z", ptr @"?destruct@?$Caller@N@@SAXPEAX@Z", ptr @"?destruct@?$Caller@F@@SAXPEAX@Z" }>, comdat, align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

