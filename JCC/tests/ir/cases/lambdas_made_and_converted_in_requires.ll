target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [8 x i8], align 8
  store i32 1, ptr %v35, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v36, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v35, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v37, ptr align 4 %m1, i64 4, i1 false)
  store ptr %v35, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m2, i64 8, i1 false)
  %t1 = call i32 @"?value@?$Told@$0DNN@$0DOL@$0HP@@@SAHXZ"()
  %t2 = call i32 @"?value@?$Told@$0A@$0DIL@$0A@@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?value@?$Told@$0A@$0DIL@$0A@@@SAHXZ"()
  %t6 = mul nsw i32 %t5, 11
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?value@?$Told@$0DNN@$0DOL@$0HP@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 1003, 3
  %t1 = add nsw i32 989, %t0
  %t2 = mul nsw i32 127, 5
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?value@?$Told@$0DNN@$0DOL@$0HP@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Told@$0A@$0DIL@$0A@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 907, 3
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 0, 5
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?value@?$Told@$0A@$0DIL@$0A@@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

