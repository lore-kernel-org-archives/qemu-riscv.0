Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A35F606A330
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 06:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERXEeBaS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzrE-0002wg-5B; Thu, 03 Dec 2026 00:59:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrB-0002wI-BT
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:59:49 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzr9-0007BS-9i
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:59:48 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so38710485ad.3
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796277585; x=1796882385; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0ob5jz6DzsUw2cI9jjE6Z9igFWdBaR6JxG0W/nqyecM=;
 b=ERXEeBaSQUjF4+gx/+Wz7rb005hb6Yow7GQBHGVfBvm3dar1KlJ5P8H5hTXNQXIFou
 Wf11H6QTQ0ZngrcvDnlpdiI7CEdm6cHjaU+uLKbLxJMWohKK9WyrXmmH6ZQ/qYnq2YyJ
 CVzI8olWWEJiz9pEWZePPRQfMGioBaaI5hv0OIwCXM7fYNTZzAKX6X+YCkb+MpuTvSko
 RDwoRbXNUzqVk29diHdlHUUthuAooVaOu/Ry01gMQ4/f0MThio2OVSYQmCjIwalwM0QU
 pnhhlbU8QDI1cglc21kOQfkL4mSifQ95+TQVjfvIZAmivogOIbGt3kDYX4b69+4PQbOH
 kW+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796277585; x=1796882385;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0ob5jz6DzsUw2cI9jjE6Z9igFWdBaR6JxG0W/nqyecM=;
 b=oTeLK1bsOSuzgqq9YC9Sfr0HPRTlur+Xx2n4AZKk1v1oJX2mqGE63+FNjnoSgkJxHC
 XbL9kqn8vJt+uyvyC2+O1AoDy34bowK7NRy7ssTbFGQMQnTn+bmfVZlwgf+ewfGeGwZH
 f49CSCs+IC9B/jYdgXwM70ypx//R2qW1AD9H3SpOC7I1XfIFmgpkOSub9tLx3fmd1fh3
 FX0+AXLQRAMoIT2KtMGSiKcQQKzCOKMultVzcKqvNjlEFy8bI8pMLaKEjdg2/bA8Wezt
 ekJTZU4/VqmSYvRUEXYZ8EMN8pFvIa7/+g9yo3gvmoruUzW1hUm5qdBxAqF6O+qWTSmw
 OlyA==
X-Forwarded-Encrypted: i=1;
 AL+hErES6Rd7Ljqz5hg0S1Y3XP8R+qLYE9QkAFnvC6vo+3B6JXlqSXnqoo5VMoGHOO1ilevwhE6VSDDuHpi3@nongnu.org
X-Gm-Message-State: APuU4Z/JQ1Snw2f1RipuBJrNHPn/zcjyZgpZC+OIjTyCLDQ1mqde6+I+
 0hvLz0aLo4KP5hwgRXctSgzgD7CZnbdxxc5zzvqXUSdpG95TdbL60PsD
X-Gm-Gg: AZFdTZffWrfn8sC8AO5pE6+3EFUbw5Ky4pI7jglRsibGFES6XpIorgINmrNkKuZe1Hl
 xduyIeCJVFfGIfmus5I34l8S6bnou7pFlakysSHTF49EhyD4Q4k+KZWrhIqM7aW6Y0HYs4xU8j6
 55BAJt1XW7fnW/Lk4TgzE0hyvWO4+n4F595YR74jORF2rUwwa6Fwc3CjD5llIxfDEkucvNFJ5c+
 6U6K/kiJ+z1s2R7aM3FlpdP8vBNV4JD5AApJSmhvj1bYjXyyMscr4+KW6kLQV/WIdkoCfsKHK2t
 2jA1UEfQsV6yvLfc9uVgkpG7P+Q1EQBeUY6KGiqvIE0lZ2k+yknFar/gVwx8MmKOBz+IJKPeOwR
 gGOpq5ERZHVrL0o8FojnpH2WwLNqnMr4LTTOWy3iMRu3BuWb9WjtY/eO1HNDMGxQoe/f6IERaQo
 drktA86z0sAeFq11LStKy/hmD+lY+iiwcQU6CS5evtBGWkpKLhisj6jPXtlPhfko/7Nd/l6cw8Z
 ODejAXgE4QknOvO6NpOOEJpTCbwwuXCDGDSApHK234dFIQImqF8hEOZusATSqT4M/p2jOG00p80
 U2yYOQgYxAoO6zNtpbTFTsfVqDt6
X-Received: by 2002:a17:902:d60f:b0:2f1:3a0c:3327 with SMTP id
 d9443c01a7336-2f13a0c3389mr140821975ad.63.1796277585300; 
 Wed, 02 Dec 2026 21:59:45 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0d537a522sm142086775ad.47.2026.12.02.21.59.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:59:44 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Subject: [PATCH 0/3] target/riscv: Use GVEC for vmadd.vv, vnmsub.vv,
 vmacc.vv and vnmsac.vv
Date: Thu, 03 Dec 2026 13:59:16 +0800
Message-Id: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADQFEWsC/x3MQQrDIBBA0auEWVfQSeKkvUopZdQxcdEkaJFCy
 N1ru3yL/w8okpMUuHUHZKmppG1tMJcO/MLrLCqFZkCN1qDu1ba/00vlWp9zFa8GzRpjcJpNDy3
 as8T0+Q/vj2bHRZTLvPrlt4ks02RHS26YvCW8ErEPYh3RGAIJBjRovIHz/ALwXBR2mwAAAA==
X-Change-ID: 20261203-optim-rvv_gvec-40a02fdb0a13
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796277580; l=943;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=qvsPBeOblniSPhvyO3ukjmMhsj04tbYy8XbSERvyC08=;
 b=Q/ds6aghb7Im7bJ/NmFRMl+jTsMdXQXzwOswjCauEDCNlpQUnHgB7ad2aFeTjiqMExJWYHiyW
 dSTOqNP1nbyAzjYhfkwPwi1o9QCJHzX18QxPf4XITFHCk3x68y1Xmbh
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds GVEC support for:
- vmadd.vv
- vnmsub.vv
- vmacc.vv
- vnmsac.vv

BTW, I also tried to add GVEC support for the .vx forms of these
instructions, but GVecGen2s does not currently support loading the
old destination value during inline expansion.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
WX Chen (3):
      target/riscv: Add a macro for three-operand integer vector helpers
      target/riscv: Use GVEC for vmadd.vv and vnmsub.vv
      target/riscv: Use GVEC for vmacc.vv and vnmsac.vv

 target/riscv/helper.h                       |  16 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 230 +++++++++++++++++++++++++++-
 target/riscv/tcg/vector_helper.c            |  33 ++++
 3 files changed, 275 insertions(+), 4 deletions(-)
---
base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
change-id: 20261203-optim-rvv_gvec-40a02fdb0a13

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


