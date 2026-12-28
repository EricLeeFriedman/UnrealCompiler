target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  store i32 0, ptr %v39, align 4
  %t0 = call ptr @"??$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@0@XZ"()
  store ptr %t0, ptr %v40, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(i32 1)
  %t7 = icmp eq i32 %t6, 2
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %v40, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp eq i32 %t13, 1
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = load i32, ptr %v39, align 4
  %t17 = or i32 %t16, 1
  store i32 %t17, ptr %v39, align 4
  br label %L4
L4:
  %t18 = load ptr, ptr %v40, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 16
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(i32 1)
  %t24 = icmp eq i32 %t23, 17
  br i1 %t24, label %L5, label %L6
L5:
  %t25 = load ptr, ptr %v40, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 16
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp eq i32 %t30, 16
  br label %L6
L6:
  %t32 = phi i1 [ false, %L4 ], [ %t31, %L5 ]
  br i1 %t32, label %L7, label %L8
L7:
  %t33 = load ptr, ptr %v40, align 8
  %t34 = call ptr @"??$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@0@XZ"()
  %t35 = icmp eq ptr %t33, %t34
  br label %L8
L8:
  %t36 = phi i1 [ false, %L6 ], [ %t35, %L7 ]
  br i1 %t36, label %L9, label %L10
L9:
  %t37 = load i32, ptr %v39, align 4
  %t38 = or i32 %t37, 2
  store i32 %t38, ptr %v39, align 4
  br label %L10
L10:
  %t39 = load i32, ptr %v39, align 4
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@0@XZ"() comdat {
L0:
  ret ptr @"?fns@?1???$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@1@XZ@4QBU21@B"
}

$"??$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@0@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$query_fn@HUP1@@@Base@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$query_fn@HUP1@@@Base@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$query_fn@HUP2@@@Base@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = trunc i64 16 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$query_fn@HUP2@@@Base@@SAHH@Z" = comdat any

$"?fns@?1???$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@1@XZ@4QBU21@B" = comdat any

@"?fns@?1???$table@H@?$AnyEx@UP1@@UP2@@@@SAPEBUprop_fns@1@XZ@4QBU21@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @"??$query_fn@HUP1@@@Base@@SAHH@Z", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??$query_fn@HUP2@@@Base@@SAHH@Z", [8 x i8] c"\10\00\00\00\00\00\00\00" }>, comdat, align 16

