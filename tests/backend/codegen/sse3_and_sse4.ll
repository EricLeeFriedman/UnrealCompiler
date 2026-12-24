; not interpreted: the interpreter does not do these
; Instructions of SSE3, SSE4.1 and SSE4.2: sums and differences of neighbours, the smallest of eight, a checksum.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"



define dso_local noundef i32 @"?floats@@YAHT__m128@@0@Z"(<4 x float> noundef %v1, <4 x float> noundef %v2) #0 {
b0:
  %v3 = call <4 x float> @llvm.x86.sse3.hadd.ps(<4 x float> %v1, <4 x float> %v2)
  %v4 = fcmp oeq <4 x float> %v3, <float 0x4008000000000000, float 0x401C000000000000, float 0x403E000000000000, float 0x4051800000000000>
  %v5 = sext <4 x i1> %v4 to <4 x i32>
  %v6 = bitcast <4 x i32> %v5 to <4 x float>
  %v7 = call i32 @llvm.x86.sse.movmsk.ps(<4 x float> %v6)
  %v8 = icmp eq i32 %v7, 15
  br i1 %v8, label %b1, label %b4
b1:
  %v10 = call <4 x float> @llvm.x86.sse3.hsub.ps(<4 x float> %v1, <4 x float> %v2)
  %v11 = fcmp oeq <4 x float> %v10, <float 0xBFF0000000000000, float 0xBFF0000000000000, float 0xC024000000000000, float 0xC024000000000000>
  %v12 = sext <4 x i1> %v11 to <4 x i32>
  %v13 = bitcast <4 x i32> %v12 to <4 x float>
  %v14 = call i32 @llvm.x86.sse.movmsk.ps(<4 x float> %v13)
  %v15 = icmp eq i32 %v14, 15
  br i1 %v15, label %b2, label %b3
b2:
  %v17 = call <4 x float> @llvm.x86.sse3.addsub.ps(<4 x float> %v1, <4 x float> %v2)
  %v18 = fcmp oeq <4 x float> %v17, <float 0xC022000000000000, float 0x4036000000000000, float 0xC03B000000000000, float 0x4046000000000000>
  %v19 = sext <4 x i1> %v18 to <4 x i32>
  %v20 = bitcast <4 x i32> %v19 to <4 x float>
  %v21 = call i32 @llvm.x86.sse.movmsk.ps(<4 x float> %v20)
  %v22 = icmp eq i32 %v21, 15
  %v23 = select i1 %v22, i32 0, i32 3
  br label %b5
b3:
  br label %b5
b4:
  br label %b5
b5:
  %v27 = phi i32 [ %v23, %b2 ], [ 2, %b3 ], [ 1, %b4 ]
  ret i32 %v27
}

define dso_local noundef i32 @"?doubles@@YAHU__m128d@@0T__m128@@@Z"(<2 x double> noundef %v1, <2 x double> noundef %v2, <4 x float> noundef %v3) #0 {
b0:
  %v4 = call <2 x double> @llvm.x86.sse3.hadd.pd(<2 x double> %v1, <2 x double> %v2)
  %v5 = fcmp oeq <2 x double> %v4, <double 0x4008000000000000, double 0x403E000000000000>
  %v6 = sext <2 x i1> %v5 to <2 x i64>
  %v7 = bitcast <2 x i64> %v6 to <2 x double>
  %v8 = call i32 @llvm.x86.sse2.movmsk.pd(<2 x double> %v7)
  %v9 = icmp eq i32 %v8, 3
  br i1 %v9, label %b1, label %b6
b1:
  %v11 = call <2 x double> @llvm.x86.sse3.hsub.pd(<2 x double> %v1, <2 x double> %v2)
  %v12 = fcmp oeq <2 x double> %v11, <double 0xBFF0000000000000, double 0xC024000000000000>
  %v13 = sext <2 x i1> %v12 to <2 x i64>
  %v14 = bitcast <2 x i64> %v13 to <2 x double>
  %v15 = call i32 @llvm.x86.sse2.movmsk.pd(<2 x double> %v14)
  %v16 = icmp eq i32 %v15, 3
  br i1 %v16, label %b2, label %b5
b2:
  %v18 = call <2 x double> @llvm.x86.sse3.addsub.pd(<2 x double> %v1, <2 x double> %v2)
  %v19 = fcmp oeq <2 x double> %v18, <double 0xC022000000000000, double 0x4036000000000000>
  %v20 = sext <2 x i1> %v19 to <2 x i64>
  %v21 = bitcast <2 x i64> %v20 to <2 x double>
  %v22 = call i32 @llvm.x86.sse2.movmsk.pd(<2 x double> %v21)
  %v23 = icmp eq i32 %v22, 3
  br i1 %v23, label %b3, label %b4
