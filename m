Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F87606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 02:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIrR/KRx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xekEq-0004Pf-OY; Fri, 18 Dec 2026 21:32:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEl-0004Oi-N7
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:31:56 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEj-00081q-Si
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:31:55 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f533bc59c2so17283535ad.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 18:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797647512; x=1798252312; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rpzKwHTvVEQjUyIvDL2xOOL+3c0NBbb3myRiOxdnGnA=;
 b=fIrR/KRxGHA6mFsXhK9CPB/RPp5ckMtvY1/2+NbSKE3SD+qDVmnk841pkuOjqz98Z6
 k1jDAWKgUFCbb2Gcv6+jszby70+bZcxWw/g39mvIywJ2yknMY3MWZHkLodGoSB4H/8Yh
 KAfYb5EjaZbr6aQJ3ZNMzzRNfn3za+5J51A3fTDT/HZTGn2qcYqIn2g3SQ16EhzkE2f4
 yAi9re9a4b76aBAnt6Z33xye+gUIc2GSJayvxUp1yqOD107oLh1ZV+6/+QqLmbGtESik
 1sj0w9sqfOe4ZUVTlYT9BqvWB6pIGhDsa8/PBEpo19bCI2COLl9h2hVfbadye1jzKWed
 yIEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797647512; x=1798252312;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rpzKwHTvVEQjUyIvDL2xOOL+3c0NBbb3myRiOxdnGnA=;
 b=lYOGBSA1/SislbH4dxrXwxhzca25s//1HXtSuNIoYRXB5R1Ym40TSUVz516b63Btl8
 PjpHIftxtm9lcE45N5shkls/OSkEpNLn0q4yRDeZ+J1FrIPvzC9APMvnPHENXgMFYwEt
 ykwyBF2pXN5bCtNHjJ8KVMv+IckR7YxLycOzPzRcVES/1OqIOtPoAEqluNndWlbNpnkY
 1qi5/UA/lKr0jUZARfH3nvqzgydSnSZqf8mrUg9LD8kUQLEjhwK5URtOlhbsvAwzZp9x
 gNc8qK5Px/88Z2OUYus0K9277wGvkpR8pVtVaBfAda9ej1WFNNJfJ4KIWH95Tb+8scDC
 yIIg==
X-Forwarded-Encrypted: i=1;
 AL+hErEXdr5fjttrf5njZxdjRS2XMcqOJCVkpCX3XoFMGbQbXEHZ4oiwnCDDMQN5McbxVwmctmevG1T/7I7W@nongnu.org
X-Gm-Message-State: AB4q+uGVSKMqR46YRpl0EPKaEoxRXvPZqqDjExYR/P61iZmnycawH89S
 D62mhXz/LH6MX3eiOAgGFeHIXe5yKzCyyLVfouxrnPcI+SzsFiVZJ7G1
X-Gm-Gg: AZFdTZdGngzzNaRbQjGIns6uXWMmL1bUofdHzfVxsyRHIYKKBCbZptOK9tD3+KzOe+R
 9RDEShCCPq+OssdBV7P6p9FiTGZtArn7B4hzzdsIgeUo7fjjMXf2bSJvtG2xljc5FhFP+WUqxuY
 ld0E+7c7m/bpGE9gO2pU4tZ1PGwBRXsLmS/zsads61KntA1yhX3nocegnqV6NUv5Qi8WY/8T132
 D0b0/TLfFgYG/fKea/SEzBYTPnAjwF6eUV21RdJdxECIMjsppH3cqHbc7zarCdkjtNioYYytpQS
 QPlUUD7upAuNKaNdKZE0xQJMPcJLtyDLA1NV+IHxNyP7Z1q8YpOaFIVFexyKvndGTZBx7yd1Lly
 rY7BRYJwg6QKdNb5tTYJeeYDJPz3VVkQso5kNUWD9681elQADyUXfqiuWK5ECkiIQILg/CxU+E2
 wIRaGmwwLXot+lEVpbPRdO7teYvUkOVHDLKXp326TCd8EUPBdb+JM6vGN/mcwjCu5mD+z/ejmkP
 ldm/knHombvXy1KIVN1IrRTpWTwxsflyYd8ZVCGLd0MXjOgtcb54s8+xQU8LGOP2cbx+Jv4GOKG
 b+E24s/tNuPICPcVeMqGRTGLPX8AhJjjhBsIlICoP3HBR6b1pfP50R5nenA4Z0KrdBp4LQ==
