Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC28A606A339
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9SuWzMk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgur-0006f4-MP; Wed, 02 Dec 2026 04:46:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguM-0006Tl-0A
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:53 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguG-0004Qj-6a
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:45:46 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso2513056a91.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204738; x=1796809538; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1d3pz0EARU+RvN7DInZrVKAKKVLYGWFocBFsYFkVMDo=;
 b=w9SuWzMkUkDDOBbnICM0aYI1YTby0zUGh1oc2IN3GJoAsuh+/fQNGSnZOOLmpqaD6u
 pLklfBGxYUseBQ/TYHhgnYuxpEw3lfJlF8eIb/BVVNyAxSSgxsUnHGXUBfLlEjtEmi9D
 6O/KbNUZ/lvvH6Kly6YaZD4iawGQz/8rcdk8bKBupQ7sh4lDTSbpwP2hAztIyt53OMDL
 FjMbCeEA1IBxlzzlIB1jRiTcV+i+7d94AEX+FpluVtPWR4W9qLp7M5LRc13hw3yf9ij3
 /exs0A1ali4CO/euw686aXdjxYkQrLsIlkW3JdhyDqsEnwuAVz3i3xVtJ2S3Yi2n7iai
 Do3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204738; x=1796809538;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1d3pz0EARU+RvN7DInZrVKAKKVLYGWFocBFsYFkVMDo=;
 b=JanjzPjJlttiMN6Zj2vKLoP0IVK99yUBZ4krFxyZWSaw8HuOsng6M3hzrzz6fDmkXI
 LAwRTpxdZpDFAts0U6QrtlC3FeNcMTyZsH39j4TMmM/mLD5WN9k2GlwN0vNTMrlBpUmD
 4M7Pk+bZMi103zpDzbxPAOxYxe+Mh3OvvoXv14Q9PrFOAb8tmKQyuyBA0FqF2AnKCTww
 oxDcs9H4JCJjqZOtxCJeBWfeuqzqsreWCLpX1wt5ySH+IzxAxhpMj2kc2TJm7MqyYCs6
 IHy64NHBav5Gm8n5KMLgUEIYTbODZeQFJtEbSl+mUwkVHgI6Vr/sAOjkpxMi0IA/FLxv
 W+Qg==
X-Forwarded-Encrypted: i=1;
 AL+hErGM95MVrc51xaRpTPyRdTmGw0tB/f7uzp/CG6Zm8/ghqsGro/jJ4RQ4XSsftyoO+08T7DopGv0IZ979@nongnu.org
X-Gm-Message-State: APuU4Z8CLMDKwQQZtcJJhuAcTAu2X1Apr2eyh2Y8DcFCefZfab1k+Yhy
 K9PawbUArywn5VJSoIdwwfXXtc6ebv6yc7gwkqoDpUHeAxX6wMg0F/OM
X-Gm-Gg: AZFdTZcjg92pgDTv6iZd9mlocJRGSrwnk7ZKRIDr2oE+4xfy6fJVorpshGi2OYxZX5P
 YplUGReXvFWjnByv2ouWlNoDpkxFo73qZzQ8TShLAxw5opx5mPK1xjgeUa9VC9aD8UNmx77oluq
 fIjBFFv23hOrVnIm5tMI+F/hUEjITK6g8y6UmwQy6kUAQy2UaNVNiFhFnGdYrdtxitlVSXSEFIX
 L3Njll+9fysAFiA8+zWSOk+B6LPIenIhZ58qpJbWYveAP5+dtHM7fl8TRMxkZs2oBOJEFEOZwzJ
 qV3zF/GDgIhlQ0txpjBZod7SDKBvtQIWV0SdeznMEPqdC2lThJaLY4oZVm1TBOo8dBrikWBvyEb
 09dQUBjSLGaqGr3QU4GieYWHODw+88aQFeQGgZiSjdA72x1Ac83RZVik64sBVYsfmYbCkMc9IbR
 VsG/Sue5346IdKIP75+PXxsLFmarnDeQzsg0G6bGP4rgbJXFgLGJVmt+7zRRgYUCRecvDXQUMud
 M2es4/nfhmIYjr0YzLIVt6huWLCf/AedBjDqesBYcsswn7l/yQ/qeJI6zuv6HJQCNnCPup9niwl
 fHZW9i2QFGRs8fRpZFYEO36JQfsjtsDvO7LXjvS5qDgc1EbfHAXLU5EWBSuFYGj4wliAzAey4rm
 uZFLv7Ctk8wohcwiNGJqzWFX7QaAWILad
X-Received: by 2002:a17:90a:dfc6:b0:3b5:460d:eb80 with SMTP id
 98e67ed59e1d1-3b5460debc0mr15747258a91.5.1796204737828; 
 Wed, 02 Dec 2026 01:45:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/10] hw/char: Convert UART and TTY devices to Resettable
 interface (part 1)
Date: Wed, 02 Dec 2026 09:45:18 +0000
Message-Id: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQqCUBBFf0Vm3YDzoJR+JVo87aYTYTHzFEH89
 6baXDgXztnIYQqnc7WRYVHX1xQgh4r6MU8DWG/BlOp0khiO19jgKCV3T7CwNHUDSW1O7ZHCexv
 uuv6al+uffe4e6Ms3RPv+AR9NC4V1AAAA
X-Change-ID: 20261202-char-resettable-1-1707e128a285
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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

Convert the first batch of character device models in hw/char away from
the deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (10):
      hw/char/avr_usart: Convert to Resettable interface
      hw/char/cmsdk-apb-uart: Convert to Resettable interface
      hw/char/digic-uart: Convert to Resettable interface
      hw/char/escc: Convert to Resettable interface
      hw/char/exynos4210_uart: Convert to Resettable interface
      hw/char/goldfish_tty: Convert to Resettable interface
      hw/char/grlib_apbuart: Convert to Resettable interface
      hw/char/ibex_uart: Convert to Resettable interface
      hw/char/imx_serial: Convert to Resettable interface
      hw/char/mcf_uart: Convert to Resettable interface

 hw/char/avr_usart.c       | 11 ++++++-----
 hw/char/cmsdk-apb-uart.c  |  7 ++++---
 hw/char/digic-uart.c      |  7 ++++---
 hw/char/escc.c            |  7 ++++---
 hw/char/exynos4210_uart.c |  7 ++++---
 hw/char/goldfish_tty.c    |  7 ++++---
 hw/char/grlib_apbuart.c   |  7 ++++---
 hw/char/ibex_uart.c       |  7 ++++---
 hw/char/imx_serial.c      |  7 ++++---
 hw/char/mcf_uart.c        |  7 ++++---
 10 files changed, 42 insertions(+), 32 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-char-resettable-1-1707e128a285

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


