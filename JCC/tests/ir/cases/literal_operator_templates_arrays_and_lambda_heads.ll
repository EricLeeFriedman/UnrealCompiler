target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca [3 x i16], align 2
  %v21 = alloca [1 x i8], align 1
  store ptr null, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  store i32 -1, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %v20, i8 0, i64 6, i1 false)
  store i16 97, ptr %v20, align 2
  %t1 = getelementptr inbounds i8, ptr %v20, i64 2
  store i16 98, ptr %t1, align 2
  %t2 = getelementptr inbounds i8, ptr %v20, i64 4
  %t3 = trunc i32 0 to i16
  store i16 %t3, ptr %t2, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %m0, i64 1, i1 false)
  %t4 = call i32 @"??$?__K_count@$0DB@$0DC@@@YAHXZ"()
  %t5 = call i32 @"??$?__K_count@$0DD@$0DE@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v19, align 4
  %t9 = icmp eq i32 %t8, -1
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 2
  %t15 = getelementptr inbounds i8, ptr %v20, i64 %t14
  %t16 = load i16, ptr %t15, align 2
  %t17 = zext i16 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = call i32 @"lambda.1"(ptr %v21, i32 5)
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$?__K_count@$0DB@$0DC@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$?__K_count@$0DB@$0DC@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_count@$0DD@$0DE@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$?__K_count@$0DD@$0DE@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

