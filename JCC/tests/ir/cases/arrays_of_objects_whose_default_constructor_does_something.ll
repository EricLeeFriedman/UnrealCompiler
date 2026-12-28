target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v38 = alloca [3 x [4 x i8]], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca [3 x [4 x i8]], align 4
  %v41 = alloca [2 x [2 x [4 x i8]]], align 4
  %v42 = alloca [100 x [4 x i8]], align 4
  %v43 = alloca [2 x [8 x i8]], align 4
  %v44 = alloca [2 x [8 x i8]], align 4
  %v45 = alloca [2 x [16 x i8]], align 8
  %v46 = alloca [2 x [16 x i8]], align 8
  %v47 = alloca [80 x [16 x i8]], align 8
  %v48 = alloca [24 x i8], align 8
  %v49 = alloca [2 x [24 x i8]], align 8
  %v50 = alloca [72 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  store i32 5, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v38, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 1, ptr %v40, align 4
  %t6 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 5, ptr %t7, align 4
  %t8 = load i32, ptr %v39, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v40, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v40, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t14, %t19
  store i32 %t20, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  store i32 5, ptr %v41, align 4
  %t21 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 5, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 5, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store i32 5, ptr %t23, align 4
  %t24 = load i32, ptr %v39, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %v41, i64 %t27
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t25, %t32
  store i32 %t33, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 400, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 1, ptr %v42, align 4
  %t34 = getelementptr inbounds i8, ptr %v42, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t34, i8 0, i64 4, i1 false)
  store i32 2, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %v42, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t36 = load i64, ptr %m0, align 8
  %t37 = icmp ult i64 %t36, 98
  br i1 %t37, label %L2, label %L3
L2:
  %t38 = getelementptr inbounds [4 x i8], ptr %t35, i64 %t36
  store i32 5, ptr %t38, align 4
  %t39 = add i64 %t36, 1
  store i64 %t39, ptr %m0, align 8
  br label %L1
L3:
  %t40 = load i32, ptr %v39, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = sext i32 1 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %v42, i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t41, %t45
  %t47 = sext i32 99 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr %v42, i64 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t46, %t50
  store i32 %t51, ptr %v39, align 4
  %t52 = call ptr @"??0Q@@QEAA@XZ"(ptr %v43)
  %t53 = getelementptr inbounds i8, ptr %v43, i64 8
  %t54 = call ptr @"??0Q@@QEAA@XZ"(ptr %t53)
  %t55 = load i32, ptr %v39, align 4
  %t56 = mul nsw i32 %t55, 31
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 8
  %t59 = getelementptr inbounds i8, ptr %v43, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t56, %t60
  store i32 %t61, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 16, i1 false)
  %t62 = call ptr @"??0Q@@QEAA@XZ"(ptr %v44)
  %t63 = getelementptr inbounds i8, ptr %v44, i64 8
  %t64 = call ptr @"??0Q@@QEAA@XZ"(ptr %t63)
  %t65 = load i32, ptr %v39, align 4
  %t66 = mul nsw i32 %t65, 31
  %t67 = sext i32 1 to i64
  %t68 = mul i64 %t67, 8
  %t69 = getelementptr inbounds i8, ptr %v44, i64 %t68
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t66, %t70
  %t72 = sext i32 1 to i64
  %t73 = mul i64 %t72, 8
  %t74 = getelementptr inbounds i8, ptr %v44, i64 %t73
  %t75 = getelementptr inbounds i8, ptr %t74, i64 4
  %t76 = load i32, ptr %t75, align 4
  %t77 = add nsw i32 %t71, %t76
  store i32 %t77, ptr %v39, align 4
  store ptr @"??_7P@@6B@", ptr %v45, align 8
  %t78 = getelementptr inbounds i8, ptr %v45, i64 16
  store ptr @"??_7P@@6B@", ptr %t78, align 8
  %t79 = load i32, ptr %v39, align 4
  %t80 = mul nsw i32 %t79, 31
  %t81 = sext i32 1 to i64
  %t82 = mul i64 %t81, 16
  %t83 = getelementptr inbounds i8, ptr %v45, i64 %t82
  %t84 = load ptr, ptr %t83, align 8
  %t85 = getelementptr inbounds ptr, ptr %t84, i64 0
  %t86 = load ptr, ptr %t85, align 8
  %t87 = call i32 %t86(ptr %t83)
  %t88 = add nsw i32 %t80, %t87
  store i32 %t88, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 32, i1 false)
  store ptr @"??_7P@@6B@", ptr %v46, align 8
  %t89 = getelementptr inbounds i8, ptr %v46, i64 16
  store ptr @"??_7P@@6B@", ptr %t89, align 8
  %t90 = load i32, ptr %v39, align 4
  %t91 = mul nsw i32 %t90, 31
  %t92 = sext i32 1 to i64
  %t93 = mul i64 %t92, 16
  %t94 = getelementptr inbounds i8, ptr %v46, i64 %t93
  %t95 = load ptr, ptr %t94, align 8
  %t96 = getelementptr inbounds ptr, ptr %t95, i64 0
  %t97 = load ptr, ptr %t96, align 8
  %t98 = call i32 %t97(ptr %t94)
  %t99 = add nsw i32 %t91, %t98
  %t100 = sext i32 1 to i64
  %t101 = mul i64 %t100, 16
  %t102 = getelementptr inbounds i8, ptr %v46, i64 %t101
  %t103 = getelementptr inbounds i8, ptr %t102, i64 8
  %t104 = load i32, ptr %t103, align 4
  %t105 = add nsw i32 %t99, %t104
  store i32 %t105, ptr %v39, align 4
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t106 = load i64, ptr %m1, align 8
  %t107 = icmp ult i64 %t106, 80
  br i1 %t107, label %L5, label %L6
