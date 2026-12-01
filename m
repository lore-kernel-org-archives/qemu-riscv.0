Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8520606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PyH8Omq6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQKK-0001oz-KW; Tue, 01 Dec 2026 11:03:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJ9-0007yL-Pp
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:23 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJ7-0003Hp-LG
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:19 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so69942015ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140936; x=1796745736; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=30+vKuz5Ng+gSv9zP6r7CojZrw2aMIiqZgn72v9vItk=;
 b=PyH8Omq6djx39+FeXlluVKkbY9yjrp0elue+OBuKblWZWiJZPke2UuwS/e/NcOKSs5
 XIBtT3sm97GhV+IPqopSJBcgkjK5U+X923uGYIeNcmg1ct62RiC2s9zTtv143oTa8eyy
 mvAIWX57nfsIXui9Bwrl2U5dvUK3d9lEyGDnU97bb9HJGJMAEy/FWuefg8VJ4nIYzqAk
 OFo0aDbliHnuI144UvKjzTkBV8tTRJ+z5HB4nDg6zDyKphfwby7T1/TOpU6ncanS3OiJ
 OwoKjE7mBMhE7zunBvPNds3++y5Jt++OIIk1APq05j002mY+X3+ct0TNoY6O33LALbDQ
 4uiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140936; x=1796745736;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=30+vKuz5Ng+gSv9zP6r7CojZrw2aMIiqZgn72v9vItk=;
 b=FyDazWzMq19m++T2/llprwV1JIYaQFDnKExTldgo+942+ZAkWaIGS4Syd6eTDk4MK9
 cAbbZC4FLSuzcGA3hNm2+BFjvRlkYfumjxJVSM09i20D90Ui8Xnw1q0QviPFJ4vF6VYs
 ReYYxMeEkBKK8ROw8r2XY6heijPpRxu0DEnsEtqY+PsGfeJVzYOOTkscbIWub/YF7ucg
 rL2qATrCYxDvtjKVm4Akes4g8Tw7P9Gr631pZcE1EpwycChEmplZ7+EPKd5RyOCxPuUH
 ZLGAyIRrpC+4bQIp3sJtAm6IbudbdJ1ej2OiirR7MpgD1eOKpfCUaKsKCxjmcdVJvXQj
 Rgbw==
X-Forwarded-Encrypted: i=1;
 AL+hErEOyNlqtXKV0p7Z+p5JrsAukJ4A0oIJwiWyDVsEocbD0MG2MtPLyuly5/KKHXSANLFIoRiIZpuWrBma@nongnu.org
X-Gm-Message-State: APuU4Z+PMP+2MQQQbxgY5PHO7Mr1UiAHLRgbF2JHuD1B4YOPkY/DdSr7
 7++8nj3YA2Tnmz59ciWEw68uifvO9XlXD8zCPbWrtLXaYokX8oYjKS1yICEIabiqhuw=
X-Gm-Gg: AZFdTZf12W2DK3kvOb9mpN/rzCjSiUyuVpTHSZ7XLlWlDRM06nk6endyK49lNvnN2N9
 +F5bBvI8Ndm/wQ0L6J4i0u+ONbdOhebZiILqAasIet8F0Ip4EgBfSYY2yJlGqsEnOV3qkAG9oPn
 IJVTy3IhqT8gjJz10Ii4PLblw/49DFFEPkOcr6uUvpIXTNEHBVtsUz0img69yDIDmiec/miX28+
 lnEGhLbMi3b2yQ0gH0kgtP4UOMeuHjnlnFXbirolfOUpdvYJwt6rVDKT2U5HQAO0LHrh7QQIJhO
 krqeuxh8yfkkPOv+L4YJL2w/niOTytAkPGIdez6jpc15uBTcJ2njv7G73uhx9KcKdXdlPQ5qH+C
 5koCKriZPQZkKH0fnBjZVaZuRCwzLnFMMwe5OFRFVjTKzL7lrjYrfbmZDX8sW7Ugj+mYNnp40or
 LhtmOfiI2eh0U3iG6RQbZk5XKuSn8V1kYnNJe5ivBs9sbGtRTLk8l+7MphtjUtBoQQJV5Sp16Sm
 zjSlmR4x+aBGW/Ouym47CtuiuC9d3T2M0xlJIHMKGjdXIl2DQN6BK/aC2a9fyGym2sxsrH2QkZ2
 hdICAZR2rD0c93Jc5bYY/dq7EPw0GokUowKVhi8A7SH1M1MpDVcFS0anqYXT+k48PBzVmeUt1LU
 bqUc6D3xCfoxrACmtrtkN0QTlCaeExqPWsrpIXCihkvFt/szfTw0t/gMMJtJQlhxsDM+wbmreif
 PndnDfXP3TaQwWBg==
