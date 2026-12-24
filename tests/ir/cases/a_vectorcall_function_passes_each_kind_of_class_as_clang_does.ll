target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local x86_vectorcallcc float @"?late@@YQMUH4@@HHHHHMMM@Z"({ float, float, float, float } inreg %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, float %a6, float %a7, float %a8) {
L0:
  %v60 = alloca [16 x i8], align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v66 = alloca float, align 4
  %v67 = alloca float, align 4
  %v68 = alloca float, align 4
  store { float, float, float, float } %a0, ptr %v60, align 4
  store i32 %a1, ptr %v61, align 4
  store i32 %a2, ptr %v62, align 4
  store i32 %a3, ptr %v63, align 4
  store i32 %a4, ptr %v64, align 4
  store i32 %a5, ptr %v65, align 4
  store float %a6, ptr %v66, align 4
  store float %a7, ptr %v67, align 4
  store float %a8, ptr %v68, align 4
  %t0 = load float, ptr %v60, align 4
  %t1 = load float, ptr %v66, align 4
  %t2 = fadd float %t0, %t1
  %t3 = load float, ptr %v67, align 4
  %t4 = fadd float %t2, %t3
  %t5 = load float, ptr %v68, align 4
  %t6 = fadd float %t4, %t5
  %t7 = load i32, ptr %v61, align 4
  %t8 = sitofp i32 %t7 to float
  %t9 = fadd float %t6, %t8
  ret float %t9
}

define dso_local x86_vectorcallcc float @"?two@@YQMUH4@@MMUH2@@@Z"({ float, float, float, float } inreg %a0, float %a1, float %a2, ptr %a3) {
L0:
  %v70 = alloca [16 x i8], align 4
  %v71 = alloca float, align 4
  %v72 = alloca float, align 4
  %v73 = alloca ptr, align 8
  store { float, float, float, float } %a0, ptr %v70, align 4
  store float %a1, ptr %v71, align 4
  store float %a2, ptr %v72, align 4
  store ptr %a3, ptr %v73, align 8
  %t0 = getelementptr inbounds i8, ptr %v70, i64 12
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v71, align 4
  %t3 = fadd float %t1, %t2
  %t4 = load float, ptr %v72, align 4
  %t5 = fadd float %t3, %t4
  %t6 = load ptr, ptr %v73, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = fptrunc double %t8 to float
  %t10 = fadd float %t5, %t9
  ret float %t10
}

define dso_local x86_vectorcallcc float @"?nt@@YQMUNT@@@Z"({ float, float } inreg %a0) {
L0:
  %v75 = alloca [8 x i8], align 4
  store { float, float } %a0, ptr %v75, align 4
  %t0 = load float, ptr %v75, align 4
  ret float %t0
}

define dso_local x86_vectorcallcc float @"?dt@@YQMUDT@@@Z"({ float, float } inreg %a0) {
L0:
  %v77 = alloca [8 x i8], align 4
  store { float, float } %a0, ptr %v77, align 4
  %t0 = load float, ptr %v77, align 4
  call void @"??1DT@@QEAA@XZ"(ptr %v77)
  ret float %t0
}

