Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2341E606A322
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=D8MrCTQn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQJ0-0007gk-2b; Tue, 01 Dec 2026 11:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIn-0007Qz-3U
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:58 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIj-0001Lt-0x
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:56 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so70423955ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140911; x=1796745711; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VXEBCQOtj9o/jP1tl2C8kER2ISJUyX9fTRai372weQY=;
 b=D8MrCTQnT/batGcNeFkhVlSDerEzxtRhXbSMV2X3zmL/XemR6Ot/FY7zMP95rJ+H04
 qYy+gU9/m+OYLxHV6xq31CNuttguODG/viHQnEi0WK1FNn1RhA3uRu+banos+xdGHUxZ
 ITEnsGV4AklsTk0X01KCHWLvrAFrtgxW88+juOStzRedtPRlJIIWUNecLd4wfHzEdQVQ
 1NjcZ1HKw/7koGs8td8JTMVDfk7g9h+dg3mXTbCZ1InZEpZZda/NBD74rxv1aVgnVahz
 1YjyyQC8n3RnjVolMvNE73AM6ZgIUqGa9CGzO4uuauOV/QEoUk/YJc+ygMD/30dZpBx2
 WmPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140911; x=1796745711;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VXEBCQOtj9o/jP1tl2C8kER2ISJUyX9fTRai372weQY=;
 b=hWCCjG1MNWgIj72pULiuKOUgENlm3xv9pmIYL411nACxy0dWZDN1rBa8Tthl6+Qidb
 7w4WSUnMfSorawKWbiUmIXArKxIiYKyxTY9as6p4/RJoDeQE7cb4S639+VYqXzpG2RdL
 jdV+kJpDXGViXubWoS9oN0Ac5MJV2F7mNPKRGcda0vgnMz89DNt5vhIkuRYjWCAU5CCY
 MubtV9nxpADsgQGiFIlRm8Oa9oHzMSOX95zVucRvSdOLlZl1s4slQ/l0Uc+d7qT2s7Nh
 ULjzkXMWPWDwMinf9ltoZlv54tEY2SbxsbrDy9++xV1RA/6TcR7hIErwce+zW4hpd14n
 /wBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGBHvLlC/rqFdz3OQFVtELOHTVTsnnAwxjdaeVOO4+MwISsdj9Dl+5QWucAehGXxBToGCLXYkEj+UqH@nongnu.org
X-Gm-Message-State: APuU4Z8+P8gvWO8BtGdiDar4uL4uUsJZVCw3nSab3UyOVwf8Rl+JhZck
 7iYqGj9DRsjyeNgn2hRJTGq6ccjkKNWu1ntqqYo/SfTEdsO5ouSXnxyTGOqYG3TQlhg=
X-Gm-Gg: AZFdTZfRal7zNbO6Bis54dLrYHpLxH9YneaYb0D3bLT4iHJr5x5ftujjIuQAjnWOG2/
 j9VX44gtUXAJxwb3GFpT9JQOTCpZwOFsI7NYwmdG0vv32N25CBGNEYLwuTp45ZGKEiU8u8TvGpN
 2UD+fF2ptJ3ViTT6XSxG5tyKr+MeuCyrRaE9Hfl8DKlTKdrImAHp9tmDsEHd1cDNxuvfFLl3icS
 S0U5dW2NktezcVW4QjtOAz5lfX+qVbQKgLhk/CQ6di4VwFtmTT1e+KAnZ6Y/dyOoQy1Ry30fLzK
 flVJ1u6Wc8T9tKRBBbZxtTz434aKsBZP5DygXOlOlmIe0T7wP7+FNujQzdCkLxl+5uKc59E/ZJR
 s2nnB36tLvPw53oNCkvt4Ja+2IHz4pffj+FQ2537QSNHqFxyOWg9hc7KsnTJR/S0mov8RIP4FLj
 De0aRsMMDI+bO9CLhOha/mI0x0ocBaSyhBrGkYlKlC4d/GH4srslA78GkvT17sJySDHf4oML0yw
 c1/jW4nnTmaWeKOVig/ctXE8udnzNAgzWYpsbV3vpHEJmoBHm+Sb+/vecctxx24ZHNevCIsOz3k
 sfGdbLCcNeUDoNoSw6ay2V9vDD/kkgqIKFmC3JcLwovoWMTHqZgpEU/BCYPRhEAjuZA2/XTs59G
 vJifQwWlPP/7dRunsVZLAjfD8AA2m+4NLVOdA+6zXA99KsofVM1XdAiXUPDa/RrmRM6kRSOLE9+
 +/e7wjDEORS048hQ==
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id
 d9443c01a7336-2f03f0c190fmr366563155ad.2.1796140909827; 
 Tue, 01 Dec 2026 08:01:49 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:49 -0800 (PST)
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
Subject: [PATCH v1 13/38] target/riscv: rvv: Implement Zvfwdota16bf instruction
Date: Wed,  2 Dec 2026 00:00:33 +0800
Message-ID: <20261201160100.1911581-14-max.chou@sifive.com>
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

