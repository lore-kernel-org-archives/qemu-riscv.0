Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEB6606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sicScDe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYyn1-0002aK-C4; Wed, 02 Dec 2026 23:51:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYymz-0002Zu-QU
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:25 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYymy-0002AY-6C
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 23:51:25 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so2577410a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 20:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273483; x=1796878283; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Xh1jitVEqCbJVJiuGeHW3IsH6CDjWiMiMRIZ1NNIps0=;
 b=0sicScDeIWnnNjvB/ujZnf65ylSHHoFfNhVtutl5oGQ3A/fAj2/qsaqQuSA5B9JXhk
 zs7dAu3dvTUMQfsPrqXqePjezdzLRgi7vkeEMo2J1aMiF/rGp6Wbzu6EA0fY0ON3kvSg
 eFz7wsUDioiqQOS4EjNSglattB3HFviToohuprqJJ5BMEAab+WsQ4cssNuP3aizzEhbu
 ppTWFgn04TV7WiExBKKpboXeHC2W/W+f+cY24wwetkTHVvemL23BFh7MtCI6sxNMPs2L
 lv/JCv1sxAr/SRTpRMdefK/DPnADWUGHycAOPHEJRXkfF7AtLjwR1ZcZPoZ3yST4q0bv
 D0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273483; x=1796878283;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Xh1jitVEqCbJVJiuGeHW3IsH6CDjWiMiMRIZ1NNIps0=;
 b=nMtQSMg+WuXxrh0MKTrxweuFz16wD4yYe1Np4F+l77fN+GSyLLYm223MEWg8ezGwys
 TZj9FPu3G4GceXL+tdH/byjmijpsxoG176PLPpzgV0liRUHre3BTFIdRhUnFjWZ3Qd4w
 P33CsDLmO47xjBbVjtWnNhnBhcKtjFvlUI6OLwmApIHl7puA9c4bzAEcMVH//7Ie1zlL
 j0Ho2sPOYp3CJAIajm4W9bjrdMdmsCIBKI0GoHzMxWu9SNlq8ZOGG7FhN2/pni36bZln
 8Y1YpNulL90FPIZtOQYuoX2v7LteLlHCt6OQGyprCW4udIH8Q31+MPmKbzURH5OSY/k7
 emCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWkI509hbKeXpEIdyjgomaArBd9v6APsUydwozUsNoJw9VRRG7UaxRNnTmIiDGJLIz4+/FiV9PwBB+@nongnu.org
X-Gm-Message-State: APuU4Z9S+d87u8Ad/uQDSYx3S66brnuMUQZ8nOIWIu4XuqQOzH7G7K96
 Ylw7CUR8cICx95XAZZ+XWQs9JmjtR4N+aj+HcakDdkHzpDlkiWEE5XvC
X-Gm-Gg: AZFdTZfAMsL1589eJPgFEqX8G08hLLJma8BkIPBAigI1SbNe2tcT04SUHg1DF91olyz
 5yXNJE+UKlkTlX/ohx8rcWt1gmzDBSTKMbT63al9ZTtbfaYCuwU4zgmnTnFUMJGdsyBEKfpEh6a
 P/Md5zB0enZ5x9adSLUQ1/7T0lQQjnxc1E6BkP+sGTzmKJc7hM1tiHGqg4B7bULQald9oJDiPZd
 YDXa9Da7U1uMyeLJkcpK1NJp54dR9TxSpFiS66WwAm7KoX5GMes3vIimX7I0ijmxQ+WSzUssQ1r
 FR8oXklx2LtJpURfFo918xG1NV4jScrO38WMnzZloiALMGeW2rTDIA/XnEcvLhDpNR0elyBMr81
 oi/UuDTbJncr3hK6ZTWHj7RCxbx4NB2XLeMq+JHV1cSp4/R9QXW9Dzj4HVqmlf1QK2Y0UettB38
 rQKJGwUicdcYp5eblfsyW8CspVxnb7tBVvAjwgcx0eZrI4u1jZlFOVZDmLm8/txrtZhTt9YQ/Rt
 GTD8lzwzPLN7fATfSQcZGUFU8g0hyfXTYZ2HG1ImvwPoaBoF5lSteQrZyKUlE5aWioxEZDelD7s
 i7AfOeyqRt0yBx2UGFsEvRdSkklEmr9to+VlylBTDkKX4cGni5BPf79mGbsH5AthPPwokPpvFFA
 h3aHpVgYzm+l26VnyyJAir29hdVkRX8E=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr40395215a91.37.1796273482563; 
 Wed, 02 Dec 2026 20:51:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/timer: Migrate non-ARM timers from legacy_reset to
 Resettable
Date: Thu, 03 Dec 2026 04:51:13 +0000
Message-Id: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLYjEqxgXtfzImFDMTDUmh
 LtbZfkt3lvJoAKjc7WS4i0mSypwh4riFNIdLEMx+dp3ztcNKwyZs8xQTksKOnM4xrZH2zen0VE
 Jn4pRPv/p5brbXrcHYv6daNu+9XR98nYAAAA=
X-Change-ID: 20261203-reset-timer-nonarm-a5c48e4837f1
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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

This series migrates the remaining non-ARM timer devices (HPET, Ibex,
SiFive PWM, GRLIB GPTimer, SLAVIO timer, and Renesas CMT/TMR) from the
deprecated device_class_set_legacy_reset() interface to the three-phase
Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/timer/hpet: Migrate from legacy_reset to Resettable
      hw/timer/ibex_timer: Migrate from legacy_reset to Resettable
      hw/timer/sifive_pwm: Migrate from legacy_reset to Resettable
      hw/timer/grlib_gptimer: Migrate from legacy_reset to Resettable
      hw/timer/slavio_timer: Migrate from legacy_reset to Resettable
      hw/timer/renesas_cmt: Migrate from legacy_reset to Resettable
      hw/timer/renesas_tmr: Migrate from legacy_reset to Resettable

 hw/timer/grlib_gptimer.c | 7 ++++---
 hw/timer/hpet.c          | 9 +++++----
 hw/timer/ibex_timer.c    | 7 ++++---
 hw/timer/renesas_cmt.c   | 7 ++++---
 hw/timer/renesas_tmr.c   | 7 ++++---
 hw/timer/sifive_pwm.c    | 7 ++++---
 hw/timer/slavio_timer.c  | 7 ++++---
 7 files changed, 29 insertions(+), 22 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-timer-nonarm-a5c48e4837f1

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