define dso_local x86_vectorcallcc float @"?der@@YQMUDer@@@Z"({ float, float } inreg %a0) {
L0:
  %v79 = alloca [8 x i8], align 4
  store { float, float } %a0, ptr %v79, align 4
  %t0 = getelementptr inbounds i8, ptr %v79, i64 4
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

define dso_local x86_vectorcallcc float @"?arr@@YQMUArr@@0@Z"({ float, float, float } inreg %a0, { float, float, float } inreg %a1) {
L0:
  %v81 = alloca [12 x i8], align 4
  %v82 = alloca [12 x i8], align 4
  store { float, float, float } %a0, ptr %v81, align 4
  store { float, float, float } %a1, ptr %v82, align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v81, i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v82, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fadd float %t3, %t7
  ret float %t8
}

define dso_local x86_vectorcallcc float @"?we@@YQMUWithEmpty@@@Z"(i64 %a0) {
L0:
  %v84 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v84, align 4
  %t0 = getelementptr inbounds i8, ptr %v84, i64 4
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

define dso_local x86_vectorcallcc double @"?one@@YQNUOne@@@Z"({ double } inreg %a0) {
L0:
  %v86 = alloca [8 x i8], align 8
  store { double } %a0, ptr %v86, align 8
  %t0 = load double, ptr %v86, align 8
  ret double %t0
}

define dso_local x86_vectorcallcc double @"?mixed@@YQNUMixed@@@Z"(ptr %a0) {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  ret double %t2
}

define dso_local x86_vectorcallcc float @"?un@@YQMTU@@@Z"({ float } inreg %a0) {
L0:
  %v90 = alloca [4 x i8], align 4
  store { float } %a0, ptr %v90, align 4
  %t0 = load float, ptr %v90, align 4
  ret float %t0
}

define dso_local x86_vectorcallcc { float, float, float, float } @"?ret@@YQ?AUH4@@M@Z"(float %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v92 = alloca float, align 4
  store float %a0, ptr %v92, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  %t0 = load float, ptr %v92, align 4
  store float %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load float, ptr %v92, align 4
  %t3 = sitofp i32 1 to float
  %t4 = fadd float %t2, %t3
  store float %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load float, ptr %v92, align 4
  %t7 = sitofp i32 2 to float
  %t8 = fadd float %t6, %t7
  store float %t8, ptr %t5, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 12
  %t10 = load float, ptr %v92, align 4
  %t11 = sitofp i32 3 to float
  %t12 = fadd float %t10, %t11
  store float %t12, ptr %t9, align 4
  %t13 = load { float, float, float, float }, ptr %m0, align 4
  ret { float, float, float, float } %t13
}

define dso_local x86_vectorcallcc void @"?retnt@@YQ?AUNT@@M@Z"(ptr sret([8 x i8]) align 4 %ret, float %a0) {
L0:
  %v94 = alloca float, align 4
  store float %a0, ptr %v94, align 4
  %t0 = load float, ptr %v94, align 4
  %t1 = call ptr @"??0NT@@QEAA@M@Z"(ptr %ret, float %t0)
  ret void
}

define dso_local x86_vectorcallcc void @"?retm@@YQ?AUMixed@@M@Z"(ptr sret([16 x i8]) align 8 %ret, float %a0) {
L0:
  %v96 = alloca float, align 4
  store float %a0, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load float, ptr %v96, align 4
  store float %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load float, ptr %v96, align 4
  %t3 = fpext float %t2 to double
  store double %t3, ptr %t1, align 8
  ret void
}

define dso_local x86_vectorcallcc float @"cname"({ float, float, float, float } inreg %a0, i32 %a1) {
L0:
  %v108 = alloca [16 x i8], align 4
  %v109 = alloca i32, align 4
  store { float, float, float, float } %a0, ptr %v108, align 4
  store i32 %a1, ptr %v109, align 4
  %t0 = getelementptr inbounds i8, ptr %v108, i64 4
  %t1 = load float, ptr %t0, align 4
  %t2 = load i32, ptr %v109, align 4
  %t3 = sitofp i32 %t2 to float
  %t4 = fadd float %t1, %t3
  ret float %t4
}

define dso_local float @"?through@@YAMP6Q?AUH4@@M@Z@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v113 = alloca ptr, align 8
  store ptr %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = sitofp i32 3 to float
  %t2 = call x86_vectorcallcc { float, float, float, float } %t0(float %t1)
  store { float, float, float, float } %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load float, ptr %t3, align 4
  ret float %t4
}

define dso_local x86_vectorcallcc float @"?variadicish@@YQMHUH4@@0@Z"(i32 %a0, { float, float, float, float } inreg %a1, ptr %a2) {
L0:
  %v115 = alloca i32, align 4
  %v116 = alloca [16 x i8], align 4
  %v117 = alloca ptr, align 8
  store i32 %a0, ptr %v115, align 4
  store { float, float, float, float } %a1, ptr %v116, align 4
  store ptr %a2, ptr %v117, align 8
  %t0 = load float, ptr %v116, align 4
  %t1 = load ptr, ptr %v117, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = load float, ptr %t2, align 4
  %t4 = fadd float %t0, %t3
  %t5 = load i32, ptr %v115, align 4
  %t6 = sitofp i32 %t5 to float
  %t7 = fadd float %t4, %t6
  ret float %t7
}

define dso_local float @"?member@@YAMXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v160 = alloca [4 x i8], align 4
  %v168 = alloca ptr, align 8
  %v169 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v160, i8 0, i64 4, i1 false)
  %t0 = sitofp i32 2 to float
  store float %t0, ptr %v160, align 4
  store ptr @"?late@M@@QEAQMHHHHMUH4@@M@Z", ptr %v168, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v169, i8 0, i64 16, i1 false)
  %t1 = sitofp i32 1 to float
  store float %t1, ptr %v169, align 4
  %t2 = getelementptr inbounds i8, ptr %v169, i64 4
  %t3 = sitofp i32 2 to float
  store float %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v169, i64 8
  %t5 = sitofp i32 3 to float
  store float %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v169, i64 12
  %t7 = sitofp i32 4 to float
  store float %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %v168, align 8
  %t9 = sitofp i32 6 to float
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v169, i64 16, i1 false)
  %t10 = load { float, float, float, float }, ptr %m0, align 4
  %t11 = sitofp i32 5 to float
  %t12 = call x86_vectorcallcc float %t8(ptr %v160, i32 1, i32 2, i32 3, i32 4, float %t11, { float, float, float, float } inreg %t10, float %t9)
  ret float %t12
}

