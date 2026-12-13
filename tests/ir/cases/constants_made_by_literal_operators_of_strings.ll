target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?Start@Consts@@2UView@@B", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i64
  %t5 = add i64 12, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define linkonce_odr dso_local void @"??__K_ASV@@YA?AUView@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i64 %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca i64, align 8
  store ptr %a0, ptr %v21, align 8
  store i64 %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i64, ptr %v22, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = call ptr @"??0View@@QEAA@PEBDH@Z"(ptr %ret, ptr %t0, i32 %t2)
  ret void
}

$"??__K_ASV@@YA?AUView@@PEBD_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v18, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0View@@QEAA@PEBDH@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Start@Consts@@2UView@@B@@YAXXZ", ptr @"?Start@Consts@@2UView@@B" }]

@.str.0 = private unnamed_addr constant [10 x i8] c"#line 1 \22\00", align 1

define linkonce_odr dso_local void @"??__E?Start@Consts@@2UView@@B@@YAXXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??__K_ASV@@YA?AUView@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @.str.0, i64 9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?Start@Consts@@2UView@@B", ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??__E?Start@Consts@@2UView@@B@@YAXXZ" = comdat any

$"?Start@Consts@@2UView@@B" = comdat any

@"?Start@Consts@@2UView@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

