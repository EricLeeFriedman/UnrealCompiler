target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3IA" = internal global i32 0, align 4

@"?made@@3HA" = internal global i32 0, align 4

@"?throw_at@@3HA" = internal global i32 0, align 4

@"?yes@@3_NA" = internal global i8 1, align 1

define dso_local void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = call ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?three@@YAHUS@@00@Z"(ptr %a0, ptr %a1, ptr %a2) personality ptr @__CxxFrameHandler3 {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  store ptr %a2, ptr %v27, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  call void @"??1S@@QEAA@XZ"(ptr %a2)
  ret i32 0
}

define dso_local i32 @"?mixed@@YAHUS@@AEBU1@0@Z"(ptr %a0, ptr %a1, ptr %a2) personality ptr @__CxxFrameHandler3 {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  store ptr %a2, ptr %v31, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a2)
  ret i32 0
}

define dso_local i32 @"?by_default@@YAHUS@@00@Z"(ptr %a0, ptr %a1, ptr %a2) personality ptr @__CxxFrameHandler3 {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  store ptr %a2, ptr %v35, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  call void @"??1S@@QEAA@XZ"(ptr %a2)
  ret i32 0
}

define dso_local void @"??H@YA?AUS@@U0@0@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = invoke ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 9)
          to label %L5 unwind label %L4
L5:
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  ret void
L3:
  %cl3 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a1) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind to caller
L4:
  %cl4 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a0) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
}

define dso_local void @"??6@YA?AUS@@U0@0@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = invoke ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 9)
          to label %L5 unwind label %L4
L5:
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  ret void
L3:
  %cl3 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a1) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind to caller
L4:
  %cl4 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a0) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
}

define internal void @"lambda.0"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) personality ptr @__CxxFrameHandler3 {
L0:
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  store ptr %a1, ptr %v75, align 8
  store ptr %a2, ptr %v76, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  call void @"??1S@@QEAA@XZ"(ptr %a2)
  ret void
}

define dso_local void @"?use@@YAXH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [4 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %m32 = alloca [4 x i8], align 4
  %m33 = alloca [4 x i8], align 4
  %m34 = alloca [4 x i8], align 4
  %m35 = alloca [4 x i8], align 4
  %m36 = alloca [4 x i8], align 4
  %m37 = alloca [4 x i8], align 4
  %m38 = alloca [4 x i8], align 4
  %m39 = alloca [4 x i8], align 4
  %m40 = alloca [4 x i8], align 4
  %m41 = alloca [4 x i8], align 4
  %m42 = alloca [4 x i8], align 4
  %m43 = alloca [4 x i8], align 4
  %m44 = alloca [1 x i8], align 1
  %m45 = alloca [4 x i8], align 4
  %m46 = alloca [4 x i8], align 4
  %m47 = alloca [4 x i8], align 4
  %m48 = alloca [4 x i8], align 4
  %m49 = alloca [4 x i8], align 4
  %m50 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [4 x i8], align 4
  %v80 = alloca ptr, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  switch i32 %t0, label %L1 [
    i32 0, label %L2
    i32 1, label %L3
    i32 2, label %L4
    i32 3, label %L5
    i32 4, label %L6
    i32 5, label %L7
    i32 6, label %L8
    i32 7, label %L9
    i32 8, label %L10
    i32 9, label %L11
    i32 10, label %L12
    i32 11, label %L13
    i32 12, label %L14
    i32 13, label %L15
    i32 14, label %L16
    i32 15, label %L17
    i32 16, label %L18
    i32 17, label %L19
  ]
L2:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 2)
          to label %L81 unwind label %L20
L81:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m2, i32 1)
          to label %L82 unwind label %L21
L82:
  %t1 = call i32 @"?three@@YAHUS@@00@Z"(ptr %m2, ptr %m1, ptr %m0)
  br label %L1
L3:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m3, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m4, i32 2)
          to label %L83 unwind label %L23
L83:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m5, i32 1)
          to label %L84 unwind label %L24
L84:
  %t2 = call i32 @"?by_default@@YAHUS@@00@Z"(ptr %m5, ptr %m4, ptr %m3)
  br label %L1