define dso_local float @"?virtually@@YAMXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v171 = alloca [8 x i8], align 8
  %v172 = alloca ptr, align 8
  store ptr @"??_7Base2@@6B@", ptr %v171, align 8
  store ptr @"??_7Derived2@@6B@", ptr %v171, align 8
  store ptr %v171, ptr %v172, align 8
  %t0 = load ptr, ptr %v172, align 8
  %t1 = sitofp i32 6 to float
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  %t2 = sitofp i32 1 to float
  store float %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  %t4 = sitofp i32 2 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = sitofp i32 3 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 12
  %t8 = sitofp i32 4 to float
  store float %t8, ptr %t7, align 4
  %t9 = load { float, float, float, float }, ptr %m0, align 4
  %t10 = load ptr, ptr %t0, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call x86_vectorcallcc float %t12(ptr %t0, { float, float, float, float } inreg %t9, i32 5, float %t1)
  ret float %t13
}

define dso_local x86_vectorcallcc float @"?empty_base@@YQMUEB@@@Z"({ float } inreg %a0) {
L0:
  %v173 = alloca [4 x i8], align 4
  store { float } %a0, ptr %v173, align 4
  %t0 = load float, ptr %v173, align 4
  ret float %t0
}

define dso_local x86_vectorcallcc float @"?of_union@@YQMUVec@@H@Z"({ float, float } inreg %a0, i32 %a1) {
L0:
  %v175 = alloca [8 x i8], align 4
  %v176 = alloca i32, align 4
  store { float, float } %a0, ptr %v175, align 4
  store i32 %a1, ptr %v176, align 4
  %t0 = load i32, ptr %v176, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v175, i64 %t2
  %t4 = load float, ptr %t3, align 4
  ret float %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [12 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [16 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [16 x i8], align 8
  %m19 = alloca [16 x i8], align 4
  %m20 = alloca [16 x i8], align 4
  %m21 = alloca [16 x i8], align 4
  %m22 = alloca [16 x i8], align 4
  %m23 = alloca [16 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [8 x i8], align 4
  %m26 = alloca [16 x i8], align 4
  %v179 = alloca [16 x i8], align 4
  %v180 = alloca [16 x i8], align 8
  %v181 = alloca [8 x i8], align 4
  %v182 = alloca [8 x i8], align 4
  %v183 = alloca [8 x i8], align 4
  %v184 = alloca [12 x i8], align 4
  %v185 = alloca [8 x i8], align 4
  %v186 = alloca [4 x i8], align 4
  %v187 = alloca [8 x i8], align 8
  %v188 = alloca float, align 4
  %v189 = alloca [4 x i8], align 4
  %v190 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v179, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v179, align 4
  %t1 = getelementptr inbounds i8, ptr %v179, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v179, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v179, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v180, i8 0, i64 16, i1 false)
  %t7 = sitofp i32 5 to double
  store double %t7, ptr %v180, align 8
  %t8 = getelementptr inbounds i8, ptr %v180, i64 8
  %t9 = sitofp i32 6 to double
  store double %t9, ptr %t8, align 8
  %t10 = sitofp i32 7 to float
  %t11 = call ptr @"??0NT@@QEAA@M@Z"(ptr %v181, float %t10)
  call void @llvm.memset.p0.i64(ptr align 4 %v182, i8 0, i64 8, i1 false)
  %t12 = sitofp i32 1 to float
  store float %t12, ptr %v182, align 4
  %t13 = getelementptr inbounds i8, ptr %v182, i64 4
  %t14 = sitofp i32 2 to float
  store float %t14, ptr %t13, align 4
  %t15 = sitofp i32 1 to float
  store float %t15, ptr %v183, align 4
  %t16 = getelementptr inbounds i8, ptr %v183, i64 4
  %t17 = sitofp i32 9 to float
  store float %t17, ptr %t16, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v184, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v184, i8 0, i64 12, i1 false)
  %t18 = sitofp i32 1 to float
  store float %t18, ptr %v184, align 4
  %t19 = getelementptr inbounds i8, ptr %v184, i64 4
  %t20 = sitofp i32 2 to float
  store float %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v184, i64 8
  %t22 = sitofp i32 3 to float
  store float %t22, ptr %t21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v185, i8 0, i64 8, i1 false)
  %t23 = getelementptr inbounds i8, ptr %v185, i64 4
  %t24 = sitofp i32 4 to float
  store float %t24, ptr %t23, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v186, i8 0, i64 4, i1 false)
  %t25 = sitofp i32 2 to float
  store float %t25, ptr %v186, align 4
  store ptr @"??_7V@@6B@", ptr %v187, align 8
  %t26 = sitofp i32 8 to float
  %t27 = sitofp i32 7 to float
  %t28 = sitofp i32 6 to float
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v179, i64 16, i1 false)
  %t29 = load { float, float, float, float }, ptr %m0, align 4
  %t30 = call x86_vectorcallcc float @"?late@@YQMUH4@@HHHHHMMM@Z"({ float, float, float, float } inreg %t29, i32 1, i32 2, i32 3, i32 4, i32 5, float %t28, float %t27, float %t26)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v180, i64 16, i1 false)
  %t31 = sitofp i32 2 to float
  %t32 = sitofp i32 1 to float
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v179, i64 16, i1 false)
  %t33 = load { float, float, float, float }, ptr %m2, align 4
  %t34 = call x86_vectorcallcc float @"?two@@YQMUH4@@MMUH2@@@Z"({ float, float, float, float } inreg %t33, float %t32, float %t31, ptr %m1)
  %t35 = fadd float %t30, %t34
  %t36 = call ptr @"??0NT@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v181)
  %t37 = load { float, float }, ptr %m3, align 4
  %t38 = call x86_vectorcallcc float @"?nt@@YQMUNT@@@Z"({ float, float } inreg %t37)
  %t39 = fadd float %t35, %t38
  %t40 = load float, ptr %v182, align 4
  store float %t40, ptr %m4, align 4
  %t41 = getelementptr inbounds i8, ptr %m4, i64 4
  %t42 = getelementptr inbounds i8, ptr %v182, i64 4
  %t43 = load float, ptr %t42, align 4
  store float %t43, ptr %t41, align 4
  %t44 = load { float, float }, ptr %m4, align 4
  %t45 = call x86_vectorcallcc float @"?dt@@YQMUDT@@@Z"({ float, float } inreg %t44)
  %t46 = fadd float %t39, %t45
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v183, i64 8, i1 false)
  %t47 = load { float, float }, ptr %m5, align 4
  %t48 = call x86_vectorcallcc float @"?der@@YQMUDer@@@Z"({ float, float } inreg %t47)
  %t49 = fadd float %t46, %t48
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v184, i64 12, i1 false)
  %t50 = load { float, float, float }, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v184, i64 12, i1 false)
  %t51 = load { float, float, float }, ptr %m7, align 4
  %t52 = call x86_vectorcallcc float @"?arr@@YQMUArr@@0@Z"({ float, float, float } inreg %t51, { float, float, float } inreg %t50)
  %t53 = fadd float %t49, %t52
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v185, i64 8, i1 false)
  %t54 = load i64, ptr %m8, align 4
  %t55 = call x86_vectorcallcc float @"?we@@YQMUWithEmpty@@@Z"(i64 %t54)
  %t56 = fadd float %t53, %t55
  call void @llvm.memset.p0.i64(ptr align 8 %m9, i8 0, i64 8, i1 false)
  %t57 = sitofp i32 3 to double
  store double %t57, ptr %m9, align 8
  %t58 = load { double }, ptr %m9, align 8
  %t59 = call x86_vectorcallcc double @"?one@@YQNUOne@@@Z"({ double } inreg %t58)
  %t60 = fptrunc double %t59 to float
  %t61 = fadd float %t56, %t60
  call void @llvm.memset.p0.i64(ptr align 8 %m10, i8 0, i64 16, i1 false)
  %t62 = sitofp i32 1 to float
  store float %t62, ptr %m10, align 4
  %t63 = getelementptr inbounds i8, ptr %m10, i64 8
  %t64 = sitofp i32 2 to double
  store double %t64, ptr %t63, align 8
  %t65 = call x86_vectorcallcc double @"?mixed@@YQNUMixed@@@Z"(ptr %m10)
  %t66 = fptrunc double %t65 to float
  %t67 = fadd float %t61, %t66
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 %v186, i64 4, i1 false)
  %t68 = load { float }, ptr %m11, align 4
  %t69 = call x86_vectorcallcc float @"?un@@YQMTU@@@Z"({ float } inreg %t68)
  %t70 = fadd float %t67, %t69
  store float %t70, ptr %v188, align 4
  %t71 = sitofp i32 2 to float
  %t72 = call x86_vectorcallcc { float, float, float, float } @"?ret@@YQ?AUH4@@M@Z"(float %t71)
  store { float, float, float, float } %t72, ptr %m12, align 4
  %t73 = getelementptr inbounds i8, ptr %m12, i64 12
  %t74 = load float, ptr %t73, align 4
  %t75 = sitofp i32 4 to float
  call x86_vectorcallcc void @"?retnt@@YQ?AUNT@@M@Z"(ptr sret([8 x i8]) align 4 %m13, float %t75)
  %t76 = load float, ptr %m13, align 4
  %t77 = fadd float %t74, %t76
  %t78 = sitofp i32 3 to float
  call x86_vectorcallcc void @"?retm@@YQ?AUMixed@@M@Z"(ptr sret([16 x i8]) align 8 %m14, float %t78)
  %t79 = getelementptr inbounds i8, ptr %m14, i64 8
  %t80 = load double, ptr %t79, align 8
  %t81 = fptrunc double %t80 to float
  %t82 = fadd float %t77, %t81
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %v180, i64 16, i1 false)
  %t83 = load { double, double }, ptr %m15, align 8
  %t84 = load ptr, ptr %v187, align 8
  %t85 = getelementptr inbounds ptr, ptr %t84, i64 0
  %t86 = load ptr, ptr %t85, align 8
  call x86_vectorcallcc void %t86(ptr %v187, ptr sret([16 x i8]) align 8 %m16, { double, double } inreg %t83)
  %t87 = load double, ptr %m16, align 8
  %t88 = fptrunc double %t87 to float
  %t89 = fadd float %t82, %t88
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m17, ptr align 8 %v180, i64 16, i1 false)
  %t90 = load { double, double }, ptr %m17, align 8
  %t91 = call x86_vectorcallcc { double, double } @"?s@V@@SQ?AUH2@@U2@@Z"({ double, double } inreg %t90)
  store { double, double } %t91, ptr %m18, align 8
  %t92 = load double, ptr %m18, align 8
  %t93 = fptrunc double %t92 to float
  %t94 = fadd float %t89, %t93
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m19, ptr align 4 %v179, i64 16, i1 false)
  %t95 = load { float, float, float, float }, ptr %m19, align 4
  %t96 = call x86_vectorcallcc { float, float, float, float } @"??$tmpl@UH4@@@@YQ?AUH4@@U0@@Z"({ float, float, float, float } inreg %t95)
  store { float, float, float, float } %t96, ptr %m20, align 4
  %t97 = getelementptr inbounds i8, ptr %m20, i64 8
  %t98 = load float, ptr %t97, align 4
  %t99 = fadd float %t94, %t98
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m21, ptr align 4 %v179, i64 16, i1 false)
  %t100 = load { float, float, float, float }, ptr %m21, align 4
  %t101 = call x86_vectorcallcc float @"cname"({ float, float, float, float } inreg %t100, i32 3)
  %t102 = fadd float %t99, %t101
  %t103 = call float @"?through@@YAMP6Q?AUH4@@M@Z@Z"(ptr @"?ret@@YQ?AUH4@@M@Z")
  %t104 = fadd float %t102, %t103
  %t105 = call float @"?through@@YAMP6Q?AUH4@@M@Z@Z"(ptr @"?ret@@YQ?AUH4@@M@Z")
  %t106 = fadd float %t104, %t105
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m22, ptr align 4 %v179, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m23, ptr align 4 %v179, i64 16, i1 false)
  %t107 = load { float, float, float, float }, ptr %m23, align 4
  %t108 = call x86_vectorcallcc float @"?variadicish@@YQMHUH4@@0@Z"(i32 2, { float, float, float, float } inreg %t107, ptr %m22)
  %t109 = fadd float %t106, %t108
  %t110 = load float, ptr %v188, align 4
  %t111 = fadd float %t110, %t109
  store float %t111, ptr %v188, align 4
  %t112 = sitofp i32 3 to float
  store float %t112, ptr %v189, align 4
  %t113 = sext i32 0 to i64
  %t114 = mul i64 %t113, 4
  %t115 = getelementptr inbounds i8, ptr %v190, i64 %t114
  %t116 = sitofp i32 4 to float
  store float %t116, ptr %t115, align 4
  %t117 = sext i32 1 to i64
  %t118 = mul i64 %t117, 4
  %t119 = getelementptr inbounds i8, ptr %v190, i64 %t118
  %t120 = sitofp i32 5 to float
  store float %t120, ptr %t119, align 4
  %t121 = call float @"?member@@YAMXZ"()
  %t122 = call float @"?virtually@@YAMXZ"()
  %t123 = fadd float %t121, %t122
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m24, ptr align 4 %v189, i64 4, i1 false)
  %t124 = load { float }, ptr %m24, align 4
  %t125 = call x86_vectorcallcc float @"?empty_base@@YQMUEB@@@Z"({ float } inreg %t124)
  %t126 = fadd float %t123, %t125
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m25, ptr align 4 %v190, i64 8, i1 false)
  %t127 = load { float, float }, ptr %m25, align 4
  %t128 = call x86_vectorcallcc float @"?of_union@@YQMUVec@@H@Z"({ float, float } inreg %t127, i32 1)
  %t129 = fadd float %t126, %t128
  %t130 = call float @"??$apply@MM@@YAMP6QMM@ZM@Z"(ptr @"??$tmpl@M@@YQMM@Z", float 0x4000000000000000)
  %t131 = fadd float %t129, %t130
  call void @"??$apply@UH4@@M@@YA?AUH4@@P6Q?AU0@M@ZM@Z"(ptr sret([16 x i8]) align 4 %m26, ptr @"?ret@@YQ?AUH4@@M@Z", float 0x4000000000000000)
  %t132 = getelementptr inbounds i8, ptr %m26, i64 12
  %t133 = load float, ptr %t132, align 4
  %t134 = fadd float %t131, %t133
  %t135 = load float, ptr %v188, align 4
  %t136 = fadd float %t135, %t134
  store float %t136, ptr %v188, align 4
  %t137 = load float, ptr %v188, align 4
  %t138 = fptosi float %t137 to i32
  call void @"??1DT@@QEAA@XZ"(ptr %v182)
  ret i32 %t138
}

