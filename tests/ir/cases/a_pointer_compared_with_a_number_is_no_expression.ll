target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v169 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v169, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v169, i8 0, i64 8, i1 false)
  store i8 97, ptr %v169, align 1
  %t0 = getelementptr inbounds i8, ptr %v169, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v169, i64 2
  store i8 97, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v169, i64 8
  store i32 3, ptr %t2, align 4
  store i8 97, ptr %m0, align 1
  %t3 = call i32 @"??$ic@AEAUSS@@D@@YAHAEAUSS@@AEBD@Z"(ptr %v169, ptr %m0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$ic@AEAUSS@@D@@YAHAEAUSS@@AEBD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v162 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v166 = alloca i32, align 4
  %v167 = alloca ptr, align 8
  store ptr %a0, ptr %v162, align 8
  store ptr %a1, ptr %v163, align 8
  store i32 0, ptr %v166, align 4
  %t0 = load ptr, ptr %v162, align 8
  %t1 = call ptr @"?begin@SS@@QEAAPEADXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@SS@@QEAAPEADXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v167, align 8
  %t7 = load ptr, ptr %v167, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = load ptr, ptr %v163, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t8 to i32
  %t12 = sext i8 %t10 to i32
  %t13 = icmp eq i32 %t11, %t12
  %t14 = load i32, ptr %v166, align 4
  %t15 = zext i1 %t13 to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v166, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 1
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v166, align 4
  %t20 = add nsw i32 %t19, 10
  ret i32 %t20
}

$"??$ic@AEAUSS@@D@@YAHAEAUSS@@AEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@SS@@QEAAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@SS@@QEAAPEADXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@SS@@QEAAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  ret ptr %t5
}

$"?end@SS@@QEAAPEADXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

