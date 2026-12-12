target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?TypePtr@?$Info@UTrigger@Metasound@@@Metasound@@0PEAUTrigger@2@EA" = dso_local global ptr null, align 8

$"?TypeName@?$Info@UTrigger@Metasound@@@Metasound@@2PEB_WEB" = comdat any

@"?TypeName@?$Info@UTrigger@Metasound@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

define dso_local dllexport i32 @"?GetTypeId@?$Info@UTrigger@Metasound@@@Metasound@@SAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypePtr@?$Info@UTrigger@Metasound@@@Metasound@@0PEAUTrigger@2@EA", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?GetTypeId@?$Info@UTrigger@Metasound@@@Metasound@@SAHXZ"()
  %t1 = load ptr, ptr @"?TypeName@?$Info@UTrigger@Metasound@@@Metasound@@2PEB_WEB", align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = zext i16 %t5 to i32
  %t7 = zext i16 84 to i32
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t0, %t9
  ret i32 %t10
}

@.str.0 = private unnamed_addr constant [8 x i16] [i16 84, i16 114, i16 105, i16 103, i16 103, i16 101, i16 114, i16 0], align 2