X-Received: by 2002:a17:902:ec87:b0:2ef:da34:7575 with SMTP id
 d9443c01a7336-2f0f4d08cd5mr207560265ad.69.1796140936042; 
 Tue, 01 Dec 2026 08:02:16 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:13 -0800 (PST)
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
Subject: [PATCH v1 21/38] target/riscv: rvv: Implement Zvqwbdota8i instructions
Date: Wed,  2 Dec 2026 00:00:41 +0800
Message-ID: <20261201160100.1911581-22-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x629.google.com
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

Implements the Zvqwbdota8i INT8 dot-product instructions:
- vqwbdotau.vv
- vqwbdotas.vv

The vqwbdotau.vv and vqwbdotas.vv instructions perform batched
dot-product operations on 8-bit integer vectors, computing 8 parallel
dot products and accumulating into 32-bit integers.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  4 ++
 target/riscv/insn32.decode                  |  4 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 79 +++++++++++++++++++++
 target/riscv/tcg/vector_helper.c            | 13 ++++
 4 files changed, 100 insertions(+)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 5dfbe59ea0d..81f9db1a801 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1400,6 +1400,10 @@ DEF_HELPER_6(vfwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vfqwdota_vv, void, ptr, ptr, ptr, ptr, env, i32)
 DEF_HELPER_6(vfqwdota_alt_vv, void, ptr, ptr, ptr, ptr, env, i32)
 
