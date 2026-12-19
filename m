Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5548606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 02:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkO99qUM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xekEu-0004Qu-N1; Fri, 18 Dec 2026 21:32:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEq-0004Q1-UE
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:32:01 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEo-0000rO-Rd
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:32:00 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f066274caeso14720025ad.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 18:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797647517; x=1798252317; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=usyV/sEgjodBkJjK8TADazgdrkq0322lfBiVhMCG0nM=;
 b=kkO99qUMVi2T+WEzwshL6pNkDYq4BcsOduJTCVkm2eJyLOh9kiYJKo32C7zqdUY50E
 A4O0PGRFaBaBAzZg94ydTflvbgIfvr3F15u9X1q2mWe2I2YoFi9F/XI+2gDXC8B7SvgJ
 Q6tnQ70c82Z41mhDj0pBWSgr34VefZQxytczFXsryVV6tpAI3BzyFseuz7P6A82W6Jx4
 NezUR9mDfgmPDoAFLLo5HgyVpHfdnPvbGo1M7CEeBnhXbJa85RucmTRmPRroSSx5w70W
 rky9KFhwB+twCxc4/KweD/JwCTTwM8+asCyjKu8z8IFIRDL4/2l8ofVe8/UPIaXOJKCT
 WZ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797647517; x=1798252317;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=usyV/sEgjodBkJjK8TADazgdrkq0322lfBiVhMCG0nM=;
 b=bvBRJ2WIzwbN/mPgDp/K8VAXUA+P3o96luT2t/xauH9oQ4yi11fD/68pmV7sURBJD/
 KfsCPJsSJeFB48SfG05Btj23dQyEn/5826bL8p2ClVRB2JXjPdT5MmxlHH05VtTjuFBp
 OwGXXxrdC7XknqcWgYVyhe/89sBzoJjqNq/eiLWkRKFeVQpmlH+gujLRhg5xENWWXNai
 /OI/nbggvYBl1j9yV3PW08UMXei/bmiRc0pTt5j9c5oMSjxfdmCjqxEVGY4Lcs5xt5n7
 Hhhdhf7bF7Q4ryiqQYwziYvQ1H3P2ZyHif7/JTCFyj6wnQ1eLhaofRZ3sNTva1qjGQ2t
 lTyA==
X-Forwarded-Encrypted: i=1;
 AL+hErHo5549qJuY7CEZL6yGQbh2JZArhwYE2f11TayP+NJx8+BE4SdP9HPJ0yrBUQ7sGM0UKxCzHTjYX53p@nongnu.org
X-Gm-Message-State: AB4q+uH17/BANMg98gvPzIraAOPbf5yW1FEENJ9JwxuiN1/AjPfS6Dvw
 SMzGpGxUUZYwN1bjh0IVTcA6hRgwqj0dS022MlmcG52FAvFxzW7L8O5Q
X-Gm-Gg: AZFdTZdMf2/kaEWtrCMtqh6qW1KhHDAb57NWbnhQ4JZ/QH086H1OZc+VKGu0ER/oqef
 1UQzs5TnbCRheUMW11rQlgISJc3EegpTRM96Zp7MBKyiEiHU+Y9pV9lv4Vj9c5cGIwmATmTI6TD
 c5D/cZ1eyz5UVCzYDRP+LdAORTsh6OiDNxDzbhFtjmhHwWcLeV6iJM46OZ1zMBr//NE2QMv4RVb
 DfGWDrpIHpL3W9aKZTeQfjYCSZbzanPf9Zt2Q3uHAvvVwJFcDYbCGVakUPDINbUJEhXLc6OjVwS
 teCR1Ex+irYoEG4iEwbJiMILRGFIQ4f72vm1o0S28WyJyyTmgQ6qIlNPYtSK42sTkEQEDM6/yt8
 OofE+0oAO1mKTBzJolRg5yVBjtRN13il+gMvQffbGTvYgwFK9bZB06i4GY5mCcIgRui0ppNf6gg
 /BDqupPBCnboml6fu3HaiE9YMKrolS7evKHRWRLzX/UHHmEIJ9hEhC6/uiCSk39lsuxPqi597hS
 l5G0/7Q4QX0vDcgaNlQLjdoq5Qaba3qLuhPFERza9kQ75KGlIOiw+n+3KnknGFVIGc0GOeTdopG
 RHMdCMlifqU7IJxuLCLepAKAbAfk9bOzj1d7nnWbsBYQjoCR
X-Received: by 2002:a17:902:ce10:b0:2f0:2250:7abd with SMTP id
 d9443c01a7336-2f590d44660mr1909155ad.10.1797647517144; 
 Fri, 18 Dec 2026 18:31:57 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212a89sm2179295ad.24.2026.12.18.18.31.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:31:56 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 19 Dec 2026 10:27:12 +0800
