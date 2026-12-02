Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88709606A333
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRa2y7Yt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYh3z-00063J-Jw; Wed, 02 Dec 2026 04:55:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3h-0005nw-Nr
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:55:29 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3e-0005cu-Qu
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:55:29 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a052aff9e9so9194243b3a.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205325; x=1796810125; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PcMSQgb+8bwF4AhRq3UBSSC+m0fHajGFsuy38d5eQTQ=;
 b=oRa2y7YtMgIoJZknon4g3VTnSA7jptmOjhg7ogMCQSerL0EC3HirXb5x/44hfm4DE8
 EYuR6ifBC1T3aK69EqrV99dDaDZWO6EykJIrkQR3lHIIbo4Abc6998heshVw7ZN+K7dg
 FOYuoRKEtHvjmgf8+YFvfZb3fx+633Sh90df6iz6ZZX5L+WCtBqIvTwTyyYdl0qZHeKB
 kS2RkfVQpkFV/WeKIIeW6rczL1t3ekok/TmsX98xqROrhU1YIhtxFKUXLSC68nrelItR
 uQ3IMIqgA0qhHi9FFZUcYTY613ohv++sRkC2F3M9xwD7ZJMNx34XQ6fo2GEwfRJWo80o
 r+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205325; x=1796810125;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PcMSQgb+8bwF4AhRq3UBSSC+m0fHajGFsuy38d5eQTQ=;
 b=UXYH7wRlD21bmMne3MFWOA6/9j9vV2B7hvyoCUHYx7ECTIaQSFxjjchuXjsgYYB7/J
 gzZHWU5BaJIkLx7o9P0TAAegr2FGTB0uL6R/8dgprgGQrYHztWlhkfC8Exkan+WUsAZy
 9+iOY+tP9tUMEySiiwfCo17QeamUvfRf+naIqoR0RLZUvemeuYtiaXfAbbqJWX5tAFoJ
 nYy4bsqhmekX9OOTmESgFAIAR9d4MSdJNuSJUkcGO9f2e4Q6Qk7K8P5O5ZAQoedqlcfh
 VXTFikTkXaC6x8WaE2MxjHBVS1okXpLDvoUNHC3+12Fepd9mfipcv93hWZq7VTUZ5p6I
 1ZxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFAZZa9oP/HcZicd3JXkaxGvaLGfSQcZgKSuWSbCN8a59rlHgnnRR8T4vNrFtZIDP/KiA26duxGz5TB@nongnu.org
X-Gm-Message-State: APuU4Z9omuJm6CvmpS3jsEBUZeNT6vsKfbFyzjXI+PwQo+cLI1nNpaXT
 KzeLD/HIV/0D5uW37YMOiFLmaItO5OJIotbqrRydszdZoRFY8x4A/pqk
X-Gm-Gg: AZFdTZeEmLezgGP+ERUwGQm4iKToQcBe5QymEIdYvPubvNXpgHc2aCHCEa3IHcWX//Q
 vm22QNFzC0q3/jISfDeZgPCfrQ6mfC0jdr8v9Wo1ZufgDyQ2+AvO6bEYfRiZ44A1MfvTLXfO8WZ
 WqBbI1tni0Xqzmo3k5T0qriyFW32z+vNABz7pKLOQVwokc71Lpyk6RWw09mhxqpwnWbwVV1VO6S
 8XwTwHgvk04VOLZL0Wjh4H8jMcMmOXmwpkNfXhDnJsNH1QTih1uEdCPrDGJjo68nieVkp4vXzKL
 tvIJfKaXWcM7JQFKcpW1kpwa1MVkvpYRxEFFwQkQ+XKNlfq0meG/QESd4egLfSI2W8nqcRvRzFe
 m6PYzeGutP6MU6WFX7FBSMGWoy1WDNWpkaOi2OeDsfCXRy5miL8Gq1d2CPVj27FOh7623lxXvRb
 h9mrfV2FWhC4wVVJ4e7VOe4eyxEMaUrCjOC5TqP4L6xsRr48pBtrorsVi4tIhwHyCzntpUlyfnF
 +LiA4SXmawQqp6CTGND0iwpjz8TjTAGlCmW4aRH9DR9H7GwrRzpxLZg4m6CCoL7kINU9DReXy2n
 9KxgUK4cv//6GYnPZvR7OExu8k4E7YrEeoIpp74HeGIzS0PvLY3BNsY+47XhaBAJoOjO79rfXoM
 CwaElogg4k5a731UJEf+ZTldcSupCTKc=
X-Received: by 2002:a05:6a20:a125:b0:3fa:2e9c:fc84 with SMTP id
 adf61e73a8af0-4014c15bb78mr45949225637.21.1796205325347; 
 Wed, 02 Dec 2026 01:55:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:20 +0000
Subject: [PATCH 08/10] hw/char/shakti_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-8-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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
shakti_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/shakti_uart.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/char/shakti_uart.c b/hw/char/shakti_uart.c
index d38920a..c28d0ba 100644
--- a/hw/char/shakti_uart.c
+++ b/hw/char/shakti_uart.c
@@ -108,9 +108,9 @@ static const MemoryRegionOps shakti_uart_ops = {
     .valid = {.min_access_size = 1, .max_access_size = 4},
 };
 
-static void shakti_uart_reset(DeviceState *dev)
+static void shakti_uart_reset_hold(Object *obj, ResetType type)
 {
-    ShaktiUartState *s = SHAKTI_UART(dev);
+    ShaktiUartState *s = SHAKTI_UART(obj);
 
     s->uart_baud = SHAKTI_UART_BAUD_DEFAULT;
     s->uart_tx = 0x0;
@@ -164,7 +164,9 @@ static const Property shakti_uart_properties[] = {
 static void shakti_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
-    device_class_set_legacy_reset(dc, shakti_uart_reset);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
+    rc->phases.hold = shakti_uart_reset_hold;
     dc->realize = shakti_uart_realize;
     device_class_set_props(dc, shakti_uart_properties);
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);

-- 
2.53.0


