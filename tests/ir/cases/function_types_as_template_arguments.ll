target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHU?$Ref@$$A6A?AUS@@NN@Z@@@Z"(i64 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 %t0(double 0x3FF8000000000000, double 0x4004000000000000)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?take2@@YAHU?$Two@$$A6AXXZ$$A6AHAEBUS@@PEAU1@@Z@@U?$Ref@$$A6AXXZ@@@Z"(ptr %a0, i64 %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v37, align 8
  store i64 %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void %t1()
  %t2 = load ptr, ptr %v37, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 7, %L1 ], [ 8, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v47 = alloca [8 x i8], align 8
  %v50 = alloca [16 x i8], align 8
  %v51 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  store ptr @"?make@@YA?AUS@@NN@Z", ptr %v47, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  store ptr @"?none@@YAXXZ", ptr %v50, align 8
  %t0 = getelementptr inbounds i8, ptr %v50, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 8, i1 false)
  store ptr @"?none@@YAXXZ", ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v47, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"?take@@YAHU?$Ref@$$A6A?AUS@@NN@Z@@@Z"(i64 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v50, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v51, i64 8, i1 false)
  %t3 = load i64, ptr %m2, align 8
  %t4 = call i32 @"?take2@@YAHU?$Two@$$A6AXXZ$$A6AHAEBUS@@PEAU1@@Z@@U?$Ref@$$A6AXXZ@@@Z"(ptr %m1, i64 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v51, i64 8, i1 false)
  %t7 = load i64, ptr %m3, align 8
  %t8 = call i32 @"??$inst@$$A6AXXZ@@YAHU?$Ref@$$A6AXXZ@@@Z"(i64 %t7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v47, i64 8, i1 false)
  %t11 = load i64, ptr %m4, align 8
  %t12 = call i32 @"??$inst@$$A6A?AUS@@NN@Z@@YAHU?$Ref@$$A6A?AUS@@NN@Z@@@Z"(i64 %t11)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define internal i32 @"?make@@YA?AUS@@NN@Z"(double %a0, double %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca double, align 8
  %v27 = alloca double, align 8
  %v29 = alloca [4 x i8], align 4
  store double %a0, ptr %v26, align 8
  store double %a1, ptr %v27, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  %t0 = load double, ptr %v26, align 8
  %t1 = load double, ptr %v27, align 8
  %t2 = fadd double %t0, %t1
  %t3 = fptosi double %t2 to i32
  store i32 %t3, ptr %v29, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v29, i64 4, i1 false)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define internal void @"?none@@YAXXZ"() {
L0:
  ret void
}

define linkonce_odr dso_local i32 @"??$inst@$$A6AXXZ@@YAHU?$Ref@$$A6AXXZ@@@Z"(i64 %a0) comdat {
L0:
  %v41 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

$"??$inst@$$A6AXXZ@@YAHU?$Ref@$$A6AXXZ@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inst@$$A6A?AUS@@NN@Z@@YAHU?$Ref@$$A6A?AUS@@NN@Z@@@Z"(i64 %a0) comdat {
L0:
  %v41 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

$"??$inst@$$A6A?AUS@@NN@Z@@YAHU?$Ref@$$A6A?AUS@@NN@Z@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

