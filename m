Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E910606A337
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BHuUp6vL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxcs-0001wV-PA; Tue, 22 Dec 2026 06:01:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcr-0001vV-8F
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:01:49 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcm-00045B-Hd
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:01:48 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a456f1491so1717576eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937302; x=1798542102; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dcHES0YGSRaObx2XXQlKKnUkMkSTTX6JkvJSzABq/aU=;
 b=BHuUp6vL+ieD7/0BWlTfbSYF3OJbdiyWPHUVfTQl1c0zqyPnZmSgLMKfXsF0bNRDi9
 IOfDpnH3yDKWS1F7HkuKJ6ZldKeBCOyOke0n9H0nYSrJgPUNaIS2CCjQj7ZKNZfOTnmq
 OE3OkwhPjMHpJqnUk7dlIA1w3FteaLFsBBD/qfkVVzA61LXsXphB7kNJgwAQqUWguTB3
 tWrY2pM8GK1EnRqJYbF5GZkd8LIfaBaBhl3lKoHll6q2nLYwoLIwFq+fyeG1QMyJVIZS
 nMJNVbNjvthhUOyAuROqTKgQgbLumd7Vhhh4bXlxr/mo+9VVhBwD5ubqEaYLqP3O7PlF
 Wn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937302; x=1798542102;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dcHES0YGSRaObx2XXQlKKnUkMkSTTX6JkvJSzABq/aU=;
 b=uXHdLPPm9/K8cS8YFioYbHvgRqv+IaQnVb3aKnF87CRFVQEAy+xJM0pEjR7YcN9nR7
 D/M+bpirEfkM4C4q/uUaS4zwfqU9Wca1DGKyNwjc/eZkNb4IbjbrZycZRcuTPndKZAAn
 TYZUfwHfDN0ZGkh8xHueAG+SrydFJDgQr4bmD0nHBrYS6AOcJyDdZthHouAhUIiRpHO3
 pj4ulmcvnrQGRw/4u+s3rNMNW9ccFWfUch1RSEgYVfN8jeKmu4+by2I80f6J7iF2KB/y
 KY7kZgyZfI2Nb2Q5NRo6w7p0GZbwUccNQYAhjBd2bh6uo+O4UgVgUoBQG0f5BuCgD2EH
 YdYw==
X-Forwarded-Encrypted: i=1;
 AL+hErHv5S5R2MVuWStTBAB1w+Ch62mVJROHTZnwO8ifCMmsQSECNYge9V/9WTVIc65HrNsTK7YAXXX1mhJg@nongnu.org
X-Gm-Message-State: AB4q+uEWrzFSdOo5pR7vjswj5PyZUwqaERVyk3h7Ahw62AhsC6Iqzq6W
 puRasuo7ZeYb7tr0ji20pmD5/61WSAyNFdQesmz0GF0cuD957QDnRueI5I3E1igbQno=
X-Gm-Gg: AZFdTZf7CFMlkDP4RBXijOVaq9s+AzTA6tiBgnLxQH2bfeVWpsWnBU1ccIZnyZNlovg
 4j6lOfoNqJvxQIdE9is3u7mrPiXWmTdBQTGRIgUjPuYEJDOOTrtRT+EgmIBykZVYav4ztedCS7P
 YkOgU5D26D1mtK9kK4JLoBD3i9TgRRS0QWfaCBxCaN9eCkvCdWCuMFF91BICI4TVpX7g35+JDs7
 ZFqSQT1uCvwLA2+CY0myRbgN/6DRoW3OJXLeLKcqLCbzkfQ/078cDEqLHOUo3ewpEqBxhKsqPYu
 jpEanK+G826NBuxYmw8w/Lv2wyCHmk4bPWRBLSdDtGjIByKk3q/6r1WN3bPBPwJmQYpVEmUAixR
 8JGSdfF+p0ivWIgCZ1lJEslMWY5IbPE81oGcqJTw/bc8N/8g4iYsABMlFb8A7zMvwTF+WJIb+lz
 JbiQiGYiNPktRhKK7qECLNibNhpDfRf54z/27M2Rs3WskDXMkV4vko5i4fzsZQyciaVMf9sNdXC
 KhFVEF/WvSc6lVppqDgFhrOJSwbnbgGBddnTgbLWMBg5aJM3ZmeqBV6ldrjtQtc81Ef3Elg5AQf
 AF7JNHgUJhoXvT47Pu5NEeIHlx2Jr3iMU0wFZetrcw40FD0SSfdzHJl/
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id
 5a478bee46e88-38b277e5eeemr2438934eec.26.1797937302230; 
 Tue, 22 Dec 2026 03:01:42 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 00/52] accel/tcg: Use IntervalTree for breakpoints and
 watchpoints