X-Received: by 2002:a17:902:c40c:b0:2f3:fd5a:8d3 with SMTP id
 d9443c01a7336-2f58cfdb361mr2708415ad.67.1797647511803; 
 Fri, 18 Dec 2026 18:31:51 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212a89sm2179295ad.24.2026.12.18.18.31.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:31:51 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 19 Dec 2026 10:27:11 +0800
Subject: [PATCH 1/5] target/riscv: add RVTSO memory ordering for
 floating-point memory accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-riscv-memory-ordering-20261211-v1-1-f14e5172d1bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647502; l=3659;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=+Y5mLR1NEN27g0OMyDyMsgOu6cefnKEzWUVz5nbLO90=;
 b=wqY7PNxBCm1ag0IuyUsei79yuWAPWAFNPh5t1/EhEjmyCSJKohdgnj7Poupma874cKV5Oc4bn
 7E/c0AIpbWmAeondWvalXI7JQafgG0W+Vw7qa7DGt9FxO/dZm8gAPP/
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x635.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V Ztso extension provides default memory ordering of:
    R -> R,  R -> W,  W -> W,  without W -> R,
but trans_flw, trans_fsw, trans_fld, trans_fsd, trans_flh and trans_fsh
currently lack the ordering listed above. This may not satisfy the guest
requirements on hosts with weak memory ordering.
This patch adds the above ordering in these functions.

Reviewed-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvd.c.inc   |  9 +++++++++
 target/riscv/tcg/insn_trans/trans_rvf.c.inc   | 10 ++++++++++
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc |  8 ++++++++
 3 files changed, 27 insertions(+)

diff --git a/target/riscv/tcg/insn_trans/trans_rvd.c.inc b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
index 1be2bee9465d9d0cdc5195bf0ca37d7c542d09ed..462169002d29e4f3614772f479c6500ec0b78748 100644
--- a/target/riscv/tcg/insn_trans/trans_rvd.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
@@ -69,6 +69,10 @@ static bool trans_fld(DisasContext *ctx, arg_fld *a)
     addr = get_address(ctx, a->rs1, a->imm);
     tcg_gen_qemu_ld_i64(cpu_fpr[a->rd], addr, ctx->mem_idx, memop);
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     mark_fs_dirty(ctx);
     return true;
 }
@@ -95,6 +99,11 @@ static bool trans_fsd(DisasContext *ctx, arg_fsd *a)
 
     decode_save_opc(ctx, 0);
     addr = get_address(ctx, a->rs1, a->imm);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
     return true;
 }
diff --git a/target/riscv/tcg/insn_trans/trans_rvf.c.inc b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
index 636dec1664dea9a80d88d9c1c78f55339c517eb8..45563c624b4a14308687207947596f96233e7738 100644
--- a/target/riscv/tcg/insn_trans/trans_rvf.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
@@ -60,6 +60,11 @@ static bool trans_flw(DisasContext *ctx, arg_flw *a)
     addr = get_address(ctx, a->rs1, a->imm);
     dest = cpu_fpr[a->rd];
     tcg_gen_qemu_ld_i64(dest, addr, ctx->mem_idx, memop);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     gen_nanbox_s(dest, dest);
 
     mark_fs_dirty(ctx);
@@ -84,6 +89,11 @@ static bool trans_fsw(DisasContext *ctx, arg_fsw *a)
 
     decode_save_opc(ctx, 0);
     addr = get_address(ctx, a->rs1, a->imm);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
     return true;
 }
diff --git a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
index 4af717ce54caefa1c0fe4e148d781f2990b74d85..88a94d74c970c898dab910c7edc4e21bdad09564 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
@@ -65,6 +65,10 @@ static bool trans_flh(DisasContext *ctx, arg_flh *a)
     tcg_gen_qemu_ld_i64(dest, t0, ctx->mem_idx, memop);
     gen_nanbox_h(dest, dest);
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     mark_fs_dirty(ctx);
     return true;
 }
@@ -89,6 +93,10 @@ static bool trans_fsh(DisasContext *ctx, arg_fsh *a)
         t0 = temp;
     }
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], t0, ctx->mem_idx, memop);
 
     return true;

-- 
2.48.1


