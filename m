Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB19606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hBM/8Zg/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxiv-0006eN-1F; Tue, 22 Dec 2026 06:08:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxid-0005fv-Tt
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:49 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxic-0001vr-5Z
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:47 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1331953eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937665; x=1798542465; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hABGq+MTUQ1BnRvNym2Wh3UIaZgPtl+7qXr4BfbvMu8=;
 b=hBM/8Zg/nwEYtlgXcc9YTFcduCLk7APx6GWLCZFLOK9hfpuKsvXJc/NzwevHiDi/e/
 EWVVmhEPwg+q/spt0/iCCU5v6OrQyhSAV7nw45Ar22M38CzG8QaVzOnCgLn4iRaRnuiA
 PnF/fax+x44VPUKXkepsTchEKw7hccaOqQisPnOpc7TbGSy21bmgFfSonI8eMBUdvddI
 3D3nuCSOy8fjEHgzCHeYsMEnYQM9IaKIKxvOZzCozmRWl0plZBPjkykpX1wUEBMR3ARo
 +xcAgHkl2rxGVoP6CLLAdh35rxHrPJUYyW7E/KFwgiH6OhTFYSKS8niK4vTghg3zRhl8
 nJUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937665; x=1798542465;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hABGq+MTUQ1BnRvNym2Wh3UIaZgPtl+7qXr4BfbvMu8=;
 b=LG/WKj6jiVI3rTAYAxbOFa42hHjuAewi1eFGrOmy1WG3+Pw8PUr7FcckXGW/Nf0jLL
 78a4ikxkSXbaEx9MigCsyiFpnBDnn98tHaLcLzb5yNP+sl49CZ74Z7oHzS5EDRsp4ef/
 7/a5KM9EldZmYjBziVYeUeTtkxJapSpjJ96RVJfA+N95+DeVNP01qbUZwdF136M7e1fL
 em/Z1/jChoThhFV6/ucpZL+LBc9RTAvI4BUejlT2A51cOvpcx3ujtOQBrKoMg7Jdzdim
 9BOrx8gwYxLxKj5LE3WldmvGE+bxo53ZF4u9PSJOtlYeEVUfRn8F7KRb6dgwpCDbKbFn
 XNIw==
X-Forwarded-Encrypted: i=1;
 AL+hErFLbq1Wl5s2AEK+j3/IYIfYUtmemB21I2QSxy3qf/ZKHYa2f8d3QVou7ifwCzVgYx7w6wxZUqrz9sWg@nongnu.org
X-Gm-Message-State: AB4q+uGzosRIjbWdXR7zCoBaaCPlXbB0dGNuIh4zuXDsZN/v6K0fttt5
 wvldhn2zZony1V5xWEbc+WF3esb32dYZFdUKhXa2nqvmc7pPccY1yGpk/xQHsBTo3C4=
X-Gm-Gg: AZFdTZd3GKNtrrcoSpxSo3AAd7jxNmOtPgTX76YNbIOVXoMKbRV8ntIREH2CEfztWK/
 iiEqic2P414ENLYZZa14xKgvo3gIq0mx/nj1x3GhoNcOg6FKDbkAgXX9IF1cCRVWJ5KYrPZGv40
 e4C01d1qik6LoCesLvAaBrJfT2k/3Rkil6zpjbsEYQw+noQtw6b6oLgMLq9cTw1QdX+s26grcBX
 CQA3j2rResqlj/dslcRjWDBxbyoEFJiUxvsq43Cubfy6cth839znVMzD/3gAs0+2PWQuOHPDLYa
 C59On6OuAXwxv9UJjNvFiQD2QhNz3gYqxuMiNKQZR/OTTtHmkaxmjdu70lLLzoy2P/j6wM3th6k
 nfLOFbU4xPy3MrKTu6Lfo1/VwX/zx9YUu00MDRMCtnotn21449m2dXGfOP+jdQuS/LH+42MEyBZ
 kWvKMj/BFC86C+C1hZOACCISkvrirhGk95zBcXrerj45nwx2L5x8+7UJmRbxe1y3zz+1P8myV8b
 h5gfAs6J18Q/CAtABrro9Y6TXHDoNgbglIk6uuUndA6Ou2hl7rNz1UndERlTqoOfpYSgIa+VA1n
 7CrNCelnmMftaIbmHlmA5eQ5JQhPahJrjvV+vezSMTchJdslSKDpTHgI
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id
 5a478bee46e88-38b145b4e78mr2671419eec.0.1797937664425; 
 Tue, 22 Dec 2026 03:07:44 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:44 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoshkevich <iii@linux.ibm.com>
Subject: [PATCH v4 46/52] accel/tcg: Remove TCGCPUOps.adjust_watchpoint_address
Date: Tue, 22 Dec 2026 22:01:29 +1100
Message-ID: <20261222110135.3769238-47-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/cpu-ops.h | 5 -----
 include/hw/core/cpu.h       | 2 --
 accel/tcg/watchpoint.c      | 6 ------
 3 files changed, 13 deletions(-)

diff --git a/include/accel/tcg/cpu-ops.h b/include/accel/tcg/cpu-ops.h
index ef46923ef3..c20c5554b9 100644
--- a/include/accel/tcg/cpu-ops.h
+++ b/include/accel/tcg/cpu-ops.h
@@ -253,11 +253,6 @@ struct TCGCPUOps {
                                            MMUAccessType access_type,
                                            int mmu_idx, uintptr_t retaddr);
 
-    /**
-     * @adjust_watchpoint_address: hack for cpu_check_watchpoint (used by ARM)
-     */
-    vaddr (*adjust_watchpoint_address)(CPUState *cpu, vaddr addr, int len);
-
     /**
      * @debug_check_watchpoint: return true if the architectural
      * watchpoint whose address has matched should really fire.
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 7763bab6aa..a12f1f4cdb 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -143,8 +143,6 @@ struct SemihostingCPUOps;
  * to GDB. The returned value is expected to be a simple constant string:
  * the caller will not g_free() it.
  * @disas_set_info: Setup architecture specific components of disassembly info
- * @adjust_watchpoint_address: Perform a target-specific adjustment to an
- * address before attempting to match it against watchpoints.
  * @deprecation_note: If this CPUClass is deprecated, this field provides
  *                    related information.
  * @max_as: Maximum valid index used to refer to the address spaces supported by
diff --git a/accel/tcg/watchpoint.c b/accel/tcg/watchpoint.c
index f96ffc018d..b8a49b7567 100644
--- a/accel/tcg/watchpoint.c
+++ b/accel/tcg/watchpoint.c
@@ -68,12 +68,6 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
         return;
     }
 
-    if (cpu->cc->tcg_ops->adjust_watchpoint_address) {
-        /* this is currently used only by ARM BE32 */
-        addr = cpu->cc->tcg_ops->adjust_watchpoint_address(cpu, addr, len);
-        last = addr + len - 1;
-    }
-
     assert((flags & ~BP_MEM_ACCESS) == 0);
 
     for (n = interval_tree_iter_first(&cpu->watchpoints, addr, last); n;
-- 
2.53.0


