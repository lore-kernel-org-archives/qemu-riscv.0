Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1862B606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 02:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KR4m8bZd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xekEx-0004SQ-7w; Fri, 18 Dec 2026 21:32:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEt-0004Qn-SE
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:32:04 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEs-0001ce-6J
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:32:03 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so18724605ad.3
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 18:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797647520; x=1798252320; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XPMsjzstEOYaQfrx21BfegQ5XTY9lYnC8fHS+IycC/U=;
 b=KR4m8bZdjDEziDIbV3X/TzBM2NaT5t3jnF+U6jhmId1lQk4bhZMxxf+6q9InXZV1H5
 DPmYW6vIOZodEPGht4iOyZDxWizSCUaRUggyful+7dBcTR1HylrUOHN013K/UI+jU97E
 0K3TTS5E8dPrXK43n1GSDMx1tyNasboRks8zDqNwPhiSH3MjsydLqYEM0dTzHPiMYr3i
 CmpLKPP3VfnCPRJfDpC1qt6TJjx16yq+orfBA80Dfjvo6/q6ApF+WA9ymWS2ajj11KP/
 3HkxAKxSfGUBYIuN+epTy4SmxP5Ax15EhH2c4ytUhr5JcOdiHc+Jc1+28bzIk/ud4ofB
 qXyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797647520; x=1798252320;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XPMsjzstEOYaQfrx21BfegQ5XTY9lYnC8fHS+IycC/U=;
 b=IXxOgQOI53vRfaz10vuDjQtT1rR/Wv3r/rCe3DLC3F5u8/TY+ZGt9KJd2CMmvhnooN
 MI4dMV30od3OBVd2BwLrDvVCBP9bZiy0QyVEU/eVZH1kCB4zX0KIuU6tptZFnosrdgfq
 Ac9bL+PfMnJBVVU5i9e1I/zmJY+CxDtwYvOkBMLVw1G2p6loVuehnicM9bwvjOfcnmPQ
 976da1zl9F/XZ4GYxfIuaGfdmhvzUE2GvCQ3G6SUCRdWclG9ROYJCAhI6eNS0EANgW0H
 wgPgOE+fNujk42m1SXYe9jUaXbbnm00Uhxis73ZO2q3EhHhEkqunQk+An1FoMmgQ3Hrn
 Okhg==
X-Forwarded-Encrypted: i=1;
 AL+hErEpSDGC5/GMbTdlsxPIQFgB/GLBXezZqYRt4gngfci3VLXqn2jk6hbyQYGkAWgwGRfw/G7cwUIsy9jB@nongnu.org
X-Gm-Message-State: AB4q+uGobRePgNbPLHHXFHQ3OXPvYkWwaZ0/KHGL9Gph8XgcwrtKoaun
 GerWUsTKEM+9QhM6j5X5TbsVq0harXmF0wizI2mNo5vfJPeBlvDNlS/1
X-Gm-Gg: AZFdTZcBWnTPsuTt0pc/gocnU5IzzHjY0YwtrtleQi018SFecA1YwRQVC5b8HnTTO1E
 exXB42aTI3jNr4PW184lqU2ERAm/CRAOctD9tlA0lfZxyFfKDDV+EKt3OoEYicIgQc7j5hfgGBW
 mEaPV2frfIGeN0DswbkkBV/StSPaVZsaNyLrU3o7B4eqn9Buvpxeu6LNvZ3b90hqyaq7gvI6K1r
 LVBdnOhNvFzf06/A0/GhKOlK5RzbWzhq1Xsp2m8KobKukKpc+yY2ifKxH2cYlA3mIWvqCpyFnYy
 hAI8GribqbCv1Eq1GnqkJczFLUtQCnSFfAzzNEsEIb3/DtOdCXCbzuRjb3RqHDJ7cPkgrY4e02B
 jKSeX3VGE/VPBdvjjLNrjBMD2FkIVxnh5goZxSHijKd4zJHhox3OEz9rfShHyNsWVHqyzKEkSfS
 bIX+Dgj/2MfH3x6ua8McGO0hvvOaRQKNRUZY+jw4Rr2Ojjke90L4FMDUqpzPiop//BR2f4cMJow
 og1Ew1/cr0Z8TqdSWxg3S3HqGVC8YfqlcY8TFRlF14PbzqZOKkXJ3PpaWplnoGNOkZg2JqSLrKu
 Xe5smKx71FZtF3fZHEgxTbwYMMxNm3Vd5HO8aP+fAWFHapBBZQ==
X-Received: by 2002:a17:902:e5c5:b0:2f1:7129:3222 with SMTP id
 d9443c01a7336-2f590f2ee0emr2251015ad.62.1797647520500; 
 Fri, 18 Dec 2026 18:32:00 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212a89sm2179295ad.24.2026.12.18.18.31.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:32:00 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 19 Dec 2026 10:27:13 +0800
Subject: [PATCH 3/5] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647502; l=2136;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=GElrpabi0oHUY0feuExwmFvy+DoouOIfT4YrswyRnwM=;
 b=VgWrcmRbZjIP4u0Fa3+x3XLe/52RqwqNjGjrazF44koE0IyreNl15xnZvYLnmYLyoq1SGEGX1
 40W99rS006MCgrij5rZ/g3YUXJA++y/CbtaRAB77mlIIa9GnNOT12vY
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

The RCsc ordering required by RVWMO Rule 7 was fixed in gen_store_release.
But in gen_load_acquire, a release ordering of RVWMO Rule 6
is needed for .aqrl instructions provided by Zalasr: lb/lh/lw/ld.aqrl.
Current implementation doesn't provide any memory barrier before the
.aqrl load instruction.

Add a memory barrier before the load instruction to satisfy the required
release ordering.

Also relax the memory barrier after both .aq and .aqrl loads to
enforce only the ordering required by acquire semantics (R->R and
R->W).

AI-used-for: code
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
index 28d9b13c55ecf48a6fbb3ba3c7f384b5e978659a..9dec4bcb879d79d5f44b706bbc93ef0cd60efdf1 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
@@ -22,7 +22,6 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
 
     TCGv addr = get_address(ctx, a->rs1, 0);
     TCGv dest = get_gpr(ctx, a->rd, EXT_NONE);
-    TCGBar bar = (a->rl) ? TCG_BAR_STRL : 0;
 
     /* Check that AQ is set, as this is mandatory */
     if (!a->aq) {
@@ -32,11 +31,16 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
     memop |= MO_ALIGN | ctx->mo_endianness;
     memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
 
+    /* .aqrl requires release order. */
+    if (a->rl) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_ST_LD | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
     gen_set_gpr(ctx, a->rd, dest);
 
-    /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
-    tcg_gen_mb(TCG_MO_ALL | TCG_BAR_LDAQ | bar);
+    /* Both .aq and .aqrl order this load before later loads and stores. */
+    tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
 
     return true;
 }

-- 
2.48.1