define linkonce_odr dso_local void @"??1DT@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1DT@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0NT@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v25, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v25, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0NT@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local x86_vectorcallcc float @"?late@M@@QEAQMHHHHMUH4@@M@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, i32 %a3, float %a4, { float, float, float, float } inreg %a5, float %a6) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v134 = alloca i32, align 4
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  %v138 = alloca float, align 4
  %v139 = alloca [16 x i8], align 4
  %v140 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v134, align 4
  store i32 %a1, ptr %v135, align 4
  store i32 %a2, ptr %v136, align 4
  store i32 %a3, ptr %v137, align 4
  store float %a4, ptr %v138, align 4
  store { float, float, float, float } %a5, ptr %v139, align 4
  store float %a6, ptr %v140, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v139, align 4
  %t3 = fadd float %t1, %t2
  %t4 = load float, ptr %v138, align 4
  %t5 = fadd float %t3, %t4
  %t6 = load float, ptr %v140, align 4
  %t7 = fadd float %t5, %t6
  %t8 = load i32, ptr %v134, align 4
  %t9 = sitofp i32 %t8 to float
  %t10 = fadd float %t7, %t9
  %t11 = load i32, ptr %v135, align 4
  %t12 = sitofp i32 %t11 to float
  %t13 = fadd float %t10, %t12
  %t14 = load i32, ptr %v136, align 4
  %t15 = sitofp i32 %t14 to float
  %t16 = fadd float %t13, %t15
  %t17 = load i32, ptr %v137, align 4
  %t18 = sitofp i32 %t17 to float
  %t19 = fadd float %t16, %t18
  ret float %t19
}

