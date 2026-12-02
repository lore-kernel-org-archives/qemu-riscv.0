Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58E7606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSCHzWHN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgVy-00036P-34; Wed, 02 Dec 2026 04:20:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVT-00025G-36
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:10 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVO-0007iM-S2
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:05 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso7804042a91.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203200; x=1796808000; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bWIb9XB2sEvtI94k+dteTsDcI1g93sOkYwh+W+MQvLI=;
 b=gSCHzWHNsSSNztU8XAfkrKwuvOJW5oB/f0JKbrtIOOcWZD5AWseQ5r/qA+r8p1j2FK
 GPmfEtMaN8JYJTWYmuh6P0BFKFYjr/0V42Ul1HRZ6XBn6p2E75coV5VWut+7EttK7sB5
 +NllX/wlspMd6yMHtLp2kwmW263ETQnuuIvAMdOYE3KKomY2bHdmgOVHnMNF8R7SAhU3
 E7Coruns5iWJQJ3W1SIl84h5hPU2BWqadr4Sgqab6v69WLQR9cPG5CpZTsbTefM4Jse1
 FyBxxqEAIlWKrIaUz4aq3VUmfWtDOp/0/yoB/bjwgnOdwyPVGedMB3upRpsaiWTqM5hp
 UAGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203200; x=1796808000;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bWIb9XB2sEvtI94k+dteTsDcI1g93sOkYwh+W+MQvLI=;
 b=P4UyLxsu2onfI9cW1VE1YoK27jabcqNQLqtsXs9XLA5brIL2jNphtwL9brFtptnKSY
 LYhH+DBwi2LWRfCPUrS+TC0tX769q/nhV7OWNOTIxFgqiVFFhsobdZQMYkJGgRCRIiNL
 PoK1ZEeIFSxnT41B4cd/zCaUrtBSSvuLqDvaFN/G6EvnggFSg4LaauD0eJ3y+TpT/KA8
 UZUoaaK0s13P7euoEFTdV7hP4EMjjcDCERBTCUdjczTdXeZpAJ8VMZ+WvoAHfNxcDmdr
 myETM1eJ3H4HIvbtVHuUv4lOey+mcyN9q/Np0P9OhPhNa464koA9INZz/kCfd3UcOPaz
 KyUg==
X-Forwarded-Encrypted: i=1;
 AL+hErHcWDkGTH22ON50kqGluSoXdJ5macH1W1xOgGDuIQYJOJNDDZF2FdvGDIFSVYhPhQZudOgskMK5RXEO@nongnu.org
X-Gm-Message-State: APuU4Z82TSJ6hJIO4PgkUz9W947p99Cp14dh/3w41XylntznaUdmilst
 4kDSx8/Amqd8C9TZ5otICsr2SOWEYO50VRifRRPniD98EyHNiRi7FwC7
X-Gm-Gg: AZFdTZdyIGvyqyy7S+LiKc4z93bWe1B8510p4ZWeI/DT/+u6roX40BkCVNDkqJLjUUK
 /XS14p+aZELBWZfhK5Rw0lECXSTRIfe2kxVxMki1Nt6W12wH8HtZ9lbHjNQpu7zdOzQ0tqglrMp
 nkwpBsqNCr5wCuApYgONaNFppR07mccj2Zf3pMclSaUb5T+csSTRZVifGgu9JFgeORvkCRf83Yc
 KAAp5Et0vlaOc8DYsDWw9bIi+4GfkkrCuo7DIi4CGHFWpPNVU8uiSRLIi24YKUAfYS6zsP5vbI0
 vTFpETgw92qQa6xL96EvIqS7kMdMbMNtPn7m6Kn7eYzM+xTqGw1p8iEJ8jb7i8F/hQNNlkGQQ9C
 xYdH2g36qqIXLWGGL0btmLaCDGWPpi4NziYVRuLHevG77uXNK2ZDv05eWUE0dbOTovMqOlwkc4o
 EI8gZbkndNgy7Lu9lDwAmCYcuU0KxQQRZ7xQX3ZuWwkH6LSSb/F7Og71ONRQMr8NRIhFFhIuMHq
 DhwXCozceK6qmdDgtgNM/HcgWKTnqdNZ+HHZjNf7xDy8vkBGVNbk8a2VA/AssP/dg4MVdoTblks
 Ob42oze5cvHqKKqrbeRVMcxpCSyZ0cDdPHvJoL46WC7SXTtq7LDx/jXlcB8KEGXu8kp5BDRjx4D
 w0K+JoSM2PjuqZUsE07T6uFDiLODRAVE=
X-Received: by 2002:a17:90b:3d92:b0:3b3:fd13:6846 with SMTP id
 98e67ed59e1d1-3b41c8d9bc3mr41283725a91.11.1796203199958; 
 Wed, 02 Dec 2026 01:19:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:55 +0000
Subject: [PATCH 04/11] hw/ssi/mss-spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-4-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mss_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/mss-spi.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/ssi/mss-spi.c b/hw/ssi/mss-spi.c
index 3c118fc..625d0b7 100644
--- a/hw/ssi/mss-spi.c
+++ b/hw/ssi/mss-spi.c
@@ -137,9 +137,9 @@ static void spi_update_irq(MSSSpiState *s)
     qemu_set_irq(s->irq, irq);
 }
 
-static void mss_spi_reset(DeviceState *d)
+static void mss_spi_reset_hold(Object *obj, ResetType type)
 {
-    MSSSpiState *s = MSS_SPI(d);
+    MSSSpiState *s = MSS_SPI(obj);
 
     memset(s->regs, 0, sizeof s->regs);
     s->regs[R_SPI_CONTROL] = 0x80000102;
@@ -301,7 +301,7 @@ static void spi_write(void *opaque, hwaddr addr,
         s->enabled = value & C_ENABLE;
         s->frame_count = (value & FMCOUNT_MASK) >> FMCOUNT_SHIFT;
         if (value & C_RESET) {
-            mss_spi_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
         }
         break;
 
@@ -401,9 +401,10 @@ static const VMStateDescription vmstate_mss_spi = {
 static void mss_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mss_spi_realize;
-    device_class_set_legacy_reset(dc, mss_spi_reset);
+    rc->phases.hold = mss_spi_reset_hold;
     dc->vmsd = &vmstate_mss_spi;
 }
 

-- 
2.53.0


