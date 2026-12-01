Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FF3606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WLwDz4Qp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQKz-0003H4-DH; Tue, 01 Dec 2026 11:04:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJW-0008DI-Gn
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJT-0004ut-BH
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:42 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f0634667aaso47434365ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140958; x=1796745758; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6vGIXrlQdFX/Ox4VQGxFVCRmcUiq/hUtwXOqa3oMz+M=;
 b=WLwDz4QpCWe2eDEmQKh7gIdIU+dZ8tceCKLl7J1ud2wm6Tvg5C0ZMQ7M7+fSVTdp3q
 /J/P4PH83a8WTnXqDmhmoJ0rTAR0oVjTB/XO0GqV1O9Bx8PcrgIEtFjsx30MyCmlHmiH
 37/YzCf2txMIqAO4FVpZI65J0HpZrhPVfv25B9/jxWcOjtRPplbljw9X3daiUI+6ITmT
 HzVLduGuccAp1ngU9wn0amW+pJyyFhti5NNTk7jTJXtQv/1xrPzqylZhie3QpAxqMu3L
 LCp55HZ11pfKzJvbpjBz8P+qNPy7OIP5A6tFsa6W3Mh1+QjyOF7y+30r0nhZbZNjbrjI
 OVMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140958; x=1796745758;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6vGIXrlQdFX/Ox4VQGxFVCRmcUiq/hUtwXOqa3oMz+M=;
 b=MGENeDWvGuTecJT9Ja6x3QDeApjhw+3m7w8BJEOVaEw2vLXEAodSNDtsKuO8DHPDuL
 mxXKcRWpPsSuZORlSAUKG8LNWRyBWxTHoI//Ih+VFpiDy9Hs8g+IbZRg87EvHHShhiA7
 djfCEPRzzwPvq/E58h3SKm+K5lDLpVFcboaJeYI6ialE6VyHB4kdTFVA2oDUXxh9wheN
 Tq9c6G0Ekt7+JO5FEizCkSUwyAcbAJOu+RZg488vmiuaKb9HuJd+184NCjGOu5Ob9cXn
 gIbeMlQP+cEk4lqFRqJo88G+y6GqqCv/S8TD1rTXFxVHIHBgpOHX7a4WFgqYU8mpFrEp
 GN0A==
X-Forwarded-Encrypted: i=1;
 AL+hErF28MPGP2JoSkA3X3ONjLTDF/3bbMJpy+rJ2ecw4gGRDwvXQWSak3KENi7S4qMucRZ0UkLjyOsb/fmw@nongnu.org
X-Gm-Message-State: APuU4Z8HviT2WhwYx5pUmoqpz3SQ7GihjtFXJrX3oDUKYKkpepNEn07e
 XYgsHQvuF8iYJBm3srM8ghvwiSyXHUPdUA7mivsIBD1tfkgutT8A26EJwZoWSkfGoss=
X-Gm-Gg: AZFdTZeY9RcJaMPiGKKQ9qcpYI1/6atN4XWBxUTpWkjkvLOIXCwMwQMgSb3DsXI7ddh
 oDaWgYyyQewhX1YPO18oXiHDseRL3BczbUN5OMqr42s5bEZc/aJ10FzdceNQBZmB0pgR+S0H9JF
 GH4rHg5JzRMvamaWCcnjufMaZnEQIIkoKHHZwT/Jl40ZmP4RagEeCK+j5ay0GPCZ/vYjk6VFT7m
 tiCI7DFeJ1ecHd+FHcdwVVc+vISVTKDF3KdGQBfIJNZZMYtD7w5AoOKvdjIaCRJ/1mEog7NdBaR
 Ciw5vbTT04jv4X65ZHXji7nXIFaVhTd24yogHIhWMJeQ0jCl7ykiSvz/EkMqFNquYUrt8IbaAEr
 +ahxLfjAdmtoCelUKunHI0MuhZLFHD0PwTr05jH3kaleQVFtwq7BsZZr1h8CuAILS0KgR1AWPuO
 x4M68kqVTzlLxNCahFce16vqGxboJI3+h79tCiSHUerk9L/Ua1z8nUldyQcFXXABkLBaZfF+TE/
 8nrG5JqSaETpdTAhbtN4HGJQn8QTBzJQ+9HJlLTwvG5Bko9vkB91jGOpo85I8u1BjI1FJt+VQ5q
 f3C6WeR8VhuqTvL3r/LywXDbhZuV4B8FlIPppjZZ0NUOrzu++zTVNrTgFJdJq+5KW4EEa772f02
 TOx2LZd2RY1hubWHiEBS76OtuMxMKWzerHnyD/2vWA7yyIbvXIg1ibF7Oxc1/TPlNBjIsQNmc7G
 06UYJ2esJQq2NU8Q==
X-Received: by 2002:a17:903:2408:b0:2f0:4e28:7679 with SMTP id
 d9443c01a7336-2f04e287795mr274730875ad.14.1796140957618; 
 Tue, 01 Dec 2026 08:02:37 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:37 -0800 (PST)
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
Subject: [PATCH v1 28/38] target/riscv: rvv: Implement Zvfwbdota16bf
 instruction
