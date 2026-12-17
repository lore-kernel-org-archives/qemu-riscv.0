Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E45606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 12:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=M1XYh2QZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeB4T-0000va-Nl; Thu, 17 Dec 2026 07:58:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeAqh-0004EO-Mw
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 07:44:43 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeAqg-0008En-29
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 07:44:43 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f53ee71e36so4398315ad.2
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 04:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797511481; x=1798116281; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C4OzLbjyBThcV0F1Ka6MRzEcfqM/Tu2D2/7OXPErVVE=;
 b=M1XYh2QZArjKrjk7UUhz4NcA3+jWe0awOiZwN9JmNnSt9bS2LrlEpmcqWraODaDYsY
 NaQd4Oi2n5cO7/QS5STgGpQTFbLmG2rBPFGYQCxKNvA+cDVRB4AiVo2P6oBEByzPLl1p
 8BpXEsRY5YZfQZEgG5/AHRqkImOcEg4B8QIlHaid76Jl+Ic3GNqls/KLAs/lYsyXJz83
 WXfixj7LbMeZukwH1ur/AOefXwEMoOG7Cd5jzvM8RtgnIp8gaE40NfpeettncfOSSZIB
 rzjfdutkEGLuKBBvgpO6cTOfJt1/AYJW2iuY5MYgolmQi0KRAt9I5z4KRfJqifjrvZld
 e5tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511481; x=1798116281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C4OzLbjyBThcV0F1Ka6MRzEcfqM/Tu2D2/7OXPErVVE=;
 b=RGksy2bAxtRW3DfWPWFYegnsK1pcg7dmhXrRi47sEre5FEQ02+8LBCSXKC7WJHSnLn
 Vr+bmKp1kXuRpbw5PjN9As/VPxvKEBDEd106tQfAqt+2iVNQqxATG0HicbGZ+jPl/wF3
 lUOdf7Xcmq3fKo/5QFGuLILazMReEfvA17DVLKLbdUTi/m4EgX0bkmV9qaXSgfRjbCW2
 7Uz6z+a/FgtG8uwkt+1J3MPJvzVY9zKTO7VE/X010hXsjCaCzcDGA+VBtmvzhysWYWWi
 oqudzY/ux/bYqM2n0FL4G+4POhxqI3hSKWtvWxMuf810AXAkpBoO4KWwXaOvfg+OQozV
 3yqA==
X-Gm-Message-State: AB4q+uEr7WwX17kw4zWMtqNmxhxiFJjDSzhuUku/tH26qYXKsfLf6db+
 nMUTYnfF1wQYbzkghcJ+rKYBFHzyF3xoDHDa2jO1gkx8ihqaVr6yOiNCR0Pw0esmkhk=
X-Gm-Gg: AZFdTZchILQZGjrawPb2ZPCAa7zZ2DzK4lZAE0Dy5+qS2aUaSW5wg6mvM+kTHCLI3J7
 n5R3BBVZoYxGQ2X+bGyw+I1pNFG52INHyjsTA6FW/1ffSkjXatFHHPWCRy5kbsCXjD+fnE7xYUI
 acDgEAlN38vLdc3SJkCPLEfYMX3j7kV9qPo5QYWLKGsa+mQ2ExRAn+ylqpm3o9SR0YbX8FHBecz
 gRsilN/mCc0dcaxIBDY59lK4q8cDcK5oiyIr/ds81Spz7NjcqO3iJaSs6TS5JXByS/ip5zfdYGe
 6EZ/w4CyX3zrTVUILAYklst2jjWwQjm3UtHfwgLXt8xf5fj8Uol3wGdfAdbu7g1TsLwoTi5+OSH
 sziVyzgIninraNo7MqRQotOm/nmWZ/4zbnpu1pqAr9KX9kAdWr3bX7pKsYcruSA+7EGS1UXOEOq
 Z2optGvz1LLQLM4I9R4JM9lfjTvJAiOLBqE2GQ469iuYdszRoTd788AW/flKbtclo9jsNftJ8uO
 6kXLT1HK8cIByLC7iWV9JaXrgFqfU801dMlggSjTRdOa+W0Ucfjw3AoWlQrEIp5969OO4++Y3X+
 DM39h68DWO77Bg53Ex4AWH0pW6w0BVoGj2qrfzR6276lJKLlrCasr8bvIuxrpAEUlB1fRS33G9L
 U52WOenjrp46k1HzmgmZDyb81UXQZdsVgSvpNlymIyJTqIKzovF0jgQrJTA==
X-Received: by 2002:a17:902:ecc2:b0:2f1:70a4:7ce with SMTP id
 d9443c01a7336-2f549263bfbmr18601285ad.48.1797511480696; 
 Thu, 17 Dec 2026 04:44:40 -0800 (PST)
Received: from lpt10xe10.. ([45.249.9.114]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9cad1sm74892255ad.48.2026.12.17.04.44.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:44:40 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH 1/2] hw/intc/riscv_aplic: constrain sourcecfg[i].SM write
 values
Date: Thu, 17 Dec 2026 17:43:50 +0500
Message-Id: <20261217124351.502357-2-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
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
X-Mailman-Approved-At: Thu, 17 Dec 2026 07:58:56 -0500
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

The RISC-V AIA Specification states when sourcecfg.D = 0, sourcecfg.SM
is defined as a 3 bit (2:0) WARL field. SM modes 2 and 3 are reserved
(see Table 7 in AIA Spec).

Updated aplic_write to ignore writing sourcecfg[i].SM when sourcecfg[i].D
is 0 and sourcecfg[i].SM is either 2 or 3. sourcecfg[i].SM falls back to
SM 0 (Inactive). This fallback state was chosen because it is always
supported for field SM.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183
Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
---
 hw/intc/riscv_aplic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
index b29a22a455..b35dcf2fdd 100644
--- a/hw/intc/riscv_aplic.c
+++ b/hw/intc/riscv_aplic.c
@@ -763,6 +763,13 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
             value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_CHILDIDX_MASK);
         } else {
             value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_SM_MASK);
+            /*
+             * Writing reserved SM 2 and 3 when sourcecfg.D = 0 causes
+             * sourcecfg[i].SM to fallback to inactive (SM = 0)
+             */
+            if (value == 2 || value == 3) {
+                value = 0;
+            }
         }
         aplic->sourcecfg[irq] = value;
         if ((aplic->sourcecfg[irq] & APLIC_SOURCECFG_D) ||
-- 
2.34.1