b3:
  %v25 = call <4 x float> @llvm.x86.sse2.cvtsd2ss(<4 x float> %v3, <2 x double> %v2)
  %v26 = fcmp oeq <4 x float> %v25, <float 0x4024000000000000, float 0x4000000000000000, float 0x4008000000000000, float 0x4010000000000000>
  %v27 = sext <4 x i1> %v26 to <4 x i32>
  %v28 = bitcast <4 x i32> %v27 to <4 x float>
  %v29 = call i32 @llvm.x86.sse.movmsk.ps(<4 x float> %v28)
  %v30 = icmp eq i32 %v29, 15
  %v31 = select i1 %v30, i32 0, i32 7
  br label %b7
b4:
  br label %b7
b5:
  br label %b7
b6:
  br label %b7
b7:
  %v36 = phi i32 [ %v31, %b3 ], [ 6, %b4 ], [ 5, %b5 ], [ 4, %b6 ]
  ret i32 %v36
}

define dso_local noundef i32 @"?smallest@@YAHT__m128i@@@Z"(<2 x i64> noundef %v1) #0 {
b0:
  %v2 = bitcast <2 x i64> %v1 to <8 x i16>
  %v3 = call <8 x i16> @llvm.x86.sse41.phminposuw(<8 x i16> %v2)
  %v4 = bitcast <8 x i16> %v3 to <4 x i32>
  %v5 = extractelement <4 x i32> %v4, i32 0
  ret i32 %v5
}

define dso_local noundef i32 @"?crc@@YAIIG@Z"(i32 noundef %v1, i16 noundef %v2) #3 {
b0:
  %v3 = call i32 @llvm.x86.sse42.crc32.32.16(i32 %v1, i16 %v2)
  ret i32 %v3
}

define dso_local noundef i32 @main() #1 {
b0:
  %v1 = call noundef i32 @"?floats@@YAHT__m128@@0@Z"(<4 x float> noundef <float 0x3FF0000000000000, float 0x4000000000000000, float 0x4008000000000000, float 0x4010000000000000>, <4 x float> noundef <float 0x4024000000000000, float 0x4034000000000000, float 0x403E000000000000, float 0x4044000000000000>) #8
  %v2 = icmp ne i32 %v1, 0
  br i1 %v2, label %b1, label %b2
b1:
  br label %b7
b2:
  %v5 = call noundef i32 @"?doubles@@YAHU__m128d@@0T__m128@@@Z"(<2 x double> noundef <double 0x3FF0000000000000, double 0x4000000000000000>, <2 x double> noundef <double 0x4024000000000000, double 0x4034000000000000>, <4 x float> noundef <float 0x3FF0000000000000, float 0x4000000000000000, float 0x4008000000000000, float 0x4010000000000000>) #8
  %v6 = icmp ne i32 %v5, 0
  br i1 %v6, label %b3, label %b4
b3:
  br label %b7
b4:
  %v9 = call noundef i32 @"?smallest@@YAHT__m128i@@@Z"(<2 x i64> noundef <i64 19984719103918980, i64 112592138172498520>) #8
  %v10 = icmp ne i32 %v9, 196678
  br i1 %v10, label %b5, label %b6
b5:
  br label %b7
b6:
  %v13 = call i32 @llvm.x86.sse42.crc32.32.8(i32 77, i8 52)
  %v14 = call i32 @llvm.x86.sse42.crc32.32.8(i32 %v13, i8 18)
  %v15 = call noundef i32 @"?crc@@YAIIG@Z"(i32 noundef 77, i16 noundef 4660) #8
  %v16 = icmp eq i32 %v15, %v14
  %v17 = select i1 %v16, i32 0, i32 9
  br label %b7
b7:
  %v19 = phi i32 [ %v1, %b1 ], [ %v5, %b3 ], [ 8, %b5 ], [ %v17, %b6 ]
  ret i32 %v19
}