Implement the vfwdota.vv instruction from the Zvfwdota16bf extension.
This instruction computes a dot product between two BF16 vectors,
accumulating into an FP32 scalar in vd[0].

Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  3 +
 target/riscv/insn32.decode                  |  3 +
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 23 ++++++
 target/riscv/tcg/vector_helper.c            | 79 +++++++++++++++++++++
 4 files changed, 108 insertions(+)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index db3ff132fa5..a234ad5da22 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1393,6 +1393,9 @@ DEF_HELPER_6(vqwdotas_vv_b, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vqwdotau_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vqwdotas_vv_h, void, ptr, ptr, ptr, ptr, env, i32)
 
+/* Zvfwdota16bf - BF16 dot product */
+DEF_HELPER_6(vfwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index b8a5d0567b1..d800ad99451 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1101,3 +1101,6 @@ vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
 # *** Zvqwdota8i/Zvqwdota16i Integer Dot-Product Extension ***
 vqwdotau_vv  100110 . ..... ..... 000 ..... 1110111 @r_vm
 vqwdotas_vv  100111 . ..... ..... 000 ..... 1110111 @r_vm
+
+# *** Zvfwdota16bf BF16 Dot-Product Extension ***
+vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index dc794d13b7a..f0eb749e48b 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4176,3 +4176,26 @@ static bool vext_vqwdota_check(DisasContext *s, arg_rmrr *a)
 
 GEN_ZVDOTA_INT_TRANS(vqwdotau_vv, vext_vqwdota_check)
 GEN_ZVDOTA_INT_TRANS(vqwdotas_vv, vext_vqwdota_check)
+
+#define GEN_ZVDOTA_FP_TRANS(NAME, CHECK)                 \
+static bool trans_##NAME(DisasContext *s, arg_rmrr *a)   \
+{                                                        \
+    if (CHECK(s, a)) {                                   \
+        gen_set_rm(s, RISCV_FRM_DYN);                    \
+        return opivv_trans(a->rd, a->rs1, a->rs2, a->vm, \
+                           gen_helper_##NAME, s);        \
+    }                                                    \
+    return false;                                        \
+}
+
+/*
+ * Zvfwdota16bf - BF16 dot-product extension
+ */
+static bool vext_vfwdota_check(DisasContext *s, arg_rmrr * a)
+{
+    return s->mstatus_fs != EXT_STATUS_DISABLED &&
+           vext_zvdota_base_check(s, a) &&
+           (s->cfg_ptr->ext_zvfwdota16bf && s->sew == MO_16 && s->altfmt == 1);
+}
+
+GEN_ZVDOTA_FP_TRANS(vfwdota_vv, vext_vfwdota_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index ee327b30d7a..3320ae7370f 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6048,3 +6048,82 @@ GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_b, do_dotau_b)
 GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_b, do_dotas_b)
 GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_h, do_dotau_h)
 GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_h, do_dotas_h)
