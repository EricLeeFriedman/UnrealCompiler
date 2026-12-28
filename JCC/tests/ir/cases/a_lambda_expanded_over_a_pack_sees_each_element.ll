target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$through_alias@HND@@YAHXZ"()
  %t1 = call i32 @"??$directly@NH@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$through_alias@HND@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v19 = alloca i32, align 4
  store i32 0, ptr %v19, align 4
  store ptr %v19, ptr %m0, align 8
  call void @"lambda.0"(ptr %m0)
  store ptr %v19, ptr %m1, align 8
  call void @"lambda.1"(ptr %m1)
  store ptr %v19, ptr %m2, align 8
  call void @"lambda.2"(ptr %m2)
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

$"??$through_alias@HND@@YAHXZ" = comdat any

define internal void @"lambda.3"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000000
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10000
  store i32 %t2, ptr %t0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$directly@NH@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v24 = alloca i32, align 4
  store i32 0, ptr %v24, align 4
  store ptr %v24, ptr %m0, align 8
  call void @"lambda.3"(ptr %m0)
  store ptr %v24, ptr %m1, align 8
  call void @"lambda.4"(ptr %m1)
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

$"??$directly@NH@@YAHXZ" = comdat any