L5:
  %t108 = getelementptr inbounds [16 x i8], ptr %v47, i64 %t106
  store ptr @"??_7P@@6B@", ptr %t108, align 8
  %t109 = add i64 %t106, 1
  store i64 %t109, ptr %m1, align 8
  br label %L4
L6:
  %t110 = load i32, ptr %v39, align 4
  %t111 = mul nsw i32 %t110, 31
  %t112 = sext i32 79 to i64
  %t113 = mul i64 %t112, 16
  %t114 = getelementptr inbounds i8, ptr %v47, i64 %t113
  %t115 = load ptr, ptr %t114, align 8
  %t116 = getelementptr inbounds ptr, ptr %t115, i64 0
  %t117 = load ptr, ptr %t116, align 8
  %t118 = call i32 %t117(ptr %t114)
  %t119 = add nsw i32 %t111, %t118
  store i32 %t119, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 24, i1 false)
  %t120 = call ptr @"??0B@@QEAA@XZ"(ptr %v48, i32 1)
  %t121 = load i32, ptr %v39, align 4
  %t122 = mul nsw i32 %t121, 31
  %t123 = load ptr, ptr %v48, align 8
  %t124 = getelementptr inbounds i8, ptr %t123, i64 4
  %t125 = load i32, ptr %t124, align 4
  %t126 = sext i32 %t125 to i64
  %t127 = getelementptr inbounds i8, ptr %v48, i64 %t126
  %t128 = load i32, ptr %t127, align 4
  %t129 = add nsw i32 %t122, %t128
  %t130 = getelementptr inbounds i8, ptr %v48, i64 8
  %t131 = load i32, ptr %t130, align 4
  %t132 = add nsw i32 %t129, %t131
  store i32 %t132, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 48, i1 false)
  %t133 = call ptr @"??0B@@QEAA@XZ"(ptr %v49, i32 1)
  %t134 = getelementptr inbounds i8, ptr %v49, i64 24
  %t135 = call ptr @"??0B@@QEAA@XZ"(ptr %t134, i32 1)
  %t136 = load i32, ptr %v39, align 4
  %t137 = mul nsw i32 %t136, 31
  %t138 = sext i32 1 to i64
  %t139 = mul i64 %t138, 24
  %t140 = getelementptr inbounds i8, ptr %v49, i64 %t139
  %t141 = load ptr, ptr %t140, align 8
  %t142 = getelementptr inbounds i8, ptr %t141, i64 4
  %t143 = load i32, ptr %t142, align 4
  %t144 = sext i32 %t143 to i64
  %t145 = getelementptr inbounds i8, ptr %t140, i64 %t144
  %t146 = load i32, ptr %t145, align 4
  %t147 = add nsw i32 %t137, %t146
  %t148 = sext i32 1 to i64
  %t149 = mul i64 %t148, 24
  %t150 = getelementptr inbounds i8, ptr %v49, i64 %t149
  %t151 = getelementptr inbounds i8, ptr %t150, i64 8
  %t152 = load i32, ptr %t151, align 4
  %t153 = add nsw i32 %t147, %t152
  store i32 %t153, ptr %v39, align 4
  store i32 5, ptr %v50, align 4
  %t154 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 5, ptr %t154, align 4
  %t155 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 5, ptr %t155, align 4
  %t156 = getelementptr inbounds i8, ptr %v50, i64 12
  %t157 = call ptr @"??0Q@@QEAA@XZ"(ptr %t156)
  %t158 = getelementptr inbounds i8, ptr %t156, i64 8
  %t159 = call ptr @"??0Q@@QEAA@XZ"(ptr %t158)
  %t160 = getelementptr inbounds i8, ptr %v50, i64 32
  store ptr @"??_7P@@6B@", ptr %t160, align 8
  %t161 = getelementptr inbounds i8, ptr %t160, i64 16
  store ptr @"??_7P@@6B@", ptr %t161, align 8
  %t162 = load i32, ptr %v39, align 4
  %t163 = mul nsw i32 %t162, 31
  %t164 = sext i32 2 to i64
  %t165 = mul i64 %t164, 4
  %t166 = getelementptr inbounds i8, ptr %v50, i64 %t165
  %t167 = load i32, ptr %t166, align 4
  %t168 = add nsw i32 %t163, %t167
  %t169 = getelementptr inbounds i8, ptr %v50, i64 12
  %t170 = sext i32 1 to i64
  %t171 = mul i64 %t170, 8
  %t172 = getelementptr inbounds i8, ptr %t169, i64 %t171
  %t173 = load i32, ptr %t172, align 4
  %t174 = add nsw i32 %t168, %t173
  %t175 = getelementptr inbounds i8, ptr %v50, i64 32
  %t176 = sext i32 1 to i64
  %t177 = mul i64 %t176, 16
  %t178 = getelementptr inbounds i8, ptr %t175, i64 %t177
  %t179 = load ptr, ptr %t178, align 8
  %t180 = getelementptr inbounds ptr, ptr %t179, i64 0
  %t181 = load ptr, ptr %t180, align 8
  %t182 = call i32 %t181(ptr %t178)
  %t183 = add nsw i32 %t174, %t182
  store i32 %t183, ptr %v39, align 4
  %t184 = load i32, ptr %v39, align 4
  %t185 = mul nsw i32 %t184, 31
  %t186 = sext i32 1 to i64
  %t187 = mul i64 %t186, 4
  %t188 = getelementptr inbounds i8, ptr @"static.51.0", i64 %t187
  %t189 = load i32, ptr %t188, align 4
  %t190 = add nsw i32 %t185, %t189
  store i32 %t190, ptr %v39, align 4
  %t191 = load atomic i32, ptr @"static.52.1.guard" unordered, align 4
  %t192 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t193 = load i32, ptr %t192, align 4
  %t194 = icmp sgt i32 %t191, %t193
  br i1 %t194, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.52.1.guard")
  %t195 = load atomic i32, ptr @"static.52.1.guard" unordered, align 4
  %t196 = icmp eq i32 %t195, -1
  br i1 %t196, label %L8, label %L9
