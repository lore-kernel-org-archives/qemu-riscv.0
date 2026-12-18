Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6291606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 20:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=FHfTmRrK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeeUK-00081q-3l; Fri, 18 Dec 2026 15:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeUI-00081U-W0
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 15:23:35 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeUH-0000e5-75
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 15:23:34 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f04f61282dso11652125ad.1
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 12:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797625412; x=1798230212; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rIqNsBp7YEb1V7zhd9qZm+vXxrfrQqQaW5+p0UqhxM8=;
 b=FHfTmRrK+2ziO+n86f8FNW+tufj5JAduC7i47H8OI4QwbnK7717B1J5NQzyPoXUSZn
 5NBsmJYdubjXKVCaBDVOaDwOuLjhOExmcTyWMOrXt7BnJKgeyyfnMfHTENAr7jQuz8kN
 9ryOPA/xnqgwGaf7OWRnCpjOhjjPZCgsBylJZFHe3RXmOTb0C87twdsSPH7cyfjyIKWj
 yBqmOKPCGcV7t6klnS68dV6c8nDZ1Io2rgYzuLzWITEBGCxUAKQHfWpccPNdJO+8qMGL
 hZyJ1gwJcc/EWZXgrEA6qBtLMLXz94e4cHGbsGYlS3JvmZWZ7NAlMZ4FwmxiIv9HyXQW
 zPow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625412; x=1798230212;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rIqNsBp7YEb1V7zhd9qZm+vXxrfrQqQaW5+p0UqhxM8=;
 b=NEZ/g+Xh9jJOaOAZRVS1PkgsVvmmxOBI+P4Ro2BxYS7FeAikjL8zTc7o7kfcUcDIpW
 V+NYkPdxxy9akrbFgoFxUakIZdPE99WcNLPX7enbHFf5Z0DYTlJI16WKr8My/y2Te49W
 0vhxY30L6DJwYlUlwDlt0GXL6FHqsK6a5WJlDvegkpDI8o4IyMfMdmgobcNdKlVMZPXy
 gWlY9eTVayGXu44RG/h43CrWzFxo1VxMci3wG+i9MTSoyGpmrAseFGtUndVBF43lySjT
 zmUziW6YJ3pElwD+mS3OmlDHSIrOUH9Kpgk96ZAVi+0R4X0x4FzZE9LRP940Di6h242s
 8x9A==
X-Gm-Message-State: AB4q+uGWhWmqJ8087hwTzAjbss2b5qyKb1MtAk0dJG2WVGPoxhgey3zd
 /ATx8SscaP4k1zM1xRGOriuAb8VFedic7oMYigSosD7Mn1+zBnpYqV169MnW9VKUSfw=
X-Gm-Gg: AZFdTZfQECu+wOfZKe8uHF5/7BpJ+7SQwlKFuMXxrx6KNyzGlq/M7BvGkVcW7ByVw3g
 0oec8uaQKfnWBD68TYejTJdBNYbYb66vjm0+WYchRyuWrZ91WDWTcNKKr1SRjyylMYhmO4L9/Kp
 3OHM8Nfd+NIVmlLF5CudUr7czARpuaB6cr6aTc1uERCmsIOHc8DYjFR0INb4duJu/AY5cWNxXpJ
 UPweBZ2QdbuMogyomZ7knzB4IFvBD2S5uoEQYbGgDYAB0YIeHjS8UBrunst58/YQthxstWqb8GK
 TTnfjFIBs8gWa5iISCEeIP2T7PZwSxdFgLBzBAykr5XKIdujbKareM8Li4YmsZh7ZlC2y2M3jsi
 I0KG0EbeDf4TFe9LoYhak4X8NkHCHoXCC8jmFYm6rM81Zucz8mwAWegx6irKdoIhLvA0JdkC9R+
 LquQzOcjfWrMvsrourLjDgcF4NL+HL/78KrIrMvuxN9/YGSW2qKM0XXe+ZRZVn5qUgXmW/rwYfR
 IdHncycU5gwQAA8lPfL5JgcW20mFZBhchZdvFKp/DdJOJXTHBUFdh7lnVhcVC5qOyIWr0QBGb08
 2MZtRzyDQNeXkLqBzZjRZXptYFcP/fImZcp80Wh2lpkTlgqyUl44p7Iik3mvnGyRQrdYwDdXhR2
 e/FQlfjyJkrhd0Ezu9sD5K+L1mbefu2vsQOaXFLkbXGUeN1C5zImemBUomFd2YzAUFOOpKBlHKn
 BW/0KIhYppWvt1mjcuI1XpCqcAk6J7Du3nHvW31vaW5FfaEBs=
X-Received: by 2002:a17:903:1a0f:b0:2f5:33eb:ac2a with SMTP id
 d9443c01a7336-2f548eb9214mr57037975ad.19.1797625411943; 
 Fri, 18 Dec 2026 12:23:31 -0800 (PST)
Received: from lpt10xe10.www.tendawifi.com
 (static-host119-73-121-101.link.net.pk. [119.73.121.101])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a293cbsm100739405ad.16.2026.12.18.12.23.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:23:31 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH v2 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
Date: Sat, 19 Dec 2026 01:22:32 +0500
Message-Id: <20261218202231.563025-3-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
References: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AIA specification Section 4.5.16 defines register target[i]'s
reserved fields as:
1. bits 17:8 in direct delivery mode
2. bit 11 in MSI delivery mode.

Write to target[i] overwrote the reserved bit fields, leading to reading
the reserved fields as 1 instead of spec mandated read-only 0.

Added hardcoded masks to ensure writes to target[i] keep reserved bits set
to 0.

Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183
Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
---
 hw/intc/riscv_aplic.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
index b35dcf2fdd..2f12eb0c3e 100644
--- a/hw/intc/riscv_aplic.c
+++ b/hw/intc/riscv_aplic.c
@@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
             return;
         }
         if (aplic->msimode) {
-            aplic->target[irq] = value;
+            /* bit 11 is reserved when APLIC in msi mode */
+            aplic->target[irq] = value & ~(1ULL << 11);
         } else {
+            /* bits 17:8 are reserved when APLIC in direct mode */
+            value &= ~(0x3FFULL << 8);
             aplic->target[irq] = (value & ~APLIC_TARGET_IPRIO_MASK) |
                                  ((value & aplic->iprio_mask) ?
                                   (value & aplic->iprio_mask) : 1);
-- 
v2: Added fixes tag recommended by Daniel Henrique Barboza
2.34.1


