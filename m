Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01751606A31A
	for <qemu-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 18:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPX0REbR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcRZc-0002Mu-ML; Sat, 12 Dec 2026 13:11:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZa-0002Lm-L6
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:11:54 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZY-0005N4-R2
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:11:54 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b413f6dda6so141878a91.2
 for <qemu-riscv@nongnu.org>; Sat, 12 Dec 2026 10:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797099111; x=1797703911; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8qr7DnJAKq28xPGckLUvewMBwaQhT/ivcnEGXSjRLQk=;
 b=iPX0REbRrvOKdZhK32YQbPQIfgb1iYADkBxqKUgjFFmb4Fgq/h6uYCOn84edvABB+m
 N+LTl7LoYFNDnHGEz1Aurwz1Ylm1W2EG89WCjh61TerPkfk9C4w8ASSjJx6m25m0miK3
 l73K4Gblsk8wKlfFGkeFBj04Tc32+c85wmTnBEA7eHNGvtcXq6Tf3JkFs61uAqa5cQqJ
 O/LoYIaAlzm/0pXRDLuj3ZhdY0EbGUu7tYREIWdFn06QgDDLHEOnJpcc3ulKuVHqSyAU
 +NDdvXROJnXw8QLbKZQATC75cxXIn/gZC1n4w3djz/HSfAViQxnHqBhl49ei8qadf0Vm
 ZUow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797099111; x=1797703911;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8qr7DnJAKq28xPGckLUvewMBwaQhT/ivcnEGXSjRLQk=;
 b=c9eioyfPygCwuyr4sJ4zqyrjtEkt3TZIS9sbjcLqQZAA91HLWXiqF36Yowcb5SBgiu
 pUjeG1fJRqDk/5xTQO446qdGEiJQYkNKKXr9Zf9djPFoKfSvDe77w9y3Ml5r+34aBVY4
 G1XT79qWviC+tPUs8DSEe3lhWuknSS8osW7NA3//be5x1QXwYH1tFAZcDp0Ehj5o9MWD
 llyjN9rAhaB0UyFZhNQcR8Hqz5hERZE0phIjOANRM+HygxhHU1BPGpDReQUt9AI7hCZA
 5eUgDL/ts8s/sdCp278s5mQuFlqFHLn+8mQDmwltOALSZepEcK48q8ZOBubJUG2wQx51
 BRuw==
X-Forwarded-Encrypted: i=1;
 AL+hErEq8xyCSHD9e5K94YwQfwvIMuvf4tefsDD/wUB5yuuWsMKZajVd+8+P7Ub8wzEAMrWTG58stQDUEjSs@nongnu.org
X-Gm-Message-State: AB4q+uHB/fQdGg3v2cSJWEUIWLdv3mAiho6AI+l2Rdexvd1hcSLtQXoa
 z75DASyuW/QKSYrLBoAoUkUtCGpDyUHG5dRltsYLE6omrTpKUngtFhZ+
X-Gm-Gg: AZFdTZcB/gQ1Mt+oD5d+GgmBCQQwtX8Nr2a7MbWDfWGEqlYAgE78/Uu3Nhj/G8MsKQQ
 +BzgMLzoLTE8yGAf/zsB2HX8WfWxZLLbVwlIaU0waKgEiaeQ73drZ7ndt4yp/Zri5xnCfa5tm5l
 hyhVT/RJVwTBQXbFMwdBvhagR5pfyd+Rcq9HjXgppIz8qNRu51sG4ALxTnQbQXwEJfIFYV0nsak
 LxZu6GRU8zS9CMeZmIpFHKF9dddhP4EHr35mCnLRc03GrVHm0uLkHTZOCqoYBPm68x6OYOHvVbQ
 AlX2B1lZoJ+EIRQqVZmN7azqfkC0tk9z2pgHNFf4BbR/0ZoRaJzduD2B2nkoJoK+WqjLbhjL4P1
 jBKCKzV3ySQ/SCReBE8tZs3F3qy1XKvouf6WB2g6aMseGd8yuf31RmeLGPeXJwOWeWG2rhCGcrn
 ychxONSNKPTPyc+Z45NNwKSjogtAKBa0BlsAN1e/Hc0yyPsg3sc68mZvDyKEs1ei/U6hRwEtANh
 lPj7IyOfZzCYvVSOESP3If7fMcl9cKisoC6JPvKtLFoBN2GZsQQYtx6BEW09JszyGYhS1l2tv3G
 PA4l7w8bDr8/u5ypWApX87Hb9MbO60D4LL8cIv1t8oENKp1ex9EB5j+gZj8Y6sZ75XV+X8IsDIP
 t1/S60y67DX5l7zNudi2BGBx65IJKSOsLU9K3L0sOXtMLQAcc8R6tlwFTndoj5R7nYh5TeqF7Gg
 LV8RX6o7MWcgZpmqzFAniUmdIwJYvw/WmdEA==
