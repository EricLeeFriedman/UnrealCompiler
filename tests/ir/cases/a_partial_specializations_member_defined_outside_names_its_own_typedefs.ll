target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca [3 x float], align 4
  %v74 = alloca [3 x float], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 12, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v73, align 4
  %t1 = getelementptr inbounds i8, ptr %v73, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v73, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 12, i1 false)
  %t5 = sext i32 3 to i64
  call void @"?run@?$gemv@_JM$0A@$0A@$0A@@@SAX_JPEBMPEAMM@Z"(i64 %t5, ptr %v73, ptr %v74, float 0x4000000000000000)
  %t6 = sext i32 3 to i64
  call void @"?run@?$gemv@_JM$00$0A@$0A@@@SAX_JPEBMPEAMM@Z"(i64 %t6, ptr %v73, ptr %v74, float 0x3FF0000000000000)
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v74, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fptosi float %t10 to i32
  ret i32 %t11
}

define linkonce_odr dso_local void @"?run@?$gemv@_JM$0A@$0A@$0A@@@SAX_JPEBMPEAMM@Z"(i64 %a0, ptr %a1, ptr %a2, float %a3) comdat {
L0:
  %v43 = alloca i64, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca float, align 4
  %v48 = alloca i64, align 8
  store i64 %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  store ptr %a2, ptr %v45, align 8
  store float %a3, ptr %v46, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v48, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v48, align 8
  %t2 = load i64, ptr %v43, align 8
  %t3 = icmp slt i64 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load float, ptr %v46, align 4
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load i64, ptr %v48, align 8
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load float, ptr %t8, align 4
  %t10 = fmul float %t4, %t9
  %t11 = load ptr, ptr %v45, align 8
  %t12 = load i64, ptr %v48, align 8
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load float, ptr %t14, align 4
  %t16 = fadd float %t15, %t10
  store float %t16, ptr %t14, align 4
  br label %L3
L3:
  %t17 = load i64, ptr %v48, align 8
  %t18 = add nsw i64 %t17, 1
  store i64 %t18, ptr %v48, align 8
  br label %L1
L4:
  ret void
}

$"?run@?$gemv@_JM$0A@$0A@$0A@@@SAX_JPEBMPEAMM@Z" = comdat any

define linkonce_odr dso_local void @"?run@?$gemv@_JM$00$0A@$0A@@@SAX_JPEBMPEAMM@Z"(i64 %a0, ptr %a1, ptr %a2, float %a3) comdat {
L0:
  %v65 = alloca i64, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca float, align 4
  %v70 = alloca float, align 4
  %v71 = alloca i64, align 8
  store i64 %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  store ptr %a2, ptr %v67, align 8
  store float %a3, ptr %v68, align 4
  %t0 = sitofp i32 0 to float
  store float %t0, ptr %v70, align 4
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v71, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %v71, align 8
  %t3 = load i64, ptr %v65, align 8
  %t4 = icmp slt i64 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load float, ptr %v68, align 4
  %t6 = load ptr, ptr %v66, align 8
  %t7 = load i64, ptr %v71, align 8
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fmul float %t5, %t10
  %t12 = load float, ptr %v70, align 4
  %t13 = fadd float %t12, %t11
  store float %t13, ptr %v70, align 4
  br label %L3
L3:
  %t14 = load i64, ptr %v71, align 8
  %t15 = add nsw i64 %t14, 1
  store i64 %t15, ptr %v71, align 8
  br label %L1
L4:
  %t16 = load float, ptr %v70, align 4
  %t17 = load ptr, ptr %v67, align 8
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load float, ptr %t20, align 4
  %t22 = fadd float %t21, %t16
  store float %t22, ptr %t20, align 4
  ret void
}

$"?run@?$gemv@_JM$00$0A@$0A@@@SAX_JPEBMPEAMM@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

