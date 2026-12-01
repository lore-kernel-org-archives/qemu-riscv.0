Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB42606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEzWt3BQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYVYc-0001dc-3K; Tue, 01 Dec 2026 16:38:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ3-0003c4-HT
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:40 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ0-0003nh-U5
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:39 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso6496288a12.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 11:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152895; x=1796757695; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gvUJotHX1S/11FnaedR4cuubzlzh5rOUWecGQfQhF0s=;
 b=EEzWt3BQhxV3FeeVNr6zvuRh0+pud+XbbHtrB/1bSxr32tb0LqdNT4ikSiyZFqiG06
 5sSn1ElHECjQAD0NDjlzamjwqglS2H6aBkVQcGqRgt/IZ93yekYVkyDFs87vA/RBv+DR
 0Sj6ebOWkyhCV1nBKbrxFGG/gKadHq7M/oLGFlhlgBqkGpGC328+zi2zItlaqytyykeu
 iidA6zzIgrkE48zzLVhY3f9FZomjMXKdS0jPdJXe38zUo/7vlG1Spwiz2kRCBkbFg4aM
 2YG3sQhZCfSDkTH9Uan/PnRbp3l4yUhfqDoi8IQF+TBRvX+VjWn0nAprPS+lFYYP5ETb
 Uw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152895; x=1796757695;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gvUJotHX1S/11FnaedR4cuubzlzh5rOUWecGQfQhF0s=;
 b=h99oWmKjCngxrxdfrn5RoiFYG/sm/6q/SKq31G4MS8vgEpL+psvb6Wu6QU6Rqk68mO
 TxYLEFZjvWQADqHX96v+dtvxZxkaxwPW7N53849xABMbfuDoYnv5GCiH0xwO6YCtXp6C
 6fqiygE9FO2l95lm541/F/Dz1ahNmz5iiGuUNEdi25wfkwbj+ug9TDlb2XL66rDOcbke
 gLDxruWmm/Dvw24vB8w6fbI8xm38TSqgxSi2EPI8eucZXiN+fPRW4UM5U9OJpXA8vRFB
 ML9cnvXIr8XvDAzNkIVcHc65x/WA0i84+QTOKWcgKKZfb93JgtGvtaSArgHeexKPAOqJ
 Z+yw==
X-Forwarded-Encrypted: i=1;
 AL+hErE4y77SIRKfngpnUGGrpmJIKBRkmryBG54q4QMST3DBOHZpNTM0zrHGmNZl1ECLaNlRnkBRyUZ+t92X@nongnu.org
X-Gm-Message-State: APuU4Z8PmrYXuCnm6JqfeDhTcz++A07Z/+tjFkjdvzkH4KmRjLRTuakN
 dHp/2njc/mq6/SEGvdXyYILAiGfs2MrkBE2QshgwSHCPn5/rdbz8bnY3
X-Gm-Gg: AZFdTZf8CwwzsNIzQ3uWiu8lvoshIuANZ+22hkFk6ayfw3cUtV/nS5odlllWJcfrZn4
 7J5o/oLQfYgDs3nd5Bb9WXBngkVod4r7S9qL1IYtDkDnxov3s4YfuvdPuhlCbLFMvOEGI/cgfzq
 UgB2trvoZEwa7017o8KDlczC1WMFTCDysaWhj9viR8ScMk4XBsmhnYREunoGFOjOn7i0oH02R9x
 VbpgOEbdhR/tCVHEupkEwXBTeSfiFGOz588FME/aslJ73GWqW6W/IPeC6N1872wpGQXA3K9b4R7
 UgrmQd7luvmjh8Mvwsef96Jg+6sF9S9gKGCbjSavuVcobPlCt11fb++I2mc6kEl3KA93DLnnfpp
 nZirFYeoDt42ZJp4T4ZKrvBMbbUEImZvPumXfv1cpXqUoIPi+8tkL6+MnmFkKeXQEJKR5pGtUCF
 jmkyVIh1/W+/vlX3OSzZSmQ15V6OftTCQfCTvQGUQYMpa/GBh7u7AQ2JVTkz45jY95sQ9HREb/C
 LZY+0FPPzTUJfXccWs+zM2yqYjqHqsl32QhvDIW7yjn2O4nXdN2g/VZd0h6XkMF/Zp62LlxQRdL
 z8SZqJQKYxd7Mp7eLYI/ag9+I2inIyqjqchE/EPceGOtrIFmUe4dQvPBoQ0NddItYRt/gHB8Nko
 4ATEIhP8/EzeD8sJ9JqOm7aNbSH9M8+Q44y19UpHht+ioJqjYb6Ns8w==
X-Received: by 2002:a17:90a:da87:b0:3b0:9a2e:b494 with SMTP id
 98e67ed59e1d1-3b41c95b089mr35788397a91.54.1796152895147; 
 Tue, 01 Dec 2026 11:21:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:29 +0000
Subject: [PATCH 7/7] hw/rtc/xlnx-zynqmp-rtc: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-7-a447e795eaf6@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:38:31 -0500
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
rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/xlnx-zynqmp-rtc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/xlnx-zynqmp-rtc.c b/hw/rtc/xlnx-zynqmp-rtc.c
index 28ae7a2..cf6e7bb 100644
--- a/hw/rtc/xlnx-zynqmp-rtc.c
+++ b/hw/rtc/xlnx-zynqmp-rtc.c
@@ -158,9 +158,9 @@ static const RegisterAccessInfo rtc_regs_info[] = {
     }
 };
 
-static void rtc_reset(DeviceState *dev)
+static void rtc_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZynqMPRTC *s = XLNX_ZYNQMP_RTC(dev);
+    XlnxZynqMPRTC *s = XLNX_ZYNQMP_RTC(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -254,8 +254,9 @@ static const VMStateDescription vmstate_rtc = {
 static void rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, rtc_reset);
+    rc->phases.hold = rtc_reset_hold;
     dc->vmsd = &vmstate_rtc;
 }
 

-- 
2.53.0


