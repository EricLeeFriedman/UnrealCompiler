target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3QBUDesc@@B" = internal constant <{ ptr, [8 x i8], ptr, [24 x i8] }> <{ ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.1, [24 x i8] c"\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 16

@"?fixed@@3UShape@@B" = internal constant [16 x i8] c"\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?shape@@3UShape@@A" = dso_local global [16 x i8] c"\02\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 4

@"?both@@3UDerived@@A" = dso_local global [8 x i8] c"\0A\00\00\00\0B\00\00\00", align 4

@"?numbers@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?rows@@3PAY02HA" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?single@@3HA" = dso_local global i32 12, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca i32, align 4
  %t0 = call i32 @"??$sum@$1?table@@3QBUDesc@@B@@YAHXZ"()
  %t1 = call i32 @"??$sum@$C1?table@@3QBUDesc@@B00@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %v77, align 4
  %t4 = load i32, ptr %v77, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"??$which@$0A@@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"??$which@$1?numbers@@3PAHA@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$which@$C1?numbers@@3PAHA01@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$which@$C61?shape@@3UShape@@Alengths@@00@@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$which@$C61?fixed@@3UShape@@Blengths@@00@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??$which@$1?single@@3HA@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 100000
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr %v77, align 4
  %t23 = load i32, ptr %v77, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = call i32 @"??$moved@$1?numbers@@3PAHA$01@@YAHXZ"()
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$moved@$C1?numbers@@3PAHA00@$01@@YAHXZ"()
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t26, %t28
  store i32 %t29, ptr %v77, align 4
  %t30 = load i32, ptr %v77, align 4
  %t31 = mul nsw i32 %t30, 3
  %t32 = call i32 @"??$members@$1?shape@@3UShape@@A@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"??$bases@$1?both@@3UDerived@@A@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v77, align 4
  %t36 = load i32, ptr %v77, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = call i32 @"??$row@$1?rows@@3PAY02HA@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  %t40 = call i32 @"??$kept@$1?single@@3HA@@YAHXZ"()
  %t41 = add nsw i32 %t39, %t40
  %t42 = call i32 @"??$kept@$1?local@?1??run@@YAHXZ@4HA@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v77, align 4
  %t44 = load i32, ptr %v77, align 4
  %t45 = mul nsw i32 %t44, 3
  %t46 = call i32 @"??$read@$C1?numbers@@3PAHA02@@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  %t48 = call i32 @"??$read@$0A@@@YAHXZ"()
  %t49 = mul nsw i32 %t48, 100
  %t50 = add nsw i32 %t47, %t49
  store i32 %t50, ptr %v77, align 4
  %t51 = load i32, ptr %v77, align 4
  %t52 = mul nsw i32 %t51, 3
  %t53 = call i32 @"??$held@$1?value@?$Holder@H@@2HA@@YAHXZ"()
  %t54 = add nsw i32 %t52, %t53
  %t55 = call i32 @"??$held@$1?list@?$Holder@H@@2PAHA@@YAHXZ"()
  %t56 = mul nsw i32 %t55, 10
  %t57 = add nsw i32 %t54, %t56
  %t58 = call i32 @"??$held@$C1?list@?$Holder@H@@2PAHA00@@@YAHXZ"()
  %t59 = mul nsw i32 %t58, 100
  %t60 = add nsw i32 %t57, %t59
  ret i32 %t60
}

define internal i32 @"??$sum@$1?table@@3QBUDesc@@B@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?table@@3QBUDesc@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$sum@$C1?table@@3QBUDesc@@B00@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"??$sum@$C1?table@@3QBUDesc@@B00@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?table@@3QBUDesc@@B", i64 16
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"??$sum@$C1?table@@3QBUDesc@@B01@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$which@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$which@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$1?numbers@@3PAHA@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$which@$1?numbers@@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$C1?numbers@@3PAHA01@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$which@$C1?numbers@@3PAHA01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$C61?shape@@3UShape@@Alengths@@00@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$which@$C61?shape@@3UShape@@Alengths@@00@@@YAHXZ" = comdat any

