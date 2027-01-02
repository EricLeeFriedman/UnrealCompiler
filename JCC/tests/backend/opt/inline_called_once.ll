; A function that one call is all there is of is copied there though it is large: nothing is written twice, for the object file has no function that nobody calls.
; gone: call void @large
target triple = "x86_64-pc-windows-msvc"
@sum = global i32 0
define internal void @large(i32 %n) {
  %a0 = load volatile i32, ptr @sum
  %b0 = xor i32 %a0, %n
  store volatile i32 %b0, ptr @sum
  %a3 = load volatile i32, ptr @sum
  %b3 = xor i32 %a3, %n
  store volatile i32 %b3, ptr @sum
  %a6 = load volatile i32, ptr @sum
  %b6 = xor i32 %a6, %n
  store volatile i32 %b6, ptr @sum
  %a9 = load volatile i32, ptr @sum
  %b9 = xor i32 %a9, %n
  store volatile i32 %b9, ptr @sum
  %a12 = load volatile i32, ptr @sum
  %b12 = xor i32 %a12, %n
  store volatile i32 %b12, ptr @sum
  %a15 = load volatile i32, ptr @sum
  %b15 = xor i32 %a15, %n
  store volatile i32 %b15, ptr @sum
  %a18 = load volatile i32, ptr @sum
  %b18 = xor i32 %a18, %n
  store volatile i32 %b18, ptr @sum
  %a21 = load volatile i32, ptr @sum
  %b21 = xor i32 %a21, %n
  store volatile i32 %b21, ptr @sum
  %a24 = load volatile i32, ptr @sum
  %b24 = xor i32 %a24, %n
  store volatile i32 %b24, ptr @sum
  %a27 = load volatile i32, ptr @sum
  %b27 = xor i32 %a27, %n
  store volatile i32 %b27, ptr @sum
  %a30 = load volatile i32, ptr @sum
  %b30 = xor i32 %a30, %n
  store volatile i32 %b30, ptr @sum
  %a33 = load volatile i32, ptr @sum
  %b33 = xor i32 %a33, %n
  store volatile i32 %b33, ptr @sum
  %a36 = load volatile i32, ptr @sum
  %b36 = xor i32 %a36, %n
  store volatile i32 %b36, ptr @sum
  %a39 = load volatile i32, ptr @sum
  %b39 = xor i32 %a39, %n
  store volatile i32 %b39, ptr @sum
  %a42 = load volatile i32, ptr @sum
  %b42 = xor i32 %a42, %n
  store volatile i32 %b42, ptr @sum
  %a45 = load volatile i32, ptr @sum
  %b45 = xor i32 %a45, %n
  store volatile i32 %b45, ptr @sum
  %a48 = load volatile i32, ptr @sum
  %b48 = xor i32 %a48, %n
  store volatile i32 %b48, ptr @sum
  %a51 = load volatile i32, ptr @sum
  %b51 = xor i32 %a51, %n
  store volatile i32 %b51, ptr @sum
  %a54 = load volatile i32, ptr @sum
  %b54 = xor i32 %a54, %n
  store volatile i32 %b54, ptr @sum
  %a57 = load volatile i32, ptr @sum
  %b57 = xor i32 %a57, %n
  store volatile i32 %b57, ptr @sum
  %a60 = load volatile i32, ptr @sum
  %b60 = xor i32 %a60, %n
  store volatile i32 %b60, ptr @sum
  %a63 = load volatile i32, ptr @sum
  %b63 = xor i32 %a63, %n
  store volatile i32 %b63, ptr @sum
  %a66 = load volatile i32, ptr @sum
  %b66 = xor i32 %a66, %n
  store volatile i32 %b66, ptr @sum
  %a69 = load volatile i32, ptr @sum
  %b69 = xor i32 %a69, %n
  store volatile i32 %b69, ptr @sum
  %a72 = load volatile i32, ptr @sum
  %b72 = xor i32 %a72, %n
  store volatile i32 %b72, ptr @sum
  %a75 = load volatile i32, ptr @sum
  %b75 = xor i32 %a75, %n
  store volatile i32 %b75, ptr @sum
  %a78 = load volatile i32, ptr @sum
  %b78 = xor i32 %a78, %n
  store volatile i32 %b78, ptr @sum
  %a81 = load volatile i32, ptr @sum
  %b81 = xor i32 %a81, %n
  store volatile i32 %b81, ptr @sum
  %a84 = load volatile i32, ptr @sum
  %b84 = xor i32 %a84, %n
  store volatile i32 %b84, ptr @sum
  %a87 = load volatile i32, ptr @sum
  %b87 = xor i32 %a87, %n
  store volatile i32 %b87, ptr @sum
  %a90 = load volatile i32, ptr @sum
  %b90 = xor i32 %a90, %n
  store volatile i32 %b90, ptr @sum
  %a93 = load volatile i32, ptr @sum
  %b93 = xor i32 %a93, %n
  store volatile i32 %b93, ptr @sum
  %a96 = load volatile i32, ptr @sum
  %b96 = xor i32 %a96, %n
  store volatile i32 %b96, ptr @sum
  %a99 = load volatile i32, ptr @sum
  %b99 = xor i32 %a99, %n
  store volatile i32 %b99, ptr @sum
  %a102 = load volatile i32, ptr @sum
  %b102 = xor i32 %a102, %n
  store volatile i32 %b102, ptr @sum
  %a105 = load volatile i32, ptr @sum
  %b105 = xor i32 %a105, %n
  store volatile i32 %b105, ptr @sum
  %a108 = load volatile i32, ptr @sum
  %b108 = xor i32 %a108, %n
  store volatile i32 %b108, ptr @sum
  %a111 = load volatile i32, ptr @sum
  %b111 = xor i32 %a111, %n
  store volatile i32 %b111, ptr @sum
  %a114 = load volatile i32, ptr @sum
  %b114 = xor i32 %a114, %n
  store volatile i32 %b114, ptr @sum
  %a117 = load volatile i32, ptr @sum
  %b117 = xor i32 %a117, %n
  store volatile i32 %b117, ptr @sum
  %a120 = load volatile i32, ptr @sum
  %b120 = xor i32 %a120, %n
  store volatile i32 %b120, ptr @sum
  %a123 = load volatile i32, ptr @sum
  %b123 = xor i32 %a123, %n
  store volatile i32 %b123, ptr @sum
  %a126 = load volatile i32, ptr @sum
  %b126 = xor i32 %a126, %n
  store volatile i32 %b126, ptr @sum
  %a129 = load volatile i32, ptr @sum
  %b129 = xor i32 %a129, %n
  store volatile i32 %b129, ptr @sum
  %a132 = load volatile i32, ptr @sum
  %b132 = xor i32 %a132, %n
  store volatile i32 %b132, ptr @sum
  %a135 = load volatile i32, ptr @sum
  %b135 = xor i32 %a135, %n
  store volatile i32 %b135, ptr @sum
  %a138 = load volatile i32, ptr @sum
  %b138 = xor i32 %a138, %n
  store volatile i32 %b138, ptr @sum
  %a141 = load volatile i32, ptr @sum
  %b141 = xor i32 %a141, %n
  store volatile i32 %b141, ptr @sum
  %a144 = load volatile i32, ptr @sum
  %b144 = xor i32 %a144, %n
  store volatile i32 %b144, ptr @sum
  %a147 = load volatile i32, ptr @sum
  %b147 = xor i32 %a147, %n
  store volatile i32 %b147, ptr @sum
  %a150 = load volatile i32, ptr @sum
  %b150 = xor i32 %a150, %n
  store volatile i32 %b150, ptr @sum
  %a153 = load volatile i32, ptr @sum
  %b153 = xor i32 %a153, %n
  store volatile i32 %b153, ptr @sum
  %a156 = load volatile i32, ptr @sum
  %b156 = xor i32 %a156, %n
  store volatile i32 %b156, ptr @sum
  %a159 = load volatile i32, ptr @sum
  %b159 = xor i32 %a159, %n
  store volatile i32 %b159, ptr @sum
  %a162 = load volatile i32, ptr @sum
  %b162 = xor i32 %a162, %n
  store volatile i32 %b162, ptr @sum
  %a165 = load volatile i32, ptr @sum
  %b165 = xor i32 %a165, %n
  store volatile i32 %b165, ptr @sum
  %a168 = load volatile i32, ptr @sum
  %b168 = xor i32 %a168, %n
  store volatile i32 %b168, ptr @sum
  %a171 = load volatile i32, ptr @sum
  %b171 = xor i32 %a171, %n
  store volatile i32 %b171, ptr @sum
  %a174 = load volatile i32, ptr @sum
  %b174 = xor i32 %a174, %n
  store volatile i32 %b174, ptr @sum
  %a177 = load volatile i32, ptr @sum
  %b177 = xor i32 %a177, %n
  store volatile i32 %b177, ptr @sum
  %a180 = load volatile i32, ptr @sum
  %b180 = xor i32 %a180, %n
  store volatile i32 %b180, ptr @sum
  %a183 = load volatile i32, ptr @sum
  %b183 = xor i32 %a183, %n
  store volatile i32 %b183, ptr @sum
  %a186 = load volatile i32, ptr @sum
  %b186 = xor i32 %a186, %n
  store volatile i32 %b186, ptr @sum
  %a189 = load volatile i32, ptr @sum
  %b189 = xor i32 %a189, %n
  store volatile i32 %b189, ptr @sum
  %a192 = load volatile i32, ptr @sum
  %b192 = xor i32 %a192, %n
  store volatile i32 %b192, ptr @sum
  %a195 = load volatile i32, ptr @sum
  %b195 = xor i32 %a195, %n
  store volatile i32 %b195, ptr @sum
  %a198 = load volatile i32, ptr @sum
  %b198 = xor i32 %a198, %n
  store volatile i32 %b198, ptr @sum
  %a201 = load volatile i32, ptr @sum
  %b201 = xor i32 %a201, %n
  store volatile i32 %b201, ptr @sum
  %a204 = load volatile i32, ptr @sum
  %b204 = xor i32 %a204, %n
  store volatile i32 %b204, ptr @sum
  %a207 = load volatile i32, ptr @sum
  %b207 = xor i32 %a207, %n
  store volatile i32 %b207, ptr @sum
  %a210 = load volatile i32, ptr @sum
  %b210 = xor i32 %a210, %n
  store volatile i32 %b210, ptr @sum
  %a213 = load volatile i32, ptr @sum
  %b213 = xor i32 %a213, %n
  store volatile i32 %b213, ptr @sum
  %a216 = load volatile i32, ptr @sum
  %b216 = xor i32 %a216, %n
  store volatile i32 %b216, ptr @sum
  %a219 = load volatile i32, ptr @sum
  %b219 = xor i32 %a219, %n
  store volatile i32 %b219, ptr @sum
  %a222 = load volatile i32, ptr @sum
  %b222 = xor i32 %a222, %n
  store volatile i32 %b222, ptr @sum
  %a225 = load volatile i32, ptr @sum
  %b225 = xor i32 %a225, %n
  store volatile i32 %b225, ptr @sum
  %a228 = load volatile i32, ptr @sum
  %b228 = xor i32 %a228, %n
  store volatile i32 %b228, ptr @sum
  %a231 = load volatile i32, ptr @sum
  %b231 = xor i32 %a231, %n
  store volatile i32 %b231, ptr @sum
  %a234 = load volatile i32, ptr @sum
  %b234 = xor i32 %a234, %n
  store volatile i32 %b234, ptr @sum
  %a237 = load volatile i32, ptr @sum
  %b237 = xor i32 %a237, %n
  store volatile i32 %b237, ptr @sum
  %a240 = load volatile i32, ptr @sum
  %b240 = xor i32 %a240, %n
  store volatile i32 %b240, ptr @sum
  %a243 = load volatile i32, ptr @sum
  %b243 = xor i32 %a243, %n
  store volatile i32 %b243, ptr @sum
  %a246 = load volatile i32, ptr @sum
  %b246 = xor i32 %a246, %n
  store volatile i32 %b246, ptr @sum
  %a249 = load volatile i32, ptr @sum
  %b249 = xor i32 %a249, %n
  store volatile i32 %b249, ptr @sum
  %a252 = load volatile i32, ptr @sum
  %b252 = xor i32 %a252, %n
  store volatile i32 %b252, ptr @sum
  %a255 = load volatile i32, ptr @sum
  %b255 = xor i32 %a255, %n
  store volatile i32 %b255, ptr @sum
  %a258 = load volatile i32, ptr @sum
  %b258 = xor i32 %a258, %n
  store volatile i32 %b258, ptr @sum
  %a261 = load volatile i32, ptr @sum
  %b261 = xor i32 %a261, %n
  store volatile i32 %b261, ptr @sum
  %a264 = load volatile i32, ptr @sum
  %b264 = xor i32 %a264, %n
  store volatile i32 %b264, ptr @sum
  %a267 = load volatile i32, ptr @sum
  %b267 = xor i32 %a267, %n
  store volatile i32 %b267, ptr @sum
  %a270 = load volatile i32, ptr @sum
  %b270 = xor i32 %a270, %n
  store volatile i32 %b270, ptr @sum
  %a273 = load volatile i32, ptr @sum
  %b273 = xor i32 %a273, %n
  store volatile i32 %b273, ptr @sum
  %a276 = load volatile i32, ptr @sum
  %b276 = xor i32 %a276, %n
  store volatile i32 %b276, ptr @sum
  %a279 = load volatile i32, ptr @sum
  %b279 = xor i32 %a279, %n
  store volatile i32 %b279, ptr @sum
  %a282 = load volatile i32, ptr @sum
  %b282 = xor i32 %a282, %n
  store volatile i32 %b282, ptr @sum
  %a285 = load volatile i32, ptr @sum
  %b285 = xor i32 %a285, %n
  store volatile i32 %b285, ptr @sum
  %a288 = load volatile i32, ptr @sum
  %b288 = xor i32 %a288, %n
  store volatile i32 %b288, ptr @sum
  %a291 = load volatile i32, ptr @sum
  %b291 = xor i32 %a291, %n
  store volatile i32 %b291, ptr @sum
  %a294 = load volatile i32, ptr @sum
  %b294 = xor i32 %a294, %n
  store volatile i32 %b294, ptr @sum
  %a297 = load volatile i32, ptr @sum
  %b297 = xor i32 %a297, %n
  store volatile i32 %b297, ptr @sum
  %a300 = load volatile i32, ptr @sum
  %b300 = xor i32 %a300, %n
  store volatile i32 %b300, ptr @sum
  %a303 = load volatile i32, ptr @sum
  %b303 = xor i32 %a303, %n
  store volatile i32 %b303, ptr @sum
  %a306 = load volatile i32, ptr @sum
  %b306 = xor i32 %a306, %n
  store volatile i32 %b306, ptr @sum
  %a309 = load volatile i32, ptr @sum
  %b309 = xor i32 %a309, %n
  store volatile i32 %b309, ptr @sum
  %a312 = load volatile i32, ptr @sum
  %b312 = xor i32 %a312, %n
  store volatile i32 %b312, ptr @sum
  %a315 = load volatile i32, ptr @sum
  %b315 = xor i32 %a315, %n
  store volatile i32 %b315, ptr @sum
  %a318 = load volatile i32, ptr @sum
  %b318 = xor i32 %a318, %n
  store volatile i32 %b318, ptr @sum
  %a321 = load volatile i32, ptr @sum
  %b321 = xor i32 %a321, %n
  store volatile i32 %b321, ptr @sum
  %a324 = load volatile i32, ptr @sum
  %b324 = xor i32 %a324, %n
  store volatile i32 %b324, ptr @sum
  %a327 = load volatile i32, ptr @sum
  %b327 = xor i32 %a327, %n
  store volatile i32 %b327, ptr @sum
  %a330 = load volatile i32, ptr @sum
  %b330 = xor i32 %a330, %n
  store volatile i32 %b330, ptr @sum
  %a333 = load volatile i32, ptr @sum
  %b333 = xor i32 %a333, %n
  store volatile i32 %b333, ptr @sum
  %a336 = load volatile i32, ptr @sum
  %b336 = xor i32 %a336, %n
  store volatile i32 %b336, ptr @sum
  %a339 = load volatile i32, ptr @sum
  %b339 = xor i32 %a339, %n
  store volatile i32 %b339, ptr @sum
  %a342 = load volatile i32, ptr @sum
  %b342 = xor i32 %a342, %n
  store volatile i32 %b342, ptr @sum
  %a345 = load volatile i32, ptr @sum
  %b345 = xor i32 %a345, %n
  store volatile i32 %b345, ptr @sum
  %a348 = load volatile i32, ptr @sum
  %b348 = xor i32 %a348, %n
  store volatile i32 %b348, ptr @sum
  %a351 = load volatile i32, ptr @sum
  %b351 = xor i32 %a351, %n
  store volatile i32 %b351, ptr @sum
  %a354 = load volatile i32, ptr @sum
  %b354 = xor i32 %a354, %n
  store volatile i32 %b354, ptr @sum
  %a357 = load volatile i32, ptr @sum
  %b357 = xor i32 %a357, %n
  store volatile i32 %b357, ptr @sum
  %a360 = load volatile i32, ptr @sum
  %b360 = xor i32 %a360, %n
  store volatile i32 %b360, ptr @sum
  %a363 = load volatile i32, ptr @sum
  %b363 = xor i32 %a363, %n
  store volatile i32 %b363, ptr @sum
  %a366 = load volatile i32, ptr @sum
  %b366 = xor i32 %a366, %n
  store volatile i32 %b366, ptr @sum
  %a369 = load volatile i32, ptr @sum
  %b369 = xor i32 %a369, %n
  store volatile i32 %b369, ptr @sum
  %a372 = load volatile i32, ptr @sum
  %b372 = xor i32 %a372, %n
  store volatile i32 %b372, ptr @sum
  %a375 = load volatile i32, ptr @sum
  %b375 = xor i32 %a375, %n
  store volatile i32 %b375, ptr @sum
  %a378 = load volatile i32, ptr @sum
  %b378 = xor i32 %a378, %n
  store volatile i32 %b378, ptr @sum
  %a381 = load volatile i32, ptr @sum
  %b381 = xor i32 %a381, %n
  store volatile i32 %b381, ptr @sum
  %a384 = load volatile i32, ptr @sum
  %b384 = xor i32 %a384, %n
  store volatile i32 %b384, ptr @sum
  %a387 = load volatile i32, ptr @sum
  %b387 = xor i32 %a387, %n
  store volatile i32 %b387, ptr @sum
  %a390 = load volatile i32, ptr @sum
  %b390 = xor i32 %a390, %n
  store volatile i32 %b390, ptr @sum
  %a393 = load volatile i32, ptr @sum
  %b393 = xor i32 %a393, %n
  store volatile i32 %b393, ptr @sum
  %a396 = load volatile i32, ptr @sum
  %b396 = xor i32 %a396, %n
  store volatile i32 %b396, ptr @sum
  %a399 = load volatile i32, ptr @sum
  %b399 = xor i32 %a399, %n
  store volatile i32 %b399, ptr @sum
  %a402 = load volatile i32, ptr @sum
  %b402 = xor i32 %a402, %n
  store volatile i32 %b402, ptr @sum
  %a405 = load volatile i32, ptr @sum
  %b405 = xor i32 %a405, %n
  store volatile i32 %b405, ptr @sum
  %a408 = load volatile i32, ptr @sum
  %b408 = xor i32 %a408, %n
  store volatile i32 %b408, ptr @sum
  %a411 = load volatile i32, ptr @sum
  %b411 = xor i32 %a411, %n
  store volatile i32 %b411, ptr @sum
  %a414 = load volatile i32, ptr @sum
  %b414 = xor i32 %a414, %n
  store volatile i32 %b414, ptr @sum
  %a417 = load volatile i32, ptr @sum
  %b417 = xor i32 %a417, %n
  store volatile i32 %b417, ptr @sum
  %a420 = load volatile i32, ptr @sum
  %b420 = xor i32 %a420, %n
  store volatile i32 %b420, ptr @sum
  %a423 = load volatile i32, ptr @sum
  %b423 = xor i32 %a423, %n
  store volatile i32 %b423, ptr @sum
  %a426 = load volatile i32, ptr @sum
  %b426 = xor i32 %a426, %n
  store volatile i32 %b426, ptr @sum
  %a429 = load volatile i32, ptr @sum
  %b429 = xor i32 %a429, %n
  store volatile i32 %b429, ptr @sum
  ret void
}
define i32 @main() {
  call void @large(i32 7)
  %s = load volatile i32, ptr @sum
  ret i32 %s
}
