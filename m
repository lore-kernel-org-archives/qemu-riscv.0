Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89E7606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAAS9hov
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYyn3-0002cp-Ra; Wed, 02 Dec 2026 23:51:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn2-0002bT-Fe
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:28 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn0-0002Ln-Nj
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:28 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b40d23e1adso9022198a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 20:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273485; x=1796878285; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T2Vgz38koQDUK7yC+zMCJtTiJ+8t6xHWRlyE3UCfqR4=;
 b=OAAS9hovQ0zllmZAyHgYmYp5TYKgnzJiVXSUs5tJNqg5CtsXqsDpSZSXixVqu4dbFF
 kNeJ7zQQ0drTVG81x1VtZAh+/RKMOIMJuyhAQ5YqrH4d6o5vcHQJbi/3gAWekL+mwIA4
 Zj9p1fZIrmiJAcxNl7HCqv7eMEiJ7IO5tuLBkfRgSCb2TOejEFJnCM0YDdXD+pNzojyn
 XtOACw9OKFqSuXGdvHsxBUER+FESaCpE+DjaH3WiJHv4YdRPHJJi1ZxKABeV1VufFVmD
 Epfb3AhP/CXC8Ms1njcsyBW2xmujsHQaK7fbsPEgbQbm9YhbJC2uXOUMA79212KYcQo9
 gk4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273485; x=1796878285;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T2Vgz38koQDUK7yC+zMCJtTiJ+8t6xHWRlyE3UCfqR4=;
 b=KBiqAi/q5r/FBX1dTWW0FTb+lRY+bHMxmqfA42kRfjrYNpavp1fr1nWkbHGE2reBXT
 /cOhtNd+EgOxl9QUnckW6Are7ueBgdmcPpxSbzCA5HbB1U9ekkUH519BmZfuM3T5lrKf
 I/9QQzxopKaFlk54Kj6nFbueyVfhdiA1N7uPTX+KdR6wmUoMejp4XvHHciKHsjQH4/k7
 dIAYwvLULoNjyt4VRRtO0+gZiKCT7+/ZPAJgO+O5PmsC5elnLyaHcSCU2PjRkzV5D3Po
 DjcL+M2nzRWiIIvaI4IO6+3mTbDYa5VJ0UvkMT677bcVLhg4yNBIpi+6tB4CnGUM5K8b
 tL2A==
X-Forwarded-Encrypted: i=1;
 AL+hErHpIAMQLw062LFdujtitlGzxBuOvIt7dJY1ayztnI2kXKbMfte/h9SEbqaRbXXBTZe/I7Itf0OU0hAj@nongnu.org
X-Gm-Message-State: APuU4Z+t+ZmPDWCGnu2JoG2ODLhd93iEpMpWV9GPRA2W/qCoCf+fbad5
 cOfrKLHY7zumZPYIwqeH23YWX0h1ojCuCgL9HEnoYYHMqRTXM1xNHE13
X-Gm-Gg: AZFdTZc+Q/d+O/3FfApcoVwDewtECMJS0F7PD/lJfOA8ZC/SkaxasRzkBakuN40eHJ0
 FB08pjC47BrHsY9k7z+Y22LjC7+3rIBlew3UPADz9wBMLEbbY4PdQOzKLXPtQOw6iZIOZhpnfHq
 g3ES15gweycOSCr4+/DbETDqhMgjTDQQalsmxMv06IdBAUs23MZTTPeazmtbvH3w4u2h80keyBO
 H9rOyWjkc6k3OHfJWEeTPMD4D1KQuo1x4FFIcqmBKYknTqCHeYOKKRsu1MGlsa01tf+PH2+A1rV
 ewZtqRbCJF/tFoveVXMinZcCKX3kulqG2sSoZpuFCyy7x2eROWr9Pr0JWwzp50miXOrlNRi94nP
 es/r23AnGnf5nRNYSJiALGUrjrdnHZkeEtJl93yY/RFESjrXevsEBlZxuxEghtdfp+bBjlDuA23
 Qx8lEd2ldHyg+iFmmuo2b/scne49pVDXCZ8kibeFYJMuN6sXNmK9Lw5riAbsHVNdOq2z1dr5XEm
 h9xZ5mcyVIhrcaZRFclip66w9Bci4CDSfT07+AyWOq+XPWJ5wfT0MFhSHgqKNLY8lj9zfqR2Bkc
 h+U1Svugv/bi+YbrYfJAQSRZYXCIk6rU+9VbTsb5Shy/QQKOMRPEV3yUXgQD+r+yNdwLSjsk6xI
 t+rSCU1GgQ4AHRRFeoVg/PUCHGGjh3rI=
X-Received: by 2002:a17:90a:e7d0:b0:3b4:1877:8d31 with SMTP id
 98e67ed59e1d1-3b41c97b893mr46455539a91.55.1796273485284; 
 Wed, 02 Dec 2026 20:51:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:16 +0000
Subject: [PATCH 3/7] hw/timer/sifive_pwm: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-3-67415f7726c7@gmail.com>
References: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
In-Reply-To: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Yoshinori Sato <yoshinori.sato@nifty.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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

Convert sifive_pwm from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/sifive_pwm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/sifive_pwm.c b/hw/timer/sifive_pwm.c
index 4f4f566cd4..a081ab3edd 100644
--- a/hw/timer/sifive_pwm.c
+++ b/hw/timer/sifive_pwm.c
@@ -371,9 +371,9 @@ static void sifive_pwm_write(void *opaque, hwaddr addr,
     sifive_pwm_set_alarms(s);
 }
 
-static void sifive_pwm_reset(DeviceState *dev)
+static void sifive_pwm_hold_reset(Object *obj, ResetType type)
 {
-    SiFivePwmState *s = SIFIVE_PWM(dev);
+    SiFivePwmState *s = SIFIVE_PWM(obj);
     uint64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
 
     s->pwmcfg = 0x00000000;
@@ -444,8 +444,9 @@ static void sifive_pwm_realize(DeviceState *dev, Error **errp)
 static void sifive_pwm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, sifive_pwm_reset);
+    rc->phases.hold = sifive_pwm_hold_reset;
     device_class_set_props(dc, sifive_pwm_properties);
     dc->vmsd = &vmstate_sifive_pwm;
     dc->realize = sifive_pwm_realize;

-- 
2.53.0


