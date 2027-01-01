target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cell@@3HA" = dso_local global i32 11, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [2 x i8], align 2
  %v37 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 2 %v36, i8 0, i64 2, i1 false)
  %t0 = trunc i32 2 to i16
  store i16 %t0, ptr %v36, align 2
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 8, i1 false)
  store ptr @"?cell@@3HA", ptr %v37, align 8
  %t1 = call i32 @"?get@?$Outer@F@@QEBA@XZ"(ptr %v36)
  %t2 = call i32 @"?peek@?$Outer@F@@QEBAHXZ"(ptr %v36)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?twice@?$Outer@F@@QEBA@XZ"(ptr %v36)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?get@?$Outer@PEAH@@QEBA@XZ"(ptr %v37)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?peek@?$Outer@PEAH@@QEBAHXZ"(ptr %v37)
  %t12 = mul nsw i32 %t11, 1000000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?twice@?$Outer@PEAH@@QEBA@XZ"(ptr %v37)
  %t15 = mul nsw i32 %t14, 10000000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?get@?$Outer@F@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 %t2, 3
  %t4 = mul nsw i32 %t3, 3
  ret i32 %t4
}

$"?get@?$Outer@F@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?peek@?$Outer@F@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 %t2, 4
  ret i32 %t3
}

$"?peek@?$Outer@F@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Outer@F@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?twice@?$Outer@F@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Outer@PEAH@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = mul nsw i32 %t3, 5
  ret i32 %t4
}

$"?get@?$Outer@PEAH@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?peek@?$Outer@PEAH@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  ret i32 %t3
}

$"?peek@?$Outer@PEAH@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Outer@PEAH@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?twice@?$Outer@PEAH@@QEBA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

