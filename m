Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58BC606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLNg/2Xj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYVYb-0001dJ-RD; Tue, 01 Dec 2026 16:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ0-0003Z7-0N
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:36 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPv-0003lW-Pe
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:35 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cddc597d062so7293344a12.3
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 11:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152890; x=1796757690; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y6Lhy4qddJzANgcMoWsbNGQkdm/mYXo1ln60L2TJVHs=;
 b=vLNg/2Xj86PPUMZjp5FVoY5gL+6va1KhszzSey2HYSj6V2j/dO2ch0kFzY/XR2Q4M2
 PkLXdnsxOhI58EPYywusE8NluFrn2A518h3KNfsMaABsLoVTJAOn4bm1NYDpyPjF3PmY
 YwKkvRHJLnp2Mrvfj2QaczSpiIAmRXXykODIZBO/H9/MYpBoFWrcAaeg+riG3JUjEeQd
 Ndjf3NzuZA/iM4qivPiAzDgxOTRAeVa3Ucdc2Fnuz0U+hvNW2FXbs85vL8VpJPLT/mql
 vCX1EK+YK40+n51p6PPidWcyxc9vxFJGFlV21yV94a+LQ8jdvu1ArEbTLfmOzQf1LPC2
 p8mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152890; x=1796757690;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y6Lhy4qddJzANgcMoWsbNGQkdm/mYXo1ln60L2TJVHs=;
 b=nPS+6ifjpDN6kgX2JLTbaqkDb4HfhuOvCumUKPc9bvDgIjUpM6lz2Npqil0jW4bvq3
 xO65X96ldDfo3BfW6tsudSm2OfpRHEl0hV0j9O07Mgk56mxNSlxtQ1mHcTPeC+KU5fao
 zZYnHS6AauVBvBsHEnO5bgi3avS9+1jUX/htigqHTRxOQAQcPkxLaPzhsIroU9oDy5ps
 hHUQ5eE2uwFQrc03kjNKUdhCNzGEXERVNERF+Rk6dblxmIiVSrEZwcPLrD7Psp6bd1kh
 YWVnLuK2Lr6TCXlcREFWLE7ePLwh+xPtav9v1Y8Dihnl2+qm7MBbB8DCbNbKHI4phrYA
 AzdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGhUO8ecDqmJRU7hmFfxKoQ76fOM8pZZG1gPJFRL2y6kE9BFOcfbV+uxQkFvEO4YrZpvcurHisMiOmN@nongnu.org
X-Gm-Message-State: APuU4Z+BbxJcF/z55Tb3V1/VKbJC4evBH7BoXDGZCptkbwHqtEgT+foz
 dXLhPdvr92YQT+K6tLqhePex0gL5MEJAdE4kHh6vfj7tNwYmMeWGvdV3
X-Gm-Gg: AZFdTZe3FMU67dkH2XY5KyrBzNADDoMmNWa6JtsElEJlYazyyAWsKtytlNTfQm6epKB
 gAtaQz+orYLHBM/PPVMSoDYaZGiz5i+Rw6LeJYZGPYj/aXAeIMtlh3qyxLVXKMGYp7tIFoOrdpf
 dkOJqJZHqqXQN0Lu8RTL/hc0htgZk90WYpggv6DVN66Ukbg4iw4UMCg6dfp6ks/pvBJDMmTpDL4
 OCcLyP7u87a6ZLxpJdJFIGOAFfoevY2w6Ux1OgSdxfn1zW8qoWFGQ+WEhyOF4QlQwelhZzyIaT4
 +nNVCUqks3jARe7hsXb9CdQoWs0U2IO1m2G0rZPY6tFawZ3GvyTyodAmRHWeBWwKGI9vvv1v9uB
 AwJqXxPOW42VB8QEoZQbtgOrMrCehDEUQ6qdONJ9GV5vbZO33A9rv3v4sIEWnvCWkfKUo2rzTl4
 rSA7SX4pEiN6+UUv9u9A1xDcxkvBZKw5YQuS7n4byZNuM7XA5qtPFTq/2sMTDNHkujt99/iMMbN
 E7FvmTZJk31+DnWf6UdRSmJu4iQWl48YYHVWBn2cXDTUz0+9uWOkfvQKN8Ad4RgArGLwe3uuLX8
 Up2zdpULWtowPtVwlj7atDCpICurW1EPIgj5/6X541hD9RXJEAlYQKSmBNqRA1PrfgQ+r8CijAM
 zEJcZcKsEp/o3EZpp/thsMKyYOIsFvgHqHMoIMG3cvj7tpunMJnde
X-Received: by 2002:a17:90b:3e81:b0:3ad:6090:a190 with SMTP id
 98e67ed59e1d1-3b41c9559f5mr36049057a91.41.1796152890245; 
 Tue, 01 Dec 2026 11:21:30 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:26 +0000
Subject: [PATCH 4/7] hw/rtc/ls7a_rtc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-4-a447e795eaf6@gmail.com>
References: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
In-Reply-To: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:38:29 -0500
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
ls7a_rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/ls7a_rtc.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/rtc/ls7a_rtc.c b/hw/rtc/ls7a_rtc.c
index 158c815..2f08edc 100644
--- a/hw/rtc/ls7a_rtc.c
+++ b/hw/rtc/ls7a_rtc.c
@@ -406,11 +406,10 @@ static void ls7a_rtc_realize(DeviceState *dev, Error **errp)
 }
 
 /* delete timer and clear reg when reset */
-static void ls7a_rtc_reset(DeviceState *dev)
+static void ls7a_rtc_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
-    LS7ARtcState *d = LS7A_RTC(sbd);
+    LS7ARtcState *d = LS7A_RTC(obj);
     for (i = 0; i < TIMER_NUMS; i++) {
         if (toy_enabled(d)) {
             timer_del(d->toy_timer[i]);
@@ -467,9 +466,11 @@ static const VMStateDescription vmstate_ls7a_rtc = {
 static void ls7a_rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->vmsd = &vmstate_ls7a_rtc;
     dc->realize = ls7a_rtc_realize;
-    device_class_set_legacy_reset(dc, ls7a_rtc_reset);
+    rc->phases.hold = ls7a_rtc_reset_hold;
     dc->desc = "ls7a rtc";
 }
 

-- 
2.53.0