L4:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m6, i32 4)
  %t3 = load i8, ptr @"?yes@@3_NA", align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L27, label %L28
L27:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m7, i32 2)
          to label %L85 unwind label %L26
L85:
  br label %L29
L28:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m7, i32 3)
          to label %L86 unwind label %L26
L86:
  br label %L29
L29:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m8, i32 1)
          to label %L87 unwind label %L30
L87:
  %t5 = call i32 @"?three@@YAHUS@@00@Z"(ptr %m8, ptr %m7, ptr %m6)
  br label %L1
L5:
  %t6 = call ptr @"??0S@@QEAA@H@Z"(ptr %m9, i32 4)
  %t7 = load i8, ptr @"?yes@@3_NA", align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L33, label %L34
L33:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m10, i32 2)
          to label %L88 unwind label %L32
L88:
  br label %L35
L34:
  %t9 = invoke ptr @"??0S@@QEAA@H@Z"(ptr %m10, i32 3)
          to label %L89 unwind label %L32
L89:
  br label %L35
L35:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m11, i32 1)
          to label %L90 unwind label %L36
L90:
  %t10 = call i32 @"?three@@YAHUS@@00@Z"(ptr %m11, ptr %m10, ptr %m9)
  br label %L1
L6:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m12, i32 2)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m13, i32 1)
          to label %L91 unwind label %L38
L91:
  %t11 = call ptr @"??0T@@QEAA@US@@0@Z"(ptr %v70, ptr %m13, ptr %m12)
  %t12 = getelementptr inbounds i8, ptr %v70, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t12)
  call void @"??1S@@QEAA@XZ"(ptr %v70)
  br label %L1
L7:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m14, i32 1)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m15, i32 2)
          to label %L92 unwind label %L41
L92:
  %t13 = call ptr @"??0T@@QEAA@US@@0@Z"(ptr %v71, ptr %m14, ptr %m15)
  %t14 = getelementptr inbounds i8, ptr %v71, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t14)
  call void @"??1S@@QEAA@XZ"(ptr %v71)
  br label %L1
L8:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m17, i32 2)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m18, i32 1)
          to label %L93 unwind label %L44
L93:
  %t15 = call ptr @"??0T@@QEAA@US@@0@Z"(ptr %m16, ptr %m18, ptr %m17)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m19, i32 4)
          to label %L94 unwind label %L46
L94:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m20, i32 3)
          to label %L95 unwind label %L47
L95:
  %t16 = invoke i32 @"?member@T@@QEAAHUS@@0@Z"(ptr %m16, ptr %m20, ptr %m19)
          to label %L96 unwind label %L46
L96:
  %t17 = getelementptr inbounds i8, ptr %m16, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t17)
  call void @"??1S@@QEAA@XZ"(ptr %m16)
  br label %L1
L9:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m21, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m22, i32 2)
          to label %L97 unwind label %L49
L97:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m23, i32 1)
          to label %L98 unwind label %L50
L98:
  %t18 = invoke i32 @"?mixed@@YAHUS@@AEBU1@0@Z"(ptr %m23, ptr %m22, ptr %m21)
          to label %L99 unwind label %L52
L99:
  call void @"??1S@@QEAA@XZ"(ptr %m22)
  br label %L1
L10:
  %t19 = call ptr @"??0S@@QEAA@H@Z"(ptr %m24, i32 3)
  %t20 = invoke ptr @"??0S@@QEAA@H@Z"(ptr %m25, i32 2)
          to label %L100 unwind label %L53
L100:
  %t21 = invoke ptr @"??0S@@QEAA@H@Z"(ptr %m26, i32 1)
          to label %L101 unwind label %L54
L101:
  %t22 = invoke i32 @"?mixed@@YAHUS@@AEBU1@0@Z"(ptr %m26, ptr %m25, ptr %m24)
          to label %L102 unwind label %L56
L102:
  call void @"??1S@@QEAA@XZ"(ptr %m25)
  br label %L1
L11:
  %t23 = call ptr @"??0Derived@@QEAA@XZ"(ptr %v72)
  br label %L1
