Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB229606A683
	for <qemu-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 16:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=jjI8zsUE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiDbe-0002nx-MJ; Mon, 28 Dec 2026 11:29:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiDbc-0002nb-Dn
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 11:29:52 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiDba-00081g-5M
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 11:29:52 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so28941375e9.1
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 08:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798475388; x=1799080188; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wfmUW/gWNdC89rTFovinTm8Qef9PcUR+jc5qYhuprYs=;
 b=jjI8zsUEhvghPzDB8Phuel7tp+FBq4Cb6z196/3X4VnFrzsnKQSWKDY1mpGI7h+IZN
 BjXtSpG5Q/cGIWfIAvGpFkqBJNurBFY9q8Ckx66vnNbGXIVNSCErR1nC/flndSprfzEM
 hq9abxCmAuVTAmRDhwRnSWdShkI4WeY0dx1IjUhm7PyQvrMffv+dTbiFxWVxqY8gAZXk
 Mwq2E5XIO/1PnBxbu7OyXqIedLeZi9tpF5B+7tBpcWlBpnI4tSN9re9bMWBbnSGf9HTB
 OStGbQZt01YwaK8pUZKNaMJFvgBXBA7IjTwUBCt9s581K4bk0WoQKCNbkEYS/rIZgYNK
 kb/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798475388; x=1799080188;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wfmUW/gWNdC89rTFovinTm8Qef9PcUR+jc5qYhuprYs=;
 b=U/A986tasGt02Qu7FRuN/au07mZMNTjyQXBoP2lLemw5aLfEVWyZTKz58BVleju+wM
 UPrHhhLY4qTscqMF/J/l8j1BkInU5k4XJFJ2AhPefHY4734OuREOq/zuto7wX5jb+ODC
 B7cg6im4i9A02szRF2p7gv9h3V4ZsFS3o/AvACkG9jXBCBKkaKr/EWJJgKYuLj0iDE2T
 MFuTFj06JDa1EhXTtoIoSxuQR0s0mt+FD40ngN9dMUqcbcV7vD++tdKYvqIe+e1ILs1z
 UZRAWBEnC3IpdbZcNNqeyxU0HvgFZ9Je23+NQEHAU/U939/a9SGOMFb19amLlZH9fL5F
 aFGA==
X-Gm-Message-State: AB4q+uEOGlGsj0Gs2EpQoMjktEa1VOdr6SHwpc2VSV5lC3zQMcJhqbxT
 /0FFqFe3JNUdg+h6UAGg/GJtDl3cQtojPbMzSohvEdutn96dPhZ8HTSAPuao3hfYKmQ=
X-Gm-Gg: AZFdTZcYVwe3QBEo161NSU7fdX0Ej7w9ghCO3ggZoFJ1xONJciEAYsC9BqjG9lOfcAc
 ZtuV5dfxq+0MuiSttTkwNo5iycw4s9xXZ1LW/qIUDEz9s0TM7UYBUW+dLFtCurTTrI1u68rMnju
 ybGuE78xjqF0tJTWSs2G790DKlKUS3OQ+sxGb2TUDfGfVRg7lrLw1Tv282DrCc4DVGsAvZnPuOE
 mxKDJyti8SNf5QwPHVal8r0pR4Z5Bzgt6+Wm0urcEx0Mmtxb9MNKERv5PiLq5oNBNOQWWJxYmRI
 x0a61rgCo+f8TwyNr1kT7R1IQTMn93BwKXKgLDq+71FRppaYL4kfNziB1qZSP/yST79oeA/GMHa
 8DjK2ZvDCZLUyDC144FRrEwNsPnPwTAizWjxqhqZ1tK8wTGPQiQbQ57M9/c2q2QsaiiSOvFmbhg
 HMHj49PZWKIWRJbkZRjvovwzo/CqlijX9ZrE90TLEGi8+LeUFbGX9HrN8sV2yu3he1tBQLnhgSW
 aV5ylb+POW8omG3thoxHZve+Ddw2kT3CvIooIxB/iVryz28/plfT3lkFbA6XV//AKpVEiuns5s4
 CRzQi0djMyvbiAF6aKTjV+6HImGD5ufJLK40zYwMfQ8UTMBPK6kqhIiUKCUK
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id
 5b1f17b1804b1-4bdcf85bb9bmr271721235e9.4.1798475387961; 
 Mon, 28 Dec 2026 08:29:47 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm486563985e9.3.2026.12.28.08.29.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:29:47 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: allow misaligned Zalasr accesses within a
 Zama16b granule
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Mon, 28 Dec 2026 21:29:44 +0500
Message-ID: <179847538467.1475985.10657379173124544441@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x329.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The misaligned atomicity granule PMA applies to the load-acquire and
store-release instructions of Zalasr: if all accessed bytes lie within
the same granule, the instruction does not raise an exception for
reasons of address alignment. Zama16b makes the granule 16 bytes.

