Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B36606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=MH+58fg0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfobp-0005Qm-6e; Mon, 21 Dec 2026 20:24:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobg-0005Nb-K4
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:01 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobd-0000hP-Ig
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:00 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ce428b78180so5006a12.2
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902636; x=1798507436; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K1SzfK0evpYeOPSMJnfuAEApEZYVYhKsdV3ieqgsE3A=;
 b=MH+58fg0zyz32TyWI5WqQD2FOwtGEu07Pn5MLbKxpatg8M3Hb/1V/qAikJIrVG1c+g
 TMV4HRnzzxB58tb7IjNeOijrVnZR5CIg/btDiNxojZidXzDMb3WPn2rker7lY9pzbguv
 HvQAK7oX1ycPETeHpHj2FioNmwv7LJs3vjADj8Tcbj3tECk2CxP/nMzMYDv4Xpgg0NM0
 ygokpvjUFh1f4kD/VEY7d3auAYVutxRedIz+SYBHJJ0VMjqg4PttMNQalccihgxV8egJ
 2Cik2+Sfl/QZzbq0yN12pcmwsrEby+tP2QCbrjKJYk2wB+GEHeTX+4ir6c4+GPAuojHF
 1cbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902636; x=1798507436;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K1SzfK0evpYeOPSMJnfuAEApEZYVYhKsdV3ieqgsE3A=;
 b=iYUbvtHD8Y7g2NuluDl3ugDK2if1/w0JGwzXWpljsSeBiKExo1kU7GE+JM/Kyvtg4M
 QYkx74LyySMgnxNGasW8ODnmXHsoHz2MHRDyY1GlreHqZPAyB8QX8HSoMNvdjZV7nwDj
 QIHgBqcuyZzkupdbslCanBPSZNUStSRwS1etBjOGAgqVjRFIzEG49JQx46dRnvaMaIhE
 /aQdW6sTYhyVzlzEvdlmyH9NEg1obyIT8u3q6ZlFKDGitAG62fPqBHO/y8aUTUlyZu5A
 68EHVAnOsbLZAG7zimJH3VKNO9AtCllGppBd0J/JfEaiLwggizb4LPqb9ndR+mgCDAYO
 gEfA==
X-Forwarded-Encrypted: i=1;
 AL+hErEZpOxs3HWR+boheueloh2YLTZ2aEVej+5RjJV1hCMBWQrGOeLUTfV1dvaXXeHhXChzTCxP2rLke8Zs@nongnu.org
X-Gm-Message-State: AB4q+uEzhQp5iHTrUQKPGv/nf/IwPS/V0uhG+kh7q2NEhuLSWfmkTueP
 rqVoaczwMOysQrBXCcNIBGaXgj5cZ2s6Wl5wmu39z1xpElGWGOj9ZxlYl2l3lOVlwJg=
X-Gm-Gg: AZFdTZeipHXz1OMdo02SxdkLJY1CN2mNoR3Fnz32Mn5OqcqD8WBa0ZP3ln8eSfDlLZN
 mktGRAM4KLJ7HE1TIyRbzBn3Y0mqJlc3c7CibIerwlTo/gClasRMS6yPfukLqrLYoEyHk9SP/28
 E7mVI3cDJJSUWsJkfDE+YtQgqAJOGD6jVnT1Ij8zH9oXVqxW4qA02E9HlWljpMSv5jRZYRkMqAn
 4WiGql+hl0Gh8xpc3koWQ57dpGU9oNxjeDEdlCZMrTmTJOkrsQLd4iBdz6tXagZvPsRgsUxMUtR
 QBW+tntfz/GOTQGHBPV2tICrdmnq9ysIKuEyHsUqEvh7seKohoJb4R9VR1EBuxnVvNT5HahUNVP
 7zXkGptdPyR8Ts941ZE5+02zZypFfKLzQq32pkP2I6M4m/T8od+mbr3Cos7zc6XmHSANnvNi9Lw
 D93rtZrFDu01W2NN8xPXO67zpnypSi9yRXHJ7CfLs6iH6M/93TR8/ptCij/WkPwsjsWdeqzoRvE
 t0BMqLzq0FcF4IrbkGYv2kvUhHXXROyjKIJp1ghPEzD+EGfjSbqf8ks8LQyjclrSpnK4WRifHIP
 SZ901UBiBsUwb9qmiIiIXShg7LEEAUgjIQAixuJD9JF1SMXDZwxc0MG+BmW6KRyawVGU6+5lOby
 OLhVmePg+PENlPUW9O2L/NmuEugvQGSEZ
