Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C779E606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEgbgFYp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgv6-0006kw-NT; Wed, 02 Dec 2026 04:46:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguV-0006Ya-7Y
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0005H0-42
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:58 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cde84cb8803so3940628a12.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204748; x=1796809548; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k32nka2hbos1mWrER7TLfmwCU/IEleOEn8K51k9TfbY=;
 b=ZEgbgFYpVzyTZUgMIxGwxPmD+DlvnpuweoUX2kABVNy9grbxc984M8/m4RvaWo1hCR
 sBzmNEvYFbkiaheTfMrkP07VyBVdOMiuFcQ/k6diUrGXBX77fdJU1z8bXct3o5TMTbbd
 sUx4BbFvknytwHwbV6x/LrntP48fhzbdS2WYyNO3KWeKNoXkjLMzvFb2McVnGUS39Q73
 uY9ppHWVM4beWaGMENQyNMS2sYGXrXJn4WG5Q3YMoIo272/zPzmh4m5afC4Rw2BT/Rog
 p5DHyBTb0UPZKc9NqctKojifS7JH8/PzTXpch2YJ5jZ7MVgByG2vjyqBNrXVa25DibiC
 sL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204748; x=1796809548;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k32nka2hbos1mWrER7TLfmwCU/IEleOEn8K51k9TfbY=;
 b=uHl3IHty2yqt8fCs9FuXNzc/79s8exq2ldu4icKEQSh5IS0s4U4AQW+xUj6m1tPRW9
 yvHhBiCWerMYtp+9Yc7nLRMeCw/dsk+JJ01LrGbHJW94VuJtsVQo6mrnt4a785rLWG/C
 4HjyRr2DfiJ4uGHuk6BbpyqT1hG3O5k9tTNpc+yFCU+DLKjyDvgDsnlW/pvA8g+Gvjcf
 GKjUN1qQOFfA9UI2M29sV0pix9Pe32uOUGVVM6e5L8ER2GbQq2XB8PvxoLGEn0EhNX7l
 0Za3nG1m+JXVPYKmDy+bz+Yjon5F0MGscgo11eSkUdztIP/3rjFyZpDVIONsBO8Dqn5O
 35OQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHk0shGI/3bbtDly720Idt/puuxTGgpE0Y9wCXeg4CpFcof3QU7TCPcAAPJWPgWVtJJ50QaLXQOGCRQ@nongnu.org
X-Gm-Message-State: APuU4Z/5tJ2N19kBSeEowszW4axG1XK/EwcvoEi2vSZm9q4Caon38fx2
 3/R3lwkm5eALu4+5jVniH1PisZls5CeVSCxiaCeUOlZzr/+/EYzNrKAJ
X-Gm-Gg: AZFdTZd4uvCvDcVLuJlXigx16BNzJ2Pqe4AgVrjjsQ8OM8YQDCO5RDQ4d3QmR1bwy2K
 jYF01zGUGWa/kXbT0riGF530Uy8p8lhH63CDy3hjfXsykSuSQjfs3MlYcL6i+pFqn2+iSI/b2lV
 7MPL0mjba2/bkXJZyrbsZUW/MPtS9U8ezFRTUUW0emZLfHeZLiSr6uxxHHN1lKNzty/TqzuMNEQ
 fZWrDkun95KWfZ0rm5l9Z+7fEbujyYajfhjZSpxBHf8ntlDpHr15JKYSEQ+GOwtSVdV9X8pOBsb
 rZmcPiYD7xFp6GFf9DFZ1uKbE3RIGv8DYdzPunwEGrXbZXvW+EqB+kSSDMzhx5fujiUcNGPJyDC
 sAtjsMdSNLQNwYxsMDzbcfqLvIb7n4rzCq3l55vv1JQYKO42eu8pAJzeVaUuoF+YgL9yQCG/DOM
 jv80VWuuxLf5B71iBzYLR/JhySjZdSqr/8g+I0Ndbe9STifOH21ii+KoTelKG6F+76PWHalfTjO
 pGqu6dFXzuWiPmrR/SC8ZFS26WUiq71/Sb4Su4tqb1y9RTmDShyfg6ifSoKpxD/IMlKl14uLsT4
 QLsrMq3yc4g8twz96CXQaSZI9DRmDHtlIgWhODReXX2rGXL0EoMrehbwA5udb6Qre4cFGFiZ6WY
 Kty7jf5tQn8LcD5mkXL/ueur5JMY6jfM=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3b41c95b0c2mr40414608a91.55.1796204747900; 
 Wed, 02 Dec 2026 01:45:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:27 +0000
Subject: [PATCH 09/10] hw/char/imx_serial: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-9-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
imx_serial_reset_at_boot_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/imx_serial.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/imx_serial.c b/hw/char/imx_serial.c
index 8780678..9a82356 100644
--- a/hw/char/imx_serial.c
+++ b/hw/char/imx_serial.c
@@ -167,9 +167,9 @@ static void imx_serial_reset(IMXSerialState *s)
     timer_del(&s->ageing_timer);
 }
 
-static void imx_serial_reset_at_boot(DeviceState *dev)
+static void imx_serial_reset_at_boot_hold(Object *obj, ResetType type)
 {
-    IMXSerialState *s = IMX_SERIAL(dev);
+    IMXSerialState *s = IMX_SERIAL(obj);
 
     imx_serial_reset(s);
 
@@ -471,10 +471,11 @@ static const Property imx_serial_properties[] = {
 static void imx_serial_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_serial_realize;
     dc->vmsd = &vmstate_imx_serial;
-    device_class_set_legacy_reset(dc, imx_serial_reset_at_boot);
+    rc->phases.hold = imx_serial_reset_at_boot_hold;
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
     dc->desc = "i.MX series UART";
     device_class_set_props(dc, imx_serial_properties);

-- 
2.53.0