$"?late@M@@QEAQMHHHHMUH4@@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NT@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = sitofp i32 1 to float
  %t5 = fadd float %t3, %t4
  store float %t5, ptr %t1, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  %t7 = load ptr, ptr %v27, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load float, ptr %t8, align 4
  store float %t9, ptr %t6, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0NT@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local x86_vectorcallcc { double, double } @"?s@V@@SQ?AUH2@@U2@@Z"({ double, double } inreg %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v102 = alloca [16 x i8], align 8
  store { double, double } %a0, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v102, i64 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load double, ptr %v102, align 8
  store double %t3, ptr %t2, align 8
  %t4 = load { double, double }, ptr %m0, align 8
  ret { double, double } %t4
}

$"?s@V@@SQ?AUH2@@U2@@Z" = comdat any

define linkonce_odr dso_local x86_vectorcallcc { float, float, float, float } @"??$tmpl@UH4@@@@YQ?AUH4@@U0@@Z"({ float, float, float, float } inreg %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 4
  %v105 = alloca [16 x i8], align 4
  store { float, float, float, float } %a0, ptr %v105, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v105, i64 16, i1 false)
  %t0 = load { float, float, float, float }, ptr %m0, align 4
  ret { float, float, float, float } %t0
}

$"??$tmpl@UH4@@@@YQ?AUH4@@U0@@Z" = comdat any

