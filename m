Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA137606A31A
	for <qemu-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 07:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oakc3mlc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfBIv-00076H-Pf; Sun, 20 Dec 2026 02:26:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xfBIq-00075O-B5
 for qemu-riscv@nongnu.org; Sun, 20 Dec 2026 02:25:57 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xfBIn-0006hV-FV
 for qemu-riscv@nongnu.org; Sun, 20 Dec 2026 02:25:56 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-ce3f051738eso1913871a12.2
 for <qemu-riscv@nongnu.org>; Sat, 19 Dec 2026 23:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797751552; x=1798356352; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUfOzwmIAx7ybtVf6p/eisS+wuLaOpLDF6074THZF84=;
 b=Oakc3mlcw4OX1uwmSy3Qp4hyXBxVzmVwVH/PL49fkm19B9Db0Se/UaDk9SR2hsdIg5
 GPgSMGuxTA+he/d/YoN41zGdoaGnlARMWnnhwR1hGI7LG8gIuD1JbsA1lwduN5r1lA7S
 7vRxqenROEgzjCu5nWaJqCJ1yadpX82q/urJMSsvSGBGVot532tvVIrEKnIVIv8X2KLC
 Bh98xZv6RnRJDgZ7fNuPI2omf8IZO37dLD1dJnrczbOIvJR88ZlPr2p4FGbjOKLvENli
 ysxEvQKWxBjKlCKX9gTXIYsTz56INlB7QvpWJsQK50UhwGks8wpu7H3TFXt3k1ak6aIg
 Snog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797751552; x=1798356352;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUfOzwmIAx7ybtVf6p/eisS+wuLaOpLDF6074THZF84=;
 b=BUug0U4q0EG3hzuTXuXiLNgUFplRb3wXzPQHUR7WLN8zcGWKszuj39HfF53P2gWkTk
 kf9OWKk1OuIfvaJ1XL+RgFPlm8NlqCfhTe2h9wwlx24OUnMCkPUJkMk4R5f1cbCrxplj
 yV+YIuKgdzpi+iavuwC+Lk6hgNlBCTM2D+Windao5ETPlV2gO+MgPhifjGTjZCzhd3+/
 wKLs7BDrLUxhzaIEJ7if92ZabsDlLYec1g29Fjnc4kXUEjtN9rLWyhJWUx6ws7rcPMO7
 g4qVZdg2NrXnozyXZYFQklf88GElA6vcD7ILdPIgXLhFbPiywMYvI7Dtd2+LDjqAZFmU
 ShXA==
X-Gm-Message-State: AB4q+uHUv3FSlAiUY0tTC+I1Qopf9v3kNnJsKfOFp6OkP1DyRMStT7he
 vZCizAdcoNkUDqwKovPjnOsmCHqy/6/9zHWEOSS7zO91AdzRfKmTnxL6
X-Gm-Gg: AZFdTZf5w1e1pMhN2t9f/yZZyGpzZ1dKeHTZt89onagYvRMpzVOuZBPmJgXe2e6lwNs
 1Alog/Ewf22lMCKawG1jcTG4mQtCeqZr/tffACAcyfKS3J9rl3b4l3GEqn547xsnZ6p2PfdZTKA
 xjWFYIvYfKlzbNrmMN3Ajh1fZHHDFp0he/Cdvq1LtnpRRKu8F+HdNPFNOLoIqI8nv4XszqaljDs
 6EffdqA7MUUxzyQxeRiQ9fnH+kQBLPB6NYyXOI/q7Ml6frZq2vgwmosDRhc0aKP0lL7d2GZXxxK
 Pkw+fYgDjmBzURezUu5DZ8L3bk1b9/NFMJ/hlRYY9qB5XaH3wgtYc44v6wPH2fvjEh3nhI12GbH
 TVq7827TwpmtUVOy2udStERRpL+CoSwLVcWE9Whn0hdHSl0eysEUkRcdXIp8HIN+KCbIRrmkPLi
 fAmOXt74f/rkv75+Wkhw67b4wA7i+T66bEq99ZZ6HDXLdkzl3Ez7iD4H1TlrbD3sScRMPSAO5dl
 npUBRHl5/aloFcqmsxyjmwmhhH20SOJeD394nMu8V/g3wQs93Xw97/j0QuAEHhNNt1ZvmxBJgIS
 r0oI72UfXUE9K4yBJUORc/JebLwB8c4zCTmO/Dz9lcTJudkd5dYSAwf5DbGgyTU9h1OvtbmISeY
 GWEeO
X-Received: by 2002:a17:90b:1c05:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b9b696c57emr2744468a91.53.1797751551706; 
 Sat, 19 Dec 2026 23:25:51 -0800 (PST)
Received: from localhost.localdomain ([162.4.129.192])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a52db2esm21553765ad.76.2026.12.19.23.25.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 19 Dec 2026 23:25:51 -0800 (PST)
From: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-stable@nongnu.org, visitorckw@gmail.com,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Subject: [PATCH v2] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
Date: Sun, 20 Dec 2026 15:25:42 +0800
Message-ID: <20261220072542.22321-1-munkhuu0825@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=munkhuu0825@gmail.com; helo=mail-pg1-x52b.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default timebase frequency 10MHz does not match the Linux timebase
frequency 25MHz.

Link: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi?h=v7.3
Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
Changes in v2:
- Removed milkv-duo from message
- Included link to specific linux version
- Added Reviewed-by tags

v1: https://lore.kernel.org/qemu-devel/20261216100855.34564-1-munkhuu0825@gmail.com/

 hw/riscv/cv1800b.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/riscv/cv1800b.c b/hw/riscv/cv1800b.c
index 9386c40de8..7fd971966d 100644
--- a/hw/riscv/cv1800b.c
+++ b/hw/riscv/cv1800b.c
@@ -19,6 +19,8 @@
 #include "hw/sd/sdhci.h"
 #include "hw/misc/unimp.h"
 
+#define CV1800B_ACLINT_TIMEBASE_FREQ 25000000
+
 const MemMapEntry cv1800b_memmap[] = {
     [CV1800B_DEV_TOP_MISC]     = { 0x03000000,      0x1000 },
     [CV1800B_DEV_PINMUX]       = { 0x03001000,      0x1000 },
@@ -79,7 +81,7 @@ static void cv1800b_soc_realize(DeviceState *dev, Error **errp)
                                RISCV_ACLINT_DEFAULT_MTIMER_SIZE,
                                0, num_harts, RISCV_ACLINT_DEFAULT_MTIMECMP,
                                RISCV_ACLINT_DEFAULT_MTIME,
-                               RISCV_ACLINT_DEFAULT_TIMEBASE_FREQ, true);
+                               CV1800B_ACLINT_TIMEBASE_FREQ, true);
 
     plic_hart_config = riscv_plic_hart_config_string(num_harts);
     s->plic = sifive_plic_create(
-- 
2.50.1 (Apple Git-155)


