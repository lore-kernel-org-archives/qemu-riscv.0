Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA222606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgF59VqU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgur-0006ep-Jd; Wed, 02 Dec 2026 04:46:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguP-0006U0-DW
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:54 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguH-0004dH-EI
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:48 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso6505418a12.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204740; x=1796809540; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1VVHlPhB42pPBvt+N7hKZL5Ny6HerbSUfBKvzJv3P9Y=;
 b=NgF59VqU/HVMSUfdvaKnCcN7T/odC16+Wfwe5UqruAxF8wMDI3kc/fiwHTKKm1S32s
 ZqkQ1NpPblOZfqjD7hQiVk+cvaGd4EoeP3AsY8D+yd3Tn2IqinomI4hrBilzo2oPAvbw
 /zIQhqhAb5nAVAcorMnDgzv2mtyXiSff6dJZgrNFYEdGKMO2t5PZ61eZMlZFQpfd/Iaf
 1hkIGOEq7jFUMxGqVoBl5S9ENWur4JT5Ut0HFUn/6PLSuZ0bm8x0GSQxVlarfaGwRtMy
 akRROvn35wVs5vzuUYGrQRf+yxovTBFUkjIl1Jsc9bVnf2qEz+OnIWIDw79FzYeaM/XS
 8gJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204740; x=1796809540;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1VVHlPhB42pPBvt+N7hKZL5Ny6HerbSUfBKvzJv3P9Y=;
 b=gwZBXmgmJ/p82f3QbCrVzUbdwaahZNvNAGQK5fW2Hd103E7LzcwYh3gs5p5ZIzutir
 CD9xuJ14jZdAxWpIhQHA8RllgQdHmtjPB0qGT5Aopjm759FeZOuhzRhuCwb8nwzhquu4
 ITpNdMnwY2hml0s1zisvppbzmphbWNk+5MEaiQ3999RDS4ro/FXPy4SvcbEGpWqRxk8C
 OwopXjkXSt9rosbCRd33Q6Jax7ObeH5vhtUQ++J4WXrwyuYEu88Iz5TZGxnWBVdMbvhl
 000huD4Ls1OrnqJi/0pNhnDpkLc0WFYnSemBJNkr2BuCihpuQIOXQR217NQeQ/WKSwFV
 TNuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEFfw9goZ1kCZsWsRuMIkkJ7nZeX5NKVyX2tH2zZkoU1kJSop4XccHZ25RM8r934OjyvyZWIKDvMZZL@nongnu.org
X-Gm-Message-State: APuU4Z9UubDQCOg5iL5igJGCyhTB+TyJNt4g2bAH62VProaPtsxxlEIB
 sxbdCAcwsuYJUknedMFVTgdtTINWBehn6NQt5lbN6auQB9Q+yj9yIbDK
X-Gm-Gg: AZFdTZdcWIhClktEKcDCCay4bSL205elf6zGEKRlygoRdouPIsFi11ThLMyoTCZJn01
 hsDaYcjHnNGz2LGuWHUO3HNKmaPK8nKnXt0DHurNCSX6GeY8W+OFJLzQ4xyovh/eoJczCwUhDzr
 6S1NC+ptuDQv1kjmLOIunFveD9mlQVLJY6yqGX30mgb/Dy4U2xipq3unmO9qCe+S3uNgDCRaTQ3
 Wdqb8CQM4oosAiKFAXtxyYzCIHVjIoRS9obBZDkqw7MqYHN5VorldpnS2cy6PAEB+8Kc4PWZlLG
 kWJq8Di0oju8aTVTpCrdX78rFcBDmK2nxn8y0xmeGLfwephxMLPhqWBe3wqwp1dN+Z/Tx+RfDeE
 mLlaUqlp0+4I5YYLJttTQ3MVpUc/AefiicnySAy94wyg1tOJfuUFCBiKTEA6UcJDcfYVZqpYN1c
 RoE3VuNbd5EtWtMGTW7y/RdbGyPt8WBGrxx9yUu0eafGmIErg1oOHd7EDwtp5f93EgYH81l3wCa
 zvH++2/unZ81z8LS7YrmwJNAOXK+nggJgM8/hvuDp4cwnthNyfXrpXCUI9hkH/rXrmh9z9VMoqA
 RwswgooPdyDYTCwuRqfYTDNKuhJg+vIdeTmb/IJX/GKIJ503WMpMOgju2o9hwPuRNFLVhKzs850
 lbCxsuAiPhZFpAH+4TZ2JdlZFRpd7/ag=
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id
 98e67ed59e1d1-3b41c96764dmr41701074a91.49.1796204740039; 
 Wed, 02 Dec 2026 01:45:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:20 +0000
Subject: [PATCH 02/10] hw/char/cmsdk-apb-uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-2-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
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
cmsdk_apb_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/cmsdk-apb-uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/cmsdk-apb-uart.c b/hw/char/cmsdk-apb-uart.c
index 0631821..50cd472 100644
--- a/hw/char/cmsdk-apb-uart.c
+++ b/hw/char/cmsdk-apb-uart.c
@@ -309,9 +309,9 @@ static const MemoryRegionOps uart_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void cmsdk_apb_uart_reset(DeviceState *dev)
+static void cmsdk_apb_uart_reset_hold(Object *obj, ResetType type)
 {
-    CMSDKAPBUART *s = CMSDK_APB_UART(dev);
+    CMSDKAPBUART *s = CMSDK_APB_UART(obj);
 
     trace_cmsdk_apb_uart_reset();
     uart_cancel_transmit(s);
@@ -390,10 +390,11 @@ static const Property cmsdk_apb_uart_properties[] = {
 static void cmsdk_apb_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cmsdk_apb_uart_realize;
     dc->vmsd = &cmsdk_apb_uart_vmstate;
-    device_class_set_legacy_reset(dc, cmsdk_apb_uart_reset);
+    rc->phases.hold = cmsdk_apb_uart_reset_hold;
     device_class_set_props(dc, cmsdk_apb_uart_properties);
 }
 

-- 
2.53.0


