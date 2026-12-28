target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca [24 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  %t0 = sext i32 5 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v67, i64 %t1
  store i32 7, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v68, i64 %t4
  store i32 3, ptr %t5, align 4
  store i8 1, ptr %v69, align 1
  %t6 = trunc i64 24 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = trunc i64 8 to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?last@?$Counters@W4WithPrealloc@@@@QEAAHXZ"(ptr %v67)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?last@?$Counters@W4Without@@@@QEAAHXZ"(ptr %v68)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i8, ptr %v69, align 1
  %t17 = zext i8 %t16 to i32
  %t18 = mul nsw i32 %t17, 100000
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"?last@?$Counters@W4WithPrealloc@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Count@W4WithPrealloc@@$0A@@?$Counters@W4WithPrealloc@@@@SAHXZ"()
  %t2 = sub nsw i32 %t1, 1
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?last@?$Counters@W4WithPrealloc@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?last@?$Counters@W4Without@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Count@W4Without@@$0A@@?$Counters@W4Without@@@@SAHXZ"()
  %t2 = sub nsw i32 %t1, 1
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?last@?$Counters@W4Without@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Count@W4WithPrealloc@@$0A@@?$Counters@W4WithPrealloc@@@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 6 to i32
  ret i32 %t0
}

$"??$Count@W4WithPrealloc@@$0A@@?$Counters@W4WithPrealloc@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Count@W4Without@@$0A@@?$Counters@W4Without@@@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 2 to i32
  ret i32 %t0
}

$"??$Count@W4Without@@$0A@@?$Counters@W4Without@@@@SAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

