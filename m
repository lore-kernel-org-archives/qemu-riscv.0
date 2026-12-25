Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A7D606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyTGAELg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xh1EA-0004tp-Ch; Fri, 25 Dec 2026 04:04:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1E8-0004tT-VA
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 04:04:40 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1E7-0001ak-68
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 04:04:40 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso4466955ad.0
 for <qemu-riscv@nongnu.org>; Fri, 25 Dec 2026 01:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798189478; x=1798794278; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O/57mdRAestRoJbHpAanW/6ctIIi5xWzul6Spy3d55E=;
 b=WyTGAELg7eV5cikd8oaCFEGrAv3RD0oDRucu5Hml9/wb8G3UI8WupCei2LmHbL1jDC
 PuctdTxfS0zN5bbVTW9jdpe7HoFW2ey8sDPdC2K3qmAGbSTPLuHtBwMGygkf/roiG2ZG
 eRqEKfJNaoCdfmwUEiKzXflt9TGtDzG1VLOdz74UOkwHVzAvS1P8YpJDF5vo78Tyyg7a
 O89cJma9GawZ0QEGjD8Cm8Ct24Q1KucRRGCyjlq0pTNxJPh8apCuiyTy1554sYPZNB6b
 IXnk/ito9fkdTENiTuA6ldOlWvGN4/zMekSqPQhR9pTsbGlEx4vAK4g61Wig3W6QwPqW
 XJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798189478; x=1798794278;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O/57mdRAestRoJbHpAanW/6ctIIi5xWzul6Spy3d55E=;
 b=nLVCDmweQnXanTrZ0iDuVHvX2iakShitEO53u7gD7LHwLjS8B0koG/0aaRsWomPeFX
 OfNXgOfGhBYoalpsT6DZfvjtRS69VrrQnid/btAQkojNma78/lFeIxiEVP2nJdoreiAr
 uXR50kl8bzpIvuRfig7lY1w7G7TEsMLvDw6tZEIlm6AtUcV9XBrQ05mi2VhjghzSXNXF
 OC03Y6Zb0Bkvzm1BGg+sAHBmqR2PCoiKlby7KuB9tOiJ4LvniDyuLAjeerbfjXGbfNLN
 Z+ORwSVxa0aZe9+HZG4idKuYnWKxnFwQbjhSoW+B76p2EOAxC5RQVOo3YCUSQNLSrOqS
 4dYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHyZSQrv2rHBS6N+Wjp/SzBMWlNB2wj4VZIY+MBdaw5VuQRGZxZOUmMdM8LLnAux7I12tqf+IPb5IdB@nongnu.org
X-Gm-Message-State: AB4q+uE69YX9k1xIjq4qfqgiyasSGgg2yjWbH6IZZDXTNybXcNcDK+3N
 f5tnJhYzzSgkrQl6XIrgxFTKscOpzrypAB/LPx7Ethnj0YuRpBB8i63g
X-Gm-Gg: AZFdTZe+XXzu/ydSCAXv6NMw54nNhbVcdsw0GfUO4q8NIg6hiYQdzQKUtkdHq9fpxtD
 oxk01JWViJmDL0E1alogDRm9J/ped/hKgAjzqm9rqaFrnYFGQREm5qT3Vvkoo5gDmkIN2nm7Gkt
 GOhNiH3aUlvCT3euTR4FNU8FzIBzzYnD+fM7xRhjWX9tC/+yns8mGZAnIJYIfRoLUSyUnj4dnEj
 OYXOYu/XmYnLPmVOhfrPod4WCwZnvrzc1M7LdJbuKHB9NH8py5qfzsHIm/E5RpueXxnI7wKQOVC
 N+xte0tk8+1y1f8QwS0g0jVWktZhCVsnRhbSnUV+ER0974CLhU3FF7pI5Qd9E2mXf2H9YuQ2XcF
 IZEV1o6i/Tuxsv8IpPv4yPYtqMZWZL/dmpGOe0swqtnELYhJnW1us/YyNONGSOZHko7bq5fCWOq
 hpdUvRyIIjY1TBLe3+WSoh5orxVmY9FT0PNphmH6LMlpaPwQAvC0cXVxGgv3OvABQ7uVFTQBk33
 3BrWlg5tNgqPROGONOw4UHZcb7OlEBJyJ71WJpJdBxFECuRmQb2ae3wGPVuB8xmmEDjexXJ9V2b
 AoWwec2sNkyDgSa5UQvfo4BAdI2Fvmk3gBtZPNqSB4LC34o=