L12:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m27, i32 2)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m28, i32 1)
          to label %L103 unwind label %L57
L103:
  call void @"??H@YA?AUS@@U0@0@Z"(ptr sret([4 x i8]) align 4 %m29, ptr %m28, ptr %m27)
  call void @"??1S@@QEAA@XZ"(ptr %m29)
  br label %L1
L13:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m30, i32 1)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m31, i32 2)
          to label %L104 unwind label %L60
L104:
  call void @"??6@YA?AUS@@U0@0@Z"(ptr sret([4 x i8]) align 4 %m32, ptr %m30, ptr %m31)
  call void @"??1S@@QEAA@XZ"(ptr %m32)
  br label %L1
L14:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m33, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m34, i32 2)
          to label %L105 unwind label %L63
L105:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m35, i32 1)
          to label %L106 unwind label %L64
L106:
  %t24 = call i32 @"??$pack@US@@U1@U1@@@YAHUS@@00@Z"(ptr %m35, ptr %m34, ptr %m33)
  br label %L1
L15:
  %t25 = call i32 @"??$expanded@$00$01$02@@YAHXZ"()
  br label %L1
L16:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m36, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m38, i32 2)
          to label %L107 unwind label %L66
L107:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m39, i32 1)
          to label %L108 unwind label %L67
L108:
  invoke void @"??H@YA?AUS@@U0@0@Z"(ptr sret([4 x i8]) align 4 %m37, ptr %m39, ptr %m38)
          to label %L109 unwind label %L66
L109:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m40, i32 1)
          to label %L110 unwind label %L69
L110:
  %t26 = call i32 @"?three@@YAHUS@@00@Z"(ptr %m40, ptr %m37, ptr %m36)
  br label %L1
L17:
  %t27 = call ptr @"??0S@@QEAA@H@Z"(ptr %v73, i32 5)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m41, i32 3)
          to label %L111 unwind label %L71
L111:
  %t28 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m42, ptr %v73)
          to label %L112 unwind label %L72
L112:
  %t29 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m43, ptr %v73)
          to label %L113 unwind label %L73
L113:
  %t30 = invoke i32 @"?three@@YAHUS@@00@Z"(ptr %m43, ptr %m42, ptr %m41)
          to label %L114 unwind label %L71
L114:
  call void @"??1S@@QEAA@XZ"(ptr %v73)
  br label %L1
L18:
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m45, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m46, i32 2)
          to label %L115 unwind label %L75
L115:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m47, i32 1)
          to label %L116 unwind label %L76
L116:
  call void @"lambda.0"(ptr %m44, ptr %m47, ptr %m46, ptr %m45)
  br label %L1
L19:
  store ptr @"?three@@YAHUS@@00@Z", ptr %v80, align 8
  %t31 = load ptr, ptr %v80, align 8
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m48, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m49, i32 2)
          to label %L117 unwind label %L78
L117:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m50, i32 1)
          to label %L118 unwind label %L79
L118:
  %t32 = call i32 %t31(ptr %m50, ptr %m49, ptr %m48)
  br label %L1
L1:
  ret void
L20:
  %cl20 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl20) ]
  cleanupret from %cl20 unwind to caller
L21:
  %cl21 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl21) ]
  cleanupret from %cl21 unwind label %L20
L23:
  %cl23 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m3) [ "funclet"(token %cl23) ]
  cleanupret from %cl23 unwind to caller
L24:
  %cl24 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m4) [ "funclet"(token %cl24) ]
  cleanupret from %cl24 unwind label %L23
L26:
  %cl26 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m6) [ "funclet"(token %cl26) ]
  cleanupret from %cl26 unwind to caller
L30:
  %cl30 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m7) [ "funclet"(token %cl30) ]
  cleanupret from %cl30 unwind label %L26
L32:
  %cl32 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m9) [ "funclet"(token %cl32) ]
  cleanupret from %cl32 unwind to caller
L36:
  %cl36 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m10) [ "funclet"(token %cl36) ]
  cleanupret from %cl36 unwind label %L32
