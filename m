Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF72606A333
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOYAhQiT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYflt-0002lU-Iv; Wed, 02 Dec 2026 03:33:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflH-0002Z5-Ej
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:24 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflD-0001Hr-2J
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:21 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cddc597d062so7612908a12.3
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 00:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200335; x=1796805135; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JaqN7ZIhCXdpqT723CN1hoAb6GBW1uaZhI1+E4l3QzM=;
 b=gOYAhQiT0jpyUpnsRRn+xSEVWKY15MDFRGeX8n0ZR2j7IW5GHS9QkgbpF4Yp0/qIG8
 v8jOibYB8GvEocXV+ZM5LldWStBdeGpJDmq1kKNE7OOCNVTJPZfnowO1yFqVHD2/DLZz
 2iPx+zDT/r6AyQOzCDxAPatGV8tT7X5eFfje8XJrruuAo8pgvBnmPRtkFXlxqi8qErQ+
 rd5z4tJKzaAEWG84M2F3i+ByvOF7daxa4hTwWXFiaaWsjAcjoDS9YagwBbA2qjzqXp9d
 0xyaP3SqcvmqmcK4R8axAe3rIVtYrQqljp1lNVF8IL3pcrUwlvTVHn9bIzG6EsVa3HVZ
 BPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200335; x=1796805135;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JaqN7ZIhCXdpqT723CN1hoAb6GBW1uaZhI1+E4l3QzM=;
 b=2O+wT9Yj7DH1tRTBPh+02SW5PQstbldHduolAI9Z4uubTt98SOApwwHKRj5G3dgWjL
 X4GyMz404pnqYrYjvx9971UljQKQ++GaRdEW5rnj8Ri/kdMw6DopTqIarBnsMtCYC7Xu
 /LrUHBNLb/z9K8ZooKvod+F7KoTp06vLnp+XvO09NCKh9mo4Ls/PfVQV1o9gD/8gLn4R
 VNh0nBueSNT9VdKIIXYreMC888/AMNQTFHRmDXRN6KttV6W4rW1JA2X3lmwPF8I1WL3y
 r3y/zuEC06QErR7hp8n8vcDiranr8toiL2vYipVsWiDmIOs18IA7GqYr7/Bm9Fp7ABJf
 8fkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHoCEbgNsFM+UUGosCIgfSzguZbk20dtzV8Pak/bmU9nagEuwQynMk25hKpYmmw+4NV1Do5WJGsyz/8@nongnu.org
X-Gm-Message-State: APuU4Z9UvT1Ao5NbGF2NRiTGb241nkuLDe2lJxhYJwhYfhcUi8pzcFXN
 12KByw0wDYJKdutupIVo1dWkeUfC3NNAm5p5TdbiyPo8mov3O7hpNTLI
X-Gm-Gg: AZFdTZfGcb5WNVzmdVkGG5E7ejWid17xLJAA0/sfMupSZjYYn5RM9nwCHcBGZWTM8Jf
 QtWt+7Ehjortk97tXniLBHqFu7jzKjqlmHt+1Xag3liuukvEUvUO6GagBzO0YFfyj9ewh4F+5Ds
 0N4K9knA4+iW9pAm9QvVqWrWviys2RiPGJNgxMlHnmJyzRWzT6OFHIRRNKThxbodkthuBXDYhWt
 mP9vEojdHTozjrzwlmlDumLtV96z0JFZ+jU0/AgCxVX1gsoNnJXyl81pq860+PEQSI4sJkZhyI9
 ngJuQu96XNch62f2erRb4J2yezTtoEtHjTxchP2dZTBDT36w+kaOeokJXlx4gRlxdCZKJM+pFq5
 ZCMZsvZ53W6dEvgnRP5rp/llzK7WgW96Tz7NZi3XiIPhj8B1iYzUMUbsMh1FJWGyn4CTmOtpD0V
 XWt1iVM4cvWOofAqAIgRPcp1ZjvNDPWyWR4ajtQT8lD2HGBy3OOiWp80zHtdJjq1lzC4QTuXJsw
 Hoe2sBLWzZThM3zt002fULjDHOPBcrKX6cD5W+ZaZH3eQaidOZd8lQFG8Jsc15p2v63SCQy5QYu
 fm8hhE1ue7cjneCx0nXbxuONDYvhB/1blHqxAohLUWpXW+WLFM5Z+IDne6HPO6Pe6nBAPVYLpA1
 ZQinYz0wgI0rS6+h9Q/o4tXKBSHJAM8w=
X-Received: by 2002:a17:90b:1d03:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b41c9bacc7mr42256270a91.65.1796200335443; 
 Wed, 02 Dec 2026 00:32:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:09 +0000
Subject: [PATCH 01/12] hw/gpio/allwinner-gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-1-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
allwinner_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/allwinner-gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/allwinner-gpio.c b/hw/gpio/allwinner-gpio.c
index 19176e7..e995c35 100644
--- a/hw/gpio/allwinner-gpio.c
+++ b/hw/gpio/allwinner-gpio.c
@@ -391,9 +391,9 @@ static const VMStateDescription vmstate_allwinner_gpio = {
     }
 };
 
-static void allwinner_gpio_reset(DeviceState *dev)
+static void allwinner_gpio_reset_hold(Object *obj, ResetType type)
 {
-    AWGPIOState *s = AW_GPIO(dev);
+    AWGPIOState *s = AW_GPIO(obj);
     AWPortsOverlay *o = (AWPortsOverlay *)s->regs;
 
     memset(s->regs, 0, AW_GPIO_IOSIZE);
@@ -428,9 +428,10 @@ static void allwinner_gpio_realize(DeviceState *dev, Error **errp)
 static void allwinner_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = allwinner_gpio_realize;
-    device_class_set_legacy_reset(dc, allwinner_gpio_reset);
+    rc->phases.hold = allwinner_gpio_reset_hold;
     dc->vmsd = &vmstate_allwinner_gpio;
     dc->desc = "Allwinner GPIO controller";
 }

-- 
2.53.0


