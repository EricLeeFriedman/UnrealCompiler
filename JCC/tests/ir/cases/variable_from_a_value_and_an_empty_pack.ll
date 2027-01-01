target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?tw@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr @"?tw@@YAHH@Z", ptr %v50, align 8
  store i32 3, ptr %v51, align 4
  %t0 = call i32 @"??$sel@AEAP6AHH@Z$$V@@YAHAEAP6AHH@Z@Z"(ptr %v50)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$sel2@AEAH$$V@@YAHAEAH@Z"(ptr %v51)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$f@$$V@@YAHH@Z"(i32 3)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$g@H@@YAHH@Z"(i32 7)
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$g@$$V@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$sel@AEAP6AHH@Z$$V@@YAHAEAP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = call ptr @"??$fwd@AEAP6AHH@Z@@YAAEAP6AHH@ZAEAP6AHH@Z@Z"(ptr %t0)
  %t2 = load ptr, ptr %t1, align 8
  store ptr %t2, ptr %v22, align 8
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call i32 %t3(i32 2)
  ret i32 %t4
}

$"??$sel@AEAP6AHH@Z$$V@@YAHAEAP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sel2@AEAH$$V@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v29, align 4
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v30, align 4
  %t5 = load i32, ptr %v29, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v30, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$sel2@AEAH$$V@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %v38, align 4
  %t1 = load i32, ptr %v34, align 4
  store i32 %t1, ptr %v39, align 4
  store ptr %v34, ptr %v40, align 8
  %t2 = load i32, ptr %v38, align 4
  %t3 = load i32, ptr %v39, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v40, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

$"??$f@$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca float, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = load i32, ptr %v53, align 4
  store i32 %t1, ptr %t0, align 4
  store ptr %t0, ptr %v45, align 8
  %t2 = load i32, ptr %v53, align 4
  %t3 = sitofp i32 %t2 to float
  store float %t3, ptr %v46, align 4
  %t4 = load ptr, ptr %v45, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load float, ptr %v46, align 4
  %t7 = fptosi float %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v47, align 4
  %t9 = load ptr, ptr %v45, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t9, i64 4)
  br label %L2
L2:
  %t11 = load i32, ptr %v47, align 4
  ret i32 %t11
}

$"??$g@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$$V@@YAHXZ"() comdat {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca float, align 4
  %v47 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 0, ptr %t0, align 4
  store ptr %t0, ptr %v45, align 8
  store float 0.0, ptr %v46, align 4
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load float, ptr %v46, align 4
  %t4 = fptosi float %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v47, align 4
  %t6 = load ptr, ptr %v45, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t6, i64 4)
  br label %L2
L2:
  %t8 = load i32, ptr %v47, align 4
  ret i32 %t8
}

$"??$g@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAP6AHH@Z@@YAAEAP6AHH@ZAEAP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$fwd@AEAP6AHH@Z@@YAAEAP6AHH@ZAEAP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$fwd@AEAH@@YAAEAHAEAH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

