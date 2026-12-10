target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Broad@@3UTable@@B" = comdat any

@"?Broad@@3UTable@@B" = linkonce_odr dso_local constant [16 x i8] c"\04\00\00\00\01\01\00\00\01\00\00\00\01\00\00\00", comdat, align 4

$"?Some@@3UListed@@B" = comdat any

@"?Some@@3UListed@@B" = linkonce_odr dso_local constant [3 x i8] c"\00\01\00", comdat, align 1

$"?Agg@@3UPlain@@B" = comdat any

@"?Agg@@3UPlain@@B" = linkonce_odr dso_local constant [8 x i8] c"\04\00\00\00\00\01\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$broadcastable@HM@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$broadcastable@MH@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$broadcastable@NN@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$reads@H@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$broadcastable@HM@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$broadcastable@HM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$broadcastable@MH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$broadcastable@MH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$broadcastable@NN@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$broadcastable@NN@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$reads@H@@YAHXZ"() comdat {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca [16 x i8], align 4
  store i32 0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v61, align 4
  %t2 = load i32, ptr %v61, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v61, align 4
  %t4 = load i32, ptr %v61, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v61, align 4
  %t6 = load i32, ptr %v61, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v61, align 4
  %t8 = call ptr @"??0Table@@QEAA@XZ"(ptr %v62)
  %t9 = load i32, ptr %v61, align 4
  %t10 = add nsw i32 %t9, 10000
  store i32 %t10, ptr %v61, align 4
  %t11 = load i32, ptr %v61, align 4
  ret i32 %t11
}

$"??$reads@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Table@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 9, i1 false)
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v35, align 4
  %t4 = icmp slt i32 %t3, 3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %v35, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 3
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %v35, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  br label %L3
L3:
  %t15 = load i32, ptr %v35, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v35, align 4
  br label %L1
L4:
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = zext i16 0 to i64
  %t20 = mul i64 %t19, 3
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = zext i16 1 to i64
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  %t24 = zext i1 true to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t25, align 4
  %t26 = load ptr, ptr %this.addr, align 8
  ret ptr %t26
}

$"??0Table@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

