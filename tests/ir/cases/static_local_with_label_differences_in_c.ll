target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"total" = dso_local global i32 0, align 4

define dso_local void @"step"(i32 %a0) noinline {
L0:
  %v12 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"static.14.0.guard", align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %v14 = getelementptr inbounds i8, ptr @"static.14.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v14, i8 0, i64 8, i1 false)
  %t2 = ptrtoint ptr blockaddress(@"step", %L3) to i64
  %t3 = ptrtoint ptr blockaddress(@"step", %L4) to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %v14, align 4
  %t6 = getelementptr inbounds i8, ptr %v14, i64 4
  %t7 = ptrtoint ptr blockaddress(@"step", %L5) to i64
  %t8 = ptrtoint ptr blockaddress(@"step", %L4) to i64
  %t9 = sub i64 %t7, %t8
  %t10 = trunc i64 %t9 to i32
  store i32 %t10, ptr %t6, align 4
  store i32 1, ptr @"static.14.0.guard", align 4
  br label %L2
L2:
  %t11 = load i32, ptr %v12, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr @"static.14.0", i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr blockaddress(@"step", %L4), i64 %t16
  store ptr %t17, ptr %v15, align 8
  %t18 = load ptr, ptr %v15, align 8
  indirectbr ptr %t18, [label %L3, label %L4, label %L5]
L3:
  %t19 = load i32, ptr @"total", align 4
  %t20 = add nsw i32 %t19, 2
  store i32 %t20, ptr @"total", align 4
  br label %L5
L5:
  %t21 = load i32, ptr @"total", align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr @"total", align 4
  br label %L4
L4:
  ret void
}

define dso_local i32 @"run"() {
L0:
  call void @"step"(i32 0)
  call void @"step"(i32 1)
  %t0 = load i32, ptr @"total", align 4
  ret i32 %t0
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

@"static.14.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.14.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

