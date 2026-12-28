target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?vertex_class_data@@3UClassDataFull@@B" = dso_local constant <{ ptr, ptr, ptr, [8 x i8], ptr }> <{ ptr @"?vertex_default@@3UVertexDefault@@A", ptr getelementptr inbounds (i8, ptr @"?vertex_table@@3UTable@@B", i64 8), ptr @"?empty_string@@3UEmpty@@B", [8 x i8] c" \00\00\00\00\00\00\00", ptr @"?methods@@3HB" }>, align 8

@"?default_instances@@3QBQEBUMessage@@B" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?vertex_default@@3UVertexDefault@@A", i64 16) }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?methods@@3HB" = dso_local constant i32 3, align 4

@"?empty_string@@3UEmpty@@B" = dso_local constant [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?vertex_default@@3UVertexDefault@@A" = dso_local global <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @"??_7Vertex@@6BFirst@@@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7Vertex@@6BMessage@@@", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?vertex_table@@3UTable@@B" = dso_local constant <{ [16 x i8], ptr }> <{ [16 x i8] c"\09\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"?vertex_class_data@@3UClassDataFull@@B" }>, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %v63 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?vertex_table@@3UTable@@B", i64 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  store ptr %t2, ptr %v63, align 8
  %t3 = load ptr, ptr %v63, align 8
  %t4 = icmp eq ptr %t3, @"?vertex_class_data@@3UClassDataFull@@B"
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load ptr, ptr %v63, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr @"?vertex_table@@3UTable@@B", i64 8
  %t11 = icmp eq ptr %t9, %t10
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t6, %t13
  %t15 = load ptr, ptr %v63, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = load ptr, ptr %t16, align 8
  %t18 = icmp eq ptr %t17, @"?empty_string@@3UEmpty@@B"
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t14, %t20
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr @"?default_instances@@3QBQEBUMessage@@B", i64 %t23
  %t25 = load ptr, ptr %t24, align 8
  %t26 = load ptr, ptr %t25, align 8
  %t27 = getelementptr inbounds ptr, ptr %t26, i64 0
  %t28 = load ptr, ptr %t27, align 8
  %t29 = call i32 %t28(ptr %t25)
  %t30 = add nsw i32 %t21, %t29
  %t31 = load ptr, ptr %v63, align 8
  %t32 = load ptr, ptr %t31, align 8
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 8
  %t35 = getelementptr inbounds i8, ptr @"?default_instances@@3QBQEBUMessage@@B", i64 %t34
  %t36 = load ptr, ptr %t35, align 8
  %t37 = icmp ne ptr %t32, %t36
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 0
  %t40 = add nsw i32 %t30, %t39
  ret i32 %t40
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"static.end.0"() {
L0:
  call void @"??1VertexDefault@@QEAA@XZ"(ptr @"?vertex_default@@3UVertexDefault@@A")
  ret void
}

define linkonce_odr dso_local void @"??1VertexDefault@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1VertexDefault@@QEAA@XZ" = comdat any

@"??_7Vertex@@6BFirst@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GVertex@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Vertex@@6BFirst@@@" = comdat any

@"??_7Vertex@@6BMessage@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Kind@Vertex@@UEBAHXZ"], comdat, align 8

$"??_7Vertex@@6BMessage@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GVertex@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1First@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVertex@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Kind@Vertex@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 4
}

$"?Kind@Vertex@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1First@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7First@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1First@@UEAA@XZ" = comdat any

@"??_7First@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GFirst@@UEAAPEAXI@Z"], comdat, align 8

$"??_7First@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GFirst@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1First@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GFirst@@UEAAPEAXI@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

