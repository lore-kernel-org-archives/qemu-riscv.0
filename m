Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC52606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v241KSHE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgVu-0002kB-0g; Wed, 02 Dec 2026 04:20:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVP-00024H-8B
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:06 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVK-0007NQ-UG
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:02 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f02f04a426so97139995ad.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203196; x=1796807996; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L7KmtKutF9jiEl1hYZmHP8MG6QRNQxtCN8KIf3a73KI=;
 b=v241KSHEJ4gwMdqwXWwXqdjIVPu8Y8cfXgEytqq9LWN8F+9wn2izWU+gxnEphF789i
 Hpnrml9FM4Q4tq9exyu6JhKLi5Y+7oMkfW3r5t6nBGmsiyRHVZhzSFqffr0tPUjqu7EW
 Dgu/hOhfoRM9uiUAx3pcc1mp8b3hdEYzknm0KXOsQIyulCnnrSJVNW493csPezriJvWO
 XLyldJItm/3NMfWRoqbPUbyH9nT+FLzrt17jQZA+F0k3tPzn6S4X+qhtd8HkZ1AUOrBV
 3WXDmh0YHOUyvo2t4KvuMpI+QheLfATi2kKzcyFSE4h80R4KFJ5qH9/Q1dOqebaklR+4
 GrtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203196; x=1796807996;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L7KmtKutF9jiEl1hYZmHP8MG6QRNQxtCN8KIf3a73KI=;
 b=O3eVjn7xsVOrutQll88vLWMGqpja+/BJD0FbPzHQ1kEmV98muEcdPfUBsfxi09FhIi
 Yfn5XPnwBVg0DHOSkhR9h4qqzgXfJ+9Mph622/3b8ZVLOHlLWIOVgPV/laqx+Yqht1BC
 6Ty12YXiInxT86v6ZGyaq7OACQA70E/2oYBzcl9QXqIO70ohPlXQkii/4RJlSBAxI8aQ
 WsZFYBrlhlikOWo/vsFavsXJshpvUUyQJpmQTmUgEUfwnQaRQuhVx0a33AXdauv2XFyq
 m40zRx/FnynTVbqYLy0SyjprIXzNnlyA5Dvt8NHoUaa+Wy50HHdDvzYR/RQNtgAxMAGK
 I8wg==
X-Forwarded-Encrypted: i=1;
 AL+hErHn072T78rWEeUoPHJ6q+I7xvvNKU2YiMZ9ANP5OL6jlAQ+2c0wZy2nM82/JH0YSZHsqEB5EaC/3WIF@nongnu.org
X-Gm-Message-State: APuU4Z/T4COeUlFpWFUYzFk++MliidjlL/ZVY5Dny3c3aS6zv8YkY7vb
 0k0mfaZOmycxYIz9v9uHh17FY941pDnjCiQQionEapmvNXSAgiTpusVK
X-Gm-Gg: AZFdTZduCmt+76bbgeXzSRrB4CW+/uBWhmTqa1xhuiT7AfaLN9wyTl2cmmnxIyUTEGX
 zVw13sfAH1b8fkdiS1/2y+/98YQVALDA6tWmPRVxFL87r6aDS/XwIFuzbggnhpvQp1u7d4alfaG
 Jmc2AioU7/upaLfsZxshfG9xJQqEBT2z6G1FfsfMq1ds/FJXhmmffJVkmTf/ICYhLjl2Y4YmaiD
 Ln9y+lISnKdSbxeQJNLrjBLt13Q486EcX81cy6xI+qCLOWguAQf2abUcpZ289JKKuO3aWbr3x88
 rX/CdnoCImcuGoD+ZY53Sfto6Ky1agDP8XobyUnGxnYK9inRLkNjfAmalYaABlogeAJTzL7bjET
 ovJXLtdMf0rYL+fAQ+5svmbl6JD3RTA7AEpJlzgGSDOIdlpgSiWjAH+idgbQNleIgeXwNaUcNDw
 Fr2Ghwq38z4adNu7zbV4XzrJyrEyaHLT/sLYYGUV6su2Q8gHUo2RlgM1tmreVEVbQEUW0SoGxPg
 Qom9Y7VFBeLQ5SF6/gXiefe0QYwAG39hKqHYra0e5UnU05QeR2MlsvedqrfmGRQWxObW82Qp3tA
 JlgHmmL+X3518/rThVFXt6hv8YXOdzMbHWUrjEkY2d6/eKBY4CZUnZqVhVkopius/+Ts1gYtdfU
 jF5DsHVsn6ePomVAt2GWvOhm6A2fzB0s=
X-Received: by 2002:a17:90b:3c06:b0:3b3:c9d1:9b65 with SMTP id
 98e67ed59e1d1-3b41c94d32emr40532604a91.51.1796203196085; 
 Wed, 02 Dec 2026 01:19:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:52 +0000
Subject: [PATCH 01/11] hw/ssi/bcm2835_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-1-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
bcm2835_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/bcm2835_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/bcm2835_spi.c b/hw/ssi/bcm2835_spi.c
index 01763c4..f7a6ccc 100644
--- a/hw/ssi/bcm2835_spi.c
+++ b/hw/ssi/bcm2835_spi.c
@@ -233,9 +233,9 @@ static void bcm2835_spi_realize(DeviceState *dev, Error **errp)
     fifo8_create(&s->tx_fifo, FIFO_SIZE);
     fifo8_create(&s->rx_fifo, FIFO_SIZE);
 }
-static void bcm2835_spi_reset(DeviceState *dev)
+static void bcm2835_spi_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835SPIState *s = BCM2835_SPI(dev);
+    BCM2835SPIState *s = BCM2835_SPI(obj);
 
     fifo8_reset(&s->tx_fifo);
     fifo8_reset(&s->rx_fifo);
@@ -267,8 +267,9 @@ static const VMStateDescription vmstate_bcm2835_spi = {
 static void bcm2835_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_spi_reset);
+    rc->phases.hold = bcm2835_spi_reset_hold;
     dc->realize = bcm2835_spi_realize;
     dc->vmsd = &vmstate_bcm2835_spi;
 }

-- 
2.53.0


