Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D58606A329
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6yAQb3y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgkJ-0003qu-Ve; Wed, 02 Dec 2026 04:35:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xYgkI-0003pN-GJ
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:35:26 -0500
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xYgkF-0008Ra-4v
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:35:26 -0500
Received: by mail-pj2-x0a.google.com with SMTP id
 d9443c01a7336-2f0f18feff0so17924385ad.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204121; x=1796808921; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xl19peAFKWak6HbpkRR2aHGUByjgnRoCUrz3hZCAHQc=;
 b=g6yAQb3yQSJkL88OtsIUFwDl4YuvXUQal7J5xx7zb/LnY4qOwm7wYAy1XdXCDbFDMb
 MSAZ8zl4CAhvZVJiEYFnb5huc2PaHUg/nBhhfE2bnkReIyQZM1qoBEksivsrVPdYrTSs
 G8Qi+PiZZbGu13SMTjHOhSePDk96AFxt5ScxR5BMeLMjRq2QOI5JnT3WCtEGoXrF70Di
 OvrRe+s7XZhMjoUIzjIdgCaWm3rAkiP6Nf4l2icWWpC810Yb71GOipgLu6jP7sluZrlz
 FvfQe2v9xhONEINWpHcR/XRX/MMVV3WCbTNVAl9pJIkEw1GqLQwoVkJnBnLa/dOErf1o
 Hzwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204121; x=1796808921;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xl19peAFKWak6HbpkRR2aHGUByjgnRoCUrz3hZCAHQc=;
 b=d6hybs0AwVDgftlWkXLkkzYdNqX52jLzdVVDu2xfRBNaiAkV02/7nEIlWeVnLpmFze
 8TmPi04DuicP8wht8x3m8nnbWA3zNCfKyjmMb02/8bVsSMJGAAWZpYWcZhYgiVoAFgla
 T755MrC0V+vDuupaWkIdNLS3jmm3sbvPC6DAGbpfQ7hmOkpLONMiFecRQpjWveIFCWK4
 jT6LFGLDUon7pEjo1PtFM+oWdgahBLK2NtDpr6aAQKhADwZtXTxjat/qea9BUiwFOoZ6
 UKtw7CgYW+1wsw3Zq9bGC3dXJvNBBrg0huVuTu+IKBj/TP3VLL8ABZqFGZ4pOtdN4pzr
 9WTA==
X-Gm-Message-State: APuU4Z/nslt29nn3+MJRqNm5JtXiGyGo6L8ZtW/X8VUuzOm7jZVg9v7/
 67pKRKnnCQ5TlFieZoifHnjsNs0xicurc8YbjAty+ZMEwqrfRmxzGlGL
X-Gm-Gg: AZFdTZcrQ2UxWqVCu+wd4xdx/hrEpb1mQIvNovrikWAVvfudP95EfPOGpxzRiOm4zNM
 z7R9szmpzmJDfkMIVx6z4+dDzFb/rt+MVL534mwAuT2l5CMOGUqTGKHGKnyH05daAwstNoszc9i
 QlIqOqEwLwwFgIJIcMIjhR1DO6yHVjP0QSRiJ1ToTiih46rVcNJ62rGHAFvpdHdNuM2ptrzUayj
 bQL/ZOwZuYP7B60wSpM9Sxq7kP4ui4wztHiEsa0Aa9Un8TMUuE2zVImO/7X9mh4MKW0xOPe5XaV
 7EhLreM7fEKUI7F9cL9V47sGoO1xd9kZ6b6f8lGluW+na7ANXmX+yRuWN68qdPCL7u9XHQTJwbg
 K45g4XjZpbYVhEXDaz833iE2S9ID9IdHUnC3ZLftKdqn9QzRa/D1Je/NFD2bouKwBBbcwcBY58p
 bj+4FBViSpS5wxfYRgmmt95ONR+G+StC5oWP6gf2Rcop54MKL6jaP44wE+BtjfF3nWMPN68OeEE
 qaDe2z1UAJdUE2R93aH+pye3gU+ybvX8pbe4/0lbimOgAQDXHE+m0IbbaFLZKNkTcbRzSK90wXn
 Py8wZgx1DkegsE9LKkgOyEGhB+QuDeqTXrL3+KFhEmjuYRQeE52/tTm3ZL4azmv6v4E0yJblUhs
 a