L38:
  %cl38 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m12) [ "funclet"(token %cl38) ]
  cleanupret from %cl38 unwind to caller
L41:
  %cl41 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m14) [ "funclet"(token %cl41) ]
  cleanupret from %cl41 unwind to caller
L44:
  %cl44 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m17) [ "funclet"(token %cl44) ]
  cleanupret from %cl44 unwind to caller
L46:
  %cl46 = cleanuppad within none []
  %t33 = getelementptr inbounds i8, ptr %m16, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t33) [ "funclet"(token %cl46) ]
  call void @"??1S@@QEAA@XZ"(ptr %m16) [ "funclet"(token %cl46) ]
  cleanupret from %cl46 unwind to caller
L47:
  %cl47 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m19) [ "funclet"(token %cl47) ]
  cleanupret from %cl47 unwind label %L46
L49:
  %cl49 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m21) [ "funclet"(token %cl49) ]
  cleanupret from %cl49 unwind to caller
L50:
  %cl50 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m22) [ "funclet"(token %cl50) ]
  cleanupret from %cl50 unwind label %L49
L52:
  %cl52 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m22) [ "funclet"(token %cl52) ]
  cleanupret from %cl52 unwind to caller
L53:
  %cl53 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m24) [ "funclet"(token %cl53) ]
  cleanupret from %cl53 unwind to caller
L54:
  %cl54 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m25) [ "funclet"(token %cl54) ]
  cleanupret from %cl54 unwind label %L53
L56:
  %cl56 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m25) [ "funclet"(token %cl56) ]
  cleanupret from %cl56 unwind to caller
L57:
  %cl57 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m27) [ "funclet"(token %cl57) ]
  cleanupret from %cl57 unwind to caller
L60:
  %cl60 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m30) [ "funclet"(token %cl60) ]
  cleanupret from %cl60 unwind to caller
L63:
  %cl63 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m33) [ "funclet"(token %cl63) ]
  cleanupret from %cl63 unwind to caller
L64:
  %cl64 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m34) [ "funclet"(token %cl64) ]
  cleanupret from %cl64 unwind label %L63
L66:
  %cl66 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m36) [ "funclet"(token %cl66) ]
  cleanupret from %cl66 unwind to caller
L67:
  %cl67 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m38) [ "funclet"(token %cl67) ]
  cleanupret from %cl67 unwind label %L66
L69:
  %cl69 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m37) [ "funclet"(token %cl69) ]
  cleanupret from %cl69 unwind label %L66
L71:
  %cl71 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %v73) [ "funclet"(token %cl71) ]
  cleanupret from %cl71 unwind to caller
L72:
  %cl72 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m41) [ "funclet"(token %cl72) ]
  cleanupret from %cl72 unwind label %L71
L73:
  %cl73 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m42) [ "funclet"(token %cl73) ]
  cleanupret from %cl73 unwind label %L72
L75:
  %cl75 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m45) [ "funclet"(token %cl75) ]
  cleanupret from %cl75 unwind to caller
L76:
  %cl76 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m46) [ "funclet"(token %cl76) ]
  cleanupret from %cl76 unwind label %L75
L78:
  %cl78 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m48) [ "funclet"(token %cl78) ]
  cleanupret from %cl78 unwind to caller
L79:
  %cl79 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m49) [ "funclet"(token %cl79) ]
  cleanupret from %cl79 unwind label %L78
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store i32 0, ptr %v82, align 4
  store i32 0, ptr %v83, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v83, align 4
  %t1 = icmp slt i32 %t0, 18
  br i1 %t1, label %L2, label %L4
L2:
  store i32 1, ptr %v84, align 4
  br label %L5
L5:
  %t2 = load i32, ptr %v84, align 4
  %t3 = icmp sle i32 %t2, 12
  br i1 %t3, label %L6, label %L8
L6:
  store i32 0, ptr @"?log@@3IA", align 4
  store i32 0, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr %v84, align 4
  store i32 %t4, ptr @"?throw_at@@3HA", align 4
  %t5 = load i32, ptr %v83, align 4
  invoke void @"?use@@YAXH@Z"(i32 %t5)
          to label %L12 unwind label %L9