define internal i32 @"??$which@$C61?fixed@@3UShape@@Blengths@@00@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?fixed@@3UShape@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$which@$1?single@@3HA@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$which@$1?single@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@$1?numbers@@3PAHA$01@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$read@$C1?numbers@@3PAHA01@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$read@$C1?numbers@@3PAHA01@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = icmp eq ptr @"??$read@$C1?numbers@@3PAHA01@@@YAHXZ", @"??$read@$C1?numbers@@3PAHA01@@@YAHXZ"
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"??$moved@$1?numbers@@3PAHA$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@$C1?numbers@@3PAHA00@$01@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$read@$C1?numbers@@3PAHA02@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$read@$C1?numbers@@3PAHA02@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = icmp eq ptr @"??$read@$C1?numbers@@3PAHA02@@@YAHXZ", @"??$read@$C1?numbers@@3PAHA02@@@YAHXZ"
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"??$moved@$C1?numbers@@3PAHA00@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$members@$1?shape@@3UShape@@A@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$read@$61?shape@@3UShape@@Asides@@@@YAHXZ"()
  %t1 = call i32 @"??$read@$C61?shape@@3UShape@@Alengths@@0A@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$read@$C61?shape@@3UShape@@Alengths@@01@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$refer@$C61?shape@@3UShape@@Alengths@@00@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$refer@$61?shape@@3UShape@@Asides@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"??$members@$1?shape@@3UShape@@A@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bases@$1?both@@3UDerived@@A@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$read@$661?both@@3UDerived@@ABase@@b@@@@YAHXZ"()
  %t1 = call i32 @"??$read@$61?both@@3UDerived@@Ad@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$bases@$1?both@@3UDerived@@A@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$row@$1?rows@@3PAY02HA@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$read@$CC1?rows@@3PAY02HA00@0A@@@@YAHXZ"()
  %t1 = call i32 @"??$read@$CC1?rows@@3PAY02HA0A@@0A@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$read@$CC1?rows@@3PAY02HA00@01@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$row@$1?rows@@3PAY02HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kept@$1?single@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$read@$1?single@@3HA@@YAHXZ"()
  %t1 = call i32 @"??$refer@$1?single@@3HA@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$kept@$1?single@@3HA@@YAHXZ" = comdat any

define internal i32 @"??$kept@$1?local@?1??run@@YAHXZ@4HA@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$read@$1?local@?1??run@@YAHXZ@4HA@@YAHXZ"()
  %t1 = call i32 @"??$refer@$1?local@?1??run@@YAHXZ@4HA@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$read@$C1?numbers@@3PAHA02@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 12
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 12
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$C1?numbers@@3PAHA02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr null, align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$read@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$held@$1?value@?$Holder@H@@2HA@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$held@$1?value@?$Holder@H@@2HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$held@$1?list@?$Holder@H@@2PAHA@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$held@$1?list@?$Holder@H@@2PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$held@$C1?list@?$Holder@H@@2PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?list@?$Holder@H@@2PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$held@$C1?list@?$Holder@H@@2PAHA00@@@YAHXZ" = comdat any

define internal i32 @"??$sum@$C1?table@@3QBUDesc@@B01@@@YAHXZ"() {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$read@$C1?numbers@@3PAHA01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$C1?numbers@@3PAHA01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$61?shape@@3UShape@@Asides@@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?shape@@3UShape@@A", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?shape@@3UShape@@A", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$read@$61?shape@@3UShape@@Asides@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$C61?shape@@3UShape@@Alengths@@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?shape@@3UShape@@A", i64 4
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?shape@@3UShape@@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$C61?shape@@3UShape@@Alengths@@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$C61?shape@@3UShape@@Alengths@@01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?shape@@3UShape@@A", i64 12
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?shape@@3UShape@@A", i64 12
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$C61?shape@@3UShape@@Alengths@@01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$refer@$C61?shape@@3UShape@@Alengths@@00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?shape@@3UShape@@A", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$refer@$C61?shape@@3UShape@@Alengths@@00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$refer@$61?shape@@3UShape@@Asides@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?shape@@3UShape@@A", align 4
  ret i32 %t0
}

$"??$refer@$61?shape@@3UShape@@Asides@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$661?both@@3UDerived@@ABase@@b@@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?both@@3UDerived@@A", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?both@@3UDerived@@A", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$read@$661?both@@3UDerived@@ABase@@b@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$61?both@@3UDerived@@Ad@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?both@@3UDerived@@A", i64 4
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?both@@3UDerived@@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$61?both@@3UDerived@@Ad@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$CC1?rows@@3PAY02HA00@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?rows@@3PAY02HA", i64 12
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?rows@@3PAY02HA", i64 12
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$CC1?rows@@3PAY02HA00@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$CC1?rows@@3PAY02HA0A@@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?rows@@3PAY02HA", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?rows@@3PAY02HA", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$read@$CC1?rows@@3PAY02HA0A@@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$CC1?rows@@3PAY02HA00@01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?rows@@3PAY02HA", i64 20
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?rows@@3PAY02HA", i64 20
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$read@$CC1?rows@@3PAY02HA00@01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$1?single@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?single@@3HA", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?single@@3HA", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$read@$1?single@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$refer@$1?single@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?single@@3HA", align 4
  ret i32 %t0
}

$"??$refer@$1?single@@3HA@@YAHXZ" = comdat any

define internal i32 @"??$read@$1?local@?1??run@@YAHXZ@4HA@@YAHXZ"() {
L0:
  %t0 = icmp ne ptr @"static.76.1", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"static.76.1", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

define internal i32 @"??$refer@$1?local@?1??run@@YAHXZ@4HA@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.76.2", align 4
  ret i32 %t0
}

@.str.0 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"two\00", align 1

@"static.76.0" = internal global i32 13, align 4

$"?list@?$Holder@H@@2PAHA" = comdat any

@"?list@?$Holder@H@@2PAHA" = linkonce_odr dso_local global [8 x i8] c"\15\00\00\00\16\00\00\00", comdat, align 4

@"static.76.1" = internal global i32 13, align 4

@"static.76.2" = internal global i32 13, align 4

