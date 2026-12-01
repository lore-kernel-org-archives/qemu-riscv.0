Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB59606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 21:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sycwch23
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYVYd-0001eI-Nw; Tue, 01 Dec 2026 16:38:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPu-0003Vv-6y
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:30 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPs-0003k8-Aw
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 14:21:29 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so4260093a91.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 11:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152886; x=1796757686; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZReQittvX2Gm15i2BJavQa2UWo6nFvs2WLtWm3qu/3Y=;
 b=sycwch23ZILWs5ts1Fjkyj5QVY1RrkUWWUvQI2SMMBQLdTJau4rDUDypfXli86CZ9f
 3CT56kzKMeabb4brSu5FYqjHPPl834IU9eRp1z36IydhkD2/kUgWMqaRPoc8maddcNLW
 nG55wimIQjKvI+FvcOcgeDmTTMSrS4XcMm59loCMeqOv94ihIuqngO0nYjZy434VRuYO
 IwckQxQhpSxkA//tkTwDm9QP75iXM4JL31pACUd4X1A1hKEkNmUjpeZIWi6znU9Fnr+K
 JquOOIyIwlhF6v62mR6l7TqRxjSbgCzXXdQzZASCmvQEhAzB9QW8Qm6spS9HA8vtNsaz
 /VvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152886; x=1796757686;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZReQittvX2Gm15i2BJavQa2UWo6nFvs2WLtWm3qu/3Y=;
 b=kkO4xHUWYiciw7+MF7NOqyzkhB/EAnM0qCPJPaCoZnIK5NEW0SQ2Yf5h/RKH8Y1ZRI
 aXvPWwucMG1XBRhg+lGCT98hKARpvqnDMO3wsrljeyIqCAKFzdoxMk/66pIhdfPeu+rd
 6Ku29oTi4xWtecJvttexuP25er5H2+/aLcxVMH+TyOIeUvmrRDGZYv/pfzyj3iykj+4W
 njR1Z+NlhKj5mMuuTPmgwpDUmnV571jDVY7soawPEffWFDzvMB/eIz4k4YBnjE0DkxgH
 wi/qLMqWYltPwh6m5nFbVTFg7Z+nWh5P8uuAdOdpaqXh2c0tnMTjAaxgHGUXghgbp0iu
 +Rdw==
X-Forwarded-Encrypted: i=1;
 AL+hErE/QXLpFnb/6eM5Zab3RJZsWvTiwGEB5kG95uDs5n058cXs7jfsSnJGDFSj5eezGJ6cE9I7jWi7Q3Qh@nongnu.org
X-Gm-Message-State: APuU4Z+cRvz4nnS/nBVLP2jCTjVGk5VimMMZCXdbU5mdwfhd4I9LLQ+H
 e3CgpKc+ta1B5dyhE8h569qN+AKdRv0ZsYeKV9RX4BCp0vuPBESDV/4v
X-Gm-Gg: AZFdTZdYn897e0h3eX5yoG88IS6dZg8IunI8SR/oLAm4LPaj8WVTjAzYQ5UpObgxJaV
 pV4eJqV1voEeHW5eoa3AArFV7YtH2KA9zDDdttq+8YlJEsml6dl96RC4ePnd1TavMjRYkAQ7RwI
 r8cQ8uoA05BBxKKsbSATP6XrRS8XEggWvJVBJOG36vXysxz1t5w6Dzl5dSLLWAbZNaRs0w2YtMz
 wReizHWVZkCNAXdL2dGEc2IQyq3gudMZ8tTBilYG3Znvv3I5pyWpsUyjXb4dEOQO00gJ+H4brry
 D1L7+RqXggFmtkYsQ/AUuKHGfmJCehIn8DtTtPKzT05rt51IKNwlNeQnOUkgUN8gJ6SLInwKZX1
 sBcB8PvDw/yJEBAwZLG2PB52Cx4++9tqLVIbkeXY4XMDq/IaVG/1SXCcp4vgrqeGiG9RqRLaw//
 qOQdiQHmGumfFbPE27SFQ1r4RYXRkO2MiLzZQ7YWvaEZQd1uuaZzw9C7eZ0/jmyjxXfapv7+BxM
 nTnITGpqSUsbs0XWtGT9sjs1UiFWAQTQ9r/QF2JAfUL3mMjVZzqfKU1Wtv2VkhbOKqiSkb+IwXN
 lfxnqYI7AGNDjICu29+TKj1MaZH9iqOcCouVfev3DzlruZjOypIpBWtzYheyuhZnMRDrZICpC38
 FeaiJbC+ejq4JdzFbkgL3tbD1RepmzS8=
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3b41c95b0cdmr35696548a91.41.1796152886440; 
 Tue, 01 Dec 2026 11:21:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/rtc: Convert RTC devices to Resettable interface
Date: Tue, 01 Dec 2026 19:21:22 +0000
Message-Id: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBswASN4FelCJ791RGyZSUUQ7
 960XX6L904yqMCoq05S7GLy3Ar8rSKeh+0BJ6mYQh2iD7V3mtkpDDkP4woXJySOLafkGyrRSzH
 J8Rv297/tPS7g/L3QdX0AT46h/3IAAAA=
X-Change-ID: 20261201-rtc-resettable-6fedc67cdd15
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:38:26 -0500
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

Convert all remaining RTC devices in hw/rtc/ away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass interface
(hold phase), moving towards removing the legacy_reset callback from
DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/rtc/allwinner-rtc: Convert to Resettable interface
      hw/rtc/exynos4210_rtc: Convert to Resettable interface
      hw/rtc/goldfish_rtc: Convert to Resettable interface
      hw/rtc/ls7a_rtc: Convert to Resettable interface
      hw/rtc/m48t59-isa: Convert to Resettable interface
      hw/rtc/m48t59: Convert to Resettable interface
      hw/rtc/xlnx-zynqmp-rtc: Convert to Resettable interface

 hw/rtc/allwinner-rtc.c   | 7 ++++---
 hw/rtc/exynos4210_rtc.c  | 7 ++++---
 hw/rtc/goldfish_rtc.c    | 7 ++++---
 hw/rtc/ls7a_rtc.c        | 9 +++++----
 hw/rtc/m48t59-isa.c      | 7 ++++---
 hw/rtc/m48t59.c          | 7 ++++---
 hw/rtc/xlnx-zynqmp-rtc.c | 7 ++++---
 7 files changed, 29 insertions(+), 22 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-rtc-resettable-6fedc67cdd15

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