X-Received: by 2002:a17:902:ec86:b0:2dd:ad74:ac28 with SMTP id
 d9443c01a7336-2f7722fde47mr100891435ad.26.1798189477576; 
 Fri, 25 Dec 2026 01:04:37 -0800 (PST)
Received: from [127.0.1.1] ([14.19.20.83]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm104877205ad.57.2026.12.25.01.04.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:04:37 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Fri, 25 Dec 2026 17:04:16 +0800
Subject: [PATCH 2/4] tcg: introduce signed and unsigned vector-scalar min
 operations in gvec
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-feat-vmin-vmax-gvec-v1-2-55a147ed3dd2@gmail.com>
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189459; l=7757;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=D9UHr7RsNtKaDS09IjWUnLFm4OyB+SJpjRabm9W25Lg=;
 b=oQ2f/YdeW5zp2JKVzPt9AjfEgVOXXD54ttOLSQSJvw50T1Q9Kd3+C/nKVpMKez994zr8v7Z/A
 Swfsa2utlqyArpxbQox/5qnWyBt4Pqdv4Kg5h4ICW1FVonx1vw2A2+C
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-riscv@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-riscv.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-riscv>
List-Post: <mailto:qemu-riscv@nongnu.org>
List-Help: <mailto:qemu-riscv-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-riscv>,
 <mailto:qemu-riscv-request@nongnu.org?subject=subscribe>
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce signed and unsigned vector-scalar min operations in the
common gvec layer.

Other targets could reuse these operations for instructions with
immediate operands, such as Arm SVE SMIN and UMIN or LoongArch LSX
VMINI and LASX XVMINI. As in tcg_gen_gvec_addi(), a wrapper could
pass tcg_constant_i64(imm) as the scalar operand.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 accel/tcg/tcg-runtime-gvec.c     | 24 +++++++++++++
 accel/tcg/tcg-runtime.h          | 10 ++++++
 include/tcg/tcg-op-gvec-common.h |  5 +++
 tcg/tcg-op-gvec.c                | 74 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 113 insertions(+)

diff --git a/accel/tcg/tcg-runtime-gvec.c b/accel/tcg/tcg-runtime-gvec.c
index 67a741e45e1ffff2a51c344841bdffb50a92a1f4..3857707e7c9f592971a4fa58413e48d4b2b225e0 100644
--- a/accel/tcg/tcg-runtime-gvec.c
+++ b/accel/tcg/tcg-runtime-gvec.c
@@ -1543,6 +1543,30 @@ void HELPER(gvec_umax64)(void *d, void *a, void *b, uint32_t desc)
     clear_high(d, oprsz, desc);
 }
 
