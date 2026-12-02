Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD46A606A323
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LchsIM87
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgv9-0006ms-1O; Wed, 02 Dec 2026 04:46:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguY-0006ZE-Up
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:46:06 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguT-0005CD-12
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:46:00 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so7247299a91.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204747; x=1796809547; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O82LiL7M6kA4ezrUN+MXHY0uhEJbL4boeE8vQTO1P68=;
 b=LchsIM87tZ3lT4FcllwjY68XXiJLt5OQaok6Wd33qIFWKmlmacdlIdN06t04XzAGtT
 qNW29QmzuPHPZ4ifX58IsH7dJ/r8KckInQTmZ/o3OmG8lY3LzWIkgNt1pSVyl5oLZEHK
 kuCm7rG+dwFoQxY/uiRtnldlnA7qxj9BSJkznlIwoQ4qiIjQmFxs8QczYw3J46rYw2m0
 n024qy/g8c5tJO/1iJuPcZfeImFK8THyzbuGQ1BQEkONVf+zsOQCsl+j2F4XOluhQozj
 roppU+1vEOJ0lniytsT96o8Z1Sly4oxsvtsm1ujdL5aZHC8y8Wr6UGvF+zUJwgM84JV/
 Motw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204747; x=1796809547;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O82LiL7M6kA4ezrUN+MXHY0uhEJbL4boeE8vQTO1P68=;
 b=Birkq1K+ZTtoH8Wcsdnxy9mgTc4h2O1ref5YI+u7Qc1eK0eyBHEJdXXKSdDES5Rq2F
 DkKgN1NeQCG59WqgqIWns/q83n02kf9tE2YXTZr5wKPvG2yw8rFKJlq1jYD/jh1+vcjV
 rpL6y0fiQXRfqyRX2pB5IX1LBLM3s6+48uWlzl7O5qAdNRGGO/xnD8EF3jO713+Jwd3l
 9I77mX3efdNDpTjGOoF1EkfeYAKjxiM6evN8vXnevz7GFzpcdFIPflSOeEtkjboxDkVk
 pB+LARsrj3+U5K3X8z0PULz4XpixzoBfo5+T6XzMVsm1kHaGJUzB/omi5LoBGhcp+l7P
 ovaw==
X-Forwarded-Encrypted: i=1;
 AL+hErFtHSKdTSz9j2m0+aY5kAGRhhn2qKlXOHnpDGVRKFy4zQVa5iE2b2Eth2pYMukYpXzXtNeBJ6P/enKb@nongnu.org
X-Gm-Message-State: APuU4Z8VOzMWUKeRM5NhyPXYn9Lw8MD7DR2wbvSAP3WPyZiPrnwsxp3C
 2Mi4nB8KmuPdenCcxCAU2Ke9POfW49tRRULMFatlUE/OGeAS/qw4ecGr82ufraQk
X-Gm-Gg: AZFdTZfHd2/WBCH2rdKfJyZA2pYGGz1iwnDtWPBrcxuzrRvicjUz9bms6tHw5qMXaRZ
 f6fE3qWJ6oHTZ/Be/CRowY5KiZ/1TZcfCX3zphFCOeYqBxI0dWTRr9oPs0BHYNWjIMDOTjv7o1B
 VIHMTPOTapO0EIE/MIza6wRm5w/RtYf4q17F/dLpUyQIZeyk13qfrWf7TAJKKyU6ItFoJcmU5pG
 ryBmRYPeJQevne6QMS3dFHgg679o00Bgl4aki/JbasK4/rgtqo35rZPSX084KJsTOpXUMZk0hbj
 tfQntXda70vqs1aiNwlL6AIgbnTVI6dwsi/64aNu2+Cq3XCb+a3ckwKQn2CVPoUyCg0sMoXBpWS
 6E+aDgTZ8M1TnKzTZfc3twbyIjjW3vu6CFz7JFt3TxW9kSqRQEZytLoM2uT/zKx6/2ucSpMMZWi
 bfXtvWYu2Kgt+0ZZ3/WXo3k5ja/EWrVicrFVivR1VwaUaJcIe6fxzdREVX7fnQKd1CklCGKgVLo
 2cAxiJIp63T1OaV7Po7MdpxXHA3dGCbArvm2MsnPEAGRBlf+8NXe2XIrF60CM/ARBHxcbDnX2a2
 Ncsse7Ultdi/WTcpX5dAS0eI7rLgXf3uHrCiFkDRkDzu6YUVa1QN8U+49P+q8GcSvzM5SoCSfMz
 wU6Iu+3Sz6wFv81xoET3GbqZ1yO1Mtoo=
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id
 98e67ed59e1d1-3b41c9e52bamr40096340a91.34.1796204746790; 
 Wed, 02 Dec 2026 01:45:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:26 +0000
Subject: [PATCH 08/10] hw/char/ibex_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-8-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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
ibex_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/ibex_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/ibex_uart.c b/hw/char/ibex_uart.c
index 26ed1ae..4929671 100644
--- a/hw/char/ibex_uart.c
+++ b/hw/char/ibex_uart.c
@@ -227,9 +227,9 @@ static void uart_write_tx_fifo(IbexUartState *s, const uint8_t *buf,
               (s->char_tx_time * 4));
 }
 
-static void ibex_uart_reset(DeviceState *dev)
+static void ibex_uart_reset_hold(Object *obj, ResetType type)
 {
-    IbexUartState *s = IBEX_UART(dev);
+    IbexUartState *s = IBEX_UART(obj);
 
     s->uart_intr_state = 0x00000000;
     s->uart_intr_state = 0x00000000;
@@ -545,8 +545,9 @@ static void ibex_uart_realize(DeviceState *dev, Error **errp)
 static void ibex_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ibex_uart_reset);
+    rc->phases.hold = ibex_uart_reset_hold;
     dc->realize = ibex_uart_realize;
     dc->vmsd = &vmstate_ibex_uart;
     device_class_set_props(dc, ibex_uart_properties);

-- 
2.53.0


