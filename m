Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B31F606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKloZ+np
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYVYb-0001cl-Lm; Tue, 01 Dec 2026 16:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPx-0003XA-BA
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:33 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPt-0003kd-Vs
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:32 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso6919551a12.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 11:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152888; x=1796757688; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yRJRtQekqXXBKTgyNU2FLz0SQCwXSOkkIrnP/UX47RI=;
 b=bKloZ+nptdYohAUfqY/TEb3HOXMZaf4BwUeGaadmeqdvJl5bM2q9l8+k60fgmdnS+d
 c63mFF3kQh7S8hJb5xjqQHKhWTdKfO0XLT060oKxeH7UpHHsZI3ae0ZVVlzUQ2kbxIRm
 jsVI/18LLEThZPrp2Uu6bHo1zeRaqgrLT4QEbqsuIgtaI/t+prDjnHvLsGiopftUaNCp
 peTK0DxrDTJlxPcu2kyD+AnNqyUjV9L3DCKCatmXfommc7MbJFk3lcIip3/q+TcawaAN
 L/+vt0v4Lxo3FknPm9znbRmcCv/i7gQTsLzNj+jKItuvA8ltt58iJyqvXjs4m9IiX/ja
 dsXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152888; x=1796757688;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yRJRtQekqXXBKTgyNU2FLz0SQCwXSOkkIrnP/UX47RI=;
 b=C8NqIIHZXtKZ2aZ021hbFcS9o52Q8KXBHWgQnqurGH1i5hNZthY0Q1xq/NUT6/xpz2
 F2jImJ3Sf4FbcfRD8CoGDh7YJTxblKSLpbDgEMFjrv57Hh2dh7IMGQPvrXGlvTV9FiLw
 zggdyzYVmN1Ok+Oo/+PT88RDGWCssYpuNxwNGc2Ru1mL4R4ZDpv/IBM+F7eobVyD3J03
 fPkPvkVBxHiiXSxCcooxs3oyGji4Le9DSBF76DKUDzMy9KLBCexOfcbC5DBYjDZ1nfm4
 mcN/e/VNB3YH7Hmrvn6BJRDmDOBPghb99ZBTdpCA4yGSEnbxCuhXbp6wM9veeoKJhtZ5
 V/XA==
X-Forwarded-Encrypted: i=1;
 AL+hErGtRMxIQTV/AVCeNNHSj+Qq8WncTxUOcwJI7ukyVe6+X9xl++k/peTrxzOlJ6LI4/Wx8niyDlNKqWta@nongnu.org
X-Gm-Message-State: APuU4Z9PI2UJ4n8zmFvQ+kfjeLg7GIsvv/FxQdXD/m1C1ox7tL8cp2CU
 YXQgf8CM+pRiLIEKF2Z43NuJZEEPLtU7NerdUVd9EJx0OGCN6w7K/Gqe
X-Gm-Gg: AZFdTZe3IU8wscdBw7SpMRG8UBRJkeZH7I6F9OgaLjY2h6JdERe9zxkYavSO4O2oR7v
 guT8jdCeTU4wuc+mCgH/b6yL3rEb3SCMeDDcZTWLTlNH2bsNZfertRKRdsmeYoIaMDEls+lN+D+
 1rERx7TH04037t+eZDo3LsUgl4V8TcJUDjZo6ziL1YzNSQw4qE5TExR5KxBWHMDlBHFKSL/41lR
 Yso0+uZJVi2JBAk0bnepnf9dLfghK9uFJTDVN9iIG4G4mFl4SaupFOPHeAi2MQ9li5KvlXQSf4O
 Y+aLEUuDBWh5l5YzMdgiyi9+p3D5+gLpIJBVU0e7os+B4hUXFsiZ4Am0vLsVQ2i2khWCEvBWrLb
 DLYLIve97NaM/fQidQ+QkYPw/KuCTfLE871yG2Xww7/UZHjMbEkR0NcUaO+MLYJcqv3Gz9dZojW
 OqBMPssFwL1jf1ZZMxPEtCasVZfX+zc/yDTgilvcesuY7NDKQrdgZ3X7oIZ6EhsZhSVQ5oDTEDb
 j4A2pk2rhwCDZztLeiSgWKDG3suftmM9PVRqOTZ0RCaKMKjOqijp7qdR982N7mGzi2Fn/OI7wPv
 a/U9wmytHpiqiMXent/reVNc2EvD1OzfxfRjpT3LP5Ll8c8d+BfAESz18sBsgmGCv6G208FGPjS
 LdrnTE1ekauly9cg4zRDbCO68vOWMk3I=
X-Received: by 2002:a17:90b:2688:b0:3ac:ffb8:183b with SMTP id
 98e67ed59e1d1-3b41c97ab4emr37961730a91.51.1796152888361; 
 Tue, 01 Dec 2026 11:21:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:24 +0000
Subject: [PATCH 2/7] hw/rtc/exynos4210_rtc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-2-a447e795eaf6@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:38:27 -0500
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
exynos4210_rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/exynos4210_rtc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/exynos4210_rtc.c b/hw/rtc/exynos4210_rtc.c
index 846839d..720b1c9 100644
--- a/hw/rtc/exynos4210_rtc.c
+++ b/hw/rtc/exynos4210_rtc.c
@@ -518,9 +518,9 @@ static void exynos4210_rtc_write(void *opaque, hwaddr offset,
 /*
  * Set default values to timer fields and registers
  */
-static void exynos4210_rtc_reset(DeviceState *d)
+static void exynos4210_rtc_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210RTCState *s = EXYNOS4210_RTC(d);
+    Exynos4210RTCState *s = EXYNOS4210_RTC(obj);
 
     qemu_get_timedate(&s->current_tm, 0);
 
@@ -595,8 +595,9 @@ static void exynos4210_rtc_finalize(Object *obj)
 static void exynos4210_rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_rtc_reset);
+    rc->phases.hold = exynos4210_rtc_reset_hold;
     dc->vmsd = &vmstate_exynos4210_rtc_state;
 }
 

-- 
2.53.0


