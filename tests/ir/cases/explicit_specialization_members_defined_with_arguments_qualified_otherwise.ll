target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?TypePtr@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@0PEAUFAudioBuffer@2@EA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?TypeName@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.0 }>, align 8

@"?TypePtr@?$TDataReferenceTypeInfo@U?$TVariable@UFAudioBuffer@Metasound@@@Metasound@@@Metasound@@0PEAU?$TVariable@UFAudioBuffer@Metasound@@@2@EA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?TypeName@?$TDataReferenceTypeInfo@U?$TVariable@UFAudioBuffer@Metasound@@@Metasound@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?TypePtr@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@0PEAU?$TArray@UFAudioBuffer@Metasound@@@@EA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?TypeName@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@2PEB_WEB" = dso_local dllexport global <{ ptr }> <{ ptr @.str.2 }>, align 8

define dso_local dllexport ptr @"?GetTypeDisplayText@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@SAAEBUFText@@XZ"() {
L0:
  ret ptr @"static.53.0"
}

define dso_local dllexport ptr @"?GetTypeId@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@SAQEBXXZ"() {
L0:
  ret ptr @"?TypePtr@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@0PEAUFAudioBuffer@2@EA"
}

define dso_local dllexport ptr @"?GetTypeDisplayText@?$TDataReferenceTypeInfo@U?$TVariable@UFAudioBuffer@Metasound@@@Metasound@@@Metasound@@SAAEBUFText@@XZ"() {
L0:
  ret ptr @"static.58.1"
}

define dso_local dllexport ptr @"?GetTypeId@?$TDataReferenceTypeInfo@U?$TVariable@UFAudioBuffer@Metasound@@@Metasound@@@Metasound@@SAQEBXXZ"() {
L0:
  ret ptr @"?TypePtr@?$TDataReferenceTypeInfo@U?$TVariable@UFAudioBuffer@Metasound@@@Metasound@@@Metasound@@0PEAU?$TVariable@UFAudioBuffer@Metasound@@@2@EA"
}

define dso_local dllexport ptr @"?GetTypeDisplayText@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@SAAEBUFText@@XZ"() {
L0:
  ret ptr @"static.63.2"
}

define dso_local dllexport ptr @"?GetTypeId@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@SAQEBXXZ"() {
L0:
  ret ptr @"?TypePtr@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@0PEAU?$TArray@UFAudioBuffer@Metasound@@@@EA"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?TypeName@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@2PEB_WEB", align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = zext i16 65 to i32
  %t7 = icmp ne i32 %t5, %t6
  br i1 %t7, label %L2, label %L1
L1:
  %t8 = load ptr, ptr @"?TypeName@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@2PEB_WEB", align 8
  %t9 = sext i32 6 to i64
  %t10 = mul i64 %t9, 2
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i16, ptr %t11, align 2
  %t13 = zext i16 %t12 to i32
  %t14 = zext i16 65 to i32
  %t15 = icmp ne i32 %t13, %t14
  br label %L2
L2:
  %t16 = phi i1 [ true, %L0 ], [ %t15, %L1 ]
  br i1 %t16, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t17 = call ptr @"?GetTypeId@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@SAQEBXXZ"()
  %t18 = call ptr @"?GetTypeId@?$TDataReferenceTypeInfo@U?$TArray@UFAudioBuffer@Metasound@@@@@Metasound@@SAQEBXXZ"()
  %t19 = icmp eq ptr %t17, %t18
  br i1 %t19, label %L5, label %L6
L5:
  ret i32 2
L6:
  %t20 = call ptr @"?GetTypeDisplayText@?$TDataReferenceTypeInfo@UFAudioBuffer@Metasound@@@Metasound@@SAAEBUFText@@XZ"()
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp eq i32 %t21, 3
  br i1 %t22, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t23 = phi i32 [ 0, %L7 ], [ 3, %L8 ]
  ret i32 %t23
}

@.str.0 = private unnamed_addr constant [6 x i16] [i16 65, i16 117, i16 100, i16 105, i16 111, i16 0], align 2

@.str.1 = private unnamed_addr constant [15 x i16] [i16 65, i16 117, i16 100, i16 105, i16 111, i16 58, i16 86, i16 97, i16 114, i16 105, i16 97, i16 98, i16 108, i16 101, i16 0], align 2

@.str.2 = private unnamed_addr constant [12 x i16] [i16 65, i16 117, i16 100, i16 105, i16 111, i16 58, i16 65, i16 114, i16 114, i16 97, i16 121, i16 0], align 2

@"static.53.0" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"static.58.1" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"static.63.2" = internal constant [4 x i8] c"\03\00\00\00", align 4

