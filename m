Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3BB606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=TvoRLCwU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQJx-0000YL-9G; Tue, 01 Dec 2026 11:03:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIs-0007WB-A4
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:02 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIq-00023B-G1
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:02 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cde0daf3a2aso5260304a12.3
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140919; x=1796745719; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j0jqVEC+NdgwBYkbnESTmfdbRVMadw6XyLUxU4vEY6Y=;
 b=TvoRLCwU9IVLs0aWtN+abK39jv9fxAUfWZPjSJDvn7CD7QQNK+rv1nTcAjxYsEHO/V
 FJ1s8wY/imyvqHVhz7oce4MnfCJl1Sm5Ab/wGCYoYCRvK7LSOBGFpJ/n6A5jcle5LjfT
 BizifTvRlIKH5keFbac+MkY50rPlLMqR/eekOBfxZT9CC8k+g5I8zO0dT3nKGB4LtvJd
 llYyrD/8SvSNVFdJ0CxwO0TZGl0rWHG+xgX203wpOS6JrC5BGa95yG2IC5afsT4URyzt
 auSu0relPTcb8SMREfcv70EteGjLvHd3TxTvq3pbP1raAnplaVDusWqv9e2Yu586dEUn
 xK+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140919; x=1796745719;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j0jqVEC+NdgwBYkbnESTmfdbRVMadw6XyLUxU4vEY6Y=;
 b=QMJqKmU4WqWfaBF9yKqWyX9dlgi9owi2a77mtceUX+99iwnRKDz/M4PKy6i1/X86BJ
 Qbjy6NPnUUNt4XxNAq3ny0LtAzY/s3PThHhpKBICJjsgSW9Lz2O6xfGOrQ+N4Oz/xe/l
 pBatGD/CMSlX5A72sEBWG1N2AglQB3bAIUq7SMQ0IqN5YtqpJGDZ8CzfXLlYkbEd8pPd
 iamf1BdjEgL45/PyF4+W3nRi9GK0J1+kFB7thGbrYdIXWwhikPwpuu8BV0mpUGSR5aJa
 5JRgHodG4Zvy3pc46Q29HExSAqMBPboX5YJ/iFwheacNyuVoSshRrm4I55Pv/Rsjv4af
 6QAw==
X-Forwarded-Encrypted: i=1;
 AL+hErEnxlJWsMJfufCFVrAOD827HwBD5q+dNxu+JhX6wHEfYKjSR6ex1BLI8lijVCycZThH2nsYDw25ZYEP@nongnu.org
X-Gm-Message-State: APuU4Z+maG1oVxTS+yUlMXnGjCT/yTZJ627jnt9WsraE8F3m3Ge+EaFm
 aon4q7zQs0G0Z2Ouv1Tn4lc4lVfDaPtCIOQO7dyt18hk+LHDZPRLqoAdgrulgDME9Sw=
X-Gm-Gg: AZFdTZc9yScO178raLWNFC+7QRQ9fS/AiugxITdNICTxNO+ZwD+UGTGpn8w0lpM3G/N
 RJIAZxVcqvDnB842NsbLQc4MYCAQvcpUWdgmn/xc+eEbPZP5pbif0hnz0OtMn8qg0VJZ5jIZ49+
 MprvZc0haiE6WDvp5du1HTaLIXSg+uXpeWvN7+sLUWtAwveT8Qf2EMqbH1MywmYs2+2aBWftlHE
 +YmvbDYathPChrEnQjKvDxFS2t2OTzJCapNHfeUvQVuScTuYSwVtut+jOn11HYvJ47oaflsFPeJ
 fu+ATNNLOErkXjRp+6Ze6CEIu41Yo3YFFgcTAESuekVgF8Trft9eLYyqWWMWgFd9bZkVlMYRPdp
 wAIKf5Wfv5bXOs2A0d2Glcb3gwiB0dPTUD+IUcgNolUi9YbAExx3eqsVWypzo/3hEXXumR87V5R
 8pEyhLDy+yE2qNRdBIXImk0/9XActuU2NCB3VZKjwTbYCT/UPxjdH39i93zVAufA3eQ29NCe+LG
 Ofp3GJyAh7IUlJv/lLxq2QlzTHAYY7xIvaNnIVG9LxC0pX/jnS9pKmDHFRkbuGNWvvn3v3AU85I
 mxHI7xwKutPjTLt5uj5XPDC9SEfVZpuFbRws8dAChm4pSzdqH22CfoWzWlYvndSHcJj8iM54nXv
 dDRqLN6Zr6Mib4ijZ8EovHmFodBiNeuz8sFwtnLyinTxNVi/81hnYP/i19TZ2WBNTssL0F+VMHj
 0eYy3l6T2oqkn8wA==
X-Received: by 2002:a17:902:e542:b0:2ed:12af:13ab with SMTP id
 d9443c01a7336-2f03f2570admr342794905ad.60.1796140918860; 
 Tue, 01 Dec 2026 08:01:58 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:58 -0800 (PST)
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
Subject: [PATCH v1 16/38] target/riscv: Add implied rules for Zvfqwdota8f
 extension
Date: Wed,  2 Dec 2026 00:00:36 +0800
Message-ID: <20261201160100.1911581-17-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=max.chou@sifive.com; helo=mail-pg1-x535.google.com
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

Add implied rules to enable the implied extensions of Zvfqwdota8f
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 2f9b9636838..c28e674bd3a 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2898,6 +2898,15 @@ static RISCVCPUImpliedExtsRule ZVQWDOTA8I_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVFQWDOTA8F_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvfqwdota8f),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32f),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVFWDOTA16BF_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvfwdota16bf),
     .implied_multi_exts = {
@@ -3104,6 +3113,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVFBFWMA_IMPLIED,
     &ZVFH_IMPLIED,
     &ZVFHMIN_IMPLIED,
+    &ZVFQWDOTA8F_IMPLIED,
     &ZVFWDOTA16BF_IMPLIED,
     &ZVKN_IMPLIED,
     &ZVKNC_IMPLIED,
-- 
2.43.0


