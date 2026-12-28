target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?vertex_default@@3UVertexDefault@@A" = dso_local global <{ ptr, [8 x i8], ptr, [40 x i8] }> <{ ptr @"??_7Vertex@@6BMessageLite@@@", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7Vertex@@6BOther@@@", [40 x i8] c"\05\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00 @\00\00\00\00" }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr @"?vertex_default@@3UVertexDefault@@A", ptr %v63, align 8
  %t0 = getelementptr inbounds i8, ptr @"?vertex_default@@3UVertexDefault@@A", i64 16
  store ptr %t0, ptr %v64, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t1)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v64, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 0
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(ptr %t7)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t6, %t12
  %t14 = load ptr, ptr %v64, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr @"?vertex_default@@3UVertexDefault@@A", i64 32
  %t19 = getelementptr inbounds i8, ptr %t18, i64 24
  %t20 = load float, ptr %t19, align 4
  %t21 = sitofp i32 2 to float
  %t22 = fmul float %t20, %t21
  %t23 = fptosi float %t22 to i32
  %t24 = add nsw i32 %t17, %t23
  ret i32 %t24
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

@"??_7Vertex@@6BMessageLite@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GVertex@@UEAAPEAXI@Z", ptr @"?Kind@Vertex@@UEBAHXZ"], comdat, align 8

$"??_7Vertex@@6BMessageLite@@@" = comdat any

@"??_7Vertex@@6BOther@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Other1@Other@@UEBAHXZ"], comdat, align 8

$"??_7Vertex@@6BOther@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GVertex@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 64)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVertex@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Kind@Vertex@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?Kind@Vertex@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Other1@Other@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?Other1@Other@@UEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