+
+static inline float32 op_rvbna_bf16(const bfloat16 *a, const bfloat16 *b,
+                                    uint32_t n_prod, bool altfmt,
+                                    float_status *status)
+{
+    return rvbna_dot_bfloat16_bfloat16(a, b, n_prod, status);
+}
+
+#define GEN_OP_DOTA_FP(TYPE_VS2, TYPE, HS)                               \
+static void do_dota_##TYPE_VS2(void *vd, void *v0, void *vs1, void *vs2, \
+                               uint32_t ci, bool batched,                \
+                               CPURISCVState *env, uint32_t desc)        \
+{                                                                        \
+    uint32_t vl = env->vl;                                               \
+    uint32_t vm = vext_vm(desc);                                         \
+    uint32_t vlenb = riscv_cpu_cfg(env)->vlenb;                          \
+    uint32_t log_esz = ctzl(sizeof(TYPE));                               \
+    uint32_t vlmax = batched ? vlenb >> log_esz :                        \
+                               vext_max_elems(desc, log_esz);            \
+    uint32_t total_elems = batched ?                                     \
+        vext_zvbdota_total_elems(desc, sizeof(float32)) : vlenb >> 2;    \
+    uint32_t outputs = batched ? 8 : 1;                                  \
+    bool altfmt = FIELD_EX64(env->vtype, VTYPE, ALTFMT);                 \
+    bool vs1_gathered = false;                                           \
+    FloatExceptionFlags pre_fflag;                                       \
+    float32 partial, acc;                                                \
+    g_autofree TYPE *a_vec = NULL;                                       \
+    g_autofree TYPE *b_vec = NULL;                                       \
+                                                                         \
+    VSTART_CHECK_EARLY_EXIT(env, vl);                                    \
+                                                                         \
+    a_vec = g_new0(TYPE, vlmax);                                         \
+    b_vec = g_new0(TYPE, vlmax);                                         \
+                                                                         \
+    pre_fflag = get_float_exception_flags(&env->fp_status);              \
+    for (uint32_t n = 0; n < outputs; n++) {                             \
+        if (batched && !vm && !vext_elem_mask(v0, ci + n)) {             \
+            continue;                                                    \
+        }                                                                \
+        if (!vs1_gathered) {                                             \
+            for (uint32_t k = 0; k < vl; k++) {                          \
+                if (!batched && !vm && !vext_elem_mask(v0, k)) {         \
+                    continue;                                            \
+                }                                                        \
+                b_vec[k] = *((TYPE *)vs1 + HS(k));                       \
+            }                                                            \
+            vs1_gathered = true;                                         \
+        }                                                                \
+        for (uint32_t k = 0; k < vl; k++) {                              \
+            if (!batched && !vm && !vext_elem_mask(v0, k)) {             \
+                continue;                                                \
+            }                                                            \
+            a_vec[k] = *((TYPE *)vs2 + n * vlmax + HS(k));               \
+        }                                                                \
+        partial = op_rvbna_##TYPE_VS2(a_vec, b_vec, vlmax, altfmt,       \
+                                      &env->fp_status);                  \
+        acc = *((float32 *)vd + H4(ci + n));                             \
+        *((float32 *)vd + H4(ci + n)) = rvbna_final_f32_add(             \
+            partial, acc, &env->fp_status);                              \
+    }                                                                    \
+    riscv_cpu_check_fflags(env, pre_fflag);                              \
+    env->vstart = 0;                                                     \
+    vext_set_elems_1s(vd, vext_vta(desc),                                \
+                      (ci + outputs) * 4, total_elems * 4);              \
+}
+
+GEN_OP_DOTA_FP(bf16, bfloat16, H2)
+
+/*
+ * Zvfwdota16bf - BF16 dot product
+ */
+#define GEN_VEXT_ZVDOTA_FP(NAME, OP)                         \
+void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
+                  CPURISCVState *env, uint32_t desc)         \
+{                                                            \
+    OP(vd, v0, vs1, vs2, 0, false, env, desc);               \
+}
+
+GEN_VEXT_ZVDOTA_FP(vfwdota_vv, do_dota_bf16)
-- 
2.43.0


