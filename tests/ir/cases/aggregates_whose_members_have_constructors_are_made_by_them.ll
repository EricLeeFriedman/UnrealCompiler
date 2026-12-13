target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Count@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?ag@@3UAg@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Reg@@QEAA@H@Z"(ptr @"?ag@@3UAg@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?ag@@3UAg@@A", i64 4
  store i32 2, ptr %t1, align 4
  ret void
}

@"?ag@@3UAg@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?ag2@@3UAg@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?ag2@@3UAg@@A")
  %t1 = getelementptr inbounds i8, ptr @"?ag2@@3UAg@@A", i64 4
  store i32 3, ptr %t1, align 4
  ret void
}

@"?ag2@@3UAg@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?arr@@3PAUReg@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Reg@@QEAA@XZ"(ptr @"?arr@@3PAUReg@@A")
  %t1 = getelementptr inbounds i8, ptr @"?arr@@3PAUReg@@A", i64 4
  %t2 = call ptr @"??0Reg@@QEAA@H@Z"(ptr %t1, i32 4)
  ret void
}

@"?arr@@3PAUReg@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?tail@@3UTail@@A", i8 0, i64 8, i1 false)
  store i32 7, ptr @"?tail@@3UTail@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?tail@@3UTail@@A", i64 4
  %t1 = call ptr @"??0Reg@@QEAA@XZ"(ptr %t0)
  ret void
}

@"?tail@@3UTail@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?tailBare@@3UTailBare@@A", i8 0, i64 8, i1 false)
  store i32 8, ptr @"?tailBare@@3UTailBare@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?tailBare@@3UTailBare@@A", i64 4
  %t1 = call ptr @"??0Bare@@QEAA@XZ"(ptr %t0)
  ret void
}

@"?tailBare@@3UTailBare@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?tailFixed@@3UTailFixed@@A" = dso_local global [8 x i8] c"\09\00\00\00\05\00\00\00", align 4

define internal void @"global.init.5"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?tailArray@@3UTailArray@@A", i8 0, i64 12, i1 false)
  store i32 10, ptr @"?tailArray@@3UTailArray@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?tailArray@@3UTailArray@@A", i64 4
  %t1 = call ptr @"??0Reg@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = call ptr @"??0Reg@@QEAA@XZ"(ptr %t2)
  ret void
}

@"?tailArray@@3UTailArray@@A" = dso_local global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca i8, align 1
  %t0 = load i32, ptr @"?Count@@3HA", align 4
  %t1 = icmp eq i32 %t0, 8
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?ag@@3UAg@@A", align 4
  %t3 = icmp eq i32 %t2, 1
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load i32, ptr @"?ag2@@3UAg@@A", align 4
  %t6 = icmp eq i32 %t5, 1
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr @"?arr@@3PAUReg@@A", i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp eq i32 %t11, 4
  br label %L6
L6:
  %t13 = phi i1 [ false, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = getelementptr inbounds i8, ptr @"?tail@@3UTail@@A", i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp eq i32 %t15, 1
  br label %L8
L8:
  %t17 = phi i1 [ false, %L6 ], [ %t16, %L7 ]
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr @"?tailBare@@3UTailBare@@A", align 4
  %t19 = icmp eq i32 %t18, 8
  br label %L10
L10:
  %t20 = phi i1 [ false, %L8 ], [ %t19, %L9 ]
  br i1 %t20, label %L11, label %L12
L11:
  %t21 = getelementptr inbounds i8, ptr @"?tailFixed@@3UTailFixed@@A", i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp eq i32 %t22, 5
  br label %L12
L12:
  %t24 = phi i1 [ false, %L10 ], [ %t23, %L11 ]
  br i1 %t24, label %L13, label %L14
L13:
  %t25 = getelementptr inbounds i8, ptr @"?tailArray@@3UTailArray@@A", i64 4
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = icmp eq i32 %t29, 1
  br label %L14
L14:
  %t31 = phi i1 [ false, %L12 ], [ %t30, %L13 ]
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v54, align 1
  %t33 = load i8, ptr %v54, align 1
  %t34 = trunc i8 %t33 to i1
  br i1 %t34, label %L15, label %L16
L15:
  br label %L17
L16:
  br label %L17
L17:
  %t35 = phi i32 [ 0, %L15 ], [ 1, %L16 ]
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??0Reg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?Count@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?Count@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Reg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Reg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load i32, ptr @"?Count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Reg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Bare@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?Count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Bare@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.2", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.3", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.4", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.5", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