Date: Wed,  2 Dec 2026 00:00:48 +0800
Message-ID: <20261201160100.1911581-29-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x636.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the vfwbdota.vv instruction from the Zvfwbdota16bf
extension.
This instruction performs a batched dot-product operation on BF16
vectors, accumulating into FP32

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/helper.h                       |  3 +++
 target/riscv/insn32.decode                  |  3 +++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 22 +++++++++++++++++++++
 target/riscv/tcg/vector_helper.c            | 12 +++++++++++
 4 files changed, 40 insertions(+)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 8493b140059..a486f1b77fb 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -1406,6 +1406,9 @@ DEF_HELPER_7(vqwbdotas_vv_b, void, ptr, ptr, ptr, ptr, i32, env, i32)
 DEF_HELPER_7(vqwbdotau_vv_h, void, ptr, ptr, ptr, ptr, i32, env, i32)
 DEF_HELPER_7(vqwbdotas_vv_h, void, ptr, ptr, ptr, ptr, i32, env, i32)
 
+/* Zvfwbdota16bf - BF16 batched dot product */
+DEF_HELPER_7(vfwbdota_vv, void, ptr, ptr, ptr, ptr, i32, env, i32)
+
 /* SiFive Custom int8 Matrix-Multiply */
 DEF_HELPER_5(sf_vqmaccu_4x8x4, void, ptr, ptr, ptr, env, i32)
 DEF_HELPER_5(sf_vqmacc_4x8x4, void, ptr, ptr, ptr, env, i32)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index 8a06547a570..00ed64b73fd 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -1105,6 +1105,9 @@ vqwdotas_vv  100111 . ..... ..... 000 ..... 1110111 @r_vm
 # *** Zvfwdota16bf BF16 Dot-Product Extension ***
 vfwdota_vv  100100 . ..... ..... 001 ..... 1110111 @r_vm
 
+# *** Zvfwbdota16bf BF16 Batched Dot-Product Extension ***
+vfwbdota_vv 101100 . ..... ..... 001 ..... 1110111 @r_vm
+
 # *** Zvfqwdota8f OCP FP8 Dot-Product Extension ***
 vfqwdota_vv     100110 . ..... ..... 001 ..... 1110111 @r_vm
 vfqwdota_alt_vv 100111 . ..... ..... 001 ..... 1110111 @r_vm
diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 7d5bb1a1139..4eb12f62d4b 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -4292,3 +4292,25 @@ static bool vext_vqwbdota_check(DisasContext *s, arg_rmrr *a)
 
 GEN_ZVBDOTA_INT_TRANS(vqwbdotau_vv, vext_vqwbdota_check)
 GEN_ZVBDOTA_INT_TRANS(vqwbdotas_vv, vext_vqwbdota_check)
+
+#define GEN_ZVBDOTA_FP_TRANS(NAME, CHECK, EEW_VD)                \
+static bool trans_##NAME(DisasContext *s, arg_rmrr * a)          \
+{                                                                \
+    if (CHECK(s, a)) {                                           \
+        gen_set_rm(s, RISCV_FRM_DYN);                            \
+        return zvbdota_trans(s, a, EEW_VD, gen_helper_##NAME);   \
+    }                                                            \
+    return false;                                                \
+}
+
+/* Zvfwbdota16bf - BF16 batched dot-product extension */
+static bool vext_vfwbdota_check(DisasContext *s, arg_rmrr * a)
+{
+    int32_t sew = s->sew;
+    int32_t vd_eew = sew + 1;
+    return s->mstatus_fs != EXT_STATUS_DISABLED &&
+           vext_zvbdota_base_check(s, a, vd_eew) &&
+           (s->cfg_ptr->ext_zvfwbdota16bf && s->sew == MO_16 && s->altfmt == 1);
+}
+
+GEN_ZVBDOTA_FP_TRANS(vfwbdota_vv, vext_vfwbdota_check, MO_32)
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 6e4c3196f9f..855b5b1d734 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -6178,3 +6178,15 @@ void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,  \
 GEN_VEXT_ZVDOTA_FP(vfwdota_vv, do_dota_bf16)
 GEN_VEXT_ZVDOTA_FP(vfqwdota_vv, do_dota_e4m3)
 GEN_VEXT_ZVDOTA_FP(vfqwdota_alt_vv, do_dota_e5m2)
+
+/*
+ * Zvfwbdota16bf - BF16 batched dot product
+ */
+#define GEN_VEXT_ZVBDOTA_FP(NAME, OP)                                \
+void HELPER(NAME)(void *vd, void *v0, void *vs1, void *vs2,          \
+                  uint32_t ci, CPURISCVState *env, uint32_t desc)    \
+{                                                                    \
+    OP(vd, v0, vs1, vs2, ci, true, env, desc);                       \
+}
+
+GEN_VEXT_ZVBDOTA_FP(vfwbdota_vv, do_dota_bf16)
-- 
2.43.0


