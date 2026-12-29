target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v31 = alloca float, align 4
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca i32, align 4
  %t0 = load float, ptr @"??$NeutralOne@M@M@@3MB", align 4
  %t1 = load float, ptr @"??$NeutralZero@M@M@@3MB", align 4
  %t2 = sitofp i32 2 to float
  %t3 = fmul float %t1, %t2
  %t4 = fadd float %t0, %t3
  store float %t4, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v32, ptr align 4 @"??$NeutralOne@UV2@@@M@@3UV2@@B", i64 8, i1 false)
  %t5 = load i32, ptr @"??$scale@H@M@@3HA", align 4
  store i32 %t5, ptr %v33, align 4
  %t6 = load i32, ptr @"??$scale@H@M@@3HA", align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr @"??$scale@H@M@@3HA", align 4
  %t8 = load float, ptr %v31, align 4
  %t9 = sitofp i32 10 to float
  %t10 = fmul float %t8, %t9
  %t11 = fptosi float %t10 to i32
  %t12 = getelementptr inbounds i8, ptr %v32, i64 4
  %t13 = load float, ptr %t12, align 4
  %t14 = sitofp i32 100 to float
  %t15 = fmul float %t13, %t14
  %t16 = fptosi float %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  %t18 = load i32, ptr %v33, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr @"??$scale@H@M@@3HA", align 4
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t20, %t22
  %t24 = call ptr @"??0V2@@QEAA@M@Z"(ptr %m0, float 0x3FF0000000000000)
  %t25 = call zeroext i1 @"??8V2@@QEBA_NAEBU0@@Z"(ptr @"??$NeutralOne@UV2@@@M@@3UV2@@B", ptr %m0)
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0V2@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v16, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v16, align 4
  %t5 = sitofp i32 1 to float
  %t6 = fadd float %t4, %t5
  store float %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0V2@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8V2@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fcmp oeq float %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = load ptr, ptr %v18, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load float, ptr %t9, align 4
  %t11 = fcmp oeq float %t7, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  ret i1 %t12
}

$"??8V2@@QEBA_NAEBU0@@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$NeutralOne@UV2@@@M@@3UV2@@B@@YAXXZ", ptr @"??$NeutralOne@UV2@@@M@@3UV2@@B" }]

@llvm.used = appending global [1 x ptr] [ptr @"??$NeutralOne@UV2@@@M@@3UV2@@B"], section "llvm.metadata"

$"??$NeutralOne@M@M@@3MB" = comdat any

@"??$NeutralOne@M@M@@3MB" = linkonce_odr dso_local constant [4 x i8] c"\00\00\80?", comdat, align 4

$"??$NeutralZero@M@M@@3MB" = comdat any

@"??$NeutralZero@M@M@@3MB" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

define linkonce_odr dso_local void @"??__E?$NeutralOne@UV2@@@M@@3UV2@@B@@YAXXZ"() comdat {
L0:
  %t0 = sitofp i32 1 to float
  %t1 = call ptr @"??0V2@@QEAA@M@Z"(ptr @"??$NeutralOne@UV2@@@M@@3UV2@@B", float %t0)
  ret void
}

$"??__E?$NeutralOne@UV2@@@M@@3UV2@@B@@YAXXZ" = comdat any

$"??$NeutralOne@UV2@@@M@@3UV2@@B" = comdat any

@"??$NeutralOne@UV2@@@M@@3UV2@@B" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"??$scale@H@M@@3HA" = comdat any

@"??$scale@H@M@@3HA" = linkonce_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