X-Received: by 2002:a17:90b:3c0c:b0:3bb:97b9:981f with SMTP id
 98e67ed59e1d1-3bbbbbd6535mr801285a91.6.1797902635846; 
 Mon, 21 Dec 2026 17:23:55 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:55 -0800 (PST)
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
Subject: [PATCH 6/9] hw/misc/atlantis_prcm: Add boot mode property
Date: Tue, 22 Dec 2026 11:22:58 +1000
Message-ID: <20261222012301.201324-7-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=portias@tenstorrent.com; helo=mail-pg1-x535.google.com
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Atlantis has 3 boot select GPIOs which are sensed into an MMR,
RCPU_BOOT_MODE_CFG[6:4], in the PRCM on external reset. Each pin state
corresponds to a bit in the boot mode field. RCPU_BOOT_MODE_CFG[5:4] is
used by the bootrom to select the boot media that firmware is loaded
from.

This adds a boot mode device property to the Atlantis PRCM to specify
the reset value of RCPU_BOOT_MODE_CFG[6:4]. The register value mapping
to boot media is removed since it is machine specific. The Atlantis PRCM
just checks that the value fits within the field width and writes it.

The default value for RCPU_BOOT_MODE_CFG[6:4] has changed from 2 to 0.
The PRCM device should not dictate a default boot-mode value and should
just use 0. This should not impact any users since the Atlantis machine
does not support firmware boot which would use the boot-mode value.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/misc/tt_atlantis_prcm.c         | 23 ++++++++++++++++++-----
 include/hw/misc/tt_atlantis_prcm.h |  3 +++
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/hw/misc/tt_atlantis_prcm.c b/hw/misc/tt_atlantis_prcm.c
index 31caca08fc..1199109d84 100644
--- a/hw/misc/tt_atlantis_prcm.c
+++ b/hw/misc/tt_atlantis_prcm.c
@@ -9,7 +9,10 @@
 #include "qemu/osdep.h"
 #include "qemu/bitops.h"
 #include "qapi/error.h"
+#include "qemu/error-report.h"
 #include "qemu/log.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/registerfields.h"
 #include "hw/misc/tt_atlantis_prcm.h"
 #include "trace.h"
 
@@ -46,6 +49,7 @@
 #define RCPU_PLL_HSIO_CFG   TO_REG(0x1a0)
 #define RCPU_PLL_PCIE_CFG   TO_REG(0x1ac)
 #define RCPU_BOOT_MODE_CFG  TO_REG(0x1b0)
+FIELD(RCPU_BOOT_MODE_CFG, BOOT_MODE, 4, 3)
 #define RCPU_PLL_I2S_CFG    TO_REG(0x1f4)
 #define RCPU_I2S_DIV_CFG    TO_REG(0x1f8)
 #define RCPU_BUS_CFG        TO_REG(0x1fc)
@@ -77,10 +81,6 @@
 #define PCIE_PLL_BUS_CG_EN  BIT(1)
 #define NOCC_PLL_BUS_CG_EN  BIT(0)
 
-#define RCPU_BOOT_MODE_UART      (0x0 << 4)
-#define RCPU_BOOT_MODE_NOR       (0x1 << 4)
-#define RCPU_BOOT_MODE_SD        (0x2 << 4)
-
 #define RCPU_DOMAIN_SIZE   0x10000
 #define HSIO_DOMAIN_SIZE   0x510
 #define PCIE_DOMAIN_SIZE   0x100
