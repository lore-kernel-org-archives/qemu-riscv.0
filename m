Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D28D606A6BD
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyQv/voN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgWA-0003eX-OJ; Wed, 02 Dec 2026 04:20:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVb-0002HX-3C
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVW-0008R3-FI
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:14 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f037bc348dso99835885ad.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203207; x=1796808007; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IxkZS+G9dsPAjJjRAaWRiJcCwLsA5LeAyGsq/z9KzEQ=;
 b=gyQv/voNUE2xrCBTaVryYNENtoC9yXMxEehtlwA4C/VDQkr6vqJGhnnA7ZyV7D4N2x
 5p56GbLUz7lDbt6vMTbXzujDi6dkwbzzVL4P5ZLV5/4e1VN+ZvSoH/a1lirXAkMNyHzR
 7d3r/Z05ipWUyiaETyKqwyfc3qd/s2qfL4lnxXfxbbcahCjzUIYMYKtTUavDOI4HiITz
 xeLqIHC3PV0CTJT/BgAWwN/5tD2Tj6JwCpxp+5wQZpi8MexnY73aEN71aTU4Nnj1E0Q5
 a4/NxHeSiRsFAl1lSerG5e8+/IjKCO+nP8h8IaT2WCotwrMeXTPaAatAwSah5O3uylKV
 0frA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203207; x=1796808007;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IxkZS+G9dsPAjJjRAaWRiJcCwLsA5LeAyGsq/z9KzEQ=;
 b=vwKajcjDkw/q0V6Kt+GGO+m+GTi1JmV0/uqxyOr40ZLy5CK0pGKijElwHC+0+MAk7u
 eG+VYdsm+vppOLI6jV2f4vcHiBaRMaqMd0JC9KAvN6Z4ZYiXDCO5ro2CkH4WsPsWIG/l
 GG04py8WoABJYIm7Qp8i43rM1a8fIojUtQmwCJ8w9ckOZaqnRxfTlnjAJUafBaWx2N9W
 Kx8yrJMZcPBb1LbfrXEdgC+HmpSbQxjat1ycjNBOkuu1gXByZXZ7UqZuUbVwjfmYSIIL
 O5nsWVSWFSIIfqdhEg/8dRahdCntLTohLTiAfZABv0c/xc/ifjpVNvvRLtRE9T7MDRFk
 KVRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGtJN7Y3Cahs24SAXmWBiCuPcnYXAoUEYCezOlkoFkgZwI5JJt0UxRdbckeG2pBIrcL9qroAB36hDY/@nongnu.org
X-Gm-Message-State: APuU4Z9/wSj3335Jv6YMojA2j1CsE5NDN1nY7cjpkKeLCCtZg2bcn0dU
 1fLxz1hTGw/ZPFBd3awmwvDN6f4nwSOKztLtkYKtbhW1n/oFBwu+yvsx
X-Gm-Gg: AZFdTZfNqj0HKoh9AWy7+1bk2r/guKDUHIortOvjYr1zZxo2c9tGW9fYqphnQeTl4w9
 cCYXHpmhlZSbwDnr+x6FpQAU54TfSEWQyhm25CnGJTGvLtFUOR8OKiQyNV4hqvoP3zGYstjhneR
 ik/Ciu0x6rwjAuXJSTZUG+ZolDs7qu2PB5kTa3l7swh+gHAmrytE5K1lNPyJrhDI9sUl3gr4qkP
 LMiKUtV3Y27ReqYaZeFYj15IxJ5S5g9Fwbv8KWa+z+U0gKMEc0EPUdYMAmpcK9HcGKgSpC9H81t
 j/1aQKYcjwevIi/+E3siGRCbeWi2wgz8Z+TQU9SbL1jSNRlIiHgFoFKcVh83tuAnmv3b52FzTvl
 dmDYeG3hu9VNFhDb2CS6gc+Un6pahX6tKr1/CCrpOP3tph5F4W/RaLG4t4QEHYf/c2vGEkLLUt6
 zubtHZhl6VusmM4r2cFjVQAgfoo4yuY9By4ggAvArkZk7b2OZOx/RN/0gyRcuVfSNyIoIf5e6HV
 3QqIAYPRdrK+bJ75GlBF4/2uEDAWVKFfj3eCKkcHO5ZN/A/UWPsw7Pk6nzpelv6XCP9TTq1EMGu
 997nEeNQh2YciIe1eWcPdnUblyPziXovpXSYvy44PlKdfcm+YpGDM1jGtMoLJNd+9xj+BjmTOGH
 LQzUavn6CTijK4U8VvhIcPt08JVB8v5eGqOTZ78yNpIO/TsqDs2XD
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id
 98e67ed59e1d1-3b41c95dd5emr42676204a91.59.1796203207440; 
 Wed, 02 Dec 2026 01:20:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:20:01 +0000
Subject: [PATCH 10/11] hw/ssi/xlnx-versal-ospi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-10-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
xlnx_versal_ospi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/xlnx-versal-ospi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/xlnx-versal-ospi.c b/hw/ssi/xlnx-versal-ospi.c
index e25e4c2..fb42105 100644
--- a/hw/ssi/xlnx-versal-ospi.c
+++ b/hw/ssi/xlnx-versal-ospi.c
@@ -1390,9 +1390,9 @@ static uint64_t dll_obs_upper_reg_post_read(RegisterInfo *reg, uint64_t val)
 }
 
 
-static void xlnx_versal_ospi_reset(DeviceState *dev)
+static void xlnx_versal_ospi_reset_hold(Object *obj, ResetType type)
 {
-    XlnxVersalOspi *s = XILINX_VERSAL_OSPI(dev);
+    XlnxVersalOspi *s = XILINX_VERSAL_OSPI(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -1830,8 +1830,9 @@ static const Property xlnx_versal_ospi_properties[] = {
 static void xlnx_versal_ospi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_versal_ospi_reset);
+    rc->phases.hold = xlnx_versal_ospi_reset_hold;
     dc->realize = xlnx_versal_ospi_realize;
     dc->vmsd = &vmstate_xlnx_versal_ospi;
     device_class_set_props(dc, xlnx_versal_ospi_properties);

-- 
2.53.0


