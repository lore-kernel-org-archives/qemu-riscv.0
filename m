Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6983606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=H5RH9ZZ2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xipVa-0002sq-TI; Wed, 30 Dec 2026 03:58:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipVZ-0002s3-69
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 03:58:09 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipVX-000856-41
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 03:58:08 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so5535214f8f.3
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 00:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798621085; x=1799225885; darn=nongnu.org;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LFbEquA7rHd0rWgJO0eWJYCwQ0hRX+Xy3egir9/IB/A=;
 b=H5RH9ZZ2TSZt+hWb/AoBZZJnKXQRFGSUniCEY3u11DSruQR1S+o2s2r83x9qSgHffo
 XcDvQToNCjggcC+n6ZiVjFyPt5bwLLi4k1IrhqNwlmq4RWwKKn8S8oUlaE7gW6XBn59i
 CL45Jl6pmDLI/AoxwpHHgsU8KhZYkbMSgYLy93jriS6a3gmzrU0MuTlKlOUrDEFCHUE+
 ii+hFVSj37HTDiz0P8az4nppYIuVfcd5nxcqg4c+05PcBLFj5Al8niZeHfLdpzeQwigM
 an1HuxzXG81zf+DBiLUuf7hKIlSOAM9Bg0FYdDg3V+k+G7YdoprcuhnwW2g8xt44A21d
 tlEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798621085; x=1799225885;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LFbEquA7rHd0rWgJO0eWJYCwQ0hRX+Xy3egir9/IB/A=;
 b=ysPBWkhxZ//3jotukvryvOPEUO31FhQcsgAu/iWZdnE3ol7YQABb9AjARmt5yfG3F/
 3pAPlon0Wg0pFbHZoLP1zjHgChGoF/lQzAhrophVeZKjbqDLjlLSf556gLafJtgVHQZY
 8Z/uyQ9DLteKAsh++MIRHvzyoP16ha+femIvSGlGY6NsMNdG/JJKV98bXOqAf4lANeP3
 7SS2d1JE8Ye7aOyvEqlqtAnU+1qGLWOX65q1dlLTR75rAVYTPTxGWAKYsR0bO+fb/7PB
 Iysrh/jN6IWqCO5akIxz7eUiEifr2yQ1eYxuIbThpMv++xPCpzRjKrkSCmHWFKzDW1U/
 KBDQ==
X-Gm-Message-State: AB4q+uFxW7+xqQ0cGBLtKveusz4awy0EhcLtxi3eeBF3ysYNTwmxZKI8
 bfaW5ACjcxUhbqKGhO0sl1IcURUErKlfUiIMc5brSjP/ISix36ysa7kSoPHXUagDjH8=
X-Gm-Gg: AZFdTZdCpP1O1ZKXjT3H/l1AwSwFTHMFbGspuf0Fj2N2DvQKJmFWFnZqi26UH9Dz0SZ
 fG4mTFjGztXLbAcIOTqkptp/B4MiottgML8CYmz5J5FhXhcG2Ih5PPqZKwAdhqGl5t69SI1AO+6
 V/AoDZ33i0htgcAwC/Oof+/PqR+kuP3uoB46DHjYXUTC4VPefdYG7txiIDBoXxBnoVbAnqcjp1W
 kugFYRFK5PsLnepK8hpL/YjBfGRZjxcqKxHZJbPnjLNqyEdrTYs2iUha/jvRkWbFXRdWiesu8me
 PI+3pCw13epXzUmp709fEutXzh4VNgKUEMjUMagSOism954KA/2FBp9I5cRGAIXrmj1WDZap3oA
 xAZFwVLrNzlenva4OtYwyq845XNwuwZ3WAE+rk4K6sW4T1JDO1aQyR0hmBOaicK2CE7/zlHxlDe
 2ujoMyQrLHuRSpvlxMVXOoSzo0zKpbYeVa6lh4w6MQgWGoZ2HXvhx3zZANAZ6+r0Gjw/r9diIua
 Vzkglf0jhyWpVpw/IkKoWLtO6vHir50M/0yWbvSj9vLvGC7p7UOI76dO9i6PgOw0orkvWOPfmZH
 Y3i61HC8gS3DrMQWrTo+wpzMYz4LSCZv0gTLsCpNFjyjfnrtzR5w7Z1qSN97
X-Received: by 2002:a05:6000:290c:b0:4eb:67e3:f272 with SMTP id
 ffacd0b85a97d-4f00dc0458amr37646154f8f.36.1798621085074; 
 Wed, 30 Dec 2026 00:58:05 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm58781608f8f.54.2026.12.30.00.58.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:58:04 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2 1/2] target/riscv: allow misaligned Zalasr accesses within
 a Zama16b granule
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 13:58:01 +0500
Message-ID: <179862108180.913017.7478931422772045300@10xengineers.ai>
In-Reply-To: <179862047803.893444.2732522687925845030@10xengineers.ai>
References: <179862047803.893444.2732522687925845030@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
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