+#define DO_MINMAXS(NAME, TYPE, OP)                                         \
+void HELPER(NAME)(void *d, void *a, uint64_t b64, uint32_t desc)           \
+{                                                                          \
+    intptr_t oprsz = simd_oprsz(desc);                                     \
+    TYPE b = b64;                                                          \
+    for (intptr_t i = 0; i < oprsz; i += sizeof(TYPE)) {                   \
+        TYPE val = *(TYPE *)(a + i);                                       \
+        *(TYPE *)(d + i) = OP(val, b);                                     \
+    }                                                                      \
+    clear_high(d, oprsz, desc);                                            \
+}
+
+DO_MINMAXS(gvec_smins8,  int8_t,   MIN)
+DO_MINMAXS(gvec_smins16, int16_t,  MIN)
+DO_MINMAXS(gvec_smins32, int32_t,  MIN)
+DO_MINMAXS(gvec_smins64, int64_t,  MIN)
+
+DO_MINMAXS(gvec_umins8,  uint8_t,  MIN)
+DO_MINMAXS(gvec_umins16, uint16_t, MIN)
+DO_MINMAXS(gvec_umins32, uint32_t, MIN)
+DO_MINMAXS(gvec_umins64, uint64_t, MIN)
+
+#undef DO_MINMAXS
+
 void HELPER(gvec_bitsel)(void *d, void *a, void *b, void *c, uint32_t desc)
 {
     intptr_t oprsz = simd_oprsz(desc);
diff --git a/accel/tcg/tcg-runtime.h b/accel/tcg/tcg-runtime.h
index 003c963bc7d7ad329802dbdbe537d493543a6713..f4e248eb7097c926ac6944649569ca92ffffcd61 100644
--- a/accel/tcg/tcg-runtime.h
+++ b/accel/tcg/tcg-runtime.h
@@ -176,6 +176,16 @@ DEF_HELPER_FLAGS_4(gvec_umax16, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_FLAGS_4(gvec_umax32, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 DEF_HELPER_FLAGS_4(gvec_umax64, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, i32)
 
+DEF_HELPER_FLAGS_4(gvec_smins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_smins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+
+DEF_HELPER_FLAGS_4(gvec_umins8, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umins16, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umins32, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+DEF_HELPER_FLAGS_4(gvec_umins64, TCG_CALL_NO_RWG, void, ptr, ptr, i64, i32)
+
 DEF_HELPER_FLAGS_3(gvec_neg8, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
 DEF_HELPER_FLAGS_3(gvec_neg16, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
 DEF_HELPER_FLAGS_3(gvec_neg32, TCG_CALL_NO_RWG, void, ptr, ptr, i32)
diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
index 6d3c2bae57a84ce4b955fb8fc705bb66030cf5a0..901ad439eb1d8a8d227eb92fd6f0eacb504c974c 100644
--- a/include/tcg/tcg-op-gvec-common.h
+++ b/include/tcg/tcg-op-gvec-common.h
@@ -397,6 +397,11 @@ void tcg_gen_gvec_smax(unsigned vece, uint32_t dofs, uint32_t aofs,
 void tcg_gen_gvec_umax(unsigned vece, uint32_t dofs, uint32_t aofs,
                        uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
 
+void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz);
+
 void tcg_gen_gvec_and_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                           TCGv_ptr abase, uint32_t aofs,
                           TCGv_ptr bbase, uint32_t bofs,
diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 51f92d10074c2a58a4e97460e67a56d060ba4d09..3a9c43c1b2d26a113aa3cd6e5f9fd83c7bd5f159 100644
--- a/tcg/tcg-op-gvec.c
+++ b/tcg/tcg-op-gvec.c
@@ -2527,6 +2527,43 @@ void tcg_gen_gvec_smin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+void tcg_gen_gvec_smins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
+{
+    static const GVecGen2s op[4] = {
+        {
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins8,
+            .opt_opc = vecop_list_smin,
+            .vece = MO_8,
+        },
+        {
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins16,
+            .opt_opc = vecop_list_smin,
+            .vece = MO_16,
+        },
+        {
+            .fni4 = tcg_gen_smin_i32,
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins32,
+            .opt_opc = vecop_list_smin,
+            .vece = MO_32,
+        },
+        {
+            .fni8 = tcg_gen_smin_i64,
+            .fniv = tcg_gen_smin_vec,
+            .fno = gen_helper_gvec_smins64,
+            .opt_opc = vecop_list_smin,
+            .prefer_i64 = true,
+            .vece = MO_64,
+        },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
+}
+
 static const TCGOpcode vecop_list_umin[] = { INDEX_op_umin_vec, 0 };
 
 void tcg_gen_gvec_umin_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
@@ -2566,6 +2603,43 @@ void tcg_gen_gvec_umin(unsigned vece, uint32_t dofs, uint32_t aofs,
                           tcg_env, bofs, oprsz, maxsz);
 }
 
+void tcg_gen_gvec_umins(unsigned vece, uint32_t dofs, uint32_t aofs,
+                        TCGv_i64 scalar, uint32_t oprsz, uint32_t maxsz)
+{
+    static const GVecGen2s op[4] = {
+        {
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins8,
+            .opt_opc = vecop_list_umin,
+            .vece = MO_8,
+        },
+        {
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins16,
+            .opt_opc = vecop_list_umin,
+            .vece = MO_16,
+        },
+        {
+            .fni4 = tcg_gen_umin_i32,
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins32,
+            .opt_opc = vecop_list_umin,
+            .vece = MO_32,
+        },
+        {
+            .fni8 = tcg_gen_umin_i64,
+            .fniv = tcg_gen_umin_vec,
+            .fno = gen_helper_gvec_umins64,
+            .opt_opc = vecop_list_umin,
+            .prefer_i64 = true,
+            .vece = MO_64,
+        },
+    };
+
+    tcg_debug_assert(vece <= MO_64);
+    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, scalar, &op[vece]);
+}
+
 static const TCGOpcode vecop_list_smax[] = { INDEX_op_smax_vec, 0 };
 
 void tcg_gen_gvec_smax_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,

-- 
2.48.1


