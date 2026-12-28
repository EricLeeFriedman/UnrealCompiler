target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?NullOpt@@3UFNullOpt@@B" = internal constant [1 x i8] c"\00", align 1

@"?NONE@@3UFId@@B" = internal constant [4 x i8] c"\F9\FF\FF\FF", align 4

@"?DEF@@3UFId@@B" = internal constant [4 x i8] c"\FF\FF\FF\FF", align 4

@"?D1@@3UFDef@@B" = internal constant [24 x i8] c"\05\00\00\00x\00\00\00M\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?A1@@3UFAgg@@B" = internal constant [8 x i8] c"\03\00\00\00\00\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0FCount@@QEAA@XZ"(ptr @"?Counted@@3UFCount@@B")
  ret void
}

@"?Counted@@3UFCount@@B" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?NONE@@3UFId@@B", align 4
  %t1 = load i32, ptr @"?DEF@@3UFId@@B", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?D1@@3UFDef@@B", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = getelementptr inbounds i8, ptr @"?D1@@3UFDef@@B", i64 4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr @"?D1@@3UFDef@@B", i64 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  %t13 = getelementptr inbounds i8, ptr @"?D1@@3UFDef@@B", i64 16
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  %t19 = load i32, ptr @"?A1@@3UFAgg@@B", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = getelementptr inbounds i8, ptr @"?A1@@3UFAgg@@B", i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr @"?Counted@@3UFCount@@B", align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = icmp ne ptr @"?NullOpt@@3UFNullOpt@@B", null
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0FCount@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FCount@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

