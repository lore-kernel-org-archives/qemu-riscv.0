Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3450D606A329
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCxIqPR+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgui-0006c2-9p; Wed, 02 Dec 2026 04:46:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguP-0006Ty-Cb
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:54 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguH-0004iu-ET
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:48 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3ae691283ecso6168021a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204741; x=1796809541; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+qGMFRrihMb6B60ZWtYEHTMd1RQDuV4EUeg8eG6ld4A=;
 b=yCxIqPR+0xjunTOOhD/AVf1XZDjyc/HP7JFVLzjmIVelsgjEVBsMsvFj1IyZP/3HCV
 gHAHkeIf+rBa+TxW1ElTUV43732nY50nybnLgwDvrRK709QIDvcprbdhp+jqemGeDL9d
 8VogilTPgQFA5HRHZtfuDTbKuCjq9DsENYSne2fnwECzUrJlP0ju+hbBiARfy7V7Ic9R
 Rh9eQErhcHaisSmaUvhR1mYaAxWDRR9StnaDgEPMWOVv/ByKuVLiaRqmM5h10s8R23vg
 hvZyGoPabZI7V52rO4vhh9gLESF08dzJYQ3TrmxBhrPOpZ1tmEEdEW+EKKRxWxyDL7HR
 +/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204741; x=1796809541;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+qGMFRrihMb6B60ZWtYEHTMd1RQDuV4EUeg8eG6ld4A=;
 b=eevce4CPOWWoPldL8mGEvPfSL6QE7+r+Jtex4iAceC3HVdQw/o6KDZ3vQtOtgcVHWj
 mzCGGFUmooPjj7TLifa0xg70y8BymxX9MiimcYC5LUo6ojUTViC87S+KLz4lbYab653t
 tt1b5N5+lMkkkEwYJu3f7LJJmqiYOVnMBlmXrfT1SkbubSXMrjZ+00Rth0SmIBWPHdch
 T0nBcF+OlTTSzSi7ceMUIpgz8FrW6B59V5p5YPMSS4Bk4ZwhCV9VTZUmTwl7+yT8RscG
 HP71Pa8M4e70GPQqGc6aUxDNhe+uB/+9VejX4qoBpIfl1gSzRiafH/f77W3/dMP12EHq
 p+7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEJwhrAC8G8IOnxU2WLSpkfp0vSCnEo4NDZcDZa3tl2S4rCUFmODJy/b9Bb/5cPxUjGsanroDYtcMvt@nongnu.org
X-Gm-Message-State: APuU4Z87ej0OAcmRywx7FqNfUTWgQrYBE8b9cvM4fWyJBPLEWg13lLas
 CMD0W6UyPmak9yrBE25sh1iDUynW19Kn+yWpmKd/q6aWsOWJ5aD1ICKn
X-Gm-Gg: AZFdTZcIg7gJn6CIrKkVJcOPiYRmQDujT/PgaF+D2ko36zrWADozMqfAFxrPsylnKA2
 gMaeAgYMN8/I8cnMnFKTuXVYjk/xMtNjDxKANyNC7jx+lKLaBtTEHaW3vGhWthXkyVKUUikmUzg
 rYHXBLzzhCJBPyAJLOECE/qAY3BzJnVU580JhFgh326j8uy3/effSQfc4U2QTD2qiWUXIoE+H16
 E3FJV9aMbhlw8M9WU7BpBqBTqv5Wjt3FQ/vx1/Q99i3/nwG0eLjVUhwPiLVl9OlnLJ5UTUqbGb+
 BOOLBctZnfX5u5PHR/gkbQfvPMeh5zx4dKMeQIQq49acKm01uJrdIdLtU+vULEPPruDZDyDuBA8
 U+YhPm8NPGcJRnVmNm1kvaQneAmDcoxZ82Op4k8wwGnLgPHngyDhsnJH1hnLjr5MUwOVoLm1ANN
 TEXC88gC0ctSTk9xnFDxS32IoxRW+ckIWzVlvEvULc8WPG8vlsph2Z7NOvuZclvOHQ/VYqKJF5/
 o3iLx4TdiTX/BQUH49oT3VLLCNRfPli5OGVFO9xpxGPmWldrtjSlRJsIh/LXGTFpq997gEB0ADU
 VI9rTUc+3KwgQjw7wqx1bTyGsChgVxVfH/6GoLRwXo1Rtw2JGPb/k7aq23ktsKCzAyEwBFfWUpj
 frz/Uqe9jlVTRL3u3nOe3GP78mvQkNzE=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b41c93c24emr25864075a91.26.1796204741227; 
 Wed, 02 Dec 2026 01:45:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:21 +0000
Subject: [PATCH 03/10] hw/char/digic-uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-3-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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
digic_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/digic-uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/digic-uart.c b/hw/char/digic-uart.c
index bd66917..0c9f8b6 100644
--- a/hw/char/digic-uart.c
+++ b/hw/char/digic-uart.c
@@ -136,9 +136,9 @@ static void uart_event(void *opaque, QEMUChrEvent event)
 {
 }
 
-static void digic_uart_reset(DeviceState *d)
+static void digic_uart_reset_hold(Object *obj, ResetType type)
 {
-    DigicUartState *s = DIGIC_UART(d);
+    DigicUartState *s = DIGIC_UART(obj);
 
     s->reg_rx = 0;
     s->reg_st = ST_TX_RDY;
@@ -179,9 +179,10 @@ static const Property digic_uart_properties[] = {
 static void digic_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = digic_uart_realize;
-    device_class_set_legacy_reset(dc, digic_uart_reset);
+    rc->phases.hold = digic_uart_reset_hold;
     dc->vmsd = &vmstate_digic_uart;
     device_class_set_props(dc, digic_uart_properties);
 }

-- 
2.53.0


