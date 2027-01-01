target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?d0@@3UD@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7D@@6BB1@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BB2@@@", [16 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

@"?d1@@3UD@@A" = internal global <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7D@@6BB1@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BB2@@@", [16 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca { ptr, i32 }, align 8
  %t0 = extractvalue { ptr, i32 } { ptr @"??_9D@@$BA@AA", i32 16 }, 0
  %t1 = extractvalue { ptr, i32 } { ptr @"??_9D@@$BA@AA", i32 16 }, 1
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t2
  %t4 = call i32 %t0(ptr %t3)
  store i32 %t4, ptr %v33, align 4
  %t5 = load i32, ptr %v33, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = extractvalue { ptr, i32 } { ptr @"??_9B2@@$BA@AA", i32 16 }, 0
  %t8 = extractvalue { ptr, i32 } { ptr @"??_9B2@@$BA@AA", i32 16 }, 1
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t9
  %t11 = call i32 %t7(ptr %t10)
  %t12 = add nsw i32 %t6, %t11
  store i32 %t12, ptr %v33, align 4
  %t13 = load i32, ptr %v33, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = extractvalue { ptr, i32 } { ptr @"?u@B2@@QEBAHXZ", i32 16 }, 0
  %t16 = extractvalue { ptr, i32 } { ptr @"?u@B2@@QEBAHXZ", i32 16 }, 1
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t17
  %t19 = call i32 %t15(ptr %t18)
  %t20 = add nsw i32 %t14, %t19
  store i32 %t20, ptr %v33, align 4
  %t21 = load i32, ptr %v33, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = sext i32 24 to i64
  %t24 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t23
  %t25 = load i16, ptr %t24, align 2
  %t26 = sext i16 %t25 to i32
  %t27 = add nsw i32 %t22, %t26
  store i32 %t27, ptr %v33, align 4
  %t28 = load i32, ptr %v33, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = extractvalue { ptr, i32 } { ptr @"?u@B2@@QEBAHXZ", i32 16 }, 0
  %t31 = extractvalue { ptr, i32 } { ptr @"?u@B2@@QEBAHXZ", i32 16 }, 1
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr @"?d1@@3UD@@A", i64 %t32
  %t34 = call i32 %t30(ptr %t33)
  %t35 = add nsw i32 %t29, %t34
  store i32 %t35, ptr %v33, align 4
  store { ptr, i32 } { ptr @"??_9B2@@$BA@AA", i32 16 }, ptr %v34, align 8
  %t36 = load i32, ptr %v33, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = load { ptr, i32 }, ptr %v34, align 8
  %t39 = extractvalue { ptr, i32 } %t38, 0
  %t40 = extractvalue { ptr, i32 } %t38, 1
  %t41 = sext i32 %t40 to i64
  %t42 = getelementptr inbounds i8, ptr @"?d0@@3UD@@B", i64 %t41
  %t43 = call i32 %t39(ptr %t42)
  %t44 = srem i32 %t43, 100
  %t45 = add nsw i32 %t37, %t44
  %t46 = icmp eq i32 0, 0
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t45, %t47
  store i32 %t48, ptr %v33, align 4
  %t49 = load i32, ptr %v33, align 4
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"?u@B2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i16, ptr %t1, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = mul nsw i32 %t3, 3
  ret i32 %t4
}

$"?u@B2@@QEBAHXZ" = comdat any

@"??_7D@@6BB1@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@B1@@UEBAHXZ"], comdat, align 8

$"??_7D@@6BB1@@@" = comdat any

@"??_7D@@6BB2@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6BB2@@@" = comdat any

define linkonce_odr dso_local i32 @"?v@B1@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?v@B1@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i16, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 32
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = sext i16 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  ret i32 %t9
}

$"?w@D@@UEBAHXZ" = comdat any

$"??_9D@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9D@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9B2@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9B2@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

