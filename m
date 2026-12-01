Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EC5606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PSIsg22s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIe-0007Nb-Gy; Tue, 01 Dec 2026 11:01:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIJ-0007Fz-UL
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:30 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQII-0007ij-Be
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:27 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f048476ab9so82742315ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140885; x=1796745685; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sqll/FDhIgdqk46Yhpr1FAWD1lKcZetMGslez12EvQc=;
 b=PSIsg22spX/6rPFKN9iyJbcBhkvDDuUEpKi2ofQ8RbOIy1dGtAu2HCR0XC345N4wPD
 EJVdKHWokmwI75ENiXeB2Z+cWvs1FE/lP0UgIDrklg057Pwp1U9oQCNe1qG0T6ixMHV4
 ruPsssjpUPnd1qfaZBtGFuKqFyAsXUzDmGIjXlwOG36zX816GbVc2MHL74WLm/Ko/7VN
 xfSdiWIkoP2yq1T48sjTwrPajAP0azxnOoayOGTeb67weGYQr543RuNonTpRm0HeiyaD
 u/lq7QMJPVUy8JI9QaQb3dEsAf6WGl96OyHZV8vcD1Z4TCs3/4yuWU2W+KPVjJigWUg3
 3XiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140885; x=1796745685;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Sqll/FDhIgdqk46Yhpr1FAWD1lKcZetMGslez12EvQc=;
 b=NU8mC78Ts3UXC+z6gMV0ewzbwjy0r3q6Y6AoXkckqYw4wnyXXXOipNnEyVpe8QRtyH
 j4yAeVdcQJNO/HgW0gBApa/TgUjyOBU7BXNvM6dpaZ36Izs5M6vbqvtpqmMNWEEnIk+r
 LveM1YjiFLgkaUQxBAlPybVSbjbyU02u8vhM8xuo4g5zTwXyeyvgWMunBCrUiQs18Lmc
 lCbWtDkie9ticN5L/XFCiw/h8aIFBbZ+jPt3w2SKu6aL6lrJG8UpXVrif8VOdQKCh1wp
 /di3pcic93PhSN0ohbzotQsFTBFt4i2akkv0x400txFLs8JjqPrkTshqggd44Yqmg1QH
 d4JA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGqaHQPqXuxBQvYzVLhcEtMHkb6EPQuIT9y6SXbIb917b9O8fHwS/H1d/LzFvmbOr5WuofoTUrkQat@nongnu.org
X-Gm-Message-State: APuU4Z+1Ylm7Bgv8SOSaYqiE0tsZKBVBbbYX620ONSwRstpDuTUZlAt8
 40fmfSAG7Gybh8PiXVhHZuoSHxBjzvrebdAOx2ES7jfR363rOT47RiP6lNkESmRQmWkQGsHMkEM
 shPrU
X-Gm-Gg: AZFdTZcpSiWigZu546FW43oFNr91SOYTnBrbS2glWss/ItOOKiyJBpneNEDR5u8QVhF
 uFyQwJmk5D3GBq2i+T+0LVPHGAVYua1CKzWyKW+3vVmIA/jReCtlldYfoiWqRU07E76HBs+H984
 jjdoBnDluLmT1oRPB7AmYO+7Y/2AMISr6Dp9bg+bANaVHdROFPKZOA7vP3fCrp5HA3JltjhlmYM
 YuWRMn/wm6ON/OABUbOjFTT2O4L9Vzs2OfmQTVk+2+rm7tWRU26Tz6FsT+//YGQU+/2vHeWQMx3
 rPKRZF1/I5MtJnmnJ5bflaI8V+xMjyHD4XxvD24EZ3jM5SgeKoimB3NkKG3Gm5kdouaOz+9Tp/1
 JbVtnQiB7LbG4dHsOQGMvFtzV1cIzOksS4Qdg4GCSH7liFM5NOD+uXwS5sbdSII4hbwKngtv7dI
 3CW+/uNt2hcfe4TtIyMJdYQOHRAQVlRMcolnKIZ7tstjgCOO7KNbf9XBV+qZXpbm1QYoH/bRAVY
 AD4ogw31v+asQoA9r+RZOahbq7rhgiN7q2TM+/7p+NOBFbeQIJFmpIXI7lTAclKCXn+Rcf2j/RP
 WKxo7F8AEpaZyA9vRaSMKbkUDrtN8Zo9Q2nswe70QRvnY29jfmvCrpfIF2d2ryREXY5hLbjgBth
 dTRaPZQTvCQwcnhP34BhbSj0sh2Aof2dhPHMMYDIM0z8Hiv3+JzAOEcWoEwtREeNp9QUVokGaz+
 zlY2aDudn18RYPvA==
X-Received: by 2002:a17:903:37cc:b0:2f0:4ebf:84e3 with SMTP id
 d9443c01a7336-2f04ebf86e9mr350981095ad.60.1796140884530; 
 Tue, 01 Dec 2026 08:01:24 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:24 -0800 (PST)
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
Subject: [PATCH v1 05/38] target/riscv: Add implied rules for Zvqwdota8i
 extension
Date: Wed,  2 Dec 2026 00:00:25 +0800
Message-ID: <20261201160100.1911581-6-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62c.google.com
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

Add implied rules to enable the implied extensions of Zvqwdota8i
extension.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 6a98759b787..71363c47d19 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2874,6 +2874,15 @@ static RISCVCPUImpliedExtsRule ZVFHMIN_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVQWDOTA8I_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvqwdota8i),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32x),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVKN_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvkn),
     .implied_multi_exts = {
@@ -3078,6 +3087,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVKS_IMPLIED,
     &ZVKSC_IMPLIED,
     &ZVKSG_IMPLIED,
+    &ZVQWDOTA8I_IMPLIED,
     &SHA_IMPLIED,
     &SSCFG_IMPLIED,
     &SUPM_IMPLIED,
-- 
2.43.0


