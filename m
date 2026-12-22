Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C2D606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=e1adK94H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfobY-0005DS-AF; Mon, 21 Dec 2026 20:23:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobN-00055n-5Z
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:23:42 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobI-00089o-CV
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:23:39 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3bbaf7b53d5so6403a91.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902614; x=1798507414; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UsZOBUyyBvWWEA+0KRcGRR83OkEiMbgVgXBqGjObsgI=;
 b=e1adK94HH+HbMTykvxBn7ApJahGTNbN441mv+YM7iGQ3oQ5VXMDLmKDqOjYtSst8Qk
 c7tKAP8Htti2FuNdmg+d9CeuyAFo/ZdCdT9E3kUmX5TBYnZjq9T6K813e0Mfyz9py8ng
 nVfhAzclTP+0HcT7jffZ/8+THkTJTsEWwPL79vvyi9W8vvbr+5buaS59PwKmA12JHv6Z
 KtHv9n6Oj0UPU2WgnWdqZGcQShq0jFYt+VWN/Gp/2srA5c4e6JDOiM9xlQFbsFjYhEWh
 6SFL8odpeAlhWlXpMY4M5LYtMyb87JjjaVpB0FNq/oDa14JFEc8ivaRwFHZhelSm6gDs
 yJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902614; x=1798507414;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UsZOBUyyBvWWEA+0KRcGRR83OkEiMbgVgXBqGjObsgI=;
 b=hTVt0t3+Z8XN/ej9E1DAMEdxzqrRNqcmcd4K22tkBnElajSHQfubCydu9YMQ0RWi0q
 zXZ2EATwR05eLdbuWbu8wMjn8CyZ6o3VbnJqG9rMI+cu99f33V+R78zk7fubuBaVRTyA
 TrlsNS02FnabORCv4sa+n6Z1WAqkTK9XsfSIhcY4KamuIMRVHRcsIggI10y4/nyUhWPM
 LcuLrcLu/KPUWy7Vcv7+XVE00pUf1twjsj6v+YcJaLbPZRY7tRE+1e6WwlIMLlSP5aTe
 CX1EIhEZ11YRAC8efw+IbGzykeeRUpHRaJHPB3E1tKBC5yTiFgrSj9bqsdYinOinUvBB
 SXdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGGfE+vk0H4oJDC9zFRmaBJaRJmmi6mfI2j1ofYYlM8lsduZUNbhN3QcArb1JWtzzZFv83lvaMhSg9x@nongnu.org
X-Gm-Message-State: AB4q+uHaZj1z8wVRR/suCMXdVW3dGps5eBYp0hu69hYw6cjB90FizkER
 dTJCU13C5geJBApgNstfYg94oeWRH9GIC56thwT0yrjJOMrF6WqRgGkYz+n9+XfsIs4=
X-Gm-Gg: AZFdTZcvV8Ir8ndtS3Xe6fO/sQatnTYP00XvfjiaE/jz++2Thn+lAz8wWg/9i2fg5m9
 9bRwRJwkvXqfbvLDqHs2jZNoOEzXEyQpzT5g5EU20kvbgE2ORXaSo/CNvGBXJMc46ubOoX5VzHe
 KNJJgP/7PuQ6ExY9W+KxIH/fV8xWW3HeWJvVNVDEm/JcYlRREVPxRvc5IECfZ7qBeEYwy7xAYD+
 KzGBvm47KJUz1IogsB7opVOKRosqkULOehK/TBMjbwxJ8hqNpFLKyo11VhUppEIPy41HfnhhzvT
 PHRauaSrPvxlgmITn65h+vnJOMLiF44l4yM+NfNuiOFQc1r5y3SEc+VUfQXXVzGnReaVjnuv6f3
 Dc+/pGsEulWAXkvnckdDseXmlFEsk0RufH/7imYaq529ERtI9SdMt7tEQ4Sg+MufRJgrrVwFpGB
 ZiUReKKpFsTu3URlULH3g9aVvVdUK+azftFEhxZMTQbWLE3DogLcZI2UFSg2jj5989bQkMbMo35
 oAvHy4IO1eoKOPXLd3ZHWLOBLrD1Dbh2BCveGpLzS+Kti86fEhnAJw5x+Mm+bDGdGFMTqz1B3Jc
 HoXIvq9HSgRuchkL9Kvclas3pyeXOO/zyZdPajdyRdTDUxhVgm9OypeCa5bPZxQFIA4N46ItLOK
 mYCYTh7DYieo=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9fce:68f6 with SMTP id
 98e67ed59e1d1-3bbbafad727mr786103a91.2.1797902614173; 
 Mon, 21 Dec 2026 17:23:34 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:33 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 3/9] hw/ssi/dwc_ssi: Accept default register values for
 SSIC_EN and SER
