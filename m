Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446F6606A31A
	for <qemu-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 18:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV9UcxsD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcRZq-0002Zj-ID; Sat, 12 Dec 2026 13:12:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZo-0002Z3-Sx
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:08 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZl-0005O8-Bu
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:08 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b5f0fe6f68so225087a91.2
 for <qemu-riscv@nongnu.org>; Sat, 12 Dec 2026 10:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797099122; x=1797703922; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YwAZFL/BlT7gwwcpwedXRE+qm6DdvrFpc3wmeVCeXRM=;
 b=vV9UcxsD74EC9f5mclifqL767Ppt72uLSiNGh/5lPmzIbX9E0nlsgWVxuO4RYnib1q
 DNeAq80hl0ZtbCJSgxD+LvAYOZQ/RM6Tts1Dl5Ft5LXw3vYwweulnFi0mmQ68cEPnuFo
 Lehw5g33HMGCdtPTdTdxgTnXxz0jGJy2nLO0Qs54fdJH7dZ6czHBDOmOWFSCy89m9XDn
 kQSI8nDzIUOZGJZNBlNos+e7QY4qCkaQyXiEfcPv8IP//KJaNUvJy4oI+sF7wrovncbT
 XjjrHmFDMPSbLl49uQA9RrpOv2NpcQ6viLrw3BX67vFKrlsg0MVyLu30IjIGYY9lJODN
 s5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797099122; x=1797703922;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YwAZFL/BlT7gwwcpwedXRE+qm6DdvrFpc3wmeVCeXRM=;
 b=zARPOypl98Dn4klxTrAW64T7gc0OxDXSq1e5ZBlaWzD+AQRhTcgs9x9LtRHRnWl8e5
 jOZ9zx5TmuZqN+qLKfZcd/oTbpkbWAVtaS1Q6Zc1PMUMDdZzITdfVmw2R7ib6d8No4Bl
 cYf+l0yWGeZuYBogPJHt9fJvSjWlFT8GRmNRD3ltvTlrS/iRGlr770MLZ7rUa9VbflpS
 /9wGqkplx0g8f96Fz87S9iIPcJMCp0hdf21fhn9TydErRZXPQxNHmlh8J2DZji6W3jMU
 cFNYhHwqsddsK8O6vE/PXDTIvqWNqwU+tlO/bbbHtIeGEYRzaUrwLr3p165StEMDZC1C
 ahHA==
X-Forwarded-Encrypted: i=1;
 AL+hErGtYuUoXfjOT19b/3aTHqfTps56I6UZIOtB89I1ZgN7xh18EG7FB6+D8npClYoqC748N7Xn0e3y8ZZO@nongnu.org
X-Gm-Message-State: AB4q+uG6EkCQaMK7DT898AKBas60gHqpRgKFjnZLTcpnEhffkkmTBGwS
 dmrhC4x1dQP0VwDEmEagEXDrSG6yz+NwV3QOnjtQawMwFyeTAv1/ZPOr
X-Gm-Gg: AZFdTZd5PPCXWIVxxdIIbZAX7E4b8KbLZv+MdwwhcLvO/PI7VJ3/iOf0WgWCdklqDu0
 u1gd3LP7TzrJUst8yXa0lLtVi+GTiZIyCXpVwo5UWt4zQLf6IDOJo1TCWzyvEWAxMzhvp7bAKDf
 fVwSII/sWm6M5DwjxnrujrfFQ4rAf4FfQB3n4zhaoKAobeBXElNi/vmGArit9X5GotSVrCMjyQz
 ru92cJtiFo9NEkF0Qmo4kbM2HUXpXnN5GzDy8tBeBgxebpNb6Q9X2wKpxueds+gS3V8VWDXqiZp
 tMA9ZAPg6K6aLQx1XC2FcyOiJTZo7EHONZ2JvZuRyZIUyyPVeEp52DAJdJMG1t5zFv+qD2aaUy9
 YIpl8H/C9E7nbINCBruACszjegGNK18FFVYVwlQB2ATpZH97do7mOrWJsqxj41/tp5L9E+T86Y/
 ucDb8y5tncqyxEgfGKIL1FBjffyiCJs/vqFhcAm2OscgpUfHKnoVcZ0RVkd082ZvSjYE1TX4CvM
 2b3lbtyVcPWZtU3LQDf8IRrMInjreHc1lHLsRdjeVTVQ+7g1OLnb1vnngfniO25NsjyWFIAgyHa
 afZN0blGmNtBM7O7VqZ1AsKOOiUb0ZQsz1Hp2gnGyed3O0KZzM6PsZgnyqYbUfNjQztUo6xiFRS
 asdrkgb7EVSSKSFqxu6RVapz7q64o/NdL/ZBXJDCl21jM0+BCmkx94KGU1oTFMNkW2Sts9Xq4Y1
 lFMKOKgl2ZeL9W0jxvhLyaJS9ZVc05G2t8a98=
