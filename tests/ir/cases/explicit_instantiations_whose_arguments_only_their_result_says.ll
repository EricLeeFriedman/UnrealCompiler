target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 5, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v35, ptr %m0, align 8
  %t0 = call i64 @"??$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z"(ptr %m0)
  store i64 %t0, ptr %m1, align 8
  %t1 = load ptr, ptr %m1, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define weak_odr dso_local dllexport i64 @"??$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v29, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  store i32 %t6, ptr @"?made@?1???$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z@4UUContent@@A", align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"?made@?1???$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z@4UUContent@@A", ptr %m0, align 8
  %t7 = load i64, ptr %m0, align 8
  ret i64 %t7
}

$"??$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z" = comdat any

$"?made@?1???$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z@4UUContent@@A" = comdat any

@"?made@?1???$CreateNew@UUContent@@@Helpers@UE@@YA?AU?$TObjectPtr@UUContent@@@@AEBU?$TObjectPtr@UUObject@@@@@Z@4UUContent@@A" = weak_odr dso_local dllexport global [8 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

