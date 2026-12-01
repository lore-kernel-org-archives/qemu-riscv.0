Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD298606A327
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=P/xiMZ2m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQL6-0003vq-8y; Tue, 01 Dec 2026 11:04:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJj-0008Tc-S7
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:56 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJi-00065b-3w
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:55 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so70435045ad.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140973; x=1796745773; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g1YBVnRGa9Ulg26vsbF/VDxqDWY8MVK4/hn8AWmMwVk=;
 b=P/xiMZ2mUjnbSfJGhD6OJH0AinIgp9Mq0urfQBTFyxp0eq4D1/oQJUcL6bZLDxRDOu
 JSd1mvXtAGfsbOY7mQyQDTIVw/JK9IayQ1h2BzKnrqOMtVNqRDcJ5YIx/e1IEGTJo3Ce
 4A/tP/mgfAMXGjW1WlimeeuTS7OrMXk4YKMC9tZIIepD3lUhcwENMCzSykmbxLA6jUyJ
 f/vTPsCm7r+zz5qbZ/7Y932neV8ACjGKJO69Gt8ZgX/j6D/nrqIvU1ZyJ2AdLKaQUZHZ
 1F+AEmFGJutVNT7cVW9MNySLiUlYykxJgrBlXZgaMrzD5utSGHi7vamNy9aXltRub9bx
 DZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140973; x=1796745773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g1YBVnRGa9Ulg26vsbF/VDxqDWY8MVK4/hn8AWmMwVk=;
 b=DnJlG8XPMfNM3RryfWur6hf1TR0YegrHodtR1CB/dAyIYfB2E8q7QgTyDYO6lmNb6Z
 5xyplNFC/kmLfT2hdz9MQDJh6tmagNXc+ewEKHyMAjiMLvvx2a9LKO9p9XZTtfkb5Iym
 qDjmpLmD1KJPTD4ShkCs9kjxa2sxmKSw/5Qmcl5oZOHf4lA0mV0OoLhlw5ocA61gtSR9
 Mgc+KJZYWmso2QQB8Xshja46oy9yfps76lM5CO02U4kzncqVxQl42nm+DUZ3x3W839k9
 k0vRoRmFpUG8HqYLlkwBqq3l4goh/lov7IlCF09gDnf4lsyfn7EP3FQlRqdyQCk7ncnu
 B6sQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEe65tRxLZdAKxkKYsCSwttpJyelnoUAgKLrkGUoJjq6lgCQymT/iB+9r55L7uAS0m+I7Wc5ovmSX97@nongnu.org
X-Gm-Message-State: APuU4Z9bt3cyotASTfN4w1IUVDrdq7N9p3NqnRRCw96WYd0US7JA2nbE
 cdJB9eq8upRaXb2xj0uyYRI+fmDxo4CLIjGdY/2t5nMVDheN6ZINcIeEWXt0JTDZqeY=
X-Gm-Gg: AZFdTZdtYzGXf2oIWql8USevnSAc0Q3uGt/Uchx2ziwnEDYB/eMNA31fLnKyuI8qJWu
 ADURRcm2z2DVvBu1ButDR3MfbndjsCvvTK0/a/EpZnSjxePaXvkDStMjGGAsyuLoA5rak9KNBsl
 FSqNr6WRCR2AvLIBv60/+X9VKgx4iG5QJlNS/AORw+n1qn3RRgOijp9mvVcx2Kf/eWI3w5xGezC
 wK81Skuj/DIRTQ5IpVh+QpC0GO5+6CLPc/Kr49Ec9QmUGeLgIvL05sWOWuNCl9rj7wbN6FQvBuQ
 od38U34HX3DUXffSdRx0kdcZgOeZ5cm9HCIHDiQcsqgnDnhml9K+GQSTRClWcfGLFkZ9U2IEEht
 Tx7ZcJK79uHrrQ19NDbEkIfKEPwnw5S6IefCjj+sUO5mxIhgMjshGvaRjUhx0z7LmmROd40+kfw
 3Ea2AuVF7hPsB1xTuMgyyB3aAYVqBNTzav+wU2BRWA4Dl06rGRMava8dF7SPtWr7kmyYyqULXMD
 zUXjnF5fGzS18WU/z1PUe2GqsIGl8axrgly+V5vbVJKqMggX8+PvqUEoQ/GI5Gb2jTvXokMsbVG
 ueXBOcFSLgzq5nHR8E64g6P0NXQoTqTQ+hGUTjJ+CjE9g86Fg7pSIT5Xbla56If7vedSNxkaj+6
 ev/X3bHlKC+5v3CYmXb/yfGJhZTN8+Pweqf3S9qLOIkQz7EY9naNh2nqRwWbC7Oozt6kzN4YOHJ
 ++JOC2MRVwD9hI5DY5f/ZL7glsy8BYsMjbfkw=
X-Received: by 2002:a17:902:ce0c:b0:2f0:51c5:f20b with SMTP id
 d9443c01a7336-2f051c600e2mr310775685ad.49.1796140972791; 
 Tue, 01 Dec 2026 08:02:52 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:52 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>
Subject: [PATCH v1 33/38] disas/riscv: Support Zvfqwbdota8f extension
Date: Wed,  2 Dec 2026 00:00:53 +0800
Message-ID: <20261201160100.1911581-34-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x632.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvfqwbdota8f instructions.
- vfqwbdota.vv
- vfqwbdota.alt.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 3 +++
 disas/riscv.c        | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index b24ffb45d8e..58f6ddac35a 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -583,6 +583,9 @@ OP(vfnmsac_vf, "vfnmsac.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfnmsac_vv, "vfnmsac.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
 OP(vfnmsub_vf, "vfnmsub.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfnmsub_vv, "vfnmsub.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
+OP(vfqwbdota_alt_vv, "vfqwbdota.alt.vv", rv_codec_v_r_ci,
+   rv_fmt_vd_vs2_vs1_ci_vm)
+OP(vfqwbdota_vv, "vfqwbdota.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vfqwdota_alt_vv, "vfqwdota.alt.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfqwdota_vv, "vfqwdota.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfrdiv_vf, "vfrdiv.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index af41c2204f5..a124cbb4bbe 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2648,6 +2648,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 38: return &op_vfqwdota_vv;
                 case 39: return &op_vfqwdota_alt_vv;
                 case 44: return &op_vfwbdota_vv;
+                case 46: return &op_vfqwbdota_vv;
+                case 47: return &op_vfqwbdota_alt_vv;
                 }
             }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
-- 
2.43.0


