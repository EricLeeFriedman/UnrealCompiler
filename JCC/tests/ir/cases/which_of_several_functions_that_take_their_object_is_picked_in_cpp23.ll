target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of_ref@@YAHAEAUByRef@@AEBU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call i32 @"??BByRef@@SAH_VAEAU0@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v53, align 8
  %t4 = call i32 @"??BByRef@@SAJ_VAEBU0@@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t6 = call i32 @"??BByRef@@SAH_V$$QEAU0@@Z"(ptr %m0)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?of_deduced@@YAHAEBUDeduced@@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call i32 @"??BDeduced@@SAJ_VAEBU0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = call i32 @"??BDeduced@@SAJ_VAEBU0@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?of_mixed@@YAHAEAUMixed@@AEBU1@AEAUBelow@@@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v58, align 8
  store ptr %a2, ptr %v59, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call i32 @"??$?BAEAUMixed@@@Mixed@@SAH_VAEAU0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v58, align 8
  %t3 = call i32 @"??BMixed@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v59, align 8
  %t7 = call i32 @"??$?BAEAUBelow@@@Mixed@@SAH_VAEAUBelow@@@Z"(ptr %t6)
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v57, align 8
  %t10 = call i32 @"??$get@AEAUMixed@@@Mixed@@SAH_VAEAU0@@Z"(ptr %t9)
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr %v58, align 8
  %t13 = call i32 @"?get@Mixed@@SAH_VAEBU1@@Z"(ptr %t12)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr %v59, align 8
  %t17 = call i32 @"??$get@AEAUBelow@@@Mixed@@SAH_VAEAUBelow@@@Z"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?of_value@@YAHAEAUValue@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v64 = alloca i8, align 1
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??BValue@@SAH_VU0@@Z"(i32 %t1)
  store i32 %t2, ptr %v63, align 4
  %t3 = load ptr, ptr %v61, align 8
  %t4 = call i8 @"??BValue@@SAD_VAEBU0@@Z"(ptr %t3)
  store i8 %t4, ptr %v64, align 1
  %t5 = load i32, ptr %v63, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i8, ptr %v64, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 4, i1 false)
  store i32 1, ptr %v66, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 4, i1 false)
  store i32 5, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 1, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 2, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 4, i1 false)
  store i32 3, ptr %v70, align 4
  %t0 = call i32 @"?of_ref@@YAHAEAUByRef@@AEBU1@@Z"(ptr %v66, ptr %v66)
  %t1 = call i32 @"?of_deduced@@YAHAEBUDeduced@@@Z"(ptr %v67)
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?of_mixed@@YAHAEAUMixed@@AEBU1@AEAUBelow@@@Z"(ptr %v68, ptr %v68, ptr %v69)
  %t5 = mul nsw i32 %t4, 11
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?of_value@@YAHAEAUValue@@@Z"(ptr %v70)
  %t8 = mul nsw i32 %t7, 13
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??BByRef@@SAH_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??BByRef@@SAH_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BByRef@@SAJ_VAEBU0@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BByRef@@SAJ_VAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BByRef@@SAH_V$$QEAU0@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

$"??BByRef@@SAH_V$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BDeduced@@SAJ_VAEBU0@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BDeduced@@SAJ_VAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BAEAUMixed@@@Mixed@@SAH_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 20
  ret i32 %t2
}

$"??$?BAEAUMixed@@@Mixed@@SAH_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BMixed@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  ret i32 %t2
}

$"??BMixed@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BAEAUBelow@@@Mixed@@SAH_VAEAUBelow@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 20
  ret i32 %t2
}

$"??$?BAEAUBelow@@@Mixed@@SAH_VAEAUBelow@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@AEAUMixed@@@Mixed@@SAH_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 40
  ret i32 %t2
}

$"??$get@AEAUMixed@@@Mixed@@SAH_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Mixed@@SAH_VAEBU1@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 30
  ret i32 %t2
}

$"?get@Mixed@@SAH_VAEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@AEAUBelow@@@Mixed@@SAH_VAEAUBelow@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 40
  ret i32 %t2
}

$"??$get@AEAUBelow@@@Mixed@@SAH_VAEAUBelow@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BValue@@SAH_VU0@@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = add nsw i32 %t0, 50
  ret i32 %t1
}

$"??BValue@@SAH_VU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??BValue@@SAD_VAEBU0@@Z"(ptr %a0) comdat {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 60
  %t3 = trunc i32 %t2 to i8
  ret i8 %t3
}

$"??BValue@@SAD_VAEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

