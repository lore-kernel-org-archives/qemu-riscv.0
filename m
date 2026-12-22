Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0173C606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ltGn+IEq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxiz-000753-9c; Tue, 22 Dec 2026 06:08:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxim-0005w6-UH
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:57 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxij-0003OC-Qu
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:56 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1c00498b961so1073400c88.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937672; x=1798542472; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Si2pfMfpgBOvqESUNuDyEYRkJmxGLBjM1mEzTSI+lek=;
 b=ltGn+IEqnyxezBoGrIXsIjf1OxjjGLkJAOq3IQK23ii6YZOb5i5GkLALJDUBXEApLR
 fh2rmjD8SiPv0eQud4qnHseOyzcuzMTqCZgQK5POjcktojhJhtM+qaQ6aYyAkN2WpaRu
 8A/BVwOnzHgyiKdtShlI7aiy0gWJVdlIst8T7iw0x7ofbeTEjBWn9PYsMcB5pPPdHDMY
 0+uRTbks6gUCe0u/MZUhIZwa24TK9pMI+x6X1c4RNkuA93xg+6FZ4ZVRpZATlg6nFaxf
 KXDae7uKIaeRWRDR3eiyrFfZrlRsC6y/apHnvHrPiKkAikbTLD7HHj6NPxspzZQgghPh
 rJIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937672; x=1798542472;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Si2pfMfpgBOvqESUNuDyEYRkJmxGLBjM1mEzTSI+lek=;
 b=ZRsnG3XfRLtx51d+RDFzTnh+qTcAWYzSDrYpWCeqIYLAsB/kSk2BjPo4TBPaH13Dsq
 xRM4XUkwfXwK4RWhZxhr34VM9njDVbOm8iPi9q2SBE+DdbPPaNKwzZ3CfPRdz5pzOOYS
 95HNugDkH7XjYQ1+dodhDBsv5HS5pP/uEMpe7bkAyItC6HQWbG0houWR7Nynw2pWjiaX
 ykRo55g0HYfl8b7F0T27z/a8BoQg9709CmQrlGPB75agHkeACGNicY1dVVQE/7swb+/i
 0zM7sBdu3Gm5xEPdrJ54npda1fBIxTarWEPUFPc0ZB3KfpyGs22oIHnGDELZMPBQT2EC
 V/vg==
X-Forwarded-Encrypted: i=1;
 AL+hErHJPjaAVA16sa9Rc6bq8SHERKtYVLjTCq5gvlJkhujhUGhqXu446ZZbejopSOvnGLvWmww4dtm/VCTd@nongnu.org
X-Gm-Message-State: AB4q+uHsOLj7HyweTGpkk3Fb1BaRhybd7O2QP6nW3lHzOun607Fz9y+0
 uLiUzSsqVIS/QOrJJA4GrI5t1EAf4zlgRIzP5BnGjkHFEHD/geavc+4tE6ZTHepMb+I=
X-Gm-Gg: AZFdTZc9YY9seHOGUQaogRth85Mem0+WLX1blOloBLfsbedti6uIt4w5KmSnTPiCbjv
 s06rFa7wsApkq1aViXPV2aozOmAbDFMDmL/ry6eKRajBBSzx15IduepQNlIp7PYTsHcmXXXmi2a
 rBR/f0SPNZm84wKUuicwEuJc8L2vzX/UxsqlXwIu3B1BIaQtWVv13V/s8StXtvJda9w+1Uqt1vS
 GcwHme92W6wbPMP6O4MaC5KsKG89KiTa5IRGUY5cqm6oiU512iIuEsL3wVxutjGA93pC3CV3ubY
 MTkiAF+VJWLOELRG+iiYk5IZLDL5NHAsDSO0UY1QyLm0aq+8ovGUGiNcLZluWY50iJrZjinH+G7
 qVsPHOLac5ZIUJB6i/lkmezHESrIszJiKk3ZZcXIBmgJV5UgZ+dtZd7nR/7pVQq+cMgiKkmZ68W
 nhl5Csy+NOETAuS3p/uLTT8J8uw3dUBdmdcCaZ3QqEE8Bw+8vUk/Xn/8fArNgUyJwtWasNgmhzb
 jXzCDu90gp0J46d/sRzi5RTowPX5wxCWEsdTvspHnz+Lig9bv6zfbMIdAwnYF0XXrQduhigs1X4
 v+KJb3/03QLJulLj7cG4sHWJYcFuhzHH2oOZJkLdxwXKJplG3Uy/l/qkfGOVZWBIJ1+SsflRIdL
 dBQ==
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id
 5a478bee46e88-38b2795c505mr2306678eec.31.1797937672005; 
 Tue, 22 Dec 2026 03:07:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:51 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 48/52] accel/tcg: Drop stale assert for vaddr
Date: Tue, 22 Dec 2026 22:01:31 +1100
Message-ID: <20261222110135.3769238-49-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122b.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We no longer support 32-bit hosts.

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index f2844aed50..83a3004530 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -64,11 +64,6 @@
 #endif
 
 
-/* run_on_cpu_data.target_ptr should always be big enough for a
- * vaddr even on 32 bit builds
- */
-QEMU_BUILD_BUG_ON(sizeof(vaddr) > sizeof(run_on_cpu_data));
-
 static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
 {
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
-- 
2.53.0


