target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cs@@3US@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"??_7S@@6B@", [8 x i8] c"\03\00\00\00\05\00\00\00" }>, align 8

@"?ct@@3UT@@B" = internal constant <{ ptr, [16 x i8] }> <{ ptr @"??_7T@@6B@", [16 x i8] c"\03\00\00\00\05\00\00\00\02\00\00\00\00\00\00\00" }>, align 8

@"?several@@3QBUHolds@@B" = internal constant [8 x i8] c"\08\00\00\00\00\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca [32 x i8], align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v65, i64 24
  store ptr @"??_7S@@6B@", ptr %v65, align 8
  %t1 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v65, i64 12
  store i32 5, ptr %t2, align 4
  store ptr @"??_7T@@6B@", ptr %v65, align 8
  %t3 = getelementptr inbounds i8, ptr %v65, i64 16
  store i32 2, ptr %t3, align 4
  store ptr @"??_7D@@6B@", ptr %v65, align 8
  %t4 = getelementptr inbounds i8, ptr %v65, i64 28
  store i32 9, ptr %t4, align 4
  store ptr %v65, ptr %v66, align 8
  %t5 = load ptr, ptr %v66, align 8
  %t6 = sext i32 28 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t9, 8
  %t11 = sext i32 10 to i64
  %t12 = mul i64 4, %t11
  %t13 = add i64 %t10, %t12
  %t14 = call i32 @"??$call@$MP8S@@EBAHH@Z1??_91@$BA@AA@@YAHXZ"()
  %t15 = sext i32 %t14 to i64
  %t16 = add i64 %t13, %t15
  %t17 = call i32 @"??$call@$MP8S@@EBAHH@Z0A@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = add i64 %t16, %t19
  %t21 = call i32 @"??$call@$MP8S@@EBAHH@Z1?own@T@@QEBAHH@Z@@YAHXZ"()
  %t22 = mul nsw i32 %t21, 5
  %t23 = sext i32 %t22 to i64
  %t24 = add i64 %t20, %t23
  %t25 = call i32 @"??$call@$MP8S@@EBAHH@Z1?own@T@@QEBAHH@Z@@YAHXZ"()
  %t26 = mul nsw i32 %t25, 7
  %t27 = sext i32 %t26 to i64
  %t28 = add i64 %t24, %t27
  %t29 = call i32 @"??$call@$MP8S@@EBAHH@Z1?own@T@@QEBAHH@Z@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 11
  %t31 = sext i32 %t30 to i64
  %t32 = add i64 %t28, %t31
  %t33 = call i32 @"??$read@$MPEQS@@H0M@@@YAHXZ"()
  %t34 = mul nsw i32 %t33, 13
  %t35 = sext i32 %t34 to i64
  %t36 = add i64 %t32, %t35
  %t37 = add i64 %t36, 5
  %t38 = sext i32 17 to i64
  %t39 = mul i64 8, %t38
  %t40 = add i64 %t37, %t39
  %t41 = sext i32 19 to i64
  %t42 = mul i64 2, %t41
  %t43 = add i64 %t40, %t42
  %t44 = trunc i64 %t43 to i32
  ret i32 %t44
}

define linkonce_odr dso_local i32 @"??$call@$MP8S@@EBAHH@Z1??_91@$BA@AA@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"??_9S@@$BA@AA", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call i32 @"??_9S@@$BA@AA"(ptr @"?ct@@3UT@@B", i32 4)
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 9, %L2 ]
  ret i32 %t2
}

$"??$call@$MP8S@@EBAHH@Z1??_91@$BA@AA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$MP8S@@EBAHH@Z0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call i32 null(ptr @"?ct@@3UT@@B", i32 4)
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 9, %L2 ]
  ret i32 %t2
}

$"??$call@$MP8S@@EBAHH@Z0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$MP8S@@EBAHH@Z1?own@T@@QEBAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?own@T@@QEBAHH@Z", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call i32 @"?own@T@@QEBAHH@Z"(ptr @"?ct@@3UT@@B", i32 4)
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 9, %L2 ]
  ret i32 %t2
}

$"??$call@$MP8S@@EBAHH@Z1?own@T@@QEBAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$MPEQS@@H0M@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 12 to i64
  %t1 = getelementptr inbounds i8, ptr @"?cs@@3US@@B", i64 %t0
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$read@$MPEQS@@H0M@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@T@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?own@T@@QEBAHH@Z" = comdat any

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?by@S@@UEBAHH@Z"], comdat, align 8

$"??_7S@@6B@" = comdat any

@"??_7T@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?by@T@@UEBAHH@Z"], comdat, align 8

$"??_7T@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?by@T@@UEBAHH@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?by@S@@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v20, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?by@S@@UEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?by@T@@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v27, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?by@T@@UEBAHH@Z" = comdat any

$"??_9S@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9S@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

