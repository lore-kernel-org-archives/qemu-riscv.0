Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48479606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K7gGutra
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxe4-0003JZ-GK; Tue, 22 Dec 2026 06:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxe0-00034z-HJ
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:00 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdv-0000yX-PL
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:00 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1590864eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937374; x=1798542174; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nyVgjvol3tiVwFvxfwOi6978RJ3mx+6hAFQXDSxWZKk=;
 b=K7gGutrajyoO5y9fQYueTVv0prTE3+CtICb1KLj/dFAqw4xWimFaEB5wO58R2Dfer8
 b9xEPWO0Py+NIYSZcPqSNN4fZ0ymOaIIcrtshjrq8u6vIGAsaALZOyP6kTSCqLJ4wp8S
 SdJQhNESbz+Lej1NsLNdHYbXfJvudGRY89lmid03yeTJP6+dm8wziecGvEFsgLgJdHgr
 oTyJh3+i2IFDtMKSWBWf0ZzB4jwp/f3VfZzJXyuL0+MGyxwgZ7K3yTXlM9xHY68zbgmE
 33RByPsyhe0cnFscMxSpKSvVD41L6+5BOL9DHvWslR6VgC2Ap0LgayLKcyPxov2FNylj
 B2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937374; x=1798542174;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nyVgjvol3tiVwFvxfwOi6978RJ3mx+6hAFQXDSxWZKk=;
 b=Z861JB++yVCTE0JrcadJB8EO95Zb9RWxF1ttoGFBdcStwi6mH1Jep3KBNx4Plivx67
 TDjHXmaGbm6+MoxriJipG+AiXa0u9J1FkoGUycGqSI08ZtWURIZE0lHc/fF9G843HHck
 BCcFTE/dc/msEhw6HKtL/EgAwHG+4IULJRVMtOAoUk08VVVcR5SpbGJeovUKSnCNRvKr
 5ZAj3JZUPvPf1iH4u0HaNQpkht91gPCJBII9edHRw3mNnahGTu/J3ShADzUqYikY1oRQ
 bbklWFnAJ6g5EgamqZgd0etVmsEYcE1PjMoN3hhNEgjanrKcLr1MdPYYD8n/IYp2HcMU
 4+CQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGM6Hl2/Rx8b3xhl8dD8xGbDHBrz+nqMIuH7SJNUlHBCrxh+UrR1NgpfYdpDn4ub3oZ0fW3DSPYVpE5@nongnu.org
X-Gm-Message-State: AB4q+uHWmvTcL/cO99o7CnS+mH912+CQlZ2+lIojG0RmDoQOa1obaG2w
 beiMXe6gF3fJkEVE1W3iwm1AOonR2EULLfamZdy8Ldo+jz1Nq1Is94B78S60B258C0s=
X-Gm-Gg: AZFdTZfCNeqf1ar/j64+9soVgWCsZalS/+JO/D0yaqZGOlpjywfCAk/PiD4+HFlyMYh
 FZYVg2Tjcz9uptF3F1U1A5wf+ADTcr5O1/qbGK+MDlUc3Rsg19Rtog78ZzWiVD2R8ewUwM473cy
 4xTM9M9AN4rUyamwpCi4B6xbCuxbo/2fYaORJU9Q6eMW96VSpAPUq5ykLUKkyzpJO4CPmalcG0h
 R7ZSS0RT2KOIUeNZcEaNLbBkrkqtBRlT4IjvXP7qJsgpzPnz+fzv1759lUODamyriUI6feVXExV
 dMRR1H/+Ol7rDb96cWKLnJIPty2GstRShqVufAoxuWnV6tXuNnyvL8abSQMQrKvtzGu3364SeYX
 ynNWwmlECQ2VqXnWdctwjrOp9Mv3EJARD/eCj2lg9qvXAcO8apYsdo6MF8isPzvoqO0xMekCUCb
 vkXWIOzYoBtm2iApp4W50mcbaeUeZdgF45cDD/v6nWRw1l90jm5l1MjAR12nfhxtVfrbks2OFfk
 ukrOE7Z7PefPK44uwzY1sPKODnz9FO8YCKvKnliyaJODSNTvTL7X/F2A9dFc9cg5E0TlGdd5vcm
 AX+Z93LUxXucY7PLV7pNj8TCDAj/vAu7pX2EunX+V8G5lnarX5ac48Y=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2183674eec.26.1797937373983; 
 Tue, 22 Dec 2026 03:02:53 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:53 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 18/52] gdbstub: Report actual watchpoint trigger address