gen_load_acquire() and gen_store_release() always set MO_ALIGN, so for
example lw.aq at a 16-byte aligned address + 2 raises an
address-misaligned exception even with Zama16b.

With Zama16b, check at run time whether the access stays within its
16-byte granule. If it does, do it without MO_ALIGN. If it does not,
the access is misaligned and must still raise an exception, so keep
MO_ALIGN on that path.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5276
Fixes: 26154585c69c ("Add RISCV ZALASR extension")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
This touches the same lines as WX Chen's "target/riscv: Fix memory
ordering for Ztso and Zalasr" v2. The changes are independent; I can
rebase on top of that series if it goes in first.

 .../riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 57 ++++++++++++++++---
 1 file changed, 49 insertions(+), 8 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
index 28d9b13c..2b950651 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
@@ -16,6 +16,53 @@
     }                                \
 } while (0)
 
+/*
+ * Zalasr accesses must be naturally aligned, but with Zama16b an access
+ * whose bytes all lie in one 16-byte granule does not raise an exception
+ * for reasons of alignment.  An access that crosses the granule is never
+ * naturally aligned, so doing it with MO_ALIGN raises the usual
+ * address-misaligned exception.
+ */
+static void gen_zalasr_access(DisasContext *ctx, TCGv val, TCGv addr,
+                              MemOp memop, bool is_store)
+{
+    TCGLabel *cross, *done;
+    TCGv off;
+
+    memop |= ctx->mo_endianness;
+
+    if (!ctx->cfg_ptr->ext_zama16b || (memop & MO_SIZE) == MO_8) {
+        memop |= MO_ALIGN;
+        if (is_store) {
+            tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop);
+        } else {
+            tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop);
+        }
+        return;
+    }
+
+    cross = gen_new_label();
+    done = gen_new_label();
+    off = tcg_temp_new();
+    tcg_gen_andi_tl(off, addr, 15);
+    tcg_gen_brcondi_tl(TCG_COND_GTU, off, 16 - memop_size(memop), cross);
+
+    if (is_store) {
+        tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop | MO_ATOM_WITHIN16);
+    } else {
+        tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop | MO_ATOM_WITHIN16);
+    }
+    tcg_gen_br(done);
+
+    gen_set_label(cross);
+    if (is_store) {
+        tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop | MO_ALIGN);
+    } else {
+        tcg_gen_qemu_ld_tl(val, addr, ctx->mem_idx, memop | MO_ALIGN);
+    }
+    gen_set_label(done);
+}
+
 static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
 {
     decode_save_opc(ctx, 0);
@@ -29,10 +76,7 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
         return false;
     }
 
-    memop |= MO_ALIGN | ctx->mo_endianness;
-    memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
-
-    tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
+    gen_zalasr_access(ctx, dest, addr, memop, false);
     gen_set_gpr(ctx, a->rd, dest);
 
     /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
@@ -79,13 +123,10 @@ static bool gen_store_release(DisasContext *ctx, arg_sb_aqrl *a, MemOp memop)
         return false;
     }
 
-    memop |= MO_ALIGN | ctx->mo_endianness;
-    memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
-
     /* Add a memory barrier implied by RL (mandatory) and AQ (optional) */
     tcg_gen_mb(TCG_MO_ALL | TCG_BAR_STRL | bar);
 
-    tcg_gen_qemu_st_tl(data, addr, ctx->mem_idx, memop);
+    gen_zalasr_access(ctx, data, addr, memop, true);
 
     /*
      * Zalasr annotations are always RCsc: per RVWMO Rule 7, the store
-- 
2.43.7


