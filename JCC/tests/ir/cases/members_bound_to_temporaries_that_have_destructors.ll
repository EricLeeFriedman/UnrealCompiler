target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?u@@3UU@@A", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@u@@3UU@@A", i8 0, i64 4, i1 false)
  store i32 3, ptr @"?$RT1@u@@3UU@@A", align 4
  %t0 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@u@@3UU@@A", ptr @"?u@@3UU@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?u@@3UU@@A", i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?u@@3UU@@A", i64 16
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT2@u@@3UU@@A", i8 0, i64 4, i1 false)
  store i32 4, ptr @"?$RT2@u@@3UU@@A", align 4
  %t3 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"?$RT2@u@@3UU@@A", ptr %t2, align 8
  ret void
}

@"?u@@3UU@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?us@@3PAUU@@A", i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?us@@3PAUU@@A", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@us@@3PAUU@@A", i8 0, i64 4, i1 false)
  store i32 5, ptr @"?$RT1@us@@3PAUU@@A", align 4
  %t0 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"?$RT1@us@@3PAUU@@A", ptr @"?us@@3PAUU@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?us@@3PAUU@@A", i64 8
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?us@@3PAUU@@A", i64 16
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT2@us@@3PAUU@@A", i8 0, i64 4, i1 false)
  store i32 7, ptr @"?$RT2@us@@3PAUU@@A", align 4
  %t3 = call i32 @atexit(ptr @"static.end.3")
  store ptr @"?$RT2@us@@3PAUU@@A", ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr @"?us@@3PAUU@@A", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT3@us@@3PAUU@@A", i8 0, i64 4, i1 false)
  store i32 8, ptr @"?$RT3@us@@3PAUU@@A", align 4
  %t5 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"?$RT3@us@@3PAUU@@A", ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 9, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT4@us@@3PAUU@@A", i8 0, i64 4, i1 false)
  store i32 10, ptr @"?$RT4@us@@3PAUU@@A", align 4
  %t8 = call i32 @atexit(ptr @"static.end.5")
  store ptr @"?$RT4@us@@3PAUU@@A", ptr %t7, align 8
  ret void
}

@"?us@@3PAUU@@A" = dso_local global [48 x i8] zeroinitializer, align 16

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?m@@3UM@@A", i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@m@@3UM@@A", i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@m@@3UM@@A", i8 0, i64 4, i1 false)
  store i32 11, ptr @"?$RT1@m@@3UM@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@m@@3UM@@A", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 12, ptr %t0, align 4
  %t1 = call i32 @atexit(ptr @"static.end.6")
  store ptr @"?$RT1@m@@3UM@@A", ptr @"?m@@3UM@@A", align 8
  ret void
}

@"?m@@3UM@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?u@@3UU@@A", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?u@@3UU@@A", i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 24
  %t9 = getelementptr inbounds i8, ptr @"?us@@3PAUU@@A", i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t6, %t12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 24
  %t16 = getelementptr inbounds i8, ptr @"?us@@3PAUU@@A", i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t13, %t20
  %t22 = load ptr, ptr @"?m@@3UM@@A", align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10000
  %t28 = add nsw i32 %t21, %t27
  %t29 = getelementptr inbounds i8, ptr @"?u@@3UU@@A", i64 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 24
  %t34 = getelementptr inbounds i8, ptr @"?us@@3PAUU@@A", i64 %t33
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t31, %t36
  ret i32 %t37
}

define internal void @"static.end.0"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT1@u@@3UU@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT2@u@@3UU@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT1@us@@3PAUU@@A")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT2@us@@3PAUU@@A")
  ret void
}

define internal void @"static.end.4"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT3@us@@3PAUU@@A")
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT4@us@@3PAUU@@A")
  ret void
}

define internal void @"static.end.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@m@@3UM@@A", i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t0)
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT1@m@@3UM@@A")
  ret void
}

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

@.str.0 = private unnamed_addr constant [7 x i8] c"~D %d\0A\00", align 1

@"?$RT1@u@@3UU@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT2@u@@3UU@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@us@@3PAUU@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT2@us@@3PAUU@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT3@us@@3PAUU@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT4@us@@3PAUU@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@m@@3UM@@A" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

