Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211A8606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=T9sfZJsq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIx-0007cV-L1; Tue, 01 Dec 2026 11:02:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIP-0007Hv-Ht
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:34 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIN-00087C-Fn
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:33 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f041f88577so64978315ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140889; x=1796745689; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DBK/fsnC+gWtAEp9gFOciP2+BJQl44LxslCvMY1paiw=;
 b=T9sfZJsqjd9la/CRYjpNTVTEceqYKXC127Ld1LTgPLK3JeJZBfbavBVzqQo12gwPz2
 SC1xCI7EQbcaOufMmmywH2fNzfcXZUy2Hi1X0KybkJ1Do/eXkFpydIgK4j2HIMPLstAG
 lvBRR5Alxu9qSIxhb1fmTWy10Weu0uV5ImuOr2LD2qSOV2qBjFg8UKUs6fcbvcFg6tZx
 2FOKT5UhMFY0r0XxqfPTvAHwZP8UOSo9BGNQdb2OJ6lFjyVZLdPPnzuhxyxfuNdEvJ8x
 SCtqAYOl42cBiqbcUhC8wOD6gWfljekduoxO1SvDDXQlMX3+fOLb6iilIuMi/KC3Ep/+
 Krmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140889; x=1796745689;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DBK/fsnC+gWtAEp9gFOciP2+BJQl44LxslCvMY1paiw=;
 b=nlgj3lCPxaVo9oINXth8Ele3djEiU22lTg5GflyGJTo+pLLzraPUioOzMdrR2x1ojd
 CptpUZcnUsx1PAR2YtY5ZgrpFQoiyansrStNjHi5SNxR1OIKzKgYNVTUyfN+w4UNxTrS
 THrkxRJEhHEhxQuOCRlCsF8nOXyD+a/tCHlown3AH5KLQiCPaEK9N15R7bmvQ0fN+cpi
 3n5qtZKjOhZIbTK0dG0ZmRCqMAnUddciPb/wwFMNOEz7917+awuaU9XJZp0WUfbrPm9T
 nTtdoe2LdsxO4g3LEvOgG7iXy/vBT8zaz8RgprOAiNpe2HzZjT2dHi1jZ7mO1r5aifBk
 CaXA==
X-Forwarded-Encrypted: i=1;
 AL+hErEKU99OmPgBcf9J8mSUddLHjTj+3G2IWHR7jwCPm7f3AViuYpGwJJYc4WUt6mkQ1XFYH1qSPG+iUJsf@nongnu.org
X-Gm-Message-State: APuU4Z9eaYKo/I0I4DeccFQDa1PTPXLi1x2mOu+nPNiiv9Bbmm2qKMUT
 KW0kQc7cq40nkL5RfXDRhi18RTXkzEE7CUKlaiUTEGgFlyDw4IW6OTQ3f6PlOvo/FXs=
X-Gm-Gg: AZFdTZcIUeyKO1hUC5ToovM4bSlWmRWyjOelZ3f+P9GlPSrPtAuCSNmFHjI9r3t/D8X
 aVX5kIp88sQt8pUz2D7OGYMG5VG7alCW17GwgPd9Z1rjLMVOrYFTZW7/sNLZ+gF6bVv/0FhrTQY
 GzIpPicVFla/g5fh/Fug8RHCnt8Q4jxzlOFnWFbkbL8YkTrsODYOtwkzM+xNe2BHXq5Jw9Wmy16
 3YTGw6RFnvYJIxm5YhEqCi5+eCA4+KTYpoiy2eenbZOFZv6V1Onk8Wc8bpDFzubcM0/9lPW/f5Z
 uxyZyUDm9s0FZ3wnxSeLKUxQsH1pgcmc952QEfO8b3IBcBlWllMhsuPO+DRBO70T5ApVdUKPF7g
 GZqupik3JnCm7b+2MZBMCMDthaZrC2+H82EAiuBKgLyIXtk0keoruiG+3e+dR4LlwCWZR+7ikPY
 W/OdfE380+Cgvl0ujIJ+ZVt4otYSXzNZQLGqKiTGc0nzhFJokkzcZCXZRehc4Rfd6LNvDwenkro
 p/aLau+4Dq4+FeSIwblNSSCBF1O9BSZ6jFSffQdR5JTTetJ6hQBWWrfMmu6j56gbXDJEVSIWZmh
 3Pcj6kA+j4JhRkBj82VzSePJIoHKjioX7HRQlIhWdaRVoa3EBkPJh+u9QO3BmZpngjFq3DYkR7k
 S0LvEsoeyX+/KbSXRgCMdMu5OPjjFXfFYQFOBLljMtiJ9l/b2xAtnhOLZ0Urhd8aEtzOcV+mRbw
 2h/mL9Cp39uysu0Q==