define linkonce_odr dso_local x86_vectorcallcc float @"??$tmpl@M@@YQMM@Z"(float %a0) comdat {
L0:
  %v105 = alloca float, align 4
  store float %a0, ptr %v105, align 4
  %t0 = load float, ptr %v105, align 4
  ret float %t0
}

$"??$tmpl@M@@YQMM@Z" = comdat any

define linkonce_odr dso_local float @"??$apply@MM@@YAMP6QMM@ZM@Z"(ptr %a0, float %a1) comdat {
L0:
  %v155 = alloca ptr, align 8
  %v156 = alloca float, align 4
  store ptr %a0, ptr %v155, align 8
  store float %a1, ptr %v156, align 4
  %t0 = load ptr, ptr %v155, align 8
  %t1 = load float, ptr %v156, align 4
  %t2 = call x86_vectorcallcc float %t0(float %t1)
  ret float %t2
}

$"??$apply@MM@@YAMP6QMM@ZM@Z" = comdat any

define linkonce_odr dso_local void @"??$apply@UH4@@M@@YA?AUH4@@P6Q?AU0@M@ZM@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0, float %a1) comdat {
L0:
  %v155 = alloca ptr, align 8
  %v156 = alloca float, align 4
  store ptr %a0, ptr %v155, align 8
  store float %a1, ptr %v156, align 4
  %t0 = load ptr, ptr %v155, align 8
  %t1 = load float, ptr %v156, align 4
  %t2 = call x86_vectorcallcc { float, float, float, float } %t0(float %t1)
  store { float, float, float, float } %t2, ptr %ret, align 4
  ret void
}