@@ -195,6 +195,13 @@ static void tt_atlantis_prcm_realize(DeviceState *dev, Error **errp)
     memory_region_init_io(&s->mmio, OBJECT(s), c->ops, s,
                           TYPE_TT_ATLANTIS_PRCM, c->regs_size);
     sysbus_init_mmio(sbd, &s->mmio);
+
+    if (s->boot_mode >= BIT(R_RCPU_BOOT_MODE_CFG_BOOT_MODE_LENGTH)) {
+        warn_report("boot-mode must be less than %lu, "
+                    "boot-mode will be masked and set to %lu.",
+                    BIT(R_RCPU_BOOT_MODE_CFG_BOOT_MODE_LENGTH),
+                    s->boot_mode & (BIT(R_RCPU_BOOT_MODE_CFG_BOOT_MODE_LENGTH) - 1));
+    }
 }
 
 static void tt_atlantis_prcm_reset_hold(Object *obj, ResetType type)
@@ -228,7 +235,8 @@ static void tt_atlantis_prcm_rcpu_reset_hold(Object *obj, ResetType type)
     s->regs[RCPU_PLL_PCIE_EN] = 0;
     s->regs[RCPU_PLL_HSIO_CFG] = PLL_RESET_VAL(0, 1, 2, 1, 50, 0);
     s->regs[RCPU_PLL_PCIE_CFG] = PLL_RESET_VAL(0, 2, 3, 1, 250, 0);
-    s->regs[RCPU_BOOT_MODE_CFG] = RCPU_BOOT_MODE_SD;
+    s->regs[RCPU_BOOT_MODE_CFG] =
+        FIELD_DP32(0, RCPU_BOOT_MODE_CFG, BOOT_MODE, s->boot_mode);
     s->regs[RCPU_PLL_MM_CFG] = PLL_RESET_VAL(0, 1, 2, 1, 50, 1);
     s->regs[RCPU_PLL1_MM_CFG] = PLL_RESET_VAL(0, 1, 2, 1, 50, 1);
     s->regs[RCPU_PLL_I2S_CFG] = PLL_RESET_VAL(0, 1, 6, 6, 33, 0);
@@ -305,6 +313,10 @@ static void tt_atlantis_prcm_class_init(ObjectClass *klass,
     c->ops = &tt_atlantis_prcm_ops;
 }
 
+static const Property tt_atlantis_prcm_rcpu_properties[] = {
+    DEFINE_PROP_UINT8("boot-mode", TTAtlantisPRCMState, boot_mode, 0),
+};
+
 static void tt_atlantis_prcm_rcpu_class_init(ObjectClass *klass,
                                              const void *data)
 {
@@ -313,6 +325,7 @@ static void tt_atlantis_prcm_rcpu_class_init(ObjectClass *klass,
     TTAtlantisPRCMClass *c = TT_ATLANTIS_PRCM_CLASS(klass);
 
     dc->desc = "Tenstorrent Atlantis RCPU PRCM Controller";
+    device_class_set_props(dc, tt_atlantis_prcm_rcpu_properties);
     rc->phases.hold = tt_atlantis_prcm_rcpu_reset_hold;
     c->domain = TT_ATLANTIS_PRCM_DOMAIN_RCPU;
     c->regs_size = RCPU_DOMAIN_SIZE;
diff --git a/include/hw/misc/tt_atlantis_prcm.h b/include/hw/misc/tt_atlantis_prcm.h
index 4b72618346..98391b4063 100644
--- a/include/hw/misc/tt_atlantis_prcm.h
+++ b/include/hw/misc/tt_atlantis_prcm.h
@@ -38,6 +38,9 @@ struct TTAtlantisPRCMState {
     MemoryRegion mmio;
 
     uint32_t *regs;
+
+    /* Value of the RCPU_BOOT_MODE boot mode field */
+    uint8_t boot_mode;
 };
 
 struct TTAtlantisPRCMClass {
-- 
2.43.0


