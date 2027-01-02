target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = call i32 @"?f@?$A@H@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = call i32 @"??$g@$00@?$A@H@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$h@$0A@$00@?$A@H@@QEBAHU?$is@$0A@$00@@@Z"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v73 = alloca [8 x i8], align 4
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %v73)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$k@$0A@$00@?$A@H@@QEAAXU?$is@$0A@$00@@@Z"(ptr %v73, i8 %t0)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"??$h@$0A@$00@?$A@H@@QEBAHU?$is@$0A@$00@@@Z"(ptr %v73, i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = call i32 @"??$m@$00@?$A@H@@QEBAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = call i32 @"??$n@$00@?$A@H@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = call i32 @"??$o@$00@?$A@H@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$p@HH$$Z$0A@$00@?$A@H@@QEAAHU?$is@$0A@$00@@@Z"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  call void @"?mk@@YA?AU?$A@H@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$q@$0A@$00@?$A@H@@QEAAHU?$is@$0A@$00@@@Z"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v80 = alloca i32, align 4
  store i32 0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr %v80, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v80, align 4
  %t8 = load i32, ptr %v80, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v80, align 4
  %t12 = load i32, ptr %v80, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v80, align 4
  %t16 = load i32, ptr %v80, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v80, align 4
  %t20 = load i32, ptr %v80, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v80, align 4
  %t24 = load i32, ptr %v80, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v80, align 4
  %t28 = load i32, ptr %v80, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v80, align 4
  %t32 = load i32, ptr %v80, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v80, align 4
  %t36 = load i32, ptr %v80, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"?f@?$A@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$get@$0A@H@@YAAEBHAEBU?$lf@$0A@H@@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@?$A@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$00@?$A@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??$get@$00H@@YAAEBHAEBU?$lf@$00H@@@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$g@$00@?$A@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$0A@$00@?$A@H@@QEBAHU?$is@$0A@$00@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v30, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$get@$0A@H@@YAAEBHAEBU?$lf@$0A@H@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??$get@$00H@@YAAEBHAEBU?$lf@$00H@@@Z"(ptr %t3)
  %t5 = load i32, ptr %t1, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$h@$0A@$00@?$A@H@@QEBAHU?$is@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local void @"??$k@$0A@$00@?$A@H@@QEAAXU?$is@$0A@$00@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v34, align 1
  %t0 = add nsw i32 0, 5
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$get@$0A@H@@YAAEAHAEAU?$lf@$0A@H@@@Z"(ptr %t1)
  store i32 %t0, ptr %t2, align 4
  %t3 = add nsw i32 1, 5
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %t5)
  store i32 %t3, ptr %t6, align 4
  ret void
}

$"??$k@$0A@$00@?$A@H@@QEAAXU?$is@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@$00@?$A@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??$get@$00H@@YAAEBHAEBU?$lf@$00H@@@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$m@$00@?$A@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@$00@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %t1)
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"??$n@$00@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@$00@?$A@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

$"??$o@$00@?$A@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@HH$$Z$0A@$00@?$A@H@@QEAAHU?$is@$0A@$00@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v48, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"??$get@$0A@H@@YAAEAHAEAU?$lf@$0A@H@@@Z"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 @"?sum@?$A@H@@SAHHH@Z"(i32 %t6, i32 %t3)
  ret i32 %t7
}

$"??$p@HH$$Z$0A@$00@?$A@H@@QEAAHU?$is@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@$0A@$00@?$A@H@@QEAAHU?$is@$0A@$00@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v55, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"??$get@$0A@H@@YAAEAHAEAU?$lf@$0A@H@@@Z"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 @"?sum@?$A@H@@SAHHH@Z"(i32 %t6, i32 %t3)
  ret i32 %t7
}

$"??$q@$0A@$00@?$A@H@@QEAAHU?$is@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@H@@YAAEBHAEBU?$lf@$0A@H@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$get@$0A@H@@YAAEBHAEBU?$lf@$0A@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00H@@YAAEBHAEBU?$lf@$00H@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  ret ptr %t0
}

$"??$get@$00H@@YAAEBHAEBU?$lf@$00H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@H@@YAAEAHAEAU?$lf@$0A@H@@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  ret ptr %t0
}

$"??$get@$0A@H@@YAAEAHAEAU?$lf@$0A@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  ret ptr %t0
}

$"??$get@$00H@@YAAEAHAEAU?$lf@$00H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$A@H@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?sum@?$A@H@@SAHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