$"??$apply@UH4@@M@@YA?AUH4@@P6Q?AU0@M@ZM@Z" = comdat any

@"??_7Base2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?pick@Base2@@UEAQMUH4@@HM@Z"], comdat, align 8

$"??_7Base2@@6B@" = comdat any

@"??_7Derived2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?pick@Derived2@@UEAQMUH4@@HM@Z"], comdat, align 8

$"??_7Derived2@@6B@" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?m@V@@UEAQ?AUH2@@U2@@Z"], comdat, align 8

$"??_7V@@6B@" = comdat any

define linkonce_odr dso_local x86_vectorcallcc float @"?pick@Base2@@UEAQMUH4@@HM@Z"(ptr %this, { float, float, float, float } inreg %a0, i32 %a1, float %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca [16 x i8], align 4
  %v122 = alloca i32, align 4
  %v123 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store { float, float, float, float } %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store float %a2, ptr %v123, align 4
  %t0 = load float, ptr %v121, align 4
  %t1 = load i32, ptr %v122, align 4
  %t2 = sitofp i32 %t1 to float
  %t3 = fadd float %t0, %t2
  %t4 = load float, ptr %v123, align 4
  %t5 = fadd float %t3, %t4
  ret float %t5
}

$"?pick@Base2@@UEAQMUH4@@HM@Z" = comdat any

define linkonce_odr dso_local x86_vectorcallcc float @"?pick@Derived2@@UEAQMUH4@@HM@Z"(ptr %this, { float, float, float, float } inreg %a0, i32 %a1, float %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca [16 x i8], align 4
  %v128 = alloca i32, align 4
  %v129 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store { float, float, float, float } %a0, ptr %v127, align 4
  store i32 %a1, ptr %v128, align 4
  store float %a2, ptr %v129, align 4
  %t0 = getelementptr inbounds i8, ptr %v127, i64 12
  %t1 = load float, ptr %t0, align 4
  %t2 = load i32, ptr %v128, align 4
  %t3 = sitofp i32 %t2 to float
  %t4 = fadd float %t1, %t3
  %t5 = load float, ptr %v129, align 4
  %t6 = fadd float %t4, %t5
  ret float %t6
}

$"?pick@Derived2@@UEAQMUH4@@HM@Z" = comdat any

define linkonce_odr dso_local x86_vectorcallcc void @"?m@V@@UEAQ?AUH2@@U2@@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, { double, double } inreg %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store { double, double } %a0, ptr %v100, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v100, i64 16, i1 false)
  ret void
}

$"?m@V@@UEAQ?AUH2@@U2@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

