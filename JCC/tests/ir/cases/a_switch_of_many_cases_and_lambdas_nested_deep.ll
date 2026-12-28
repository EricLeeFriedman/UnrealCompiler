target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?big_switch@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  switch i32 %t0, label %L262 [
    i32 0, label %L2
    i32 3, label %L3
    i32 6, label %L4
    i32 9, label %L5
    i32 12, label %L6
    i32 15, label %L7
    i32 18, label %L8
    i32 21, label %L9
    i32 24, label %L10
    i32 27, label %L11
    i32 30, label %L12
    i32 33, label %L13
    i32 36, label %L14
    i32 39, label %L15
    i32 42, label %L16
    i32 45, label %L17
    i32 48, label %L18
    i32 51, label %L19
    i32 54, label %L20
    i32 57, label %L21
    i32 60, label %L22
    i32 63, label %L23
    i32 66, label %L24
    i32 69, label %L25
    i32 72, label %L26
    i32 75, label %L27
    i32 78, label %L28
    i32 81, label %L29
    i32 84, label %L30
    i32 87, label %L31
    i32 90, label %L32
    i32 93, label %L33
    i32 96, label %L34
    i32 99, label %L35
    i32 102, label %L36
    i32 105, label %L37
    i32 108, label %L38
    i32 111, label %L39
    i32 114, label %L40
    i32 117, label %L41
    i32 120, label %L42
    i32 123, label %L43
    i32 126, label %L44
    i32 129, label %L45
    i32 132, label %L46
    i32 135, label %L47
    i32 138, label %L48
    i32 141, label %L49
    i32 144, label %L50
    i32 147, label %L51
    i32 150, label %L52
    i32 153, label %L53
    i32 156, label %L54
    i32 159, label %L55
    i32 162, label %L56
    i32 165, label %L57
    i32 168, label %L58
    i32 171, label %L59
    i32 174, label %L60
    i32 177, label %L61
    i32 180, label %L62
    i32 183, label %L63
    i32 186, label %L64
    i32 189, label %L65
    i32 192, label %L66
    i32 195, label %L67
    i32 198, label %L68
    i32 201, label %L69
    i32 204, label %L70
    i32 207, label %L71
    i32 210, label %L72
    i32 213, label %L73
    i32 216, label %L74
    i32 219, label %L75
    i32 222, label %L76
    i32 225, label %L77
    i32 228, label %L78
    i32 231, label %L79
    i32 234, label %L80
    i32 237, label %L81
    i32 240, label %L82
    i32 243, label %L83
    i32 246, label %L84
    i32 249, label %L85
    i32 252, label %L86
    i32 255, label %L87
    i32 258, label %L88
    i32 261, label %L89
    i32 264, label %L90
    i32 267, label %L91
    i32 270, label %L92
    i32 273, label %L93
    i32 276, label %L94
    i32 279, label %L95
    i32 282, label %L96
    i32 285, label %L97
    i32 288, label %L98
    i32 291, label %L99
    i32 294, label %L100
    i32 297, label %L101
    i32 300, label %L102
    i32 303, label %L103
    i32 306, label %L104
    i32 309, label %L105
    i32 312, label %L106
    i32 315, label %L107
    i32 318, label %L108
    i32 321, label %L109
    i32 324, label %L110
    i32 327, label %L111
    i32 330, label %L112
    i32 333, label %L113
    i32 336, label %L114
    i32 339, label %L115
    i32 342, label %L116
    i32 345, label %L117
    i32 348, label %L118
    i32 351, label %L119
    i32 354, label %L120
    i32 357, label %L121
    i32 360, label %L122
    i32 363, label %L123
    i32 366, label %L124
    i32 369, label %L125
    i32 372, label %L126
    i32 375, label %L127
    i32 378, label %L128
    i32 381, label %L129
    i32 384, label %L130
    i32 387, label %L131
    i32 390, label %L132
    i32 393, label %L133
    i32 396, label %L134
    i32 399, label %L135
    i32 402, label %L136
    i32 405, label %L137
    i32 408, label %L138
    i32 411, label %L139
    i32 414, label %L140
    i32 417, label %L141
    i32 420, label %L142
    i32 423, label %L143
    i32 426, label %L144
    i32 429, label %L145
    i32 432, label %L146
    i32 435, label %L147
    i32 438, label %L148
    i32 441, label %L149
    i32 444, label %L150
    i32 447, label %L151
    i32 450, label %L152
    i32 453, label %L153
    i32 456, label %L154
    i32 459, label %L155
    i32 462, label %L156
    i32 465, label %L157
    i32 468, label %L158
    i32 471, label %L159
    i32 474, label %L160
    i32 477, label %L161
    i32 480, label %L162
    i32 483, label %L163
    i32 486, label %L164
    i32 489, label %L165
    i32 492, label %L166
    i32 495, label %L167
    i32 498, label %L168
    i32 501, label %L169
    i32 504, label %L170
    i32 507, label %L171
    i32 510, label %L172
    i32 513, label %L173
    i32 516, label %L174
    i32 519, label %L175
    i32 522, label %L176
    i32 525, label %L177
    i32 528, label %L178
    i32 531, label %L179
    i32 534, label %L180
    i32 537, label %L181
    i32 540, label %L182
    i32 543, label %L183
    i32 546, label %L184
    i32 549, label %L185
    i32 552, label %L186
    i32 555, label %L187
    i32 558, label %L188
    i32 561, label %L189
    i32 564, label %L190
    i32 567, label %L191
    i32 570, label %L192
    i32 573, label %L193
    i32 576, label %L194
    i32 579, label %L195
    i32 582, label %L196
    i32 585, label %L197
    i32 588, label %L198
    i32 591, label %L199
    i32 594, label %L200
    i32 597, label %L201
    i32 600, label %L202
    i32 603, label %L203
    i32 606, label %L204
    i32 609, label %L205
    i32 612, label %L206
    i32 615, label %L207
    i32 618, label %L208
    i32 621, label %L209
    i32 624, label %L210
    i32 627, label %L211
    i32 630, label %L212
    i32 633, label %L213
    i32 636, label %L214
    i32 639, label %L215
    i32 642, label %L216
    i32 645, label %L217
    i32 648, label %L218
    i32 651, label %L219
    i32 654, label %L220
    i32 657, label %L221
    i32 660, label %L222
    i32 663, label %L223
    i32 666, label %L224
    i32 669, label %L225
    i32 672, label %L226
    i32 675, label %L227
    i32 678, label %L228
    i32 681, label %L229
    i32 684, label %L230
    i32 687, label %L231
    i32 690, label %L232
    i32 693, label %L233
    i32 696, label %L234
    i32 699, label %L235
    i32 702, label %L236
    i32 705, label %L237
    i32 708, label %L238
    i32 711, label %L239
    i32 714, label %L240
    i32 717, label %L241
    i32 720, label %L242
    i32 723, label %L243
    i32 726, label %L244
    i32 729, label %L245
    i32 732, label %L246
    i32 735, label %L247
    i32 738, label %L248
    i32 741, label %L249
    i32 744, label %L250
    i32 747, label %L251
    i32 750, label %L252
    i32 753, label %L253
    i32 756, label %L254
    i32 759, label %L255
    i32 762, label %L256
    i32 765, label %L257
    i32 768, label %L258
    i32 771, label %L259
    i32 774, label %L260
    i32 777, label %L261
  ]