Date: Tue, 22 Dec 2026 22:00:43 +1100
Message-ID: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v3 was back in July, just before 11.1, and then I forgot about it.
Oops.

Changes for v4:
  - Rebased for 12.0 mainline
  - Fixed several issues, mostly with user-only referencing
    system-only data.  Fixed by hiding a few more functions
    behind ifdefs.
  - Fixed some xtensa regressions.


r~


Philippe Mathieu-Daudé (1):
  cpu: Define BreakpointFlags type

Richard Henderson (51):
  exec/breakpoint: Move BP declarations from hw/core/cpu.h
  exec/breakpoint: Merge watchpoint.h
  qemu/typedefs: Declare CPUBreakpoint and CPUWatchpoint globally
  hw/core/cpu: Remove exec/breakpoint.h include
  accel/tcg: Restrict cpu_handle_debug_exception to system mode
  exec/breakpoint: Add CPUBreakpoint.id
  exec/watchpoint: Add CPUWatchpoint.id
  accel/tcg: Pass CPUBreakpoint to debug_check_breakpoint
  target/arm: Split is_wp out of bp_wp_matches
  target/arm: Use bp argument in arm_debug_check_breakpoint
  target/arm: Use wp argument in arm_debug_check_watchpoint
  target/riscv: Use bp argument in riscv_cpu_debug_check_breakpoint
  target/riscv: Use bp argument in riscv_cpu_debug_check_watchpoint
  target/xtensa: Use bp argument in xtensa_debug_check_breakpoint
  cpu: Use interval-tree for CPUBreakpoint
  target/arm: Make check_watchpoint_in_range static
  gdbstub: Report actual watchpoint trigger address
  cpu: Use interval-tree for CPUWatchpoint
  exec/breakpoint: Return the new bp from cpu_breakpoint_insert
  system: Remove cpu_watchpoint_insert error return path
  exec/breakpoint: Return the new wp from cpu_watchpoint_insert
  system: Validate flags in cpu_watchpoint_insert
  cpu-common: Validate flags in cpu_breakpoint_insert
  exec/breakpoint: Add CPUWatchpoint.hitlast
  exec/breakpoint: Merge CPUBreakpoint and CPUWatchpoint
  accel/tcg: Pass watchpoint hit to debug_excp_handler
  accel/tcg: Pass breakpoint hit to debug_excp_handler
  target/arm: Use CPUBreakpoint arg in arm_debug_excp_handler
  target/i386: Improve debug_check_{break,watch}point
  target/i386: Use CPUBreakpoint arg in breakpoint_handler
  target/ppc: Use CPUBreakpoint arg in breakpoint_handler
  target/ppc: Simplify ppc_cpu_debug_check_breakpoint
  target/ppc: Simplify ppc_cpu_debug_check_watchpoint
  target/s390x: Use CPUBreakpoint arg in breakpoint_handler
  target/riscv: Move debug_mode check to trigger_common_match
  target/riscv: Simplify riscv_cpu_debug_excp_handler
  target/riscv: Set badaddr in riscv_cpu_debug_excp_handler
  target/riscv: Merge riscv_cpu_debug_check_{break,watch}point
  target/xtensa: Restrict xtensa_breakpoint_handler to system mode
  target/xtensa: Rename xtensa_breakpoint_handler
  target/xtensa: Implement debug_check_watchpoint
  target/xtensa: Simplify xtensa_cpu_debug_excp_handler
  accel/tcg: Merge CPUState.{break,watch}point_hit
  target/arm: Simplify v6 watchpoints
  accel/tcg: Remove TCGCPUOps.adjust_watchpoint_address
  accel/tcg: Move ALL_MMUIDX_BITS to hw/core/cpu.h
  accel/tcg: Drop stale assert for vaddr
  accel/tcg: Use start/last in tlb_flush_range_locked
  accel/tcg: Change tlb_flush_range_* to use start/last
  system: Use tlb_flush_range_by_mmuidx in cpu_watchpoint_insert
  accel/tcg: Change cpu_watchpoint_insert to use start/last

 include/accel/tcg/cpu-ops.h         |  17 +-
 include/exec/breakpoint.h           |  36 ++--
 include/exec/cputlb.h               |  22 +--
 include/exec/watchpoint.h           |  18 --
 include/hw/core/cpu.h               |  23 +--
 include/qemu/typedefs.h             |   1 +
 target/arm/cpu.h                    |   4 +-
 target/arm/internals.h              |  18 +-
 target/i386/cpu.h                   |   4 +-
 target/i386/tcg/helper-tcg.h        |   5 +-
 target/ppc/cpu.h                    |   4 +-
 target/ppc/internal.h               |   6 +-
 target/riscv/cpu.h                  |   4 +-
 target/riscv/tcg/debug.h            |   5 +-
 target/s390x/tcg/tcg_s390x.h        |   2 +-
 target/xtensa/cpu.h                 |   9 +-
 accel/tcg/cpu-exec.c                |  84 +++++----
 accel/tcg/cputlb.c                  | 116 ++++++------
 accel/tcg/tcg-accel-ops.c           |  37 ++--
 accel/tcg/user-exec-stub.c          |  19 +-
 accel/tcg/watchpoint.c              | 170 +++++++++---------
 accel/whpx/whpx-common.c            |   9 +-
 cpu-common.c                        |  68 +++----
 gdbstub/system.c                    |  48 ++---
 gdbstub/user.c                      |   9 +-
 hw/core/cpu-common.c                |   2 -
 linux-user/main.c                   |  14 +-
 system/watchpoint.c                 |  81 ++++-----
 target/arm/cpu.c                    |   1 -
 target/arm/debug_helper.c           |  14 +-
 target/arm/hvf/hvf.c                |   6 +-
 target/arm/hyp_gdbstub.c            |   7 +-
 target/arm/kvm.c                    |   5 +-
 target/arm/tcg/cpu-v7m.c            |   1 -
 target/arm/tcg/debug.c              | 263 +++++++++++++---------------
 target/arm/tcg/mte_helper.c         |   3 +-
 target/arm/tcg/tlb-insns.c          |  23 +--
 target/hppa/mem_helper.c            |   3 +-
 target/i386/cpu.c                   |   2 +-
 target/i386/kvm/kvm.c               |  11 +-
 target/i386/machine.c               |   2 +-
 target/i386/tcg/bpt_helper.c        |   3 +-
 target/i386/tcg/system/bpt_helper.c | 102 +++++------
 target/i386/tcg/tcg-cpu.c           |  12 +-
 target/i386/whpx/whpx-all.c         |  15 +-
 target/loongarch/tcg/tlb_helper.c   |   5 +-
 target/ppc/cpu.c                    |   9 +-
 target/ppc/cpu_init.c               |   2 +-
 target/ppc/kvm.c                    |  14 +-
 target/ppc/mmu_helper.c             |   4 +-
 target/ppc/tcg-excp_helper.c        |  85 ++++-----
 target/riscv/tcg/cpu_helper.c       |   6 +-
 target/riscv/tcg/debug.c            | 169 +++---------------
 target/riscv/tcg/tcg-cpu.c          |   4 +-
 target/s390x/helper.c               |   1 -
 target/s390x/kvm/kvm.c              |   7 +-
 target/s390x/tcg/debug.c            |  29 +--
 target/xtensa/cpu.c                 |   3 +-
 target/xtensa/dbg_helper.c          |  44 ++---
 target/xtensa/helper.c              |  46 ++---
 60 files changed, 775 insertions(+), 961 deletions(-)
 delete mode 100644 include/exec/watchpoint.h

-- 
2.53.0


