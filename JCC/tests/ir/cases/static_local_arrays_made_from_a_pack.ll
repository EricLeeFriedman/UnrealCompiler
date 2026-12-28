target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [24 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 24, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = call i32 @"?Size@?$Lookup@DUBig@@H@@SAH_KPEBX@Z"(i64 %t0, ptr %v44)
  store i32 %t1, ptr %v45, align 4
  %t2 = sext i32 1 to i64
  %t3 = call zeroext i1 @"??$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z"(i64 %t2)
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = sext i32 2 to i64
  %t5 = call zeroext i1 @"??$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z"(i64 %t4)
  %t6 = xor i1 %t5, true
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %v46, align 1
  %t9 = load i32, ptr %v45, align 4
  %t10 = icmp eq i32 %t9, 24
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load i8, ptr %v46, align 1
  %t12 = trunc i8 %t11 to i1
  br label %L4
L4:
  %t13 = phi i1 [ false, %L2 ], [ %t12, %L3 ]
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = call i32 @"?Squares@@YAHH@Z"(i32 3)
  %t15 = icmp eq i32 %t14, 9
  br label %L6
L6:
  %t16 = phi i1 [ false, %L4 ], [ %t15, %L5 ]
  br i1 %t16, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t17 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"?Size@?$Lookup@DUBig@@H@@SAH_KPEBX@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v21 = alloca i64, align 8
  %v22 = alloca ptr, align 8
  store i64 %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load i64, ptr %v21, align 8
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?Sizes@?1??Size@?$Lookup@DUBig@@H@@SAH_KPEBX@Z@4QBQ6AH1@ZB", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %v22, align 8
  %t5 = call i32 %t3(ptr %t4)
  ret i32 %t5
}

$"?Size@?$Lookup@DUBig@@H@@SAH_KPEBX@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z"(i64 %a0) comdat {
L0:
  %v31 = alloca i64, align 8
  store i64 %a0, ptr %v31, align 8
  %t0 = load i64, ptr %v31, align 8
  %t1 = getelementptr inbounds i8, ptr @"?Matches@?1???$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z@4QB_NB", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  ret i1 %t3
}

$"??$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z" = comdat any

define internal i32 @"?Squares@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"static.37.2", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?Size@?$Caller@D@@SAHPEBX@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?Size@?$Caller@D@@SAHPEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"?Size@?$Caller@UBig@@@@SAHPEBX@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = trunc i64 24 to i32
  ret i32 %t0
}

$"?Size@?$Caller@UBig@@@@SAHPEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"?Size@?$Caller@H@@SAHPEBX@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?Size@?$Caller@H@@SAHPEBX@Z" = comdat any

$"?Sizes@?1??Size@?$Lookup@DUBig@@H@@SAH_KPEBX@Z@4QBQ6AH1@ZB" = comdat any

@"?Sizes@?1??Size@?$Lookup@DUBig@@H@@SAH_KPEBX@Z@4QBQ6AH1@ZB" = linkonce_odr dso_local constant <{ ptr, ptr, ptr }> <{ ptr @"?Size@?$Caller@D@@SAHPEBX@Z", ptr @"?Size@?$Caller@UBig@@@@SAHPEBX@Z", ptr @"?Size@?$Caller@H@@SAHPEBX@Z" }>, comdat, align 16

$"?Matches@?1???$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z@4QB_NB" = comdat any

@"?Matches@?1???$Is@UBig@@@?$Same@HUBig@@D@@SA_N_K@Z@4QB_NB" = linkonce_odr dso_local constant [3 x i8] c"\00\01\00", comdat, align 1

@"static.37.2" = internal constant [20 x i8] c"\00\00\00\00\01\00\00\00\04\00\00\00\09\00\00\00\10\00\00\00", align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