declare <2 x double> @"?_mm_addsub_pd@@YA?AU__m128d@@U1@0@Z"(<2 x double>, <2 x double>) #2 
declare <4 x float> @"?_mm_addsub_ps@@YA?AT__m128@@T1@0@Z"(<4 x float>, <4 x float>) #2 
declare <2 x double> @"?_mm_cmpeq_pd@@YA?AU__m128d@@U1@0@Z"(<2 x double>, <2 x double>) #2 
declare <4 x float> @"?_mm_cmpeq_ps@@YA?AT__m128@@T1@0@Z"(<4 x float>, <4 x float>) #2 
declare i32 @"?_mm_crc32_u16@@YAIIG@Z"(i32, i16) #4 
declare i32 @"?_mm_crc32_u8@@YAIIE@Z"(i32, i8) #4 
declare <4 x float> @"?_mm_cvtsd_ss@@YA?AT__m128@@T1@U__m128d@@@Z"(<4 x float>, <2 x double>) #2 
declare i32 @"?_mm_cvtsi128_si32@@YAHT__m128i@@@Z"(<2 x i64>) #2 
declare <2 x double> @"?_mm_hadd_pd@@YA?AU__m128d@@U1@0@Z"(<2 x double>, <2 x double>) #2 
declare <4 x float> @"?_mm_hadd_ps@@YA?AT__m128@@T1@0@Z"(<4 x float>, <4 x float>) #2 
declare <2 x double> @"?_mm_hsub_pd@@YA?AU__m128d@@U1@0@Z"(<2 x double>, <2 x double>) #2 
declare <4 x float> @"?_mm_hsub_ps@@YA?AT__m128@@T1@0@Z"(<4 x float>, <4 x float>) #2 
declare <2 x i64> @"?_mm_minpos_epu16@@YA?AT__m128i@@T1@@Z"(<2 x i64>) #2 
declare i32 @"?_mm_movemask_pd@@YAHU__m128d@@@Z"(<2 x double>) #2 
declare i32 @"?_mm_movemask_ps@@YAHT__m128@@@Z"(<4 x float>) #2 
declare <2 x i64> @"?_mm_set_epi16@@YA?AT__m128i@@FFFFFFFF@Z"(i16, i16, i16, i16, i16, i16, i16, i16) #2 
declare <2 x i64> @"?_mm_setr_epi16@@YA?AT__m128i@@FFFFFFFF@Z"(i16, i16, i16, i16, i16, i16, i16, i16) #6 
declare <2 x double> @"?_mm_setr_pd@@YA?AU__m128d@@NN@Z"(double, double) #2 
declare <4 x float> @"?_mm_setr_ps@@YA?AT__m128@@MMMM@Z"(float, float, float, float) #2 
declare i1 @"?same@@YA_NT__m128@@MMMM@Z"(<4 x float>, float, float, float, float) #1 
declare i1 @"?same@@YA_NU__m128d@@NN@Z"(<2 x double>, double, double) #1 
declare void @llvm.lifetime.end.p0(i64, ptr) #5 
declare void @llvm.lifetime.start.p0(i64, ptr) #5 
declare i32 @llvm.x86.sse.movmsk.ps(<4 x float>) #7 
declare <4 x float> @llvm.x86.sse2.cvtsd2ss(<4 x float>, <2 x double>) #7 
declare i32 @llvm.x86.sse2.movmsk.pd(<2 x double>) #7 
declare <2 x double> @llvm.x86.sse3.addsub.pd(<2 x double>, <2 x double>) #7 
declare <4 x float> @llvm.x86.sse3.addsub.ps(<4 x float>, <4 x float>) #7 
declare <2 x double> @llvm.x86.sse3.hadd.pd(<2 x double>, <2 x double>) #7 
declare <4 x float> @llvm.x86.sse3.hadd.ps(<4 x float>, <4 x float>) #7 
declare <2 x double> @llvm.x86.sse3.hsub.pd(<2 x double>, <2 x double>) #7 
declare <4 x float> @llvm.x86.sse3.hsub.ps(<4 x float>, <4 x float>) #7 
declare <8 x i16> @llvm.x86.sse41.phminposuw(<8 x i16>) #7 
declare i32 @llvm.x86.sse42.crc32.32.16(i32, i16) #7 
declare i32 @llvm.x86.sse42.crc32.32.8(i32, i8) #7 

attributes #0 = { mustprogress noinline "min-legal-vector-width"="128" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress "min-legal-vector-width"="128" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #2 = { alwaysinline mustprogress nounwind "min-legal-vector-width"="128" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #4 = { alwaysinline mustprogress nounwind "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { alwaysinline mustprogress "min-legal-vector-width"="128" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #8 = { nobuiltin "no-builtins" }
attributes #9 = { nounwind }
!llvm.linker.options = !{}
!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}
!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 1, !"MaxTLSAlign", i32 65536}
!3 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
