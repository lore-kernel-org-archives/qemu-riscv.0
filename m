Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B1D606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PQOMPt9a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQLJ-0005IA-NA; Tue, 01 Dec 2026 11:04:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJn-0000Jd-9i
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:03:00 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJl-0006Ki-Bz
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:58 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f07a960666so92072155ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140976; x=1796745776; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AhpMmUFyfCN/y2HsOtX0ed5dC7k9SoB2dPQsqFnXex8=;
 b=PQOMPt9ab7/C62WdUKFxvT7BLfpMcg+jjehASnLr110MrSarDM8WeoYl2TK21iaM8V
 B7Xt8B5JJLbdLibjGbjt0p+ga7/N26Qw1ZlknW5NwTbwu/nGT+wBprvjgBenX6FCVXGT
 DQuGatwwKk0/blzQz4QFTKQqU1RZlWaMarWaAGMol3yqwN8U/74+QW+iQt7LatztvSld
 uycZniXrNPCBZsk/Sf8Wk6LsFKh87iy8aSAT7ggz6DJbsJi7SlIB/qx88lKKeyfY+8P1
 7wOWQpwCpTkDrxE227j7RSTcvXl0g/NJOBokLZlkdW3Jqj560qlDttZm2iyLB6aF+qBC
 Rewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140976; x=1796745776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AhpMmUFyfCN/y2HsOtX0ed5dC7k9SoB2dPQsqFnXex8=;
 b=zLsQn00R5VLeYXc3ckupP5vQ7AWpknK/Z5Jox27fMLxe17OtKMVK1kq+nm89400cMf
 R6vtssLQulh0irzZvouKw5ufMwXz4anuWGjqSZI3MKLshdt0DTpWu1ECL9HaBl7DG+er
 a1NVYWR42jSvJasAdw3yDa0i9JqDkcSL/6kq8oi6l0QYs1C4e47XdL85PrHkvOOjfMbe
 Y+1q5TE4NpXZHJBT6A/uYb0r1K97seo2+hTHUWgy3Qd/Qfi1ZyLn7ux2eNhpU936KJ53
 n9PB+KirTuTvg6muTGR6c5QFDeXiL/4I8AxiiNV/nX/beooad5IVgHyYCWr77rYOEm4l
 uIeg==
X-Forwarded-Encrypted: i=1;
 AL+hErHbiityn4rcaHqWcGY+soq/k+qv+BZDWgbsbk27ZJbhwlVVgn42+MkMKYggvc5kSrKSrSaRdkheogkg@nongnu.org
X-Gm-Message-State: APuU4Z/gc9xJvRl7LnSretaYp9Nz4JP4r+E/NZ4g3QQvSP1tZi+ylzTq
 fHiNw3TpHzIoqHG4gnF2Q5bUcy3RNEb5SnuX5Eb4GuxNuXg9cDypyml/QsAB1rkSH68=
X-Gm-Gg: AZFdTZcwBUs6X8IFAFuc+IuVxKhoIWudjssqo7/G/mmbJESmCH+F+FgA4UFHRMyzJpO
 E7r1Q01v6Gs1yCC1sXKRG+LZkMicIwnxsysPjWh4c2mJkzFuSgGp2mj/nsyvggRKxDERvA0svfu
 9X1XLGMhCARZMN//F59BUReW9RD8IHjazrZBFC6Tk5N3zJKONCGg1xIbxUZo1Y+eEHrSHogylhN
 3hMXsqZ5mnyNJQlUwq/B8WEw8wmatuW8epUva3DOvX0qCKPfkBR1VskVNRKS9BnSau9jYDNnnXp
 QU98I3aF4blbFglGoN8CEKjBUzBphsmpTfilPp+aNQRdiO8emzJ98S8SGP20gRrfxxGayGCkfnZ
 w3vJHluSnTvDPSAp+vNUgOEuLQp3UNJrvoq6hYU8QkXz9s/C2/61hM6+6y8rXtwWqI/nfcLEvMc
 wm7FkPajotuFSOekcCdMX8x5L32WfpcXNw3445R64oVnlSEU39bHsphSHZ29CeaF+X61Vk5NTPF
 j8SYharF5gMFbgQh85p+ESiA062Lks/S0TgJ/28eMDM5eV8A1fH+Qibgz9SNNbsf2TUoYPP0GGC
 HjF6dQ014A+J4NcbVCXZuaZiBwTHHiDsk3ZlDi8yEw899NSm/UwDasSIVSY6V3z+Jka6vSeOH67
 8WMQZWifQwRwtdDwM74M9OE6fosa6hPWfqzApxw1o3/4fmA1HH36JcVn3hfsMDC4Ey8IUQOyDZf
 yjBVIQ3q1Do43Qsw==
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id
 d9443c01a7336-2f03f181ee6mr384696245ad.54.1796140975807; 
 Tue, 01 Dec 2026 08:02:55 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:55 -0800 (PST)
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
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 34/38] target/riscv: Add cfg property for Zvfbdota32f
 extension
Date: Wed,  2 Dec 2026 00:00:54 +0800
Message-ID: <20261201160100.1911581-35-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62a.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CPU configuration property of Zvfbdota32f extension which depends on
the Zve32f extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 3 files changed, 8 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 085f3c1e986..6a3875f61f0 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -231,6 +231,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zve64f, PRIV_VERSION_1_10_0, ext_zve64f),
     ISA_EXT_DATA_ENTRY(zve64d, PRIV_VERSION_1_10_0, ext_zve64d),
     ISA_EXT_DATA_ENTRY(zve64x, PRIV_VERSION_1_10_0, ext_zve64x),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfbdota32f, PRIV_VERSION_1_13_0,
+                                    ext_zvfbdota32f),
     ISA_EXT_DATA_ENTRY(zvfbfa, PRIV_VERSION_1_13_0, ext_zvfbfa),
     ISA_EXT_DATA_ENTRY(zvfbfmin, PRIV_VERSION_1_12_0, ext_zvfbfmin),
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 0385b58de0a..d85dd2cfd53 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -101,6 +101,7 @@ BOOL_FIELD(ext_zvks)
 BOOL_FIELD(ext_zvksc)
 BOOL_FIELD(ext_zvksg)
 BOOL_FIELD(ext_zmmul)
+BOOL_FIELD(ext_zvfbdota32f)
 BOOL_FIELD(ext_zvfbfa)
 BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index a52637f5ca9..32b6f9894fc 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -731,6 +731,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfbdota32f && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfbdota32f extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
-- 
2.43.0