X-Received: by 2002:a17:90b:2682:b0:3b4:22d:e072 with SMTP id
 98e67ed59e1d1-3b8dd4a0954mr3230598a91.5.1797099110943; 
 Sat, 12 Dec 2026 10:11:50 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([123.116.41.212]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea89b082bbsm174690b3a.29.2026.12.12.10.11.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:11:50 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
Subject: [PATCH 0/4] hw/riscv/k230: Add sysctl-boot device and fix WDT/RAM
 issues
Date: Sun, 13 Dec 2026 02:11:31 +0800
Message-Id: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBA0auEWTvQTKABr1JcmDjR0ZJIJi1K6
 d2NunyL/zdQrsIKR7NB5VVUSu6wBwPxds5XRrl0Aw00WrIOH+QG1LfGNmMopSEnSsm50XsfoGf
 Pyklev+V0+luXcOfYvh/Y9w+jXqwhdAAAAA==
X-Change-ID: 20261213-k230-sysctl-boot-ef2ff336777b
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Junze Cao <caojunze424@gmail.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=caojunze424@gmail.com; helo=mail-pj1-x1031.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

K230 upstream work has paused for a while because I was busy with work.
Now I plan to resume it. This patch series is a first step.

This series adds the K230 sysctl-boot device to support four boot modes:
SPI NOR Flash, SPI NAND Flash, eMMC, and SD.

It also fixes two issues on the K230 board:

1. WDT: wdt0 and wdt1 are already wired into the K230 board, but
   hw/riscv/k230.c still had leftover create_unimplemented_device()
   stubs for them. The WDT MMIO size was also wrong (0x100 instead of
   0x800). This series removes the stubs and fixes the MMIO size.

2. RAM size: update the K230 RAM limits to match the K230 TRM (128 MiB
   minimum for firmware boot, 256 MiB for direct boot, and 2 GiB
   maximum).

I did not add a standalone qtest for the sysctl-boot device. Its logic
is simple, and the main thing to test is the four boot modes. We can
cover them in K230 board boot tests once SDHCI/SD and Flash models are
added later.

Signed-off-by: Junze Cao <caojunze424@gmail.com>
---
Junze Cao (4):
      hw/misc: Add Kendryte K230 sysctl-boot device
      hw/riscv: Add K230 sysctl-boot to k230 board with four boot modes
      hw/watchdog/k230_wdt: Fix k230-WDT MMIO size and remove unimplemented stubs
      hw/riscv/k230: Adjust minimum and maximum RAM size limits

 MAINTAINERS                        |   2 +
 docs/system/riscv/k230.rst         |   9 +
 hw/misc/Kconfig                    |   3 +
 hw/misc/k230_sysctl_boot.c         | 395 +++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build                |   1 +
 hw/misc/trace-events               |   5 +
 hw/riscv/Kconfig                   |   1 +
 hw/riscv/k230.c                    | 101 ++++++++--
 hw/watchdog/k230_wdt.c             |  13 +-
 include/hw/misc/k230_sysctl_boot.h |  73 +++++++
 include/hw/riscv/k230.h            |   3 +
 include/hw/watchdog/k230_wdt.h     |   2 +-
 12 files changed, 588 insertions(+), 20 deletions(-)
---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261213-k230-sysctl-boot-ef2ff336777b

Best regards,
--  
Junze Cao <caojunze424@gmail.com>