L2:
  ret i32 0
L3:
  ret i32 1
L4:
  ret i32 2
L5:
  ret i32 3
L6:
  ret i32 4
L7:
  ret i32 5
L8:
  ret i32 6
L9:
  ret i32 7
L10:
  ret i32 8
L11:
  ret i32 9
L12:
  ret i32 10
L13:
  ret i32 0
L14:
  ret i32 1
L15:
  ret i32 2
L16:
  ret i32 3
L17:
  ret i32 4
L18:
  ret i32 5
L19:
  ret i32 6
L20:
  ret i32 7
L21:
  ret i32 8
L22:
  ret i32 9
L23:
  ret i32 10
L24:
  ret i32 0
L25:
  ret i32 1
L26:
  ret i32 2
L27:
  ret i32 3
L28:
  ret i32 4
L29:
  ret i32 5
L30:
  ret i32 6
L31:
  ret i32 7
L32:
  ret i32 8
L33:
  ret i32 9
L34:
  ret i32 10
L35:
  ret i32 0
L36:
  ret i32 1
L37:
  ret i32 2
L38:
  ret i32 3
L39:
  ret i32 4
L40:
  ret i32 5
L41:
  ret i32 6
L42:
  ret i32 7
L43:
  ret i32 8
L44:
  ret i32 9
