target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@$$V@@YAHU?$seq@$$V@@@Z"(i8 %t0)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"??$f@$00@@YAHU?$seq@$00@@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 1, i1 false)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"??$g@$$V@@YAHU?$seq@$$V@@@Z"(i8 %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 1, i1 false)
  %t10 = load i8, ptr %m3, align 1
  %t11 = call i32 @"??$g@$04@@YAHU?$seq@$04@@@Z"(i8 %t10)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$f@$$V@@YAHU?$seq@$$V@@@Z"(i8 %a0) comdat {
L0:
  %v32 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v35, i8 0, i64 1, i1 false)
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

$"??$f@$$V@@YAHU?$seq@$$V@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$00@@YAHU?$seq@$00@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$tup@U?$E@H@@@@QEAA@U?$E@H@@@Z"(ptr %v35, i8 %t0)
  %t2 = trunc i64 1 to i32
  ret i32 %t2
}

$"??$f@$00@@YAHU?$seq@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$$V@@YAHU?$seq@$$V@@@Z"(i8 %a0) comdat {
L0:
  %v37 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v37, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v40, i8 0, i64 1, i1 false)
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@$$V@@YAHU?$seq@$$V@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$04@@YAHU?$seq@$04@@@Z"(i8 %a0) comdat {
L0:
  %v37 = alloca [1 x i8], align 1
  %v40 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v37, align 1
  %t0 = call ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %v40, i32 5)
  %t1 = trunc i64 4 to i32
  ret i32 %t1
}

$"??$g@$04@@YAHU?$seq@$04@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@U?$E@H@@@@QEAA@U?$E@H@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v20, i64 1, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$tup@U?$E@H@@@@QEAA@U?$E@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$tup@H@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