X-Received: by 2002:a17:902:eccf:b0:2e9:64b9:a333 with SMTP id
 d9443c01a7336-2f03f17c766mr392644985ad.19.1796140887897; 
 Tue, 01 Dec 2026 08:01:27 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:27 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 06/38] target/riscv: rvv: Implement Zvqwdota8i instructions
Date: Wed,  2 Dec 2026 00:00:26 +0800
Message-ID: <20261201160100.1911581-7-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the vqwdotau.vv and vqwdotas.vv instructions from the
Zvqwdota8i extension. These instructions compute a dot product between
two 8-bit integer vectors, accumulating into a 32-bit scalar in vd[0].

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  4 ++
 target/riscv/insn32.decode                  |  4 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 40 ++++++++++++
 target/riscv/tcg/vector_helper.c            | 70 +++++++++++++++++++++
 4 files changed, 118 insertions(+)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 1cffcad580c..54df39944e2 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1387,6 +1387,10 @@ DEF_HELPER_1(ssamoswap_disabled, void, env)
 /* Zalrsc SC write probe */
 DEF_HELPER_FLAGS_3(sc_probe_write, TCG_CALL_NO_WG, void, env, tl, tl)
 
+/* Zvqwdota8i - 8-bit integer dot product */
+DEF_HELPER_6(vqwdotau_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
+DEF_HELPER_6(vqwdotas_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index 795badc8a7d..cc7d639ab73 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1097,3 +1097,7 @@ vwabda_vv     111101 . ..... ..... 000 ..... 1010111 @r_vm
 vwabda_vx     111101 . ..... ..... 100 ..... 1010111 @r_vm
 vwabdau_vv    111110 . ..... ..... 000 ..... 1010111 @r_vm
 vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
+
+# *** Zvqwdota8i 8-bit Integer Dot-Product Extension ***
+vqwdotau_vv  100110 . ..... ..... 000 ..... 1110111 @r_vm
+vqwdotas_vv  100111 . ..... ..... 000 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index a1807cc911c..b52b58a9e40 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4135,3 +4135,43 @@ GEN_ABD_OPIVV_WIDEN_TRANS(vwabda_vv, vwabd_vv_check)
 GEN_ABD_OPIVX_WIDEN_TRANS(vwabda_vx, vwabd_vx_check)
 GEN_ABD_OPIVV_WIDEN_TRANS(vwabdau_vv, vwabd_vv_check)
 GEN_ABD_OPIVX_WIDEN_TRANS(vwabdau_vx, vwabd_vx_check)
+
+/*
+ * Zvdota/Zvbdota families of dot-product extensions
+ */
+#define GEN_ZVDOTA_INT_TRANS(NAME, CHECK)                                    \
+static bool trans_##NAME(DisasContext *s, arg_rmrr *a)                       \
+{                                                                            \
+    static gen_helper_gvec_4_ptr * const fns[2] = {                          \
+        gen_helper_##NAME##_b, NULL                                          \
+    };                                                                       \
+    if (CHECK(s, a)) {                                                       \
+        return opivv_trans(a->rd, a->rs1, a->rs2, a->vm, fns[s->sew], s);    \
+    }                                                                        \
+    return false;                                                            \
+}
+
+static bool vext_zvdota_base_check(DisasContext *s, arg_rmrr * a)
+{
+    return require_rvv(s) &&
+           vext_check_isa_ill(s) &&
+           s->vstart_eq_zero &&
+           require_align(a->rs1, s->lmul) &&
+           require_align(a->rs2, s->lmul) &&
+           require_vm(a->vm, a->rd) &&
+           require_noover(a->rd, 0, a->rs1, s->lmul) &&
+           require_noover(a->rd, 0, a->rs2, s->lmul) &&
+           vext_check_input_eew(s, a->rs1, s->sew, a->rs2, s->sew, a->vm);
+}
+
+/*
+ * Zvqwdota8i - 8-bit integer dot-product extension
+ */
+static bool vext_vqwdota_check(DisasContext *s, arg_rmrr *a)
+{
+    return vext_zvdota_base_check(s, a) &&
+           (s->cfg_ptr->ext_zvqwdota8i && s->sew == MO_8);
+}
+
+GEN_ZVDOTA_INT_TRANS(vqwdotau_vv, vext_vqwdota_check)
+GEN_ZVDOTA_INT_TRANS(vqwdotas_vv, vext_vqwdota_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 4ba0a89f4b5..9cca73033f2 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -5970,3 +5970,73 @@ GEN_VEXT_VV(vwabdau_vv_b, 2)
 GEN_VEXT_VV(vwabdau_vv_h, 4)
 GEN_VEXT_VX(vwabdau_vx_b, 2)
 GEN_VEXT_VX(vwabdau_vx_h, 4)
+
+static inline uint32_t vext_zvbdota_total_elems(uint32_t desc, uint32_t esz)
+{
+    return (simd_maxsz(desc) << vext_lmul(desc)) / esz;
+}
+
+#define GEN_OP_DOTA_INT(NAME, WD, WS, T2, HD, HS)                    \
+static void do_##NAME(void *vd, void *v0, void *vs1, void *vs2,      \
+                      uint32_t ci, bool batched, CPURISCVState *env, \
+                      uint32_t desc)                                 \
+{                                                                    \
+    uint32_t vm = vext_vm(desc);                                     \
+    uint32_t vl = env->vl;                                           \
+    uint32_t vta = vext_vta(desc);                                   \
+    uint32_t vlenb = riscv_cpu_cfg(env)->vlenb;                      \
+    uint32_t log_esz = ctzl(sizeof(T2));                             \
+    uint32_t vlmax = batched ? vlenb >> log_esz :                    \
+                               vext_max_elems(desc, log_esz);        \
+    uint32_t total_elems = batched ?                                 \
+        vext_zvbdota_total_elems(desc, sizeof(uint##WD##_t)) :       \
+        vlenb >> ctzl(sizeof(uint##WD##_t));                         \
+    uint32_t outputs = batched ? 8 : 1;                              \
+    uint8_t altfmt = FIELD_EX64(env->vtype, VTYPE, ALTFMT);          \
+    uint32_t i, n;                                                   \
+    uint##WD##_t acc, a, b;                                          \
+                                                                     \
+    VSTART_CHECK_EARLY_EXIT(env, vl);                                \
+                                                                     \
+    for (n = 0; n < outputs; n++) {                                  \
+        if (batched && !vm && !vext_elem_mask(v0, ci + n)) {         \
+            continue;                                                \
+        }                                                            \
+                                                                     \
+        acc = *((uint##WD##_t *)vd + HD(ci + n));                    \
+        for (i = 0; i < vl; i++) {                                   \
+            if (!batched && !vm && !vext_elem_mask(v0, i)) {         \
+                continue;                                            \
+            }                                                        \
+            b = *((const T2 *)vs2 + n * vlmax + HS(i));              \
+            if (altfmt) {                                            \
+                a = *((const int##WS##_t *)vs1 + HS(i));             \
+            } else {                                                 \
+                a = *((const uint##WS##_t *)vs1 + HS(i));            \
+            }                                                        \
+            acc += a * b;                                            \
+        }                                                            \
+        *((uint##WD##_t *)vd + HD(ci + n)) = acc;                    \
+    }                                                                \
+                                                                     \
+    env->vstart = 0;                                                 \
+                                                                     \
+    vext_set_elems_1s(vd, vta, (ci + outputs) * sizeof(int##WD##_t), \
+                      total_elems * sizeof(int##WD##_t));            \
+}
+
+GEN_OP_DOTA_INT(dotau_b, 32, 8, uint8_t, H4, H1)
+GEN_OP_DOTA_INT(dotas_b, 32, 8, int8_t, H4, H1)
+
+/*
+ * Zvqwdota8i - 8-bit integer dot product
+ */
+#define GEN_VEXT_ZVDOTA_INT(NAME, OP)                        \
+void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
+                  CPURISCVState *env, uint32_t desc)         \
+{                                                            \
+    OP(vd, v0, vs1, vs2, 0, false, env, desc);               \
+}
+
+GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_b, do_dotau_b)
+GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_b, do_dotas_b)
-- 
2.43.0


