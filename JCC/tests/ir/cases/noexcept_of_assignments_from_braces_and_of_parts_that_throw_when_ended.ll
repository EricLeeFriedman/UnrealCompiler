target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i1 zeroext %a0) {
L0:
  %v66 = alloca ptr, align 8
  %v68 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v66, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v68, align 1
  %t1 = load ptr, ptr %v66, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = load i8, ptr %v68, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v66, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v66 = alloca i32, align 4
  %v67 = alloca [8 x i8], align 8
  store i32 0, ptr %v66, align 4
  store ptr %v66, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v67, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.0"(ptr %v67, i1 zeroext false)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext false)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext false)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext false)
  call void @"lambda.0"(ptr %v67, i1 zeroext false)
  call void @"lambda.0"(ptr %v67, i1 zeroext true)
  call void @"lambda.0"(ptr %v67, i1 zeroext false)
  %t0 = load i32, ptr %v66, align 4
  ret i32 %t0
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