L12:
  br label %L10
L9:
  %cs9 = catchswitch within none [label %L11] unwind to caller
L11:
  %cp11 = catchpad within %cs9 [ptr @"??_R0H@8", i32 0, ptr null]
  %t6 = load i32, ptr @"?log@@3IA", align 4
  %t7 = mul i32 %t6, 3
  %t8 = add i32 %t7, 2
  store i32 %t8, ptr @"?log@@3IA", align 4
  catchret from %cp11 to label %L10
L10:
  %t9 = load i32, ptr %v82, align 4
  %t10 = mul i32 %t9, 131
  %t11 = load i32, ptr @"?log@@3IA", align 4
  %t12 = add i32 %t10, %t11
  store i32 %t12, ptr %v82, align 4
  br label %L7
L7:
  %t13 = load i32, ptr %v84, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v84, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t15 = load i32, ptr %v83, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v83, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v82, align 4
  %t18 = and i32 %t17, 16777215
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load i32, ptr @"?made@@3HA", align 4
  %t6 = load i32, ptr @"?throw_at@@3HA", align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i32, ptr %v17, align 4
  store i32 %t8, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3IA", align 4
  %t1 = mul i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?log@@3IA", align 4
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@US@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
          to label %L7 unwind label %L4
L7:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v42, align 8
  %t6 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
          to label %L8 unwind label %L5
L8:
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
L3:
  %cl3 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a1) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind to caller
L4:
  %cl4 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a0) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %t1) [ "funclet"(token %cl5) ]
  cleanupret from %cl5 unwind label %L4
}

$"??0T@@QEAA@US@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?member@T@@QEAAHUS@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  ret i32 0
}

$"?member@T@@QEAAHUS@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 2)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 1)
          to label %L3 unwind label %L1
L3:
  %t1 = call ptr @"??0Base@@QEAA@US@@0@Z"(ptr %t0, ptr %m1, ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
L1:
  %cl1 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@US@@U1@U1@@@YAHUS@@00@Z"(ptr %a0, ptr %a1, ptr %a2) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  store ptr %a1, ptr %v88, align 8
  store ptr %a2, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
          to label %L10 unwind label %L6
L10:
  %t2 = load ptr, ptr %v88, align 8
  %t3 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t2)
          to label %L11 unwind label %L7
L11:
  %t4 = load ptr, ptr %v87, align 8
  %t5 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t4)
          to label %L12 unwind label %L8
L12:
  %t6 = invoke i32 @"?three@@YAHUS@@00@Z"(ptr %m2, ptr %m1, ptr %m0)
          to label %L13 unwind label %L6
L13:
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  call void @"??1S@@QEAA@XZ"(ptr %a2)
  ret i32 %t6
L4:
  %cl4 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a2) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind to caller
L5:
  %cl5 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a1) [ "funclet"(token %cl5) ]
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %a0) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L5
L7:
  %cl7 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl7) ]
  cleanupret from %cl7 unwind label %L6
L8:
  %cl8 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl8) ]
  cleanupret from %cl8 unwind label %L7
}

$"??$pack@US@@U1@U1@@@YAHUS@@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$expanded@$00$01$02@@YAHXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 2)
          to label %L4 unwind label %L1
L4:
  invoke void @"?mk@@YA?AUS@@H@Z"(ptr sret([4 x i8]) align 4 %m2, i32 1)
          to label %L5 unwind label %L2
L5:
  %t0 = call i32 @"?three@@YAHUS@@00@Z"(ptr %m2, ptr %m1, ptr %m0)
  ret i32 %t0
L1:
  %cl1 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind label %L1
}

$"??$expanded@$00$01$02@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?made@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?made@@3HA", align 4
  %t7 = load i32, ptr @"?made@@3HA", align 4
  %t8 = load i32, ptr @"?throw_at@@3HA", align 4
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@US@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1S@@QEAA@XZ"(ptr %a0)
  call void @"??1S@@QEAA@XZ"(ptr %a1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Base@@QEAA@US@@0@Z" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