X-Received: by 2002:a17:90b:1642:b0:3b3:c107:8458 with SMTP id
 98e67ed59e1d1-3b8c9613b9amr7517027a91.5.1797099122526; 
 Sat, 12 Dec 2026 10:12:02 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([123.116.41.212]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea89b082bbsm174690b3a.29.2026.12.12.10.11.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:12:02 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
Date: Sun, 13 Dec 2026 02:11:34 +0800
Subject: [PATCH 3/4] hw/watchdog/k230_wdt: Fix k230-WDT MMIO size and
 remove unimplemented stubs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-k230-sysctl-boot-v1-3-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=caojunze424@gmail.com; helo=mail-pj1-x102f.google.com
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

1. K230_WDT_MMIO_SIZE was 0x100, which does not match the 0x800 size
   defined in the TRM and k230.c; change it to 0x800.
2. Remove the leftover unimplemented devices for wdt0 and wdt1 in
   k230.c.

AI-used-for: tests
Signed-off-by: Junze Cao <caojunze424@gmail.com>
---
 hw/riscv/k230.c                |  6 ------
 hw/watchdog/k230_wdt.c         | 13 +++++++++++--
 include/hw/watchdog/k230_wdt.h |  2 +-
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index 1fd7d3e..a98960b 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -340,12 +340,6 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
     create_unimplemented_device("timer", memmap[K230_DEV_TIMER].base,
                                 memmap[K230_DEV_TIMER].size);
 
-    create_unimplemented_device("wdt0", memmap[K230_DEV_WDT0].base,
-                                memmap[K230_DEV_WDT0].size);
-
-    create_unimplemented_device("wdt1", memmap[K230_DEV_WDT1].base,
-                                memmap[K230_DEV_WDT1].size);
-
     create_unimplemented_device("ts", memmap[K230_DEV_TS].base,
                                 memmap[K230_DEV_TS].size);
 
diff --git a/hw/watchdog/k230_wdt.c b/hw/watchdog/k230_wdt.c
index fba2013..63a3682 100644
--- a/hw/watchdog/k230_wdt.c
+++ b/hw/watchdog/k230_wdt.c
@@ -15,6 +15,7 @@
  */
 #include "qemu/osdep.h"
 #include "qemu/bitops.h"
+#include "qemu/log.h"
 #include "qemu/module.h"
 #include "system/watchdog.h"
 #include "migration/vmstate.h"
@@ -88,6 +89,9 @@ static uint64_t k230_wdt_read(void *opaque, hwaddr addr, unsigned int size)
             value = s->current_count;
         }
         break;
+    case K230_WDT_CRR:
+        value = 0; /* Write-only; reads return 0 */
+        break;
     case K230_WDT_STAT:
         value = s->stat;
         break;
@@ -122,7 +126,9 @@ static uint64_t k230_wdt_read(void *opaque, hwaddr addr, unsigned int size)
         value = K230_WDT_COMP_TYPE_VAL;
         break;
     default:
-        /* Other registers return 0 */
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: bad read offset 0x%" HWADDR_PRIx "\n",
+                      TYPE_K230_WDT, addr);
         break;
     }
 
@@ -216,7 +222,10 @@ static void k230_wdt_write(void *opaque, hwaddr addr,
         break;
 
     default:
-        /* Read-only registers, ignore writes */
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: bad write offset 0x%" HWADDR_PRIx
+                      " value 0x%" PRIx64 "\n",
+                      TYPE_K230_WDT, addr, value);
         break;
     }
 }
diff --git a/include/hw/watchdog/k230_wdt.h b/include/hw/watchdog/k230_wdt.h
index ba194ab..e40d10d 100644
--- a/include/hw/watchdog/k230_wdt.h
+++ b/include/hw/watchdog/k230_wdt.h
@@ -42,7 +42,7 @@ enum K230WdtRegisters {
     K230_WDT_COMP_TYPE = 0xfc, /* Component Type Register */
 };
 
-#define K230_WDT_MMIO_SIZE 0x100
+#define K230_WDT_MMIO_SIZE 0x800
 
 /* Control Register (WDT_CR) definitions */
 #define K230_WDT_CR_RPL_MASK    0x7        /* Reset Pulse Length */

-- 
2.53.0


