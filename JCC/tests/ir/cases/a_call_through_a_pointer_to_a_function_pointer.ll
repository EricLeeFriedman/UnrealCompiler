target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?bump@@YAXPEAX@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = sext i32 8 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?g@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [16 x i8], align 8
  %v20 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v19, i8 0, i64 16, i1 false)
  store ptr @"?bump@@YAXPEAX@Z", ptr %v19, align 8
  %t0 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 5, ptr %t0, align 4
  store ptr %v19, ptr %v20, align 8
  %t1 = load ptr, ptr %v20, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v20, align 8
  call void %t2(ptr %t3)
  store ptr @"?bump@@YAXPEAX@Z", ptr %v23, align 8
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load ptr, ptr %v20, align 8
  call void %t4(ptr %t5)
  %t6 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t6
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