+/* Zvqwbdota8i - 8-bit integer batched dot product */
+DEF_HELPER_7(vqwbdotau_vv_b, void, ptr, ptr, ptr, ptr, i32, env, i32)
+DEF_HELPER_7(vqwbdotas_vv_b, void, ptr, ptr, ptr, ptr, i32, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index def5785f8e2..bf325229100 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1108,3 +1108,7 @@ vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
 # *** Zvfqwdota8f OCP FP8 Dot-Product Extension ***
 vfqwdota_vv     100110 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwdota_alt_vv 100111 . ..... ..... 001 ..... 1110111 @r_vm
+
+# *** Zvqwbdota8i 8-bit Integer Batched Dot-Product Extension ***
+vqwbdotau_vv  101110 . ..... ..... 000 ..... 1110111 @r_vm
+vqwbdotas_vv  101111 . ..... ..... 000 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index fcad57f9dfd..6e1fc5fde4b 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4212,3 +4212,82 @@ static bool vext_vfqwdota_check(DisasContext *s, arg_rmrr *a)
 
 GEN_ZVDOTA_FP_TRANS(vfqwdota_vv, vext_vfqwdota_check)
 GEN_ZVDOTA_FP_TRANS(vfqwdota_alt_vv, vext_vfqwdota_check)
+
+typedef void gen_helper_zvbdota(TCGv_ptr, TCGv_ptr, TCGv_ptr, TCGv_ptr,
+                                TCGv_i32, TCGv_env, TCGv_i32);
+
+static bool zvbdota_trans(DisasContext *s, arg_rmrr *a, int32_t vd_eew,
+                          gen_helper_zvbdota *fn)
+{
+    TCGv_ptr dest, src1, src2, mask;
+    TCGv_i32 ci, desc;
+    uint32_t data = 0;
+    uint32_t vlenb = s->cfg_ptr->vlenb;
+    int32_t vd_emul = MAX(0, vd_eew + 3 - ctzl(vlenb));
+
+    data = FIELD_DP32(data, VDATA, VM, a->vm);
+    data = FIELD_DP32(data, VDATA, LMUL, vd_emul);
+    data = FIELD_DP32(data, VDATA, VMA, s->vma);
+    data = FIELD_DP32(data, VDATA, VTA, s->vta);
+    data = FIELD_DP32(data, VDATA, VTA_ALL_1S, s->cfg_vta_all_1s);
+
+    dest = tcg_temp_new_ptr();
+    mask = tcg_temp_new_ptr();
+    src1 = tcg_temp_new_ptr();
+    src2 = tcg_temp_new_ptr();
+    desc = tcg_constant_i32(simd_desc(vlenb, vlenb, data));
+    ci = tcg_constant_i32((a->rs2 & 0x7) << 3);
+
+    tcg_gen_addi_ptr(dest, tcg_env, vreg_ofs(s, a->rd));
+    tcg_gen_addi_ptr(src1, tcg_env, vreg_ofs(s, a->rs1));
+    tcg_gen_addi_ptr(src2, tcg_env, vreg_ofs(s, a->rs2 & ~0x7));
+    tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
+
+    fn(dest, mask, src1, src2, ci, tcg_env, desc);
+    finalize_rvv_inst(s);
+    return true;
+}
+
+#define GEN_ZVBDOTA_INT_TRANS(NAME, CHECK)                   \
+static bool trans_##NAME(DisasContext *s, arg_rmrr *a)       \
+{                                                            \
+    static gen_helper_zvbdota * const fns[2] = {             \
+        gen_helper_##NAME##_b, NULL,                         \
+    };                                                       \
+    if (CHECK(s, a)) {                                       \
+        return zvbdota_trans(s, a, s->sew + 2, fns[s->sew]); \
+    }                                                        \
+    return false;                                            \
+}
+
+static bool vext_zvbdota_base_check(DisasContext *s, arg_rmrr * a,
+                                    int32_t vd_eew)
+{
+    int32_t vlenb = s->cfg_ptr->vlenb;
+    int32_t vd_emul = MAX(0, vd_eew + 3 - ctzl(vlenb));
+    uint8_t ci = a->rs2 & 0b111;
+    int rs2 = a->rs2 & ~0x7;
+
+    return require_rvv(s) &&
+           vext_check_isa_ill(s) &&
+           s->vstart_eq_zero &&
+           (s->lmul == 0) &&
+           ((ci << (3 + vd_eew)) < vlenb) &&
+           require_vm(a->vm, a->rd) &&
+           require_align(a->rd, vd_emul) &&
+           !is_overlapped(a->rd, 1 << vd_emul, a->rs1, 1) &&
+           !is_overlapped(a->rd, 1 << vd_emul, rs2, 8) &&
+           vext_check_input_eew(s, a->rs1, s->sew, rs2, s->sew, a->vm);
+}
+
+/* Zvqwbdota8i: 8-bit integer batched dot-product extension */
+static bool vext_vqwbdota_check(DisasContext *s, arg_rmrr *a)
+{
+    int32_t sew = s->sew;
+    int32_t vd_eew = sew + 2;
+    return vext_zvbdota_base_check(s, a, vd_eew) &&
+           (s->cfg_ptr->ext_zvqwbdota8i && sew == MO_8);
+}
+
+GEN_ZVBDOTA_INT_TRANS(vqwbdotau_vv, vext_vqwbdota_check)
+GEN_ZVBDOTA_INT_TRANS(vqwbdotas_vv, vext_vqwbdota_check)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 7cb8dd0a07d..0e3ed41d433 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6053,6 +6053,19 @@ GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_b, do_dotas_b)
 GEN_VEXT_ZVDOTA_INT(vqwdotau_vv_h, do_dotau_h)
 GEN_VEXT_ZVDOTA_INT(vqwdotas_vv_h, do_dotas_h)
 
+/*
+ * Zvqwbdota8i - 8-bit integer batched dot product
+ */
+#define GEN_VEXT_ZVBDOTA_INT(NAME, OP)                               \
+void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
+                  uint32_t ci, CPURISCVState *env, uint32_t desc)    \
+{                                                                    \
+    OP(vd, v0, vs1, vs2, ci, true, env, desc);                       \
+}
+
+GEN_VEXT_ZVBDOTA_INT(vqwbdotau_vv_b, do_dotau_b)
+GEN_VEXT_ZVBDOTA_INT(vqwbdotas_vv_b, do_dotas_b)
+
 static inline float32 op_rvbna_bf16(const bfloat16 *a, const bfloat16 *b,
                                     uint32_t n_prod, bool altfmt,
                                     float_status *status)
-- 
2.43.0


