Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F67606A335
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=kN8hxlz1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xipLr-0001V9-OC; Wed, 30 Dec 2026 03:48:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipLo-0001U8-Pk
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 03:48:04 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipLn-0000S9-7g
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 03:48:04 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso2603814f8f.3
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 00:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798620481; x=1799225281; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p0P7cIFANFgnEeOSPfEyZzuPYp3ID3T7/46w1zoRl0k=;
 b=kN8hxlz1wC6nxyuZATKZQwkP8AOGkHAQ0d0P5OG+1N8XknsD+v2inuCJkdKkOzcKiy
 tPKeFMqHwHuKfusS5IvpZieDuisafGvVgiGf6lzpTciEjhJzWJaoH6vDLnvhihZzkxe6
 mg2OPzzyb1bioJSCKrTk4oU22nnw+rhjTqgLxwOPs+0p8fYEyC6yBy5m+JAyY0dfHF7m
 oddcJFQ5UfsnVXR/Djyy18r54b0Je3DT+2LGJR4l4ORFUKc3EoKJahW/lrSyCMcDclZK
 /N0Ec2lMWWxJFf0B8dq3+SixgSOnNyimmAZ8e8Htlr6ysK2nu9csurndMXnzqVNFo3NF
 cYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798620481; x=1799225281;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p0P7cIFANFgnEeOSPfEyZzuPYp3ID3T7/46w1zoRl0k=;
 b=1eO/8gbux2mDKLFDELp+4yKfQRuAXGnx3duph2r5sOn6Djowmz9kgXoS8NHXq96YnL
 cSLxAAJCwjv8ExPyH6Aum9MqLUSZm4E/k1FmzZWOew6lECvj/Q/30YL2G0TrRHNbY5WC
 BKqTPELpaBVSHGT8G9vaegCv4hTr0bZVHR7FZbRG0GMi+0hUJ+w78f7PtnuZrM6pfE7s
 s1zAc9960T9F+ZYORE2VmgUNN9WSKGPfFWkTO0vdlT+xGeS9w8cxyTvd6EhP+U2KXRP/
 1xaoYrZRsmj/IZJssbiO3PnkvxHrYpQHig+MF1O1Dq39e5YYqWm2dkNrqgr7JmxyDKbS
 1P9A==
X-Gm-Message-State: AB4q+uHqek9GVMqo0kSFoQKLgLq3xBWfFuQFbEpuLZw5iv7/WdvOjCAa
 lzJtP+Tr1QlO0b5hLILyRAAzUJSsvxM7PB11/BwbBjMXljdPKIwEFfy0WIS+WPzu8f4=
X-Gm-Gg: AZFdTZfaZV7p4hFdHnM8HsgvdCgte0rajj3+SE2mKhY8QeEGOmKVKOsxZjuN0wbW0jS
 RW6kGqjC6UvaDnZpvm0KIYeYnlGFupgF/djHbyNMysIG2DshvB5u7mtRyPOGt5AZFKyjZR1HNkM
 m8Scbxh8+JccCKE3EcLiCEl8gOocIchYaiG4ckK2aY5wgHFMhl83l4iBakKFFq9kfgx663/M2+O
 CISiUUDc9D+0mq7FfidBlBuqXXISTKZSrYf8GYVykseRsmp/Z44yl4x4t9U1URzoVRS8RlXLp4h
 NujU7tTgJ4FMtdqbFRP/MusvIJ57jgQLSjx6SALJTFrr0AzdkTQxzg4ISKq7+z6ZkZskGh54GRy
 wBgtguk9wWXkT/8VnS8mSZnqiINGjz1oHTngQEqM48CprJ9kxvcaCLW0IGEpRotJVzi+3eLS9lL
 zQGTFdaXo51+04oJDQOkwfxT6ClSYTM84m1HbMRRHl9pcjdxtb8r8McVmmwBBA4xyY4csogWoEr
 3mv5geJxqMdv8xSXCu52x7ixXjOZg/XWWxEWYruqdIRqxCK5R2pnfS+9UmA33qHf9khVIlq+gwq
 I7SuR5aJk1EuMRvs7jMkHCJyTJC8c+/eDdixFxN2MZSMTJSuYWb29TtCxcKSJA==
X-Received: by 2002:a05:6000:2301:b0:4f1:4e90:4d24 with SMTP id
 ffacd0b85a97d-4f14e904db0mr28052666f8f.37.1798620481354; 
 Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm49922711f8f.10.2026.12.30.00.47.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:48:00 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2 0/2] target/riscv: allow misaligned Zalasr accesses within
 a Zama16b granule
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 13:47:58 +0500
Message-ID: <179862047803.893444.2732522687925845030@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x432.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With Zama16b, a Zalasr load-acquire or store-release whose bytes all
lie within one 16-byte granule must not raise an address-misaligned
exception. QEMU always requires natural alignment for them. Patch 1
fixes that, and patch 2 adds a TCG system test for it.

The test passes with the fix and fails on current master when Zama16b
is on. With Zama16b off it passes both before and after the fix.

This conflicts with the Zalasr part of WX Chen's "Fix memory ordering
for Ztso and Zalasr" series. I am happy to rebase on top of it if that
goes in first.

v2:
- Add a TCG test, ported from the test case in the GitLab issue
  (Daniel).
- No change to patch 1.

BilalAli10x (2):
  target/riscv: allow misaligned Zalasr accesses within a Zama16b
    granule
  tests/tcg/riscv64: test misaligned Zalasr accesses with Zama16b

 .../riscv/tcg/insn_trans/trans_rvzalasr.c.inc |  57 +++-
 tests/tcg/riscv64/system/meson.build          |  14 +
 tests/tcg/riscv64/test-zalasr-zama16b.S       | 259 ++++++++++++++++++
 3 files changed, 322 insertions(+), 8 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-zalasr-zama16b.S

-- 
2.43.7


