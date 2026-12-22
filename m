Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA18606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=neocxeU0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxe6-0003Qa-J9; Tue, 22 Dec 2026 06:03:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxds-0002iy-GV
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:52 -0500
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0007y5-BH
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:52 -0500
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1bd2ee5cfbdso1212689c88.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937355; x=1798542155; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2LX9ZIAjaR8GVgrUYw5np6Auhj4roOt6chqEcx8z8xI=;
 b=neocxeU0fYEWtAMJzfC3gJnl0kmAOBNaDou7aa/CHqYGiHrQ/Z63mcts/omax1cFC6
 X7SvDD8pzD7Eeg/bWy7deL8b2WBWrFI/RXb1+bk7j7aoOyd2bobvFvra3EoaV9ImIzkb
 cCOr292LYl98gAmtFHou6hY0uyg8y1TDDyKGwEQ6rqsczuXnyMlxMbzMkoe5u650E/8K
 uKj8L6MiLykPWUhl4BbtM4KGutEqZM71PPb5u5Gqx1uNZ8NlQN4EJ+o3LWnt0VKwYmEJ
 3dt2zjQeLY44nDSlfpZFROTdd+Z8WKp0//bIPKx77WWY/C4ztnh5OvMrj1VGnQfveM9T
 7skQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937355; x=1798542155;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2LX9ZIAjaR8GVgrUYw5np6Auhj4roOt6chqEcx8z8xI=;
 b=OassWfblFrMu8zGfy+5R3mTsppH5GDJAgubKgAzia+/qIbfQtqgRVUfWQEN49s4ut6
 LoCXEjtdu16VJ9BLWloOvBoc7ztBxn70fLXKd/Iiy8SAyyHBZNqHkkbiequysGEq++ej
 DtLdr8jg4v4Nv2ptwZtTBTL6jn3rauxAxnDAX9pff/PBrs/TZF1PP1o4Psn4M1Zc8VwS
 or2KiDMwIGBJwQi6Bi87vP1/XIchgkPiNGlmqcMXQoS9L1CBXEoLSikrYhRNF0hXbXub
 fXkKnqNIBa0WQhWfPlFbqjL0h8L6B31Ucwj+KrrWUmeZX5hSNtSeufMSzLzUkBD8cU1J
 BiYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzxFlRuztuXfeJmhg1+LsLWcu7c088m+8oTIE3y1Z3/kYYZ+kWTKZf3xXTQXOs1l0Ni05AYETAyjxi@nongnu.org
X-Gm-Message-State: AB4q+uE0wWFqBOqXUphUH01ZtgnxAjpZSGttKn/AePZW3N9cSao89siN
 r5viKoo/hSmEt4HMq/qfPM5kNviN+VXF85Z5xS2WJXQm007u6iUf7rP3afh5BUQqwW0=
X-Gm-Gg: AZFdTZeBo2aIVcsHHIxw0Pv1G3pP/+zKIWUg1NzKjtIbtX5xW39VWasRegWxpEdCwMv
 LSv/Kx1bGdv5JxSldfUKG6b1+lZlkkKjmA+RTXoMy7o8bCdAvkZUN4RC/R6hEuWcl6yBNN56mxe
 XKXVu2crka0OJHQcfDBtJTshQ+H7oLFNSH6fi1wh46CiF+bSMMQBPUqyIiL6vcjeaJSV5p0dRX1
 W+F+/OoeG53rm/h2a/LUOyn+d64Duj7JprPqyIU+JbA4RCClJ9B9UwTndnHWa+7Qd+WnDQHXPmt
 QLazVNmYLR5+orQ8+o8799U4dZO6gI5tNNqz5KVVwmnV7gXX+DkYDPkz7L4eypxvHkEWgAFjRB7
 JjzZbG/TGeBw01T5m+thq2zKxNa8SLdVn48kUBguxpcIhDUvooHtdzNLDMujV8VW6TtQRu4yr75
 25JyHGq39GFSrr3sFE70CAK4V1YGVWplviVukwEXOk2a8xenjjKYBLXCOlUfj2uzgrnvPM7USvJ
 18I4R8e8pd0tBJ2MKbHEdvpzCquyJZgHQas+m+A/03b1YXG0jvyikWREs/MIqlAVSkpSKXPmDNK
 jWRnj13F3+k8iLu/f457aaDRF+IcTPz8q5udXyXgyUuOiD7QLcQDHqrDNpmPqeq8KepS5QxXj57
 Q
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id
 5a478bee46e88-38b2790fdcemr2421389eec.16.1797937354597; 
 Tue, 22 Dec 2026 03:02:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 13/52] target/riscv: Use bp argument in
 riscv_cpu_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:56 +1100
Message-ID: <20261222110135.3769238-14-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122e.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

Use the ID of the breakpoint instead of a loop over all.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 44 ++++++----------------------------------
 1 file changed, 6 insertions(+), 38 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index c8959a6389..501aad0f15 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1040,48 +1040,16 @@ void riscv_cpu_debug_excp_handler(CPUState *cs)
     }
 }
 
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *ignore)
+bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
-    CPUBreakpoint *bp;
-    target_ulong ctrl;
-    target_ulong pc;
-    int trigger_type;
-    int i;
+    int i = bp->id;
+    trigger_type_t trigger_type = get_trigger_type(env, i);
 
-    QTAILQ_FOREACH(bp, &cs->breakpoints, entry) {
-        for (i = 0; i < env->num_triggers; i++) {
-            trigger_type = get_trigger_type(env, i);
-
-            if (!trigger_common_match(env, trigger_type, i)) {
-                continue;
-            }
-
-            switch (trigger_type) {
-            case TRIGGER_TYPE_AD_MATCH:
-                ctrl = env->tdata1[i];
-                pc = env->tdata2[i];
-
-                if ((ctrl & TYPE2_EXEC) && (bp->pc == pc)) {
-                    env->badaddr = pc;
-                    return true;
-                }
-                break;
-            case TRIGGER_TYPE_AD_MATCH6:
-                ctrl = env->tdata1[i];
-                pc = env->tdata2[i];
-
-                if ((ctrl & TYPE6_EXEC) && (bp->pc == pc)) {
-                    env->badaddr = pc;
-                    return true;
-                }
-                break;
-            default:
-                /* other trigger types are not supported or irrelevant */
-                break;
-            }
-        }
+    if (trigger_common_match(env, trigger_type, i)) {
+        env->badaddr = env->tdata2[i];
+        return true;
     }
 
     return false;
-- 
2.53.0