Subject: [PATCH 2/5] target/riscv: add RVTSO memory ordering for vector
 memory accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-riscv-memory-ordering-20261211-v1-2-f14e5172d1bb@gmail.com>
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647502; l=6149;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=jTxJ250zOCVGfSm/1SXh8RklqQeLHG0LmVNNiuf8sig=;
 b=2Eew3KYu4waTPujRSSSoL/KMTMByyhKAS8fiVtLGZt3QX2hxyS3lCZb6QBUlwamLTBJnUWm43
 evyyRjR1mDOD4GF4Sj/1v4zOOr4dGAhR9lgBNXrpPX/U0Vl0SFv+Xr0
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V Ztso extension provides default memory ordering of:
    R -> R,  R -> W,  W -> W,  without W -> R,
but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
currently lack the ordering listed above. This may not satisfy the guest
requirements on hosts with weak memory ordering.
This patch adds the above ordering in these functions.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 56 +++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 6 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..0949884b426b7d0995c76d11c1fde9445a9dcac9 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -880,7 +880,7 @@ typedef void gen_helper_ldst_stride(TCGv_ptr, TCGv_ptr, TCGv,
 
 static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
                               uint32_t data, gen_helper_ldst_stride *fn,
-                              DisasContext *s)
+                              DisasContext *s, bool is_store)
 {
     TCGv_ptr dest, mask;
     TCGv base, stride;
@@ -896,10 +896,22 @@ static bool ldst_stride_trans(uint32_t vd, uint32_t rs1, uint32_t rs2,
     tcg_gen_addi_ptr(dest, tcg_env, vreg_ofs(s, vd));
     tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     mark_vs_dirty(s);
 
     fn(dest, mask, base, stride, tcg_env, desc);
 
+    if (!is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
     return true;
 }
@@ -924,7 +936,7 @@ static bool ld_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
     data = FIELD_DP32(data, VDATA, NF, a->nf);
     data = FIELD_DP32(data, VDATA, VTA, s->vta);
     data = FIELD_DP32(data, VDATA, VMA, s->vma);
-    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
 }
 
 static bool ld_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -958,7 +970,7 @@ static bool st_stride_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
         return false;
     }
 
-    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_stride_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
 }
 
 static bool st_stride_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -981,7 +993,7 @@ typedef void gen_helper_ldst_index(TCGv_ptr, TCGv_ptr, TCGv,
 
 static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
                              uint32_t data, gen_helper_ldst_index *fn,
-                             DisasContext *s)
+                             DisasContext *s, bool is_store)
 {
     TCGv_ptr dest, mask, index;
     TCGv base;
@@ -998,10 +1010,22 @@ static bool ldst_index_trans(uint32_t vd, uint32_t rs1, uint32_t vs2,
     tcg_gen_addi_ptr(index, tcg_env, vreg_ofs(s, vs2));
     tcg_gen_addi_ptr(mask, tcg_env, vreg_ofs(s, 0));
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     mark_vs_dirty(s);
 
     fn(dest, mask, base, index, tcg_env, desc);
 
+    if (!is_store && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
     return true;
 }
@@ -1045,7 +1069,7 @@ static bool ld_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
     data = FIELD_DP32(data, VDATA, NF, a->nf);
     data = FIELD_DP32(data, VDATA, VTA, s->vta);
     data = FIELD_DP32(data, VDATA, VMA, s->vma);
-    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, false);
 }
 
 static bool ld_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -1098,7 +1122,7 @@ static bool st_index_op(DisasContext *s, arg_rnfvm *a, uint8_t eew)
     data = FIELD_DP32(data, VDATA, VM, a->vm);
     data = FIELD_DP32(data, VDATA, LMUL, emul);
     data = FIELD_DP32(data, VDATA, NF, a->nf);
-    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s);
+    return ldst_index_trans(a->rd, a->rs1, a->rs2, data, fn, s, true);
 }
 
 static bool st_index_check(DisasContext *s, arg_rnfvm* a, uint8_t eew)
@@ -1135,6 +1159,14 @@ static bool ldff_trans(uint32_t vd, uint32_t rs1, uint32_t data,
 
     fn(dest, mask, base, tcg_env, desc);
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
 
     /* vector unit-stride fault-only-first load may modify vl CSR */
@@ -1193,6 +1225,14 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
      */
     bool use_helper_fn = !s->vstart_eq_zero;
 
+    /*
+     * See ztso comment in ldst_us_trans for more info on why
+     * the barriers are put around the loop.
+     */
+    if (!is_load && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     if (!use_helper_fn) {
         uint32_t size = s->cfg_ptr->vlenb * nf;
         TCGv_i64 t8 = tcg_temp_new_i64();
@@ -1244,6 +1284,10 @@ static bool ldst_whole_trans(uint32_t vd, uint32_t rs1, uint32_t nf,
         fn(dest, base, tcg_env, desc);
     }
 
+    if (is_load && s->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     finalize_rvv_inst(s);
     return true;
 }

-- 
2.48.1