L45:
  ret i32 10
L46:
  ret i32 0
L47:
  ret i32 1
L48:
  ret i32 2
L49:
  ret i32 3
L50:
  ret i32 4
L51:
  ret i32 5
L52:
  ret i32 6
L53:
  ret i32 7
L54:
  ret i32 8
L55:
  ret i32 9
L56:
  ret i32 10
L57:
  ret i32 0
L58:
  ret i32 1
L59:
  ret i32 2
L60:
  ret i32 3
L61:
  ret i32 4
L62:
  ret i32 5
L63:
  ret i32 6
L64:
  ret i32 7
L65:
  ret i32 8
L66:
  ret i32 9
L67:
  ret i32 10
L68:
  ret i32 0
L69:
  ret i32 1
L70:
  ret i32 2
L71:
  ret i32 3
L72:
  ret i32 4
L73:
  ret i32 5
L74:
  ret i32 6
L75:
  ret i32 7
L76:
  ret i32 8
L77:
  ret i32 9
L78:
  ret i32 10
L79:
  ret i32 0
L80:
  ret i32 1
L81:
  ret i32 2
L82:
  ret i32 3
L83:
  ret i32 4
L84:
  ret i32 5
L85:
  ret i32 6
L86:
  ret i32 7
L87:
  ret i32 8
L88:
  ret i32 9
L89:
  ret i32 10
L90:
  ret i32 0
L91:
  ret i32 1
L92:
  ret i32 2
L93:
  ret i32 3
L94:
  ret i32 4
L95:
  ret i32 5
L96:
  ret i32 6
L97:
  ret i32 7
L98:
  ret i32 8
L99:
  ret i32 9
L100:
  ret i32 10
L101:
  ret i32 0
L102:
  ret i32 1
L103:
  ret i32 2
L104:
  ret i32 3
L105:
  ret i32 4
L106:
  ret i32 5
L107:
  ret i32 6
L108:
  ret i32 7
L109:
  ret i32 8
L110:
  ret i32 9
L111:
  ret i32 10
L112:
  ret i32 0
L113:
  ret i32 1
L114:
  ret i32 2
L115:
  ret i32 3
L116:
  ret i32 4
L117:
  ret i32 5
L118:
  ret i32 6
L119:
  ret i32 7
L120:
  ret i32 8
L121:
  ret i32 9
L122:
  ret i32 10
L123:
  ret i32 0
L124:
  ret i32 1
L125:
  ret i32 2
L126:
  ret i32 3
L127:
  ret i32 4
L128:
  ret i32 5
L129:
  ret i32 6
L130:
  ret i32 7
L131:
  ret i32 8
L132:
  ret i32 9
L133:
  ret i32 10
L134:
  ret i32 0
L135:
  ret i32 1
L136:
  ret i32 2
L137:
  ret i32 3
L138:
  ret i32 4
L139:
  ret i32 5
L140:
  ret i32 6
L141:
  ret i32 7
L142:
  ret i32 8
L143:
  ret i32 9
L144:
  ret i32 10
L145:
  ret i32 0
L146:
  ret i32 1