X-Received: by 2002:a17:903:41c3:b0:2ed:acb:aa95 with SMTP id
 d9443c01a7336-2f0ea5c0e46mr217702115ad.32.1796204120535; 
 Wed, 02 Dec 2026 01:35:20 -0800 (PST)
Received: from Dell-WorkStation.localdomain ([138.2.118.134])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1f2csm200211265ad.22.2026.12.02.01.35.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:35:20 -0800 (PST)
From: Zephyr Li <fritchleybohrer@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH] target/riscv: Fix RVF-only GDB FPR writes
Date: Wed,  2 Dec 2026 17:34:55 +0800
Message-ID: <20261202093455.241264-1-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::a;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x0a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RVF-only GDB register feature advertises 32-bit FPRs, but the
write callback loads and reports eight bytes for every FPR.

Register accessors alongside their matching XML feature so their width
also stays consistent if a guest changes misa after registration. Load
and report four bytes for the 32-bit feature, and NaN-box the value in
the internal FPR. Keep the full eight-byte write for the 64-bit feature.

Fixes: 5371f5cd7170 ("RISC-V: Add hooks to use the gdb xml files.")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4427
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
---
 target/riscv/gdbstub.c | 40 +++++++++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/target/riscv/gdbstub.c b/target/riscv/gdbstub.c
index 50e834e367..3138bf474a 100644
--- a/target/riscv/gdbstub.c
+++ b/target/riscv/gdbstub.c
@@ -109,29 +109,47 @@ int riscv_cpu_gdb_write_register(CPUState *cs, uint8_t *mem_buf, int n)
     return regsize;
 }
 
-static int riscv_gdb_get_fpu(CPUState *cs, GByteArray *buf, int n)
+static int riscv_gdb_get_fpu32(CPUState *cs, GByteArray *buf, int n)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
     if (n < 32) {
-        if (env->misa_ext & RVD) {
-            return gdb_get_reg64(buf, env->fpr[n]);
-        }
-        if (env->misa_ext & RVF) {
-            return gdb_get_reg32(buf, env->fpr[n]);
-        }
+        return gdb_get_reg32(buf, env->fpr[n]);
+    }
+    return 0;
+}
+
+static int riscv_gdb_set_fpu32(CPUState *cs, uint8_t *mem_buf, int n)
+{
+    RISCVCPU *cpu = RISCV_CPU(cs);
+    CPURISCVState *env = &cpu->env;
+
+    if (n < 32) {
+        env->fpr[n] = nanbox_s(env, ldn(env, mem_buf, 4));
+        return sizeof(uint32_t);
+    }
+    return 0;
+}
+
+static int riscv_gdb_get_fpu64(CPUState *cs, GByteArray *buf, int n)
+{
+    RISCVCPU *cpu = RISCV_CPU(cs);
+    CPURISCVState *env = &cpu->env;
+
+    if (n < 32) {
+        return gdb_get_reg64(buf, env->fpr[n]);
     }
     return 0;
 }
 
-static int riscv_gdb_set_fpu(CPUState *cs, uint8_t *mem_buf, int n)
+static int riscv_gdb_set_fpu64(CPUState *cs, uint8_t *mem_buf, int n)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
     if (n < 32) {
-        env->fpr[n] = ldn(env, mem_buf, 8); /* always 64-bit */
+        env->fpr[n] = ldn(env, mem_buf, 8);
         return sizeof(uint64_t);
     }
     return 0;
@@ -348,10 +366,10 @@ void riscv_cpu_register_gdb_regs_for_features(CPUState *cs)
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
     if (env->misa_ext & RVD) {
-        gdb_register_coprocessor(cs, riscv_gdb_get_fpu, riscv_gdb_set_fpu,
+        gdb_register_coprocessor(cs, riscv_gdb_get_fpu64, riscv_gdb_set_fpu64,
                                  gdb_find_static_feature("riscv-64bit-fpu.xml"));
     } else if (env->misa_ext & RVF) {
-        gdb_register_coprocessor(cs, riscv_gdb_get_fpu, riscv_gdb_set_fpu,
+        gdb_register_coprocessor(cs, riscv_gdb_get_fpu32, riscv_gdb_set_fpu32,
                                  gdb_find_static_feature("riscv-32bit-fpu.xml"));
     }
     if (cpu->cfg.ext_zve32x) {
-- 
2.43.0


