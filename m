Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C1E606A325
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJdANU74
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYflw-0002nS-VW; Wed, 02 Dec 2026 03:33:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0002ZY-MJ
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:27 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflE-0001XX-3x
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:23 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso6824423a91.3
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 00:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200338; x=1796805138; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YEe7UvwcQEqeoxmUB/V5lZLBW+vwg92S5DLhmSfLDpo=;
 b=YJdANU74Csh0WseG0EDaaHX1zS0DEcCwEjia4FDQKUnS4wUMu9uv61h9XHqRtSseE6
 COKFlMPUYyW63rhNtGa0xkWuln6eHGjYV+h5SXEhT2oW9vXa/6ueUeocWSBoWaJ4kmpT
 XtlRVHhJcQews1bHc+6wi5iq1EvXIenpASwpowBonGX4KwnKbPp1Fi1RUNuRDXQZ3aAK
 sMeLyU8C7qR1Z8NUnmCueJ/AOGCWoHvEGx/KIah9w6ps56W9/D2TL7AjKNFVZyXRDulL
 95HH2fjd8PEFi/jYFcZaIlGVKZ28MtOQs6ua//oIYfm9KcYXD5fM3hzJ7IUqYPfQSqcB
 4i9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200338; x=1796805138;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YEe7UvwcQEqeoxmUB/V5lZLBW+vwg92S5DLhmSfLDpo=;
 b=ZhCfWOupUuU6kxHHkMuuVjPfI4rTL80L3bVnyEwVQDAplBQ8nuogOjrdkOURpK28l0
 HxzpWgaYSXFXafV7jv/XWiAaDcKgNH69z9WkdkhOjYqPQQcmLpg6/gFbMrpmHlWFj5ra
 H/rC9siQ82HlDZx0cgC24tCViZMdkIZ3LWrpQ1y8AibRBqkV7+n4iTg9IEM917h3UVFI
 VTM6k1ZLRdzqCmfRy2jy7Q75PUcNqarLymc5eB63MamqOA5B5NQJRml4wu4u7NRfjl6S
 ZtJjN8X4QkBRzPsDIcWHasipjTsBwrTXlPFWI93OgYifvYrmb1jpSIX4pa8KFvA9HP5d
 E+tQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHxV84VflvjK/HhdsdyR5Bn6R2V1eYZb/u4nZKvaJAq2BKM4+2MApreChBS1D1PJL230FLXPXdumxxJ@nongnu.org
X-Gm-Message-State: APuU4Z8f9VSSykEnkFAp3eafa1HTO5Jh0zh9D2+Xw6IddmqsIuiTjBhO
 U4DIve6ZGDxaq5lz2xs/VqNg0XbQ/xojdsxUEARzRThJc3kEGFEzOz9A
X-Gm-Gg: AZFdTZd8ZGY9MztRZR3shz7detxEzKNoXh4Mb/oKOfYuC95p2VnsbSgqq+koIpz98yT
 VFog5YqERm1VNRbbNIICym4DZZMiYIdA4l+O8iFFOpY58n9oHYFThFzIZz6ViMKVjvidl5CDOpC
 CRYgKfdU86y5Ik8Rj62zyAmino8epnw5qAhQb/yFBtQuqZ/RzFOgXTlZD8BfDE4mPSEwP0nv49/
 RlofLEt6Sjk0ENTNh4zs2qoAmUpZltned03oG5SzL3oZ72CuMa9y59XQsIRsW8SFXgmBZPNSX22
 PGKZ4bLootd7Cp0WKWyLbD5EnU+W5IbL3w3gv5F3VlMh+aTYshRpegT5CUDY+eJH3nUVsK2CTvq
 CPoiuz+7VpgB3xVBB1O72OcJbQnIPudOiii8pHGnp8XBuorcjzNlXF7eMEL/u+Ffqi/iGtyZwj3
 0RelUgXb6gAdYEd5NWmGTbcj/P8va118FusERIfcNvQeoLRlzU0Z+Rt6gRqAGvsfbR+yrq90ZuG
 +zObQLoD7/hsVS5LSYoa5DEqvaNMm9Ul7ZlghLjbKsKTYvKs8Q+R2BGiMSjNzSyCv6lbBSTqdIW
 OInjvvEUa86daMxRCQg+BCb26j1p8duMZxEubttkOWmmWGZMjLTdNMq+mjh6fZCdyrs5hf6Rxk3
 8nHIO43KHP2HWZQ4rjL1KRgUEAVrWV7Y=
X-Received: by 2002:a17:90b:3b49:b0:3ac:b048:fa13 with SMTP id
 98e67ed59e1d1-3b41c9beaefmr41600885a91.67.1796200338282; 
 Wed, 02 Dec 2026 00:32:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:11 +0000
Subject: [PATCH 03/12] hw/gpio/bcm2838_gpio: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-3-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
bcm2838_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/bcm2838_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/bcm2838_gpio.c b/hw/gpio/bcm2838_gpio.c
index 4ae7706..d02a3ca 100644
--- a/hw/gpio/bcm2838_gpio.c
+++ b/hw/gpio/bcm2838_gpio.c
@@ -295,9 +295,9 @@ static void bcm2838_gpio_write(void *opaque, hwaddr offset, uint64_t value,
     }
 }
 
-static void bcm2838_gpio_reset(DeviceState *dev)
+static void bcm2838_gpio_reset_hold(Object *obj, ResetType type)
 {
-    BCM2838GpioState *s = BCM2838_GPIO(dev);
+    BCM2838GpioState *s = BCM2838_GPIO(obj);
 
     memset(s->fsel, 0, sizeof(s->fsel));
 
@@ -367,10 +367,11 @@ static void bcm2838_gpio_realize(DeviceState *dev, Error **errp)
 static void bcm2838_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_bcm2838_gpio;
     dc->realize = &bcm2838_gpio_realize;
-    device_class_set_legacy_reset(dc, bcm2838_gpio_reset);
+    rc->phases.hold = bcm2838_gpio_reset_hold;
 }
 
 static const TypeInfo bcm2838_gpio_info = {

-- 
2.53.0