L8:
  %v52 = getelementptr inbounds i8, ptr @"static.52.1", i64 0
  store ptr @"??_7P@@6B@", ptr %v52, align 8
  %t197 = getelementptr inbounds i8, ptr %v52, i64 16
  store ptr @"??_7P@@6B@", ptr %t197, align 8
  call void @_Init_thread_footer(ptr @"static.52.1.guard")
  br label %L9
L9:
  %t198 = load i32, ptr %v39, align 4
  %t199 = mul nsw i32 %t198, 31
  %t200 = sext i32 1 to i64
  %t201 = mul i64 %t200, 16
  %t202 = getelementptr inbounds i8, ptr @"static.52.1", i64 %t201
  %t203 = load ptr, ptr %t202, align 8
  %t204 = getelementptr inbounds ptr, ptr %t203, i64 0
  %t205 = load ptr, ptr %t204, align 8
  %t206 = call i32 %t205(ptr %t202)
  %t207 = add nsw i32 %t199, %t206
  store i32 %t207, ptr %v39, align 4
  %t208 = load atomic i32, ptr @"static.53.2.guard" unordered, align 4
  %t209 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t210 = load i32, ptr %t209, align 4
  %t211 = icmp sgt i32 %t208, %t210
  br i1 %t211, label %L10, label %L12
L10:
  call void @_Init_thread_header(ptr @"static.53.2.guard")
  %t212 = load atomic i32, ptr @"static.53.2.guard" unordered, align 4
  %t213 = icmp eq i32 %t212, -1
  br i1 %t213, label %L11, label %L12
L11:
  %v53 = getelementptr inbounds i8, ptr @"static.53.2", i64 0
  %t214 = call ptr @"??0Q@@QEAA@XZ"(ptr %v53)
  %t215 = getelementptr inbounds i8, ptr %v53, i64 8
  %t216 = call ptr @"??0Q@@QEAA@XZ"(ptr %t215)
  call void @_Init_thread_footer(ptr @"static.53.2.guard")
  br label %L12
L12:
  %t217 = load i32, ptr %v39, align 4
  %t218 = mul nsw i32 %t217, 31
  %t219 = sext i32 1 to i64
  %t220 = mul i64 %t219, 8
  %t221 = getelementptr inbounds i8, ptr @"static.53.2", i64 %t220
  %t222 = load i32, ptr %t221, align 4
  %t223 = add nsw i32 %t218, %t222
  store i32 %t223, ptr %v39, align 4
  %t224 = load i32, ptr %v39, align 4
  ret i32 %t224
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  br label %L2
L2:
  ret ptr %this
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Q@@QEAA@XZ" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@P@@UEAAHXZ"], comdat, align 8

$"??_7P@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@P@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@P@@UEAAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.51.0" = internal global [12 x i8] c"\05\00\00\00\05\00\00\00\05\00\00\00", align 4

@"static.52.1" = internal global [32 x i8] zeroinitializer, align 16

@"static.52.1.guard" = internal global i32 0, align 4

@"static.53.2" = internal global [16 x i8] zeroinitializer, align 16

@"static.53.2.guard" = internal global i32 0, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

