Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD88606A325
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Hw5wLcwo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQL6-0003xb-BC; Tue, 01 Dec 2026 11:04:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJq-0000Si-0A
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:03:02 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJo-0006NH-An
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:03:01 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso57888125ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140979; x=1796745779; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ehs1P5BYM4EpDSc/flVconG6YV2Ue2tqiULWrTyy1Rw=;
 b=Hw5wLcwoiXuMSLHvFonR70aGlZmklGsbhlF0zrF2iWTvRoefodxfT+Sx0Xi/XB6U9T
 YGTVHWko+PemdOP+NoeFtdfeC6fZHWVZT6mBBhPHS9lon0xQjrtshB1oJuiYRUKHfPwN
 W87IVYUq3J0pD3yfrt+xPwppeTPn+roudXqSbPFrkFe/UHYvFj3D5LXCAVyoH8BwVHRd
 oUqAi47LJ4eZN1OszF1cnAUct51lB3lApRjbQNNFMAnGhwa7060ioagFDbvislR63wfg
 MpmVuIgm1M7BtrsytOlUhVOiCCH0S8asotW/4qr9/Um2vKOsQId3TEEmJ99s0a7creEQ
 h/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140979; x=1796745779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ehs1P5BYM4EpDSc/flVconG6YV2Ue2tqiULWrTyy1Rw=;
 b=XokEIg2M/bM1n84NPdsqIF2IS6IeozJ7Tdq6D6t2ClKT+vKZSbNdRAwmYJ7JJ9h9BT
 tE4Vu5KMhm8xLt+gD1MN3ThOY155vVfynq7dDKxuXTw+pfm5waONL03CetuJvuHY9OBF
 BiaQ9B1nbcAQAoU3MY/DD+mTW8pSgV16bBggmL9+OKNI7JR+1zl17hSEmxoFIBvGwpNK
 Nw6bJiX+iXnDrZ25P5qwvttqfbA09ApFZ6SQPq4QEl2nYhSnoooLGuVeLEA9HchNpQc7
 6x8J7M8pqEi/IHUZEipQTa/GgqEdUR7OrjvcT0l9T6EsI3XP1HTahP0FGh4prrXcn/oe
 54gA==
X-Forwarded-Encrypted: i=1;
 AL+hErGoIO3FX/GzFhhMBG82mWU/mWOZYQ1ff5r+Uc3+pg/Y1Qx/0pRY3Yl1oPthaBkcLlZF5I3FeuDYYt6z@nongnu.org
X-Gm-Message-State: APuU4Z9D9Jkgj9RaY/YMHY2SppoVYP6tP8/1RSiuB0Vz2N4ifRU34Txx
 RG3ntzHD2svx7IlkmHBtiq3MRpL2vepETkZfS2vwJj5S38vla27t2uWwMOOH1fZrqDE=
X-Gm-Gg: AZFdTZeLPQ/Q6oQqEbVTUZxJVitgnCArzPp1J25gQaxzr7R6mvjKpUBwhdQtYjPdeuG
 MSrFEPpCyKSiPDw4q2fpbtrH577g2xE7vmhes3Pqf1wMujB2Z/2NywSOrQnjnr7zkJfitqPrUh1
 krNcJsMx8tEB5LgUeuUNLkeq+QqXUzMW6nPlGBVqQjWWODVUI2U3KJHg8AbC3oKShCA+QR9RpZp
 D/FeGZaEvNNaCqqUqVIiz3UyMDH522HF2ByEmLfJlactjC+WmtlbW9ln1v0LrnyD4NKJHxrmMa8
 RvpufW1SZPLaHBrEBkzH0ZwrcPfWATm1zH+mGPIK8qOwwNxxdY4Dq84XysdSNFx2kxIepvJLf+D
 jZLyuXSVL/q9PMiRWt+EyuBieXZkJ1TUPgptDSX5/dq+TAPtJNbIcW1s3dlauQGXHeFadFSkbet
 /ii4pVY/9IrvvbEyYr6NGfY3+oYKJHggYNdPovvn45tDdrSS1sUX0+CS4JTcZ+S0lUpKbuqPGP6
 hS661K2Nb1u1X5fu9LkSSfY2iMxV95M/bAg6h85MOv8MBbsLRxmDR8i3b6Ja+PXJZI1uDsbdEjZ
 NhlXBaLRlle2l7uRpUIt64EyxcpBHlhYnPZrPaYwVKN/1tgmnyElCH4xBtZquAToFoYXzOZty8e
 4z9TQeQCMpKMyBorfX75x1qQ2yt8Y/bvOGhvOZAvQAEFhwIq2su7K9jLPbbHYy6eQrCXnp9ie5G
 dSEXrvteG575mC9Q==
X-Received: by 2002:a17:902:ec87:b0:2ef:da34:7575 with SMTP id
 d9443c01a7336-2f0f4d08cd5mr207591665ad.69.1796140978914; 
 Tue, 01 Dec 2026 08:02:58 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:58 -0800 (PST)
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
Subject: [PATCH v1 35/38] target/riscv: Add implied rules for Zvfbdota32f
 extension
Date: Wed,  2 Dec 2026 00:00:55 +0800
Message-ID: <20261201160100.1911581-36-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62d.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add implied rules to enable the implied extensions of Zvfbdota32f
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 6a3875f61f0..9a1c20006b7 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2926,6 +2926,15 @@ static RISCVCPUImpliedExtsRule ZVFQWBDOTA8F_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVFBDOTA32F_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvfbdota32f),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32f),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVFWBDOTA16BF_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvfwbdota16bf),
     .implied_multi_exts = {
@@ -3154,6 +3163,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVE64D_IMPLIED,
     &ZVE64F_IMPLIED,
     &ZVE64X_IMPLIED,
+    &ZVFBDOTA32F_IMPLIED,
     &ZVFBFA_IMPLIED,
     &ZVFBFMIN_IMPLIED,
     &ZVFBFWMA_IMPLIED,
-- 
2.43.0


