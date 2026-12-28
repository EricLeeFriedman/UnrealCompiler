target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v102 = alloca [1 x i8], align 1
  %v103 = alloca ptr, align 8
  %v104 = alloca i32, align 4
  %v105 = alloca i32, align 4
  %t0 = call ptr @"??$GetQ@XX$00@?$Builder@UImpl@@@@SAP6AXAEAUCtx@@AEBUQArgs@@@ZXZ"()
  store ptr %t0, ptr %v103, align 8
  %t1 = call i32 @"?Traits@?$Builder@UImpl@@@@SAHXZ"()
  store i32 %t1, ptr %v104, align 4
  store i32 1, ptr %v105, align 4
  %t2 = load i32, ptr %v104, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v103, align 8
  %t5 = icmp ne ptr %t4, null
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr %v105, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??$GetQ@XX$00@?$Builder@UImpl@@@@SAP6AXAEAUCtx@@AEBUQArgs@@@ZXZ"() comdat {
L0:
  ret ptr @"?Quantize@Impl@@SAXAEAUCtx@@AEBUQArgs@@@Z"
}

$"??$GetQ@XX$00@?$Builder@UImpl@@@@SAP6AXAEAUCtx@@AEBUQArgs@@@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"?Traits@?$Builder@UImpl@@@@SAHXZ"() comdat {
L0:
  %v100 = alloca i32, align 4
  store i32 0, ptr %v100, align 4
  %t0 = icmp ne i32 0, 0
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 4, %L1 ], [ 0, %L2 ]
  %t2 = load i32, ptr %v100, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v100, align 4
  %t4 = icmp ne i32 1, 0
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t6 = load i32, ptr %v100, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v100, align 4
  %t8 = load i32, ptr %v100, align 4
  ret i32 %t8
}

$"?Traits@?$Builder@UImpl@@@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"?Quantize@Impl@@SAXAEAUCtx@@AEBUQArgs@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  ret void
}

$"?Quantize@Impl@@SAXAEAUCtx@@AEBUQArgs@@@Z" = comdat any

