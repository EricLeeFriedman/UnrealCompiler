target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?NewProp_Count@Z_Construct_UClass_UThing_Statics@@2UFIntPropertyParams@@B" = dso_local constant <{ ptr, [16 x i8] }> <{ ptr @.str.0, [16 x i8] c"\10\00\00\00\00\00\00\00 \00\00\00\00\00\00\00" }>, align 8

@"?PropPointers@Z_Construct_UClass_UThing_Statics@@2QBQEBUFPropertyParamsBase@@B" = dso_local constant [1 x ptr] [ptr @"?NewProp_Count@Z_Construct_UClass_UThing_Statics@@2UFIntPropertyParams@@B"], align 8

@"?DependentSingletons@Z_Construct_UClass_UThing_Statics@@2PAP6APEAUUClass@@W4ETypeConstructPhase@@@ZA" = dso_local global [2 x ptr] [ptr @"?Z_Construct_UClass_UBase@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z", ptr @"?Z_Construct_UPackage@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z"], align 16

@"?ClassParams@Z_Construct_UClass_UThing_Statics@@2UFClassParams@@B" = dso_local constant <{ ptr, [8 x i8], ptr, ptr, [8 x i8], ptr, [24 x i8], ptr }> <{ ptr @"?Z_Construct_UClass_UThing@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"?StaticCppClassTypeInfo@Z_Construct_UClass_UThing_Statics@@2UFCppClassTypeInfoStatic@@B", ptr @"?DependentSingletons@Z_Construct_UClass_UThing_Statics@@2PAP6APEAUUClass@@W4ETypeConstructPhase@@@ZA", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"?PropPointers@Z_Construct_UClass_UThing_Statics@@2QBQEBUFPropertyParamsBase@@B", [24 x i8] c"\00\00\00\00\00\00\00\00\02\80\00\00\A0\00\08\00\02\00\00\00\00\00\00\00", ptr @"?Type_MetaData@Z_Construct_UClass_UThing_Statics@@2QBUFMetaDataPairParam@@B" }>, align 8

@"?Z_Registration_Info_UClass_UThing@@3U?$TRegistrationInfo@UUClass@@UFClassReloadVersionInfo@@@@A" = dso_local global [32 x i8] zeroinitializer, align 8

define dso_local ptr @"?Z_Construct_UClass_UThing@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z"(i8 %a0) {
L0:
  %v22 = alloca i8, align 1
  store i8 %a0, ptr %v22, align 1
  ret ptr null
}

define dso_local ptr @"?Z_Construct_UClass_UBase@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z"(i8 %a0) {
L0:
  %v24 = alloca i8, align 1
  store i8 %a0, ptr %v24, align 1
  ret ptr null
}

define dso_local ptr @"?Z_Construct_UPackage@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z"(i8 %a0) {
L0:
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v26, align 1
  ret ptr null
}

define dso_local ptr @"?StaticClassOfThing@@YAPEAUUClass@@XZ"() {
L0:
  ret ptr null
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr @"?ClassParams@Z_Construct_UClass_UThing_Statics@@2UFClassParams@@B", ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 56
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i4
  %t4 = zext i4 %t3 to i32
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %L2, label %L1
L1:
  %t6 = load ptr, ptr %v102, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 56
  %t8 = load i16, ptr %t7, align 1
  %t9 = lshr i16 %t8, 4
  %t10 = trunc i16 %t9 to i11
  %t11 = zext i11 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  br label %L2
L2:
  %t13 = phi i1 [ true, %L0 ], [ %t12, %L1 ]
  br i1 %t13, label %L4, label %L3
L3:
  %t14 = load ptr, ptr %v102, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 57
  %t16 = load i24, ptr %t15, align 1
  %t17 = lshr i24 %t16, 7
  %t18 = trunc i24 %t17 to i11
  %t19 = zext i11 %t18 to i32
  %t20 = icmp ne i32 %t19, 1
  br label %L4
L4:
  %t21 = phi i1 [ true, %L2 ], [ %t20, %L3 ]
  br i1 %t21, label %L6, label %L5
L5:
  %t22 = load ptr, ptr %v102, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 59
  %t24 = load i8, ptr %t23, align 1
  %t25 = lshr i8 %t24, 2
  %t26 = trunc i8 %t25 to i6
  %t27 = zext i6 %t26 to i32
  %t28 = icmp ne i32 %t27, 0
  br label %L6
L6:
  %t29 = phi i1 [ true, %L4 ], [ %t28, %L5 ]
  br i1 %t29, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t30 = load ptr, ptr %v102, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 60
  %t32 = load i32, ptr %t31, align 4
  %t33 = icmp ne i32 %t32, 524448
  br i1 %t33, label %L10, label %L9
L9:
  %t34 = load ptr, ptr %v102, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 64
  %t36 = load i16, ptr %t35, align 2
  %t37 = zext i16 %t36 to i32
  %t38 = icmp ne i32 %t37, 2
  br label %L10
L10:
  %t39 = phi i1 [ true, %L8 ], [ %t38, %L9 ]
  br i1 %t39, label %L12, label %L11
L11:
  %t40 = load ptr, ptr %v102, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 72
  %t42 = load ptr, ptr %t41, align 8
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 16
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = getelementptr inbounds i8, ptr %t45, i64 8
  %t47 = load ptr, ptr %t46, align 8
  %t48 = sext i32 0 to i64
  %t49 = getelementptr inbounds i8, ptr %t47, i64 %t48
  %t50 = load i8, ptr %t49, align 1
  %t51 = sext i8 %t50 to i32
  %t52 = sext i8 80 to i32
  %t53 = icmp ne i32 %t51, %t52
  br label %L12
L12:
  %t54 = phi i1 [ true, %L10 ], [ %t53, %L11 ]
  br i1 %t54, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t55 = load ptr, ptr %v102, align 8
  %t56 = getelementptr inbounds i8, ptr %t55, i64 24
  %t57 = load ptr, ptr %t56, align 8
  %t58 = sext i32 1 to i64
  %t59 = mul i64 %t58, 8
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = load ptr, ptr %t60, align 8
  %t62 = icmp ne ptr %t61, @"?Z_Construct_UPackage@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z"
  br i1 %t62, label %L16, label %L15
L15:
  %t63 = load ptr, ptr %v102, align 8
  %t64 = getelementptr inbounds i8, ptr %t63, i64 40
  %t65 = load ptr, ptr %t64, align 8
  %t66 = sext i32 0 to i64
  %t67 = mul i64 %t66, 8
  %t68 = getelementptr inbounds i8, ptr %t65, i64 %t67
  %t69 = load ptr, ptr %t68, align 8
  %t70 = getelementptr inbounds i8, ptr %t69, i64 8
  %t71 = load i64, ptr %t70, align 8
  %t72 = sext i32 16 to i64
  %t73 = icmp ne i64 %t71, %t72
  br label %L16
L16:
  %t74 = phi i1 [ true, %L14 ], [ %t73, %L15 ]
  br i1 %t74, label %L17, label %L18
L17:
  ret i32 3
L18:
  %t75 = sext i32 0 to i64
  %t76 = mul i64 %t75, 48
  %t77 = getelementptr inbounds i8, ptr @"?ClassInfo@Z_CompiledInDeferFile_Statics@@2QBUFClassRegisterCompiledInInfo@@B", i64 %t76
  store ptr %t77, ptr %v103, align 8
  %t78 = load ptr, ptr %v103, align 8
  %t79 = getelementptr inbounds i8, ptr %t78, i64 32
  %t80 = load i64, ptr %t79, align 8
  %t81 = sext i32 40 to i64
  %t82 = icmp ne i64 %t80, %t81
  br i1 %t82, label %L20, label %L19
L19:
  %t83 = load ptr, ptr %v103, align 8
  %t84 = getelementptr inbounds i8, ptr %t83, i64 32
  %t85 = getelementptr inbounds i8, ptr %t84, i64 8
  %t86 = load i32, ptr %t85, align 4
  %t87 = icmp ne i32 %t86, 2803456789
  br label %L20
L20:
  %t88 = phi i1 [ true, %L18 ], [ %t87, %L19 ]
  br i1 %t88, label %L22, label %L21
L21:
  %t89 = load ptr, ptr %v103, align 8
  %t90 = getelementptr inbounds i8, ptr %t89, i64 24
  %t91 = load ptr, ptr %t90, align 8
  %t92 = icmp ne ptr %t91, @"?Z_Registration_Info_UClass_UThing@@3U?$TRegistrationInfo@UUClass@@UFClassReloadVersionInfo@@@@A"
  br label %L22
L22:
  %t93 = phi i1 [ true, %L20 ], [ %t92, %L21 ]
  br i1 %t93, label %L24, label %L23
L23:
  %t94 = load ptr, ptr %v103, align 8
  %t95 = getelementptr inbounds i8, ptr %t94, i64 16
  %t96 = load ptr, ptr %t95, align 8
  %t97 = sext i32 1 to i64
  %t98 = mul i64 %t97, 2
  %t99 = getelementptr inbounds i8, ptr %t96, i64 %t98
  %t100 = load i16, ptr %t99, align 2
  %t101 = zext i16 %t100 to i32
  %t102 = zext i16 84 to i32
  %t103 = icmp ne i32 %t101, %t102
  br label %L24
L24:
  %t104 = phi i1 [ true, %L22 ], [ %t103, %L23 ]
  br i1 %t104, label %L25, label %L26
L25:
  ret i32 4
L26:
  ret i32 0
}

@.str.0 = private unnamed_addr constant [6 x i8] c"Count\00", align 1

@.str.1 = private unnamed_addr constant [12 x i8] c"IncludePath\00", align 1

@.str.2 = private unnamed_addr constant [8 x i8] c"Thing.h\00", align 1

@.str.3 = private unnamed_addr constant [19 x i8] c"ModuleRelativePath\00", align 1

@.str.4 = private unnamed_addr constant [15 x i8] c"Public/Thing.h\00", align 1

@.str.5 = private unnamed_addr constant [7 x i16] [i16 85, i16 84, i16 104, i16 105, i16 110, i16 103, i16 0], align 2

$"?StaticCppClassTypeInfo@Z_Construct_UClass_UThing_Statics@@2UFCppClassTypeInfoStatic@@B" = comdat any

@"?StaticCppClassTypeInfo@Z_Construct_UClass_UThing_Statics@@2UFCppClassTypeInfoStatic@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?Type_MetaData@Z_Construct_UClass_UThing_Statics@@2QBUFMetaDataPairParam@@B" = comdat any

@"?Type_MetaData@Z_Construct_UClass_UThing_Statics@@2QBUFMetaDataPairParam@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr }> <{ ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @.str.4 }>, comdat, align 16

$"?ClassInfo@Z_CompiledInDeferFile_Statics@@2QBUFClassRegisterCompiledInInfo@@B" = comdat any

@"?ClassInfo@Z_CompiledInDeferFile_Statics@@2QBUFClassRegisterCompiledInInfo@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr, [16 x i8] }> <{ ptr @"?Z_Construct_UClass_UThing@@YAPEAUUClass@@W4ETypeConstructPhase@@@Z", ptr @"?StaticClassOfThing@@YAPEAUUClass@@XZ", ptr @.str.5, ptr @"?Z_Registration_Info_UClass_UThing@@3U?$TRegistrationInfo@UUClass@@UFClassReloadVersionInfo@@@@A", [16 x i8] c"(\00\00\00\00\00\00\00\15[\19\A7\00\00\00\00" }>, comdat, align 16

