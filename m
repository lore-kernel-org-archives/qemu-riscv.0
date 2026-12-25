Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485B5606A31F
	for <qemu-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4UKIu+6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xh1EM-0004w5-SL; Fri, 25 Dec 2026 04:04:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1EL-0004vm-EZ
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 04:04:53 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1EJ-0003G4-Mc
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 04:04:53 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f47a86637fso18611745ad.1
 for <qemu-riscv@nongnu.org>; Fri, 25 Dec 2026 01:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798189490; x=1798794290; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O+FfRGBZoPau01EC0VQoYOsYikw1coEr4y1ijRZ1o/w=;
 b=X4UKIu+6l1JZN+c1pGL5s7fVMPROELHI0l5OuBsaqyTMmg4jf05m3l/efDxFYVzRVl
 ct4x5Xyb3haVvNL4Teejj/ddcot0SYaq66DkmFXEHSldHzxnswxfARnIUGa/wa41TFnD
 AAWKl7a5y8UBxaVl7G4/NhViWwGjetNXeCLOTScw6OLMmtaBE7aHtjsjtqlYbJgriS9J
 386gEmpSnmF1zzQvVkCRh1QayLgZJNTX3G9af3gp49+WpOWONR2slxzfg5qJzOblHS4C
 fYZef62IiLB7oKs9TCWeI8SF82Fjb6D+w7FObC7pr6O8corUIcrLTD1LlHIena5xtTh7
 T/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798189490; x=1798794290;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O+FfRGBZoPau01EC0VQoYOsYikw1coEr4y1ijRZ1o/w=;
 b=Sl+TZWhTEFjQQHMC9BwnbqK8X4bsAAImEzy/ekR+OHXtA87Y9TZK5UdH8u/v0YGmDj
 OlSqr/ohfWYNux1N99IY6WQrbP1B5IadtZYfKgwMQLSjCFQUYQkoVtYPZdWZhjmZhsGr
 aI7ZNMJMys1QhuzElDrqMGhsA2X98BrdppOJ9BTkl6Q7LQyYqSMqU+DLabA8AN/NT3Hh
 uYIVkqtTlbfq7U4bN1V7egPqiWT64KHKEXmtUvzH42DH5tXzc/y7fcFCtwv7J00L52To
 +Zfvp+27qkQiYRTPDWciY49FTj4BdIXgW51xR+8w2hlaahmd67lZ6i9i8FMQgp1SyHmx
 F/eg==
X-Forwarded-Encrypted: i=1;
 AL+hErEyZzLzjkGnAfrmnK1hdl2nJVBR+8biKfbZvajaNMY+Ud3txVN+OIlXFpTmTkh1CbJj8BhkTYN4/HG/@nongnu.org
X-Gm-Message-State: AB4q+uF0+tls0lTxuLRFinujlWhnfPLCcI86ochUMhlAOA5IxpdOkIbk
 4PhC8/SWnKniYX/HVIeGMmYQMtsz3eoshOiQWAZ6ULIIe6fBF6NfHB0/
X-Gm-Gg: AZFdTZfotB2I9M/jKN475XySDv4sLPRDp84CSxrR7ruRx5n9GAjw4hrh89+x7UqvmZn
 iGx9op0mnKzQrVflsnioGmzrQ9ZzGClZCPBgH0GKp2dbljbgu8cRFLt+hgwYNzC9vdxextpu0pl
 EiGPdl9+uOQuIPIqaRDrvW1X1RfSlsenAKeK49P5pB07W4omD70ajMCYenM45eQ7GXy/KFye/IE
 5vN2OpabnlpdFOvx0ABtHYn60j5VqKlo/f9vx8y21Z3PpDbGhSZ/vkqGcNGSkT/v3KS+us48/Sp
 dDu1/wNc6TYThoLf2KNJi2dYdsOt9B5TkXIiiP2X5PEF5cqmAWEla2TvQO2KyUs/JsDh+hvyykV
 ct7vvSDLW45uHHnZlGMhSYRt/5ejlmmGoicnRYuZaZCo4STA5SiklU5D7AEgqVVVpFtfU9p675n
 aMQ/QXtXB/yxbfraLaOK4EE6s5YC/BDPTOuIsp/hN6QR6GsGBcctI1+2N199j0MdtOVXvamvonp
 VDSTaxKawyMCrAo5r1r/GVjoxbjg18uuiQaUUVctQHWg35fUOTlu/z/VRIle6ixtexy/nGSJc98
 Mq5axbVXPHQluOcaBJpBRRPtMvPtYNCeYuypkOMm/GDjAiQ=
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id
 d9443c01a7336-2f77210b946mr91282105ad.3.1798189490135; 
 Fri, 25 Dec 2026 01:04:50 -0800 (PST)
Received: from [127.0.1.1] ([14.19.20.83]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm104877205ad.57.2026.12.25.01.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:04:48 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Fri, 25 Dec 2026 17:04:18 +0800
Subject: [PATCH 4/4] target/riscv: use gvec for RVV vmin.vx, vminu.vx,
 vmax.vx and vmaxu.vx
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-feat-vmin-vmax-gvec-v1-4-55a147ed3dd2@gmail.com>
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189459; l=1121;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=iOEEJodkspFYh3mqYeD05ZOVFANGIUjaLIBsMh+Mks4=;
 b=1jp5DIVQxT0fUlt0SXuPiHeOrEvL8e+gY6aEar/7h9ARdVSNTZn16s/TAxPLJXihe7KYG1piP
 uB1eg+nqYs7BGHVUdyz57dFkc0tyaeGwrYPGZ5Hk1YDcmZs3RZilEtu
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x632.google.com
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

Introduce gvec path for RVV vmin.vx, vminu.vx, vmax.vx, vmaxu.vx.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 985734926c4290819ce052d5368dc31e88b0968e..1a9b758f7ea88fac85b0b55d02c715e0bd928f1f 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -2083,10 +2083,11 @@ GEN_OPIVV_GVEC_TRANS(vminu_vv, umin)
 GEN_OPIVV_GVEC_TRANS(vmin_vv,  smin)
 GEN_OPIVV_GVEC_TRANS(vmaxu_vv, umax)
 GEN_OPIVV_GVEC_TRANS(vmax_vv,  smax)
-GEN_OPIVX_TRANS(vminu_vx, opivx_check)
-GEN_OPIVX_TRANS(vmin_vx,  opivx_check)
-GEN_OPIVX_TRANS(vmaxu_vx, opivx_check)
-GEN_OPIVX_TRANS(vmax_vx,  opivx_check)
+
+GEN_OPIVX_GVEC_TRANS(vminu_vx, umins)
+GEN_OPIVX_GVEC_TRANS(vmin_vx,  smins)
+GEN_OPIVX_GVEC_TRANS(vmaxu_vx, umaxs)
+GEN_OPIVX_GVEC_TRANS(vmax_vx,  smaxs)
 
 /* Vector Single-Width Integer Multiply Instructions */
 

-- 
2.48.1


