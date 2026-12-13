Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238AD606A31D
	for <qemu-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 14:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfsd+Jc9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xckuh-0007Nt-NB; Sun, 13 Dec 2026 09:50:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcema-0004AY-OR
 for qemu-riscv@nongnu.org; Sun, 13 Dec 2026 03:18:12 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcemZ-0002AK-0S
 for qemu-riscv@nongnu.org; Sun, 13 Dec 2026 03:18:12 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso1489582c88.1
 for <qemu-riscv@nongnu.org>; Sun, 13 Dec 2026 00:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797149889; x=1797754689; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z67mi6T/Hml6LpeVsQV7N6HqdgIzb03BylgMdWw57T0=;
 b=wfsd+Jc9R4czWVDXx7iNhYbx/ipgIxx6BFk3XP6PyRjs+Fra6lR4pe+Gz2d6SySEoS
 tDgbKrouIwiQJoCUDLomiTCjELubFa1oUwYXNnMeJ2Nc2ERTNDvF5AuSYxbMx7rNQeFE
 YuUNgZfvIkJK1q+o7MEIHQxqKrFSaXGRrYt+S0PNyIlDMG3m4ZxBWNBJevtk6hDvNXo5
 8HDKjYpZmdUnqp2A0/WMFws3x//+zd+95VPOMCEnU5oYcNhKoXiUaZNna2Js2XTnhCk5
 IrfeE2/nVE8yBjlSMWuY1QGAwQs46T4GSD2b93Tz6qvB/NeL/fHycUihYnSxpl0MA81a
 pn/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797149889; x=1797754689;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z67mi6T/Hml6LpeVsQV7N6HqdgIzb03BylgMdWw57T0=;
 b=ASFIJ1q1vUwlb5FSyPwmHBtoXT+XxocOHSs0N9ZzVcM8Rjh8uSlJKav4SZ8zfuKDbi
 pYt1HE5kYYAHqLDahOOE5m3W2+amyHDZNsVKqZ7itBvS0QtHYx6vYAWmjJtTplUZYo6Y
 OXXHNUMIfKY/IVJn12HJ6qUgUANSgbfyZno3luhULWGU47WYexC3qTuFJtO0QYtDgA0v
 pp2oVb1pPjBOWu2B4inYawtmw3RLIKazHP2ob9Z13X3B5zAMqsW1yoU2hNFldLF0820j
 TP0f7tcxixLIMqC0R3L8wbw+oQ7dCOMIz/qWV/SIXn6NTW7UzMCCIf6u5565OAxSCtLP
 RT/A==
X-Forwarded-Encrypted: i=1;
 AL+hErHEm5ru/hiEWB7wR6knuqL5RWW6z+ZEot79rICCap3rt041b2RNyvErkp1TihrJKksUv/+CW7eZ/hJ8@nongnu.org
X-Gm-Message-State: APuU4Z+vhul14ESLCvkxEHudMCJjWYQHjr7nsKD3v4quCk3fpshzGU7T
 I9LWfDoEEMzLIqP5mzByMdaqvHVWYCrM/ZQStD4L7NzZEYg2Cy1ptFGU
X-Gm-Gg: AZFdTZdm6VRXSgQA7s/82uHQnkp02B7+PJDPaYw/1go3cRY/T/zSxx1258VfmAefWWf
 EyUZq2aBNhWj5FvbbdrvtBmYBzHZY0WM/BSSmt7iVg3PjhfDRwAr4kR8lUQSyzpHLaCAeyPP5gO
 gOC4+NdLCR1QfL6FpXQkIUXAEBXs3i+tPcZRY1gn3hxAmyJwyy7hFwFZbCJr7OKs+IWJxdJcvI8
 tAmNqB0ua6BodeZHr5OEJw4sTVNKU5iRpbOYewG/f9I1+6s5+v1SzsZtDwyQYCnAuFGWiiLN0Jc
 IQITZvLtqSGCMduvGUn9ra14XlFHf5IsjIznag7yJM7gDDKwhUuLL3rW/RZAySTLUaYxAHprmpn
 5OpIfLjQIkulAOPyMTZnLdqkEeGGUaYVQUmKUERSt5WfLyVBpGjLaHYC7YZjRLPKp+kTj3FhPrR
 OZmxC4xH6PnsEITGNC6s5quQJJsnVDmc5cysghAiYkOQ0tZyE562uuO5+CJODXgl3zRhJJP0vSn
 rHYtl4n86sli5E+AZAWMva0bGerGcjH4bJwwrVTuoh9VmAv8vysgB6xWPw8yFDvbOipJje9yZV2
 BOCey+mwtdtOlID7T1xkMiEHqly5xupk/v3GbX9RsM21buczX7w=
X-Received: by 2002:a05:7023:e5b:20b0:1b5:1a15:5d18 with SMTP id
 a92af1059eb24-1b62114e4admr3019677c88.14.1797149889498; 
 Sun, 13 Dec 2026 00:18:09 -0800 (PST)
Received: from laptop ([2804:18:588c:aa8a:c53e:3a9c:d4b5:58ed])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62f33632fsm3857362c88.4.2026.12.13.00.18.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 00:18:09 -0800 (PST)
From: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>
To: qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, palmer@dabbelt.com, qemu-riscv@nongnu.org,
 =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?= <daviolimen2007@gmail.com>
Subject: [PATCH 1/2] hw/intc/sifive_plic: Ignore completion when interrupt
 source is disabled
Date: Sun, 13 Dec 2026 05:17:53 -0300
Message-ID: <20261213081755.306813-2-daviolimen2007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213081755.306813-1-daviolimen2007@gmail.com>
References: <20261213081755.306813-1-daviolimen2007@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=daviolimen2007@gmail.com; helo=mail-dl1-x122b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:50:50 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SiFive PLIC model currently accepts interrupt completion writes
even when the corresponding interrupt source is disabled for the target
context. This contradicts the RISC-V PLIC specification, which states on
Chapter 9 (Interrupt Completion):

"If the completion ID does not match an interrupt source that is
currently enabled for the target, the completion is silently ignored"

After this change, the code checks if the interrupt source is enabled
and ignores the completion write if it isn't, following the
specification. This impacts all the machines that use sifive_plic, not
just virt.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5049
Signed-off-by: Davi de Oliveira Mendonça <daviolimen2007@gmail.com>
---
 hw/intc/sifive_plic.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/intc/sifive_plic.c b/hw/intc/sifive_plic.c
index 90f17e6ee7..7c0fc0c856 100644
--- a/hw/intc/sifive_plic.c
+++ b/hw/intc/sifive_plic.c
@@ -245,7 +245,14 @@ static void sifive_plic_write(void *opaque, hwaddr addr, uint64_t value,
             }
         } else if (contextid == 4) {
             if (value < plic->num_sources) {
-                sifive_plic_set_claimed(plic, value, false);
+                /*
+                 * checks if the source (value) is enabled in this
+                 * context and ignores the completion if it is not
+                 */
+                if ((plic->enable[addrid * plic->bitfield_words +
+                    (value >> 5)] >> (value & 31)) & 1) {
+                    sifive_plic_set_claimed(plic, value, false);
+                }
                 sifive_plic_update(plic);
             }
         } else {
-- 
2.56.1


