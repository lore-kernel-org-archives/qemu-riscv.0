Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCAA606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv6/F/JQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYyn7-0002hl-P9; Wed, 02 Dec 2026 23:51:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn4-0002cz-3E
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:30 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn2-0002PD-IN
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:29 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f0414c1062so83776855ad.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 20:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273487; x=1796878287; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EIv+3ZHKdjrwNxv3ff2B3bDDz1onT5jv0AZtO3zCkKg=;
 b=fv6/F/JQPD9YXZkIAXHHzcJcUG70lrKkGyIHNwu6vL2n8o/kpLljXf6DnJuhUYriek
 ilP0cCSp4ufsmVoxbfmIEflIL2LUYn9WAl3dbaE8X7LjVjC/M++QXg+6iL19Jhe7MTY9
 Qw0dNfZ1LK4AeADdBUvEgnBjFwMStmCO3luBkA9INgEw6kpD/6HJ2a0vqh7JFdREPoVC
 Hx/PqT7nxJIXns+TRUVCC43GE83h0q0JukSnDG2TxDWXrCQkEv8AEK7p2yjpHTo7pI/+
 CNREPKQaat85yM4ZsxLxlNpO9vzqcne7cS5lnd2ZeuUN+bNsIYVaWWzhC7sbN+TkY+Y3
 kPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273487; x=1796878287;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EIv+3ZHKdjrwNxv3ff2B3bDDz1onT5jv0AZtO3zCkKg=;
 b=JbgQN1qBtW4/pY+I9lfimsPyGfGPnenQT6nPyIjohjW654AtLiLBcNkimpMq0fNv5l
 MK0Cd8EV+saPwl0hBp7rvxrNrIewCJ+313stMWwdksNAqCoi0KvhSe0Bw5JkiFOGBUiI
 PlKKV5iXNmDn6mgVGqsJOdX+rJsMEGtkHdxI7eIQ5W3aBEyL4BjcGM5to/CaxxqgaKCO
 hKFeGO10Bmw5ATJrPLnSAD3gICOY1yxop+ZO7RlhiTynbA3M+H8vn/DT3TzVu2+hG3Zh
 AkvUKB66fLKZbbKLERDmJFaMsfLgCnC5RAgyQOoCencxXF9ZYd2yzcBstSxA6DuxMYfo
 mtRw==
X-Forwarded-Encrypted: i=1;
 AL+hErGYLXInuLtOtZOhardP06A5MuOg81EvTLAFQWsO2UZx+ZdUqEEGY9/zbT9a5y1ek2N1riUP5RgYwtj0@nongnu.org
X-Gm-Message-State: APuU4Z+xDR3mWOosf81yy4UCe1E4DRNFojbF+g7DWmDG8EqsUo3bXYkO
 ZqE+bDzi3V6k4a0DvjKh/PAkUtdJGghuazK9LuULGU2oIE1vHo5N5ZW4
X-Gm-Gg: AZFdTZfh/7xcbxVsuriwGfZ2bYTC09PHJg0DjYmeFOowzduS0pskxG356NLU58QHUPn
 ytliLl+GMSMQi6WbaF6rMFFpOwErT20zrdAKlv0Mg7OtJGDGHoevMSRXQSaXJknSVlxb0qH4L/7
 g4PZFOGyv/0gK5NVODc4xmqRcWy647WAQcvhIOk88aeSN/+mjTw8kgpRPj27xbqmDN2a8J8kb78
 2zxC/Y1o34nDX8RrZBuTn+IuQ72tsR2jppN13Sgsac4uLiE3sJ1WuF93q+vc3TGPiaC+AL1y8wd
 nTaQlg4Zc2/wj8gy8HVD5sJTt//eAQnOITp9Ki2TYHs8m7oJ+ycvlKRb7IWY1+tADce1b+HHxpU
 MLtylX/bhCo5xD+CnoZna1E9TrrULJ7KokAwT1B1LPEsI4DJiCfhDTnNazJuhYsBwNw5B0jzEii
 DAtcK8YqaDe+PCwuBhIaOWv11SFxzySsHfobSlsAeytgPbCn5+328H/BMEl1aNAez9LIZ5pbJmU
 K0FHtifsrsV1Xbc24PWo1tv40ti0mVBqb4HyrFRKOjS6/ZSUU7t8RaJZLT96/41AEenO36oZ84p
 eXEvCePSTt7n64f/F/bizVoTu6qqi5HiYq/9zm6z1cqr3ljpiVHcBzTgK3msbL9rn5wKvdA5NOU
 Ph4wnamS06cmU22tFhEd+HtkH4wnlNBQ=
X-Received: by 2002:a17:90b:2cce:b0:3ac:a521:953 with SMTP id
 98e67ed59e1d1-3b41c982ee6mr42614047a91.46.1796273487023; 
 Wed, 02 Dec 2026 20:51:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:18 +0000
Subject: [PATCH 5/7] hw/timer/slavio_timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-5-67415f7726c7@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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

Convert slavio_timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/slavio_timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/slavio_timer.c b/hw/timer/slavio_timer.c
index eccdc532fb..cae0c315c4 100644
--- a/hw/timer/slavio_timer.c
+++ b/hw/timer/slavio_timer.c
@@ -367,9 +367,9 @@ static const VMStateDescription vmstate_slavio_timer = {
     }
 };
 
-static void slavio_timer_reset(DeviceState *d)
+static void slavio_timer_hold_reset(Object *obj, ResetType type)
 {
-    SLAVIO_TIMERState *s = SLAVIO_TIMER(d);
+    SLAVIO_TIMERState *s = SLAVIO_TIMER(obj);
     unsigned int i;
     CPUTimerState *curr_timer;
 
@@ -437,8 +437,9 @@ static const Property slavio_timer_properties[] = {
 static void slavio_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, slavio_timer_reset);
+    rc->phases.hold = slavio_timer_hold_reset;
     dc->vmsd = &vmstate_slavio_timer;
     device_class_set_props(dc, slavio_timer_properties);
 }

-- 
2.53.0


