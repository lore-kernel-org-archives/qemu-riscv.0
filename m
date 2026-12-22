Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFC606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rUmL2iSL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxjD-00007A-5g; Tue, 22 Dec 2026 06:08:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiw-0006mo-CW
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:08:06 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxit-000558-Uj
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:08:06 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1073257eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937682; x=1798542482; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LjbLmVnYubIG1EgdGv9A0lywz+wte8qzqkM8r1O9Ob8=;
 b=rUmL2iSLPXncD77vEHt21LS7dPwxyEiF0nBpM64Qrj3cBMpmTmpu4avQdDGoo1Tjv/
 EeWuA20jPgB6MdKiO7+2PU+6LorrAL6FzNJQhdRNPxXIuB0BnguynzgJtCN+fLYbux0f
 XrtPXEucdbedm626RLhVPXB9tqPXYEWzuiMI7JP27rhumy1vjzJgQq6z4oY4WuXVdkFY
 3hLkx2KUJg4ARH8pXUjMbrPY7wTESAZXSEO+WyNdW2i0ZOz2qWpOzwXy6pZOPgIKmguG
 IHosHnuqUTVvf9oc+nUUBeJIr4GhkBM7X+y1Wqe3we+WRLKNs1nSzCtHYUeWfK+Jqxza
 zrjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937682; x=1798542482;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LjbLmVnYubIG1EgdGv9A0lywz+wte8qzqkM8r1O9Ob8=;
 b=UjtDglbwEKpFQeDy65j4U2iq3WdsFvrGN1XNdaMJGbIcNe8IKqr5AKpUSs+J+T1s15
 pa61qy0bImQHMHSO2PK6JczamMXI3MFT/0YpdTLjnZ78oW5E8hoBfG2vbYW2iUBDgiMs
 9G8R90blrx2vkQS2dIgo7P5vLvWTxdM1neXepmN0fd5Bp62ps9L3fkQwcZMBemDoctDN
 NknA61V763fyTJo4vfP/RAv8LVhj7vkomimouxEOWgW8/lzmz7fmezTTmd/Ihpf5slro
 7hvSZvoOGmRjZ5pzw4T8F/K6P/ACGqHtD22P/Q6hlwppP5959VJFhMNq7NoxXLMFk7vF
 dQBA==
X-Forwarded-Encrypted: i=1;
 AL+hErFoaQGLC4jjF0a1VYkezOevXJUpSHkXhr0y1X4tsFcAp/Y9n7TXmol/WlJ7L2kOPmE961C5qnrAPOQx@nongnu.org
X-Gm-Message-State: AB4q+uEvyvI0xf+fjEMixA9KUaTGBbM1Qoupz3tSx+iV5Mkkxb8RSlE3
 3XfB01SFs0Pnud/f/8zKZOWmgXXal5LlmY74x4lbnkVT9bchh11jdU8mkJRj04N+etA=
X-Gm-Gg: AZFdTZeNvnnGjEfkgTKT6uwurxKpiDkWKgIY/HnMFsTr7l7RttkLjf5HTmQUVixfc2H
 Yq1s7VNlEJY0OAiW6j6j27dpYvfaMl+zuhyJ0JlTd/TYONv13kV5YYM4351HajQ2is1oI6h/6wG
 dNHEh8JmrKVu6KsKeUHgPNAyxuZ5ECmTyL9FO4sYhauNNLaAQkpi3Xlci4cEL5c4LAHoLbL+Sm9
 mQ9NgbnruAwH5DOUIaWNS1E+kDiRmzdodrubX4QG3o9hoQCTa++UR7FMRLiLSID+PhB89ACKY8T
 kuA3uDAuXbFsWJF6tGNW4mnPD0ChN+33nUP/jS4FaodA2Kv2NFQPdGHacFhv2SE7wg+UmBybb9w
 776okTK83RO9uuV8oQNOjCIwOdzGBsf3rdGG/+Nz7fbElIKu6865yLQr7BpTkLGGV03Y6EMcv6g
 cdSZuvXj8awph7K9q7oag60IqvV2ktn4ZU/h28OxOHjJM+wGnIdN+0SWAQNqccp4Tp2QK5Thitt
 s7bejbh3nIcLIEEKhtbF9yb9K1fiUILP+qwHcNDAEQvmi1P8exrQpsUG7om5TbhBz9GzVAfINwc
 o0yv6KmBBfGpWyBZAN1hehf1iL/QNcYKTQKENao2uzzsV6qbibEcZWQ=
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id
 5a478bee46e88-38b2787b7edmr2254933eec.9.1797937682353; 
 Tue, 22 Dec 2026 03:08:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:08:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 51/52] system: Use tlb_flush_range_by_mmuidx in
 cpu_watchpoint_insert
Date: Tue, 22 Dec 2026 22:01:34 +1100
Message-ID: <20261222110135.3769238-52-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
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

Update to newer tlb_flush api and flush exactly what is required,
not single-page vs everything.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 system/watchpoint.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/system/watchpoint.c b/system/watchpoint.c
index 70a134b9cb..c7f5d127ce 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -29,7 +29,6 @@ CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 {
     CPUBreakpoint *wp;
     vaddr last = addr + len - 1;
-    vaddr in_page;
 
     assert(len != 0);
     assert(last >= addr);
@@ -46,12 +45,8 @@ CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 
     interval_tree_insert(&wp->itree, &cpu->watchpoints);
 
-    in_page = -(addr | TARGET_PAGE_MASK);
-    if (len <= in_page) {
-        tlb_flush_page(cpu, addr);
-    } else {
-        tlb_flush(cpu);
-    }
+    tlb_flush_range_by_mmuidx(cpu, addr, last, ALL_MMUIDX_BITS,
+                              target_long_bits());
     return wp;
 }
 
-- 
2.53.0