L147:
  ret i32 2
L148:
  ret i32 3
L149:
  ret i32 4
L150:
  ret i32 5
L151:
  ret i32 6
L152:
  ret i32 7
L153:
  ret i32 8
L154:
  ret i32 9
L155:
  ret i32 10
L156:
  ret i32 0
L157:
  ret i32 1
L158:
  ret i32 2
L159:
  ret i32 3
L160:
  ret i32 4
L161:
  ret i32 5
L162:
  ret i32 6
L163:
  ret i32 7
L164:
  ret i32 8
L165:
  ret i32 9
L166:
  ret i32 10
L167:
  ret i32 0
L168:
  ret i32 1
L169:
  ret i32 2
L170:
  ret i32 3
L171:
  ret i32 4
L172:
  ret i32 5
L173:
  ret i32 6
L174:
  ret i32 7
L175:
  ret i32 8
L176:
  ret i32 9
L177:
  ret i32 10
L178:
  ret i32 0
L179:
  ret i32 1
L180:
  ret i32 2
L181:
  ret i32 3
L182:
  ret i32 4
L183:
  ret i32 5
L184:
  ret i32 6
L185:
  ret i32 7
L186:
  ret i32 8
L187:
  ret i32 9
L188:
  ret i32 10
L189:
  ret i32 0
L190:
  ret i32 1
L191:
  ret i32 2
L192:
  ret i32 3
L193:
  ret i32 4
L194:
  ret i32 5
L195:
  ret i32 6
L196:
  ret i32 7
L197:
  ret i32 8
L198:
  ret i32 9
L199:
  ret i32 10
L200:
  ret i32 0
L201:
  ret i32 1
L202:
  ret i32 2
L203:
  ret i32 3
L204:
  ret i32 4
L205:
  ret i32 5
L206:
  ret i32 6
L207:
  ret i32 7
L208:
  ret i32 8
L209:
  ret i32 9
L210:
  ret i32 10
L211:
  ret i32 0
L212:
  ret i32 1
L213:
  ret i32 2
L214:
  ret i32 3
L215:
  ret i32 4
L216:
  ret i32 5
L217:
  ret i32 6
L218:
  ret i32 7
L219:
  ret i32 8
L220:
  ret i32 9
L221:
  ret i32 10
L222:
  ret i32 0
L223:
  ret i32 1
L224:
  ret i32 2
L225:
  ret i32 3
L226:
  ret i32 4
L227:
  ret i32 5
L228:
  ret i32 6
L229:
  ret i32 7
L230:
  ret i32 8
L231:
  ret i32 9
L232:
  ret i32 10
L233:
  ret i32 0
L234:
  ret i32 1
L235:
  ret i32 2
L236:
  ret i32 3
L237:
  ret i32 4
L238:
  ret i32 5
L239:
  ret i32 6
L240:
  ret i32 7
L241:
  ret i32 8
L242:
  ret i32 9
L243:
  ret i32 10
L244:
  ret i32 0
L245:
  ret i32 1
L246:
  ret i32 2
L247:
  ret i32 3
L248:
  ret i32 4
L249:
  ret i32 5
L250:
  ret i32 6
L251:
  ret i32 7
L252:
  ret i32 8
L253:
  ret i32 9
L254:
  ret i32 10
L255:
  ret i32 0
L256:
  ret i32 1
L257:
  ret i32 2
L258:
  ret i32 3
L259:
  ret i32 4
L260:
  ret i32 5
L261:
  ret i32 6
L262:
  %t1 = sub nsw i32 0, 1
  ret i32 %t1
L1:
  unreachable
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.9"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.8"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?nested@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca i32, align 4
  %v15 = alloca [8 x i8], align 8
  store i32 1, ptr %v14, align 4
  store ptr %v14, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v15, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v15)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?big_switch@@YAHH@Z"(i32 597)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?big_switch@@YAHH@Z"(i32 4)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?big_switch@@YAHH@Z"(i32 5)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?nested@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

