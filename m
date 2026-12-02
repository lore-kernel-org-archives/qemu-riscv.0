Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA51606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BluExhBE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgv5-0006ke-Jp; Wed, 02 Dec 2026 04:46:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguV-0006YW-5Z
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0004vl-1G
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:58 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso2041432a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204744; x=1796809544; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3j3ntc9EV5dXrxGfqXHNQDsTcz/dV2j9CddmknBeL4E=;
 b=BluExhBEMzlUE5shFCvYnu97Y2cmAxeWwxGhNrPYEYaER8ratxVBsWba+I++PXM4Y7
 W8WpOHTlLnioC1aoN3TiYl2zD0aTyNP+0JfuB8h5A7Sn5jE9riSVbpVbNBhd2r8IwyNQ
 tYTVq/G5PEgc/KakoGFopwLhkvZgaHUOwzIi4eKZKiRuBY1bpU5POEU/DnfFjgYYln7L
 HxxLCTFNzNJweSoHXaRuFXdk+jT4m4vQyesnZBVd/zttQz/3duhrjFFIXLUl8HOulZYv
 o/WEIvPsttZLfIYvVb1896MUEajXbsqbzPorgCI+/Ilbt8ubw2yHQ2VbLX2h0G2XCJJH
 TSDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204744; x=1796809544;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3j3ntc9EV5dXrxGfqXHNQDsTcz/dV2j9CddmknBeL4E=;
 b=cFpmlslO4N677DAqZR1dKSEbgwNJfVJctSQQzmU/Kmp2jF+DOypNo4A5qXXKt1z0Wx
 Va/9f8hR9+ULrCZCXXrsXpGARlCZKwbtOWPC9G1JNvxqjAGdcl36e9+jqwRZ12BLAvHx
 GBWKZG2eyCjP9d04pf9NlMKWT+k/EP/w6Nv3ZbTuqojIXFppKj5Zct7zQd9EOAmUr0b2
 ZvDMMlTOohF6AsG0tIDD4bp5u/0NkFTSH6TAIxD6YruJSaXMKG2VVmlVC8L70B0frNxl
 uN5aIOuZgoowA8+J42/AFwccGKCC1GkU/JHEyxTzzbKKi6cN/0YGQoS0jeobxeN7trl6
 /lRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGWvwmmGKhIzVbmymnA72EA1/eE9V1evbtg2BMLGG8ouyzeLnErl0HvcyniPSgxPU3O+zQfF3EnTttp@nongnu.org
X-Gm-Message-State: APuU4Z8AsjB2kta2U3l6sPbIR6ife9nfsGzfTZaYHzCdJ/KofNwvpxMw
 L7YGLh1fS26KN+Yq72XoEecqTQvP14a+4QJjLpeYebDFTGHso8tDRVx7
X-Gm-Gg: AZFdTZc1K/1tJmY3nY0pRVHTfWcE/+pq1NpKlnOcWUy+x/Ds+7hsfcYwtUT22L+wbqT
 H2szmisugj45E+bE7cL0yH8cDFY9+tustbLQnDLu53Ie7hOZOK0n8lVxPvvw0R33uIJqqUZpr/c
 QWfjH+LPXwVnQVg6qyhB15Tae4BAGoctwfzOOaSLpBzs5aqJg1LawsCPNJJY+BdGtCfgDAKUiV2
 o5DsMxYD+PM5oYKPAA5o8qTcKssKeIuYXOk59YW3dPYGeHlDQk0nMkO49ObBkNPZwD7aF4riio3
 qK+IRNYxhuKkBoGhUOl4ZNNBboCnKMDVvxn89ExisRXt+8LTSSuQTmFCEUu+heAwkKeWjR2X/Zs
 wkvuh22TjJwswNqBJOk+SxQznVTdQjASpiQ3oYKI1zHUtq/hXgw5wFw6/Jy9xOhM8M/jxxsPcoC
 R8M83Pee+Izk1ZjlbOKrVQd+9QfGK1Lh+h7wEXUUk/Vv4BzzLZxc+61OZShFiI22uSwsfn/zImn
 dpASFESXPDFrFmnZpDeces0xWd5VNzTHUpXER6wnFQ1jFb8we5TMe/Og7LGT4t/gK0mBL/RIkQQ
 W7kO98CzyL9KFUt30ymeHDIj3D/AJhqcviWLF8ERkNPiR0JOCzLUkeFv5ZufGy14C2xiBUL/rLP
 NWQ6gTirUTrpb3I42qEjBWEGsrRbb0Bs=
X-Received: by 2002:a17:90b:2f8f:b0:3a8:545a:9e87 with SMTP id
 98e67ed59e1d1-3b41c8d47a1mr40017302a91.15.1796204743639; 
 Wed, 02 Dec 2026 01:45:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:23 +0000
Subject: [PATCH 05/10] hw/char/exynos4210_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-5-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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
exynos4210_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/exynos4210_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/exynos4210_uart.c b/hw/char/exynos4210_uart.c
index 9d18251..5cebad8 100644
--- a/hw/char/exynos4210_uart.c
+++ b/hw/char/exynos4210_uart.c
@@ -556,9 +556,9 @@ static void exynos4210_uart_event(void *opaque, QEMUChrEvent event)
 }
 
 
-static void exynos4210_uart_reset(DeviceState *dev)
+static void exynos4210_uart_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210UartState *s = EXYNOS4210_UART(dev);
+    Exynos4210UartState *s = EXYNOS4210_UART(obj);
     int i;
 
     for (i = 0; i < ARRAY_SIZE(exynos4210_uart_regs); i++) {
@@ -661,9 +661,10 @@ static const Property exynos4210_uart_properties[] = {
 static void exynos4210_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = exynos4210_uart_realize;
-    device_class_set_legacy_reset(dc, exynos4210_uart_reset);
+    rc->phases.hold = exynos4210_uart_reset_hold;
     device_class_set_props(dc, exynos4210_uart_properties);
     dc->vmsd = &vmstate_exynos4210_uart;
 }

-- 
2.53.0


