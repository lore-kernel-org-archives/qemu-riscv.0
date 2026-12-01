Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58AD606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfcZY4np
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYVYZ-0001ZC-3o; Tue, 01 Dec 2026 16:38:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPx-0003X4-8n
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:33 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPt-0003kL-67
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:32 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso4951979a12.3
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 11:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152887; x=1796757687; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LQjaJ2gMJyIedjgklcljp/ovDcbxamv9D5jBq7dewro=;
 b=MfcZY4npvOFE41iDl2UxW6WfJgxQBvIQjxwtjiHT2rNF7mqAfkV26iFmMazT+5z/5+
 x0KvrdUWQXWMjUDYRaZx9YQrBTYYCSdHzaH66mlb7IK4ld5M3eCDhVo+mfJWaKg5RuUU
 pv3IBfGid+JFjwH34oNldnluBRIRuR7GUM2sjC5z79xJXYMVO6RpTT5nCIK2pGckycFK
 QwLo4YN52He98zzx4rV6bUp35VjUaO2llt1ZdH41DgL9vVaCk17dGrfNJEfcafKq83f5
 P05dQI/OrByLtLnWv4+EBwvBfGsTDHpkFTMfYvMvl9JrFxknIU8ERX2nAD56s4mvwGKg
 zMXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152887; x=1796757687;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LQjaJ2gMJyIedjgklcljp/ovDcbxamv9D5jBq7dewro=;
 b=igZB+HXKa+d34X3FQ0bILH4w+2Ccz0vjcQzrjOczw0DWO9CPwcylvByvFt6r6466sr
 yj1MaDT/XjsxjH6yqzv/tMSEfvWNcr/2XX6muGoxj/9FZt3vrpyRZBu2bPsA+cc8+Mwr
 iFfHBeNrLH8d5d5oVbFpEjtCUXO8bxl8gL0ZLHQLKsf041PJz96qATEQopE8Sd0XCjtR
 +1fNDV8nN/SzInlMKNA+crjPHGsSZ066/yYynqg2zzhpuaoFqkBICT/T97lhInVGuiWU
 tWD88QGn2HwkK6NgAkEdPt2C5a+o2uQ1b16eOaca0nQn90TwvWVY/RDznm2ojuu25WKp
 B7lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGXT/kqtpQbv08zofprOlXbqm24Evv3/rRoA2dnv+R06spdaU+6IHHn2F2LGJmx8BOYEkYB4QxIE7I0@nongnu.org
X-Gm-Message-State: APuU4Z/CsGZORulNphq8alS32aWglxaMDeMhc5WD9b8NRXzjtVodTTW9
 FH1Ztu9lrG7DzZUz5+j7fA+1n10JXsYQnfcLCpZR/giq4ukmUJynB0yXqwHrIlmv
X-Gm-Gg: AZFdTZcXICBJabfc2V+D/kK5XEmh0wOfdWeNbRaP6EDw3ddpkUHDDoCTkJH6pT0+OtU
 /VX3BSMm/Hdj1i6F68ACapUxZ0uzip9RDZrPxEaArAQNGPKc1IVr/mHnhw4tq/QlsZjOyFnSdUP
 /RiB5eOCGOiFv152mXK0IGv0D0dNA+eQbUFN7VAVebXiuJiNqZVlLL8MPzfsxBgI9J/4UO0Nm3D
 7HMD5N6/jNd7xMGyWYvTqOpodrvy3jJPliOIdVnmDeY0ipWvOThYXMj2oAl3HnJ/6RuAuHcOakh
 +oBPIWtK26GYaC9ylxgZjECQZvcFsYoRZ8is2nRwYbrQtbRMa0A82CLcm+07l7QhqsB801Xy3Mp
 BqOlmpB3FV1Vjcg2wu11vjyfdOGcREaueN7GCl3MuMzATDxyVzWLMqxpmn6FzfmkSyhk8XCm8y3
 L8ehVi1/BO3PuKEV49M5Cq7Onno05p0gitwavp30OFLUSfIpLRRH2Awh81dJUPfo4U3eY+5OK+/
 BSpgp+9huuZL2wVxJi2XbUFN9BXJirHvbMMq8WYNgMmzFCaRRsdeAh9TDuWfn5gyihUFQsfUx3X
 UPlwJKH0L8XIwJQLrH9CWxGkf4b+lYms2yurLxbOgqUQ4tl4MPgc4TvCFMuOT7PE13qlfKWCeFN
 l7wJSh+e8fXRgZe5+YKM5hjGZi+BBd00=
X-Received: by 2002:a17:90b:4d0a:b0:39e:4c80:f67b with SMTP id
 98e67ed59e1d1-3b41c8fe860mr38232246a91.26.1796152887383; 
 Tue, 01 Dec 2026 11:21:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:23 +0000
Subject: [PATCH 1/7] hw/rtc/allwinner-rtc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-1-a447e795eaf6@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:38:28 -0500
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
allwinner_rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/allwinner-rtc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/allwinner-rtc.c b/hw/rtc/allwinner-rtc.c
index 52006a0..3db7825 100644
--- a/hw/rtc/allwinner-rtc.c
+++ b/hw/rtc/allwinner-rtc.c
@@ -267,9 +267,9 @@ static const MemoryRegionOps allwinner_rtc_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_rtc_reset(DeviceState *dev)
+static void allwinner_rtc_reset_hold(Object *obj, ResetType type)
 {
-    AwRtcState *s = AW_RTC(dev);
+    AwRtcState *s = AW_RTC(obj);
     struct tm now;
 
     /* Clear registers */
@@ -318,8 +318,9 @@ static const Property allwinner_rtc_properties[] = {
 static void allwinner_rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_rtc_reset);
+    rc->phases.hold = allwinner_rtc_reset_hold;
     dc->vmsd = &allwinner_rtc_vmstate;
     device_class_set_props(dc, allwinner_rtc_properties);
 }

-- 
2.53.0


