Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9894C606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQQZybMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYflz-0002p7-Sv; Wed, 02 Dec 2026 03:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0002ZZ-ME
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:27 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflG-0001eD-SL
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 03:32:24 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so7838833a12.3
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 00:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200340; x=1796805140; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W8fZmLgRwsIrPq5mk+J4JbD3+D3V5Yn1sg7wT6nfcyU=;
 b=nQQZybMVzM4oAA9MzPcA/aK14XRaJ/q0BtynoB6gBYyBhCmTiu5oIbGm1T9wSjNmXS
 atc2dPZ/94LbSjSleGXK62zw4Pgv1cVJ+0mDhD3s6Fk9MldLapP7SqAMkzJrIfVlEz/0
 xVe4faWaWsUkIBq4Jj4tVCBlILcDs6yGD5N/0TBgxzKh5Ym/64IU2wNvZBW70AsggWJt
 8QYwTyr+870S9RHUiva1atwJoPctI7blHRfGZkuaS/52n4CvaZZrd8mjl9JARwM1sG9Q
 Azxu72j6PmPGcZOWo1IH4g0atiGTIgF2uWH22d0rd874mYvcz6FOULXI1/IYnPEQdpJr
 Ix6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200340; x=1796805140;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W8fZmLgRwsIrPq5mk+J4JbD3+D3V5Yn1sg7wT6nfcyU=;
 b=WfgpDE9WHfm14dIQh5KtWJMTAPYUPoBvxuzSGB2kq4ULEOotQptvVdEvyXvLCnu7Mm
 Ehz3admRaSSY3ZEJQG3b6KfudFa671assX45KL8TAPsjQPi1jdXUEgPvYkXfRuxZkAZo
 Pc7sPG8DI3q00QR4sBXCrIVvWrQOJTuCZtgo+CekMZnZvwbVTsI3el12Tw/YrAb3KgW4
 LsVse8gnrcyoDq5aPq3Dx/ZnGVoqV4RAj7QrQwUpPy8Dy6m3rAI6Znne8XQvFA8hOoFW
 iAN5HjfSGkJrPlG8dKIt0WBcRpmFxwNy0qSWpT7DpT5ULItwJpCaC1NJcgwLiBAoz3tt
 D0mA==
X-Forwarded-Encrypted: i=1;
 AL+hErHqr+GRaVxNDTT0P6S8S+2AVkLGKg+Olevw4yNEhbXIJ2ceYXqhkNSOcRt4jn+QCy1lp/i5PYdTQsUt@nongnu.org
X-Gm-Message-State: APuU4Z9X7rSQf5dddq/StfQDfSBN6NMQeZ12AgBqSRNadOCfQJMmcLuV
 rGdIh1W/YuzEvQFX6h9GABnQX8kEQBw3H/uJOCWIxy0ERiE7oQx8c/uQ
X-Gm-Gg: AZFdTZcgv18RjAevzJ+q1ra/bDCPI2xmyrh1Blvl7oBKC1ueBh7RbGvilgFmBIKEAJa
 GxJYhWl6avdGfYZ3wxaLvtx60R72TUAaC6OoDf2lr014CWu2J65xdTvdk8ehk+4o7qgy6iPjlpd
 xIm96nZFTKeWgKpS1mLYoYbpVBuiLd1fGrFkqYWyVC93qCEnHrmWxs3mJ1piFZeVAC0mXJp1E2w
 2WRnukbN2LphfopkD9uhM/GOxnz2oaqM01sTCokpWBoJf0JU1RL0XneLLGPp4foF3k+/Pe8Yphz
 PsX8SuUwL5W2Unc3VzVE6bMefsoe9gJC5bl7fi00FE3xtMwzMM3GxcZbH6Zpoycm0TOuAXvv+dD
 Ih1vMTaerYEz7wfvQlmlmo5Y3gFB53Hj+EVuE1ne26e+2DezsHdszUfmcKzLbu0sWVpWHDFsW7c
 t/lB0Qp0wCU8nmzwg+6Xy4SmSVZ9bqX3IcQul5+MsZ0hxa7INhICzc8rH9RWp/YrBruB9trXxAN
 WzBVop2qgja0SES1VSmlxFWJ2YSCjlV/WywcNUN04KKkGoI/s73tjHmwlO39fGBEmJFUiCmg0Da
 AidFjS+CkQfSy3pPCPjBXOMQU6xJBuJ1uunuT+NOJCF5y5FT5db0UIsE609KK1hCsZ2U/aB6r3L
 xFUgATznIU5ccwsUYJU+Av722b/1tD8IcgkOhN0r967bvb9QggxFs
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b41c8d9bfamr39505700a91.14.1796200339630; 
 Wed, 02 Dec 2026 00:32:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:12 +0000
Subject: [PATCH 04/12] hw/gpio/cadence_gpio: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-4-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52c.google.com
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
cdns_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/cadence_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/cadence_gpio.c b/hw/gpio/cadence_gpio.c
index ce8256b..da46872 100644
--- a/hw/gpio/cadence_gpio.c
+++ b/hw/gpio/cadence_gpio.c
@@ -237,9 +237,9 @@ static const VMStateDescription vmstate_cdns_gpio = {
     }
 };
 
-static void cdns_gpio_reset(DeviceState *dev)
+static void cdns_gpio_reset_hold(Object *obj, ResetType type)
 {
-    CadenceGPIOState *s = CADENCE_GPIO(dev);
+    CadenceGPIOState *s = CADENCE_GPIO(obj);
 
     s->bmr      = 0;
     s->dmr      = 0;
@@ -270,8 +270,9 @@ static void cdns_gpio_init(Object *obj)
 static void cdns_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, cdns_gpio_reset);
+    rc->phases.hold = cdns_gpio_reset_hold;
     dc->vmsd = &vmstate_cdns_gpio;
     dc->desc = "Cadence GPIO controller";
 }

-- 
2.53.0


