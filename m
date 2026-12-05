Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14282606A322
	for <qemu-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 03:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06A2d2aJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZgMA-00055E-6Y; Fri, 04 Dec 2026 22:22:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xZgM5-00054x-O2
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 22:22:33 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xZgM3-0003x1-5Y
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 22:22:32 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f1a4443407so10015715ad.3
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 19:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796440949; x=1797045749; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PEtCO9YXjSD7uAtF8yzJ9m5rAHY4fTzkioHh7PN6PyE=;
 b=06A2d2aJo191Ce9c74eTkyLpkfg8k5/Fv6W/s/X1iLw56G4qmlBYb4kpXEKTEDMuXX
 F5eEPMW2+YeZbTFeQRhORN0gjVFntZ25RSfHLG7fxRdkrbyW/tVjgHPwn4Jbv+w03PlW
 /8Kcb7C1lbEpU/5wewH3olLWzvB2QheQBGHTo6dq/Z4RSyNjq4mPuFO0dRTnktk53Oho
 TNNbJOxBFvK5POTcRijpn3VEyuAHIedp2hX3qYwEonL840SzpKCMX8u9jz26Jkw4Dnyu
 xW9kVV8zbG57eki7pALH5N8EBZiylBf9LkENsrPJHHy2bIhcWCTi/OTfStFTtTNsJpvC
 usOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796440949; x=1797045749;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PEtCO9YXjSD7uAtF8yzJ9m5rAHY4fTzkioHh7PN6PyE=;
 b=ncruw1hM8Mr5DtTT3C3FMlIpG7wWXGOb43/sRnVkSIpgJX/jTApCJV7MaQu6ZRSbte
 +0VllMb/KKgfUHGlx68tqFNDk9UepfQu8j1QGuy3oJM/YAT8Ns08FiRGbZZGwNuGcDUn
 TriEeM3QiiojWppz17AWL1FpV9Pn/axnbo3rv4Lxqkg+jgyOOpNOEoIAg1n5xay81e5k
 X34gjWIFRVq4zH7qGw02PWPx61xsRmRLQxhAxqi1MCFnewa5JXKGG5sOuBWQX5wZoQ8y
 Sm0zF13kPDn0A6caMQkToK/Nvi3WOJt6BnKBe/94NYcvb+bDDxueK30x+UX9i8p/bkIO
 +36w==
X-Forwarded-Encrypted: i=1;
 AL+hErGCsEmkigW3DaKl6OEX1MasSk3fGbovTskCz8nMaEP3vIRIgO9e9f5M1VGZQ14TFwvOmyCFiajW8Hq9@nongnu.org
X-Gm-Message-State: AB4q+uHFy3cwi7ju+4oz1/7MnA33n/zaWc2UoHktO9aYwMLM9/WUAuxC
 w+B1WQo8VZPviL5SZPJ11wPI8E7sfqxoHu+3VnFIw3yC0YikP0Bk4siQ
X-Gm-Gg: AZFdTZc83EaWfR+u+g0r+RIZasm/tvcQKpLB0phwEx5QkTZ4fYhnGuetbUfHYko8WFa
 14AuyJMwLHVC3FLOSpHFFgp0z52NKlGOgFBIABp0l8DgjtiSZJ8gs5b7TDthszS078LSLQVwTcW
 HaZKhIccEgzfZHTXeKCMmmlkgKW74Pr2FU76vLmZfl5YTx15IBa6xidzKTSvpsJgoQXvkJuQ/C3
 KONUtiKFBpx4uK4tvOUflcUFmlDnQUIR3Q5TG2vfny+pTAQ2b6LdkIVI3+bBfLM+/QznseVB0eS
 xHaBQQLQw9oj8YmKQr0fGA1K2CxMatMg/wqyd0JOTQOA1GhTrrSnc9A76LqT1g7WUdxhSzmljYG
 pYoW0XHoD6o+tMQYhSTJ0Cny0zyCnYJ894TSqHrrGEDPnpogI1h1PGtkn3Ho4Y/V064MULoAGNa
 YtTnnDjs3+qOoJ/4TKf4VtBYM24Bnd/Bu7SQ7TW2Ma8Gk69nFAyMZAWpijIH3l5eeYVGhnUP4GR
 etEBUewJWC9f3dj1gcYEeyxK0FtWqtroVzR8FD6XSXqTsd2OfwfOKuLISn76Wvv9NfKx80fnQm/
 wo1yp0XtDYLHdnhyu3lNxLyVCvPq
X-Received: by 2002:a17:902:d50c:b0:2f1:6bb:55e3 with SMTP id
 d9443c01a7336-2f1ba223d35mr37564285ad.46.1796440948737; 
 Fri, 04 Dec 2026 19:22:28 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e7a0sm21595635ad.6.2026.12.04.19.22.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 19:22:27 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 05 Dec 2026 11:22:08 +0800
Subject: [PATCH] target/riscv: fix release ordering in Zalasr gen_load_acquire
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-fix-zalasr-mo-v1-1-3b005187e35d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAF+DE2sC/x3M0QrCMAyF4VcZuTbQVnTgq8gusjZ1ga0biYg49
 u5GLz8459/BWIUNbt0Oyi8xWZsjnjrIE7UHoxQ3pJCuMYULVnnjh2YyxWXFmEt/rqGmEgj8syn
 74N+7D+6RjHFUann6VRayJyscxxcVo5L/eAAAAA==
X-Change-ID: 20261205-fix-zalasr-mo-1cd73f0f2d0a
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796440943; l=2053;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=QvL1tpPpXdUa789KCkV0GkYB4CJ978kiHGpu4o1mKR8=;
 b=R1DM4DlKeYRsLPUIJARkCGCh4ufT0MgeO0S928Sv3DxMTKYM/ZPYDRVQDRhEp7ZxSSMEbL7MN
 dYyo7Ccy+z7DP/Jr9WO5fLy87gE08W/gBzwHfJSIcXW/fhczpEKRUJy
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x634.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RCsc order of RVWMO Rule 7 was fixed in gen_store_release.
But in gen_load_acquire, a release ordering of RVWMO Rule 6
is needed for .aqrl instructions provided by Zalasr: lb/lh/lw/ld.aqrl.
Current implementation doesn't provide any memory barrier before the
.aqrl load instruction.

Add a memory barrier before the load instruction to satisfy the required
release ordering.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
For example, for a two-threads program(x = y = 0 at first time):
    Thread 1                Thread 2
    x = 1                   y = 1
    lw.aqrl y               lw.aqrl x
For Zalasr, we can't observe invalid x == y == 0 case. But for the
current baseline implementation, it can be observed several times.

I made a test on my x86-64 host(without w->r guarantee). For baseline
qemu binary, about 120000 out of 2000000 times observe the invalid case.
For the patched one, no invalid case is observed.

The test program is available in:
https://github.com/zhenbaii/qemu-litmus
---
 target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
index 28d9b13c55ecf48a6fbb3ba3c7f384b5e978659a..2dbc88278732f9bb32d4a8c165646d16a3122828 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
@@ -32,6 +32,11 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
     memop |= MO_ALIGN | ctx->mo_endianness;
     memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
 
+    /* .aqrl requires release order. */
+    if (a->rl) {
+        tcg_gen_mb(TCG_MO_ALL | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
     gen_set_gpr(ctx, a->rd, dest);
 

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261205-fix-zalasr-mo-1cd73f0f2d0a

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


