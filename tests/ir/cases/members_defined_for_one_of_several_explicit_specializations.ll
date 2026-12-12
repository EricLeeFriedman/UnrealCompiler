target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?TypePtr@?$Info@M@Metasound@@0PEAMEA" = dso_local global ptr null, align 8

@"?TypeName@?$Info@M@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?TypePtr@?$Info@U?$Var@M@Metasound@@@Metasound@@0PEAU?$Var@M@2@EA" = dso_local global ptr null, align 8

@"?TypeName@?$Info@U?$Var@M@Metasound@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?TypePtr@?$Info@H@Metasound@@0PEAHEA" = dso_local global ptr null, align 8

@"?TypeName@?$Info@H@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.2 }>, align 8

define dso_local dllexport i32 @"?GetTypeId@?$Info@M@Metasound@@SAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypePtr@?$Info@M@Metasound@@0PEAMEA", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = trunc i64 4 to i32
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

define dso_local dllexport i32 @"?GetTypeId@?$Info@U?$Var@M@Metasound@@@Metasound@@SAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypePtr@?$Info@M@Metasound@@0PEAMEA", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = trunc i64 4 to i32
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

define dso_local dllexport i32 @"?GetTypeId@?$Info@H@Metasound@@SAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypePtr@?$Info@M@Metasound@@0PEAMEA", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = trunc i64 4 to i32
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?GetTypeId@?$Info@M@Metasound@@SAHXZ"()
  %t1 = call i32 @"?GetTypeId@?$Info@H@Metasound@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr @"?TypeName@?$Info@U?$Var@M@Metasound@@@Metasound@@2PEB_WEB", align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = zext i16 %t8 to i32
  %t10 = zext i16 86 to i32
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t13 = add nsw i32 %t3, %t12
  ret i32 %t13
}

@.str.0 = private unnamed_addr constant [6 x i16] [i16 70, i16 108, i16 111, i16 97, i16 116, i16 0], align 2

@.str.1 = private unnamed_addr constant [9 x i16] [i16 86, i16 97, i16 114, i16 70, i16 108, i16 111, i16 97, i16 116, i16 0], align 2

@.str.2 = private unnamed_addr constant [4 x i16] [i16 73, i16 110, i16 116, i16 0], align 2

