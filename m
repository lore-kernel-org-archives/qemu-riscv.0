Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040C2606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ycfJfv44
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxet-00051V-DO; Tue, 22 Dec 2026 06:03:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeI-0004Dt-O2
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:19 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeH-0001ll-3T
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:18 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386bd881d39so1329216eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937396; x=1798542196; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ly//GgsZBF0Z909+aurgZJG6htWMxeLNbMajBHfYGxE=;
 b=ycfJfv44OWYxd1P8z2elJWi+6Z4kY1+qcbSnnqdvh9mUOrSLrtQo32bBv+e8UooBrw
 qrW1rAb3jdePmvNXyOUL7ruz00u3GboN/vopXPEbmcVVRVY2J55vRHPsvbC7ynx80hSe
 YGU0jIogJiArY8awzwR5qbBdv6TbGNhkH75f27jQ3KQQlO8EPeMj9GruF3y3Pqq803Ws
 H/+zK0xTkxNr2DHMHHWAGWaSjrDgKaabzn/MDMfRvOcOo3HslzlgHwfHy5ajlX+TNKes
 dAwN+U0KzS9RNEuzUuNRAjzcHb1sUv9aMYhof+U6XgMv7eyHy4WYzqSXvLk3kz2bB+df
 cXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937396; x=1798542196;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ly//GgsZBF0Z909+aurgZJG6htWMxeLNbMajBHfYGxE=;
 b=IACw13f0wM07Q38txCcie0PIHOsSfVYNblITqWr2mcpRQ8ddY2z0tkjZXmmZQK3h5Q
 DFTl19TdeOC83ki0FX9BUYZrc6csmjoHmcpiYRQ8Z9uh+H27cRMGWpr0U/F9yjTGjeJz
 f7PltK8xAW4OAHDTUky83XndKmBKL3KXTWhee/ZDyUkN/ILGnjyy5jqHZWhaRPGKowlD
 P9x5D37Xiwwg0Jha1q8RO2ZvCPn1BvvyA1+oA+fZQJ4v0qmuJh5mFrnKBXPZ6Q6xfcS3
 SFDGfBqEjMgWKxcVRd06laJF378uR+7MKV3lxMvTyf3UGAojFVr52l2o7+0kfZ2A1SID
 J3Tw==
X-Forwarded-Encrypted: i=1;
 AL+hErH4xX+fH1wetBN1qQrbmfFZ+rVLXC0r3DbOEDshS5+cl+k2QdM06gEby0e2n2hdkwTx62cLXzm/e8Pb@nongnu.org
X-Gm-Message-State: AB4q+uF6aMCL3EPjU253z/VXQS0JnDSBFpj3vscoA95DHx17/11tB83Z
 PpVf+DxwLUH5JpLpIQwr/e+D5oaEZdtWlMtN+ltvG//t6MGXfWuTv45iv8YZtsuFrNY=
X-Gm-Gg: AZFdTZffZznegl2lAccp0qCHuTVCp27hQNG70WS/qJX+p4AIs60juqBQcTPAnQSmetX
 h3P9MRsEfw4U8p7HeLAtGLavkDvh0s/cpS1BYscs9qVWD9W+qtPCL/R5hQcCHCHli/IO+XmF6Ar
 LCLUr0lKjcBjMv8zl5oPG96nP5rQPvKA48gAEGPfLhDIyHCUm5zXjnDs0fZuK6GJM+GQVYgErZO
 7C8mx5nFznmUpiLWTWzQt4fmnON9rtOv8K7rAKHpcLW2fP60FS1mT1nDqFMXuxyDsjRrWXCybgM
 3T2PZxBgDQSb3HOsy/jqhcUn1qNs0Wk5vCndVwinsG+b0Yu1jVnW4+ydtHe+IteTo19B/kREvCb
 EFkKqwXgrj2rcFcHQxt84o8vDpL1duPZO2J7/uBIpNww6Pyl0tSIaEHxsmv9yVC7hn5KSkH8Diy
 apqrukzuN0nfgNEGhQ8UWXFtDr2sqqJddcj1fu/atz9Tk0FV3n5NgriJ+au0WwvfdJL66YyOB6F
 nfCn+LbzENfNSxfigbUfkpFIlo7SdElqmGFNvO0f6ZdQFFTuTyYa313vCKf/lQNfHdyaF8iW9k4
 B3rYcd8YlB0sI8y3AG/DdlmyqyG1yeo+dMe6E6iVYqdlXTYy12d+uNU=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id
 5a478bee46e88-38b27918350mr2268139eec.30.1797937395454; 
 Tue, 22 Dec 2026 03:03:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 23/52] system: Validate flags in cpu_watchpoint_insert
Date: Tue, 22 Dec 2026 22:01:06 +1100
Message-ID: <20261222110135.3769238-24-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Flags must watch reads, writes, or both.
Flags must specify GDB or CPU but not both.
Flags must not contain extraneous bits.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 system/watchpoint.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/system/watchpoint.c b/system/watchpoint.c
index 74d634f25a..d865ce078f 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -33,6 +33,9 @@ CPUWatchpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 
     assert(len != 0);
     assert(last >= addr);
+    assert(flags & BP_MEM_ACCESS);
+    assert(ctpop32(flags & BP_ANY) == 1);
+    assert(!(flags & ~(BP_ANY | BP_MEM_ACCESS | BP_STOP_BEFORE_ACCESS)));
 
     wp = g_new0(CPUWatchpoint, 1);
 
-- 
2.53.0


