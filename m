Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04FE606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1+I52GM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgv6-0006ks-98; Wed, 02 Dec 2026 04:46:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguR-0006Wz-6Y
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:56 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguJ-00050y-R9
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:52 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cded697ba49so2388714a12.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204744; x=1796809544; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6SBpV1Iot6WwMplJmSV5VMneSNuTnGvsjeinkcIZEik=;
 b=S1+I52GMcGr2QH/QchfvuLyKuquPUBJETSB9gA+PhRkoFVXtVYk3oX6bn4Zv4+VZi4
 fuGYq4gDeafbdED4EshCuAIkeJEVRCpdkGLksL8jL1weFUUmVw+5Zh4b5iYt0fk/LaCO
 ToaTjNe3UNjI1UjiD/k6arDD1BeBHuccgkb7FiiaSMv1IZ0oFYDrdnrIjT9QBFy06Agn
 SiXw0Tia4siR5eFUew9t7mCKMl9wSYW1kDVIW6gkEZPeew1Qs95PVgeSI1BJr467vZyo
 SGUanVv2I+vlSK76E9WcUfoxCrkGYDwC1JUiPJE3fk397rLXU4j5R3IlVybD/spCPE/J
 T3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204744; x=1796809544;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6SBpV1Iot6WwMplJmSV5VMneSNuTnGvsjeinkcIZEik=;
 b=iFZV4BXkXZ2h+HkhjrFEMpdF5RCPyThsCqHZDQ0rT1/dBP9EaPf2voP8DxqQjvVAdj
 YWHcAA3gX4LSEUTaS2fiHOahiW1z/nSCeG4I0fDrVDppYOV2m3maw6EUfwFinuicx6YO
 JLAy7EPwwsKKnEg7mt2ER9+Z5DKzSn3b5+28/L7W/9JQyFAvNFVczPGVp4XvkkIX2j3w
 N53BxYiXB4mT9pA5k961jC+ymQaiYmFKLqXhZYN8H3hHvTBgGQNptzONbvjzFibY4/nN
 0ZMSnUMb+9lYNj53nIbvImWzmCiLALH9lp2ORBprh5a9fvICD3J5saGitRihPjHIlGOw
 T32g==
X-Forwarded-Encrypted: i=1;
 AL+hErHlMe8AZDvRunKl2wjL1uhQA1vCoGZruqkxdEXEhr5fUGnqiesruGS3pnIeJ3XjiWt34DUMLvA95Ubc@nongnu.org
X-Gm-Message-State: APuU4Z9OtFoM0eIZl7LbJwiudMDeSniRhaVi7xRa6ngvczCWv3Qinq0e
 kaVzB1o4nJXidU2BRPZpoympP/90s0QQPZA7VQAu99OdfAY6VXNoae65
X-Gm-Gg: AZFdTZeKUvTePVtZ2i1toq5VUYWvDRj/HJxCo//Y5vdGycDQyNRzyqUMaIiA6/NtxvB
 dBIqjyrwdYvbPqpogRqfZYQwhxGGRTAQ5vEwKmvJXOEDYip5qOHESKgEOSKxwnUcMhuzk0DnM7m
 hXZunj+vcO7WF7cQ89VfKigFwGbPyYVDUmG6bAhvltvVTUAM6r86dGzAtRESKyW/4Bq1liHHviO
 IZNg8SEa2hw+2HFmGudjPXMhpqLAAR1uLImqSRWkrVdziCjykElCr7qjX+yGyBH8SEM50MKWsz3
 3l2RFNP1iOTfwxuus+KauEx/0SqgPDRGnqg/TeNhlH+lTmERWLm0rbBlUxbArdeqQLoSf4Kv/Tk
 e7ex4TUM9Ncc0nUR+eybdtn7kScXC2BvQbt8hpljJLK+eaXoHpsvGSkce1x09F340sdmXx8OiGI
 C0Mttot95nhre+XDcswHQ52yOGygkdoL0JwJ0oUmf0mWd6S9vh6+afFZtiN3VPsX31xnFbrAE73
 P3ME8yvdEFAJgIB7ZyJmgAF0vSQZg57v64Tn1fO9heZoX5sJ99iAk52WafwKT+x0vcJX6ytFbmP
 K7Dle6Vqz562Zp2WykSjcZpE7V4UFbu6T8KDRarbxqBsDoR/LRU90eNWXm2ffUbVDeAozexeDI4
 MuFO2Of/w2xgoxknap9HURoA0gk8FNiI=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b41c9080fdmr39398138a91.34.1796204744642; 
 Wed, 02 Dec 2026 01:45:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:24 +0000
Subject: [PATCH 06/10] hw/char/goldfish_tty: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-6-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52f.google.com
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
goldfish_tty_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/goldfish_tty.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/goldfish_tty.c b/hw/char/goldfish_tty.c
index 8e1e922..b94dbb7 100644
--- a/hw/char/goldfish_tty.c
+++ b/hw/char/goldfish_tty.c
@@ -190,9 +190,9 @@ static void goldfish_tty_receive(void *opaque, const uint8_t *buffer, int size)
     }
 }
 
-static void goldfish_tty_reset(DeviceState *dev)
+static void goldfish_tty_reset_hold(Object *obj, ResetType type)
 {
-    GoldfishTTYState *s = GOLDFISH_TTY(dev);
+    GoldfishTTYState *s = GOLDFISH_TTY(obj);
 
     trace_goldfish_tty_reset(s);
 
@@ -259,9 +259,10 @@ static void goldfish_tty_instance_init(Object *obj)
 static void goldfish_tty_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     device_class_set_props(dc, goldfish_tty_properties);
-    device_class_set_legacy_reset(dc, goldfish_tty_reset);
+    rc->phases.hold = goldfish_tty_reset_hold;
     dc->realize = goldfish_tty_realize;
     dc->unrealize = goldfish_tty_unrealize;
     dc->vmsd = &vmstate_goldfish_tty;

-- 
2.53.0