Date: Tue, 22 Dec 2026 22:01:01 +1100
Message-ID: <20261222110135.3769238-19-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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

While gdb doesn't care either way, it seems more correct to
report the address of the watchpoint hit, rather than the
beginning of the watchpoint region.

Adjust all virtualization hosts which construct a dummy
CPUWatchpoint structure.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 gdbstub/system.c       | 4 ++--
 target/arm/hvf/hvf.c   | 1 +
 target/arm/kvm.c       | 1 +
 target/i386/kvm/kvm.c  | 4 ++--
 target/ppc/kvm.c       | 4 ++--
 target/s390x/kvm/kvm.c | 2 +-
 6 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/gdbstub/system.c b/gdbstub/system.c
index 15484dee0b..d122fc4450 100644
--- a/gdbstub/system.c
+++ b/gdbstub/system.c
@@ -166,10 +166,10 @@ static void gdb_vm_state_change(void *opaque, bool running, RunState state)
             }
             trace_gdbstub_hit_watchpoint(type,
                                          gdb_get_cpu_index(cpu),
-                                         cpu->watchpoint_hit->vaddr);
+                                         cpu->watchpoint_hit->hitaddr);
             g_string_printf(buf, "T%02xthread:%s;%swatch:%" VADDR_PRIx ";",
                             GDB_SIGNAL_TRAP, tid->str, type,
-                            cpu->watchpoint_hit->vaddr);
+                            cpu->watchpoint_hit->hitaddr);
             cpu->watchpoint_hit = NULL;
             goto send_packet;
         } else {
diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index 4334ff866d..1827fd904d 100644
--- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -2397,6 +2397,7 @@ static int hvf_handle_exception(CPUState *cpu, hv_vcpu_exit_exception_t *excp)
         if (!wp) {
             error_report("EXCP_DEBUG but unknown hw watchpoint");
         }
+        wp->hitaddr = excp->virtual_address;
         cpu->watchpoint_hit = wp;
         break;
     }
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c..97bb413fdc 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1587,6 +1587,7 @@ static bool kvm_arm_handle_debug(ARMCPU *cpu,
     {
         CPUWatchpoint *wp = find_hw_watchpoint(cs, debug_exit->far);
         if (wp) {
+            wp->hitaddr = debug_exit->far;
             cs->watchpoint_hit = wp;
             return true;
         }
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 4963e83e41..6953d76371 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -6288,13 +6288,13 @@ static int kvm_handle_debug(X86CPU *cpu,
                     case 0x1:
                         ret = EXCP_DEBUG;
                         cs->watchpoint_hit = &hw_watchpoint;
-                        hw_watchpoint.vaddr = hw_breakpoint[n].addr;
+                        hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_WRITE;
                         break;
                     case 0x3:
                         ret = EXCP_DEBUG;
                         cs->watchpoint_hit = &hw_watchpoint;
-                        hw_watchpoint.vaddr = hw_breakpoint[n].addr;
+                        hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_ACCESS;
                         break;
                     }
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index d30c91ac2d..27484e468d 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1593,11 +1593,11 @@ static int kvm_handle_hw_breakpoint(CPUState *cs,
                                         KVMPPC_DEBUG_WATCH_WRITE)) {
             BreakpointFlags flag = 0;
 
-            n = find_hw_watchpoint(arch_info->address,  &flag);
+            n = find_hw_watchpoint(arch_info->address, &flag);
             if (n >= 0) {
                 handle = DEBUG_RETURN_GDB;
                 cs->watchpoint_hit = &hw_watchpoint;
-                hw_watchpoint.vaddr = hw_debug_points[n].addr;
+                hw_watchpoint.hitaddr = arch_info->address;
                 hw_watchpoint.flags = flag;
             }
         }
diff --git a/target/s390x/kvm/kvm.c b/target/s390x/kvm/kvm.c
index f2917b9007..f3bde7d206 100644
--- a/target/s390x/kvm/kvm.c
+++ b/target/s390x/kvm/kvm.c
@@ -1890,7 +1890,7 @@ static int kvm_arch_handle_debug_exit(S390CPU *cpu)
     case KVM_HW_WP_WRITE:
         if (find_hw_breakpoint(arch_info->addr, -1, arch_info->type)) {
             cs->watchpoint_hit = &hw_watchpoint;
-            hw_watchpoint.vaddr = arch_info->addr;
+            hw_watchpoint.hitaddr = arch_info->addr;
             hw_watchpoint.flags = BP_MEM_WRITE;
             ret = EXCP_DEBUG;
         }
-- 
2.53.0


