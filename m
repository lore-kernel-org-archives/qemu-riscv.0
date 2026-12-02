Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31245606A32A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuWeS2cS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYfly-0002nm-UW; Wed, 02 Dec 2026 03:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-0002ak-Nd
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:32 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0001pd-Ct
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:28 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso95418755ad.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 00:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200344; x=1796805144; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vmUL049cVJvoH4mAsb6eeGRqdcEu1mW3C6n9qyKARFI=;
 b=BuWeS2cSCKTEoHp7f3RONKUydPInn+D9i+P0JKfUPTUatUTlRlpiQcShVzUgubGe0O
 cyRhLt2rt6Dhgy3Qow7vrg1nO0r8XRdbgG2PFOF9VInanmuSrLjpX+khWqaoj+/t+Izk
 As/HOHev1loDGX8pUBjhPvgm2uRRDPHFJvAUt5ZlsjndXykeve+G3AN6HZowOaDTYfPs
 mcOg9909PM3xJFBDmg3JYUFHOUCUnVnB7Rg/2x3rdC8Xbo0ezpHZFmIjdObKih+CF0/Y
 hmU/VA0iMH3Xnc0EopVFejr7EdfsM6F20CpvSS36yOHf3ENx8GjkwMnuGf22/vUwv4iK
 FoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200344; x=1796805144;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vmUL049cVJvoH4mAsb6eeGRqdcEu1mW3C6n9qyKARFI=;
 b=WUSoDhSPeX21u0ScdLiEROlxbQiVspodPYuJUlfj1112/QhbNHmRmtnOCH+z5GI5kT
 IZr22WC76x12Y3Xq0SDHSX4z1X9dB3oUWUeQnOCBTzY4ArtISdBsMtZo8d57Zl1msS9F
 OIGB+41O4RpnxZuz0A6+rlIGsgWIchVStCz0AdafCvO3frHkeRvuKITDQ38CJUSRtjD1
 uglBtygn/vGdVGUoRX1X/E1Iw/l7wiDTyw9JSsYCr6vadKtgwzCJ/fereYFRSZAUngh2
 NbidyRaDLO+mlIJkhwD7iX1SKF6FjO74++2fB+ffQDjAK6YEPZ9o4Xai0vSyRZn+27E3
 shwA==
X-Forwarded-Encrypted: i=1;
 AL+hErF58CaAjyr1qGoHeLWQgmuOUeylSXlXDSgYimkJ5jFANUKMKKcQrQb3TnDjJhqEuLeVP6lIwl/26rud@nongnu.org
X-Gm-Message-State: APuU4Z+3r1ITvmPI67fpP+h6TEKK48yGoiiU21RHc7Gdnb3eg1QPsEGS
 JCmhv58V/u1ai4otk2beJ2pe2PNoivtL2GixzJvxoxAaSwDUrz9Uoac2
X-Gm-Gg: AZFdTZdJRibjSSXobuhygaJ4IefkujfDSlLyT/WU2tEC6wLQIrULieynpMn2WFd+hvZ
 7FaD/6m+yUgn9EFCe75BmbmmRPHmnxOgIL2CPnQ9jUzg0/FvkKqgp+JRlWUmx5+tt1MTPDjr2Zg
 ruv1HVjxh61Tbv7n7jEwMfP/H94sYTHfhS0DyrKBAZfaCcE6Ycvvyf0kFqOoFGTNC9ZeBShifpo
 eoZONLNxeHCqM/Iwcch19aQf+Jo7MVFPyl02ThnATBrX1hUA3ziM/LWXrBZUuDaHuD6lRBaxAgx
 8j//sU5UCmXcfZbu8+urwj0NyKHlQKTBs59IUuNJ9K6kV68MeydGlNTyN4K++V308dcj/sq4wSo
 BnXRh4cl/sgMuBgSqyX4L0eXS4LfrRQZ5h9MuYUOM8blyR5Dfy2UnhxxhbX4mSej/rUbooBmH7S
 dYuKFCa/6lDNYRPIWjuy0KNNPYjQwZFOwGwVAmSYPwsR/CCxBxhTnNRaP1rUtdAgWca8/cjrghN
 HFFUmsIsHsLYerJUFTgqvIM12iLPNiXBnjI/Vj8rGWG9Meg/dgllfSGne1iUqUmSfo/1oP0wsFD
 T4UZ274BmkO1PxtAYe/mhSkDuzvhevqspKT9jWDMEknf9iI3LsMLqNL43GB1zuKf5WjQ0hKjC/M
 Y9LlxyulwyEDa/5Nvup6+vJdu0BtFYCY=
X-Received: by 2002:a17:90b:4a92:b0:3b3:fd13:683a with SMTP id
 98e67ed59e1d1-3b41c995b82mr39460001a91.59.1796200343634; 
 Wed, 02 Dec 2026 00:32:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:16 +0000
Subject: [PATCH 08/12] hw/gpio/nrf51_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-8-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
nrf51_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/nrf51_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/nrf51_gpio.c b/hw/gpio/nrf51_gpio.c
index 567eb1f..bb46ac1 100644
--- a/hw/gpio/nrf51_gpio.c
+++ b/hw/gpio/nrf51_gpio.c
@@ -258,9 +258,9 @@ static void nrf51_gpio_set(void *opaque, int line, int value)
     update_state(s);
 }
 
-static void nrf51_gpio_reset(DeviceState *dev)
+static void nrf51_gpio_reset_hold(Object *obj, ResetType type)
 {
-    NRF51GPIOState *s = NRF51_GPIO(dev);
+    NRF51GPIOState *s = NRF51_GPIO(obj);
     size_t i;
 
     s->out = 0;
@@ -307,9 +307,10 @@ static void nrf51_gpio_init(Object *obj)
 static void nrf51_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_nrf51_gpio;
-    device_class_set_legacy_reset(dc, nrf51_gpio_reset);
+    rc->phases.hold = nrf51_gpio_reset_hold;
     dc->desc = "nRF51 GPIO";
 }
 

-- 
2.53.0


