Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14A6606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JwgHuDNr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfZ-0007ag-Cj; Tue, 22 Dec 2026 06:04:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf3-0005U9-Fd
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:13 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf0-0001zh-G8
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:05 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38aa42d64daso1179736eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937440; x=1798542240; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UpO1S1uW6cn9QhtW7dtdyt1C3WnM0NrO7TFsC6+mHaM=;
 b=JwgHuDNrI3GjogKkt+tAaNPTx2MOTH9IYzc4HyGalHTSvIYxBmxJxKzOCB14ANxykw
 xa3GW1ydSvpELIMxXYPLLW80mtVvml2v7mK7KL/J401FrheNgHgZV1unV6edbx/63DYY
 m5xA+C19nm/W0jstU2hsAhZp57vVIPHbfdZcQuk7HvxSmX+rgYGS9OtRb1rdv/lFNHsQ
 PXZYzp4T+00YHblxUXzzdDsH4ZUZ8AkmWt3b2bG4E/eNA8fhK+aI0bdcyxZck57E3Gv6
 ChoHjvqZzg1b8ySc/CwQQmK540iaCl9WZq4CZrPclTnMchCrPUA6NjmIA8ItioKhcLaB
 JJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937440; x=1798542240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UpO1S1uW6cn9QhtW7dtdyt1C3WnM0NrO7TFsC6+mHaM=;
 b=OFIoKuzVEtBZ+DFDv8h04QHt9apdEzdwE82l90j+OqnMYj/WHAcxmNHZNxTKmLCJZm
 DtDSIA/6E/qR5vR4Sdl8U2ULumeVYtmSX1OV3yDBrUYKAwsPLLUX39yb3QDjkX4LhKNt
 bOfr8I+hZlWcIbBiA2SOYRKpugWZ1wHBUeI6hEmgvTLFILjdbYnZL9rqAlZCod4NoyCR
 5q7E0KSHaZ2MqT+kbBga625G3+LVXayrplo+Ki7CwwKWvJsRhcSGJRNiTNWQ+nxUaL1R
 y95/Og4YZenNbD6ZDtcNZa3OZ2K+pobCDYHiw3X93Hv7FAO+tsUndDMZtFbkWRe4IMNr
 SdHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHwxeODpP7AQQUoYsWKrE96JUc9HvIAE+cQTLpUF1VdjBR/vTQAteYbmHtsSxFPTM8JQZDloipvT0jB@nongnu.org
X-Gm-Message-State: AB4q+uFlHCNfYjOFtSeSAHL8nb3jGKxeT3HgrEb1poZUQlgFpuWQFtKq
 xpn+ty12Ewh1B52/faNLz3pjISKteGzT+0t71eEf+VJg3a/HJLrizLea0bbmQEZTWxQ=
X-Gm-Gg: AZFdTZfCUWWUXTeV99y4RyxLc9NBNMATNKDTfSiDOWUKxj2KNZUn8LvM8m1aq5Lgc6y
 7JjSDndvnaY7TOJ8rFSQXEqWDFAHphcOYit/GNgxV86q5WGtLtU0D97cjnOj59wiVyvtjaasMLa
 Y3QrS4OtS81qSFURsJyni3T79zYWOw+Fv9nF2awOFLh+ZK5hRgNNr0JtwW7Xi17FPsdBjaUs3iz
 af5sSuCQymkS8Ejl7/e7BjGQYcW8h4h0+PAL6TmMwEXKaTgOLv6XmCRVjOm0EMuqzzssOuWQY9/
 p26MeeZdc+8eIP2vB0b0fJjIXdeif1aZarugfcZ4yEayJCG96E/HJTm2URyluMqzcWMDkVn0/nB
 YfPPDu4IYGRGrVmjkvQfunjhfJQ4QagcZnuBtdcfiDIyHUlkAfdY92H0bj221u2A+e14OyuCfcW
 lSR/5zmxy5xfn2QbQFKltKzJx1h4Tfp8ifqmCCIjMLyw0WGCP9gxipbzCn6blg3aG5Pd34LjnLr
 EYTVeR2m+04VF8CPF2qPRJxeb8CgE8hbxmruL0tew0qQLhz55pMB39jB8AAEBlpoLO+Nc1fpSJf
 O+F9EKOKLKebccswPvSd6YGtljTxy3QQSy9BLppL6chM/eEEdeAFTwY=
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38b27837dc3mr2577934eec.27.1797937439901; 
 Tue, 22 Dec 2026 03:03:59 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:59 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 35/52] target/s390x: Use CPUBreakpoint arg in
 breakpoint_handler
Date: Tue, 22 Dec 2026 22:01:18 +1100
Message-ID: <20261222110135.3769238-36-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We no longer need to test for BP_CPU.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/s390x/tcg/debug.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/s390x/tcg/debug.c b/target/s390x/tcg/debug.c
index 58d9cc6e79..f89d4566a1 100644
--- a/target/s390x/tcg/debug.c
+++ b/target/s390x/tcg/debug.c
@@ -52,9 +52,9 @@ void s390_cpu_recompute_watchpoints(CPUState *cs)
 void s390x_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     CPUS390XState *env = cpu_env(cs);
-    CPUBreakpoint *wp_hit = cs->watchpoint_hit;
 
-    if (wp_hit && wp_hit->flags & BP_CPU) {
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
         /*
          * FIXME: When the storage-alteration-space control bit is set,
          * the exception should only be triggered if the memory access
-- 
2.53.0


