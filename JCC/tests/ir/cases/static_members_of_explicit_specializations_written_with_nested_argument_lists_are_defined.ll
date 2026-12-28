target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?TypePtr@?$TDataReferenceTypeInfo@_N@Metasound@@0PEA_NEA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?TypeName@?$TDataReferenceTypeInfo@_N@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?TypePtr@?$TDataReferenceTypeInfo@U?$TArray@_N@@@Metasound@@0PEAU?$TArray@_N@@EA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?TypeName@?$TDataReferenceTypeInfo@U?$TArray@_N@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?TypeName@?$TDataReferenceTypeInfo@U?$TVariable@U?$TArray@_N@@@Metasound@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.2 }>, align 8

define dso_local i32 @"?Id@?$TDataReferenceTypeInfo@_N@Metasound@@SAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypePtr@?$TDataReferenceTypeInfo@_N@Metasound@@0PEA_NEA", align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?Id@?$TDataReferenceTypeInfo@U?$TArray@_N@@@Metasound@@SAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypePtr@?$TDataReferenceTypeInfo@U?$TArray@_N@@@Metasound@@0PEAU?$TArray@_N@@EA", align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Id@?$TDataReferenceTypeInfo@_N@Metasound@@SAHXZ"()
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?Id@?$TDataReferenceTypeInfo@U?$TArray@_N@@@Metasound@@SAHXZ"()
  %t3 = icmp eq i32 %t2, 2
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load ptr, ptr @"?TypeName@?$TDataReferenceTypeInfo@_N@Metasound@@2PEB_WEB", align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 2
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i16, ptr %t8, align 2
  %t10 = zext i16 %t9 to i32
  %t11 = zext i16 66 to i32
  %t12 = icmp eq i32 %t10, %t11
  br label %L4
L4:
  %t13 = phi i1 [ false, %L2 ], [ %t12, %L3 ]
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = load ptr, ptr @"?TypeName@?$TDataReferenceTypeInfo@U?$TArray@_N@@@Metasound@@2PEB_WEB", align 8
  %t15 = sext i32 5 to i64
  %t16 = mul i64 %t15, 2
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i16, ptr %t17, align 2
  %t19 = zext i16 %t18 to i32
  %t20 = zext i16 65 to i32
  %t21 = icmp eq i32 %t19, %t20
  br label %L6
L6:
  %t22 = phi i1 [ false, %L4 ], [ %t21, %L5 ]
  br i1 %t22, label %L7, label %L8
L7:
  %t23 = load ptr, ptr @"?TypeName@?$TDataReferenceTypeInfo@U?$TVariable@U?$TArray@_N@@@Metasound@@@Metasound@@2PEB_WEB", align 8
  %t24 = sext i32 11 to i64
  %t25 = mul i64 %t24, 2
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i16, ptr %t26, align 2
  %t28 = zext i16 %t27 to i32
  %t29 = zext i16 86 to i32
  %t30 = icmp eq i32 %t28, %t29
  br label %L8
L8:
  %t31 = phi i1 [ false, %L6 ], [ %t30, %L7 ]
  br i1 %t31, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t32 = phi i32 [ 0, %L9 ], [ 1, %L10 ]
  ret i32 %t32
}

@.str.0 = private unnamed_addr constant [5 x i16] [i16 66, i16 111, i16 111, i16 108, i16 0], align 2

@.str.1 = private unnamed_addr constant [11 x i16] [i16 66, i16 111, i16 111, i16 108, i16 58, i16 65, i16 114, i16 114, i16 97, i16 121, i16 0], align 2

@.str.2 = private unnamed_addr constant [15 x i16] [i16 66, i16 111, i16 111, i16 108, i16 58, i16 65, i16 114, i16 114, i16 97, i16 121, i16 58, i16 86, i16 97, i16 114, i16 0], align 2