Date: Tue, 22 Dec 2026 11:22:55 +1000
Message-ID: <20261222012301.201324-4-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=portias@tenstorrent.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SER.SER register field holds the chip select value used for the SSI
transaction. The SSIENR.SSIC_EN register field is the enable bit of the
transaction. SoCs configure SER.SER with a default chip select and
SSIENR.SSIC_EN can be enabled by default to support quicker boot. The
firmware does not have to select the device and enable it.

This adds a device property to dwc_ssi, ser-reset, to support setting
a reset chip select value. It also adds the bool property, ssienr-reset.
When ssienr-reset is true, the SSIENR.SSIC_EN bit is set by default.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/ssi/dwc_ssi.c         | 9 +++++++++
 include/hw/ssi/dwc_ssi.h | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/hw/ssi/dwc_ssi.c b/hw/ssi/dwc_ssi.c
index 2d7b282b02..5afbedb46f 100644
--- a/hw/ssi/dwc_ssi.c
+++ b/hw/ssi/dwc_ssi.c
@@ -60,6 +60,7 @@ REG32(MWCR, 0x00c)
     FIELD(MWCR, MDD, 1, 1)
     FIELD(MWCR, MHS, 2, 1)
 REG32(SER, 0x010)
+    FIELD(SER, SER, 0, 16)
 REG32(BAUDR, 0x014)
     FIELD(BAUDR, SCKDV, 1, 15)
 REG32(TXFTLR, 0x018)
@@ -976,6 +977,10 @@ static void dwc_ssi_enter_reset(Object *obj, ResetType type)
     s->regs[R_IMR] = dwc_ssi_imr_reset(s);
     s->regs[R_IDR] = DWC_SSI_IDR_RESET;
     s->regs[R_SSIC_VERSION_ID] = DWC_SSI_VERSION;
+    s->regs[R_SER] = FIELD_DP32(0, SER, SER,
+                                s->cfg.ser_reset &
+                                MAKE_64BIT_MASK(0, s->cfg.num_cs));
+    s->regs[R_SSIENR] = FIELD_DP32(0, SSIENR, SSIC_EN, s->cfg.ssienr_reset);
 
     dwc_ssi_update_irq(s);
 }
@@ -996,6 +1001,8 @@ static void dwc_ssi_exit_reset(Object *obj, ResetType type)
 {
     DwcSsiState *s = DWC_SSI(obj);
 
+    /* Default register values may result in cs being asserted out of reset */
+    dwc_ssi_update_cs(s);
     dwc_ssi_update_irq(s);
 }
 
@@ -1123,6 +1130,8 @@ static const Property dwc_ssi_properties[] = {
     DEFINE_PROP_UINT32("num-cs", DwcSsiState, cfg.num_cs, 1),
     DEFINE_PROP_UINT32("fifo-depth", DwcSsiState, cfg.fifo_depth, 256),
     DEFINE_PROP_BOOL("master-mode", DwcSsiState, cfg.master_mode, true),
+    DEFINE_PROP_UINT32("ser-reset", DwcSsiState, cfg.ser_reset, 0x0),
+    DEFINE_PROP_BOOL("ssienr-reset", DwcSsiState, cfg.ssienr_reset, false),
 };
 
 static void dwc_ssi_class_init(ObjectClass *klass, const void *data)
diff --git a/include/hw/ssi/dwc_ssi.h b/include/hw/ssi/dwc_ssi.h
index cc7ab40928..541bdfb648 100644
--- a/include/hw/ssi/dwc_ssi.h
+++ b/include/hw/ssi/dwc_ssi.h
@@ -53,6 +53,8 @@ typedef struct DwcSsiConfig {
     uint32_t num_cs;
     uint32_t fifo_depth;
     bool master_mode;
+    uint32_t ser_reset;
+    bool ssienr_reset;
 } DwcSsiConfig;
 
 struct DwcSsiState {
-- 
2.43.0


