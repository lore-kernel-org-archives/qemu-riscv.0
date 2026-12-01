Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40329606A337
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=MaqMCPTM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIP-0007HF-GR; Tue, 01 Dec 2026 11:01:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIA-00079o-Du
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:21 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQI8-0006xi-OW
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:18 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso71912515ad.2
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140875; x=1796745675; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SzRw2VnprD54BGxK7NnCVe8Y6SXFjgQz+xVrhQcU5Z4=;
 b=MaqMCPTMLtE/Ok1a3AmFtS5237IJkTHzzf4/V6PZbYvHO2zGwmWfK3+NhMozPKyTl4
 W0d0WsjuKTLtrJlQXPOoQFxi0ojbD+80LwCsNSuyEWNiXa99V6MiNU86YUei3gQaJoWB
 v6wsdL/mnlWHHXfOQk/sk1fmaSEddVQN48TVAYGQPgnc9kAxP54FiKSV/ibJet8rWFaY
 KXu/gxYLVsXObqskB8DV9EHmNseWleX5xELrYY7TC4QqXnz48TepK1vEtmY2Uy1nocTm
 rUfnW+MJiDZgsC/iIiNwfvU+NQH8KmTduJZZkV9S8yaAHTnnEzOURJ059JmlyF3z236V
 H0QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140875; x=1796745675;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SzRw2VnprD54BGxK7NnCVe8Y6SXFjgQz+xVrhQcU5Z4=;
 b=OsdwrTw1MOHZENsaa4BkdDWHf0Av2EHDs2DstSVv9bnkRP0bJ+mjNsv6g0zeQ1ro0Y
 XaUIgVfv5Zg7xz99BHjUoysPyRUvsZZqF6Dkl9uPQ5QSaC1b/4Uc0OcN90ov21OHHewj
 H2hAeLT23uTkjwZKtE9RYOjsPpX7PzSURbBFD4zSxKAfSbKcYoUSNQyM5U9xL7gvyT06
 B8gF6jt4QX2/1sNcoB9l5tw5w4D/Z/Nvf2x7W0ysevZaWE22hjqDwnsQeAL8e1lVXuQP
 ta4OM3qnTpoXJqVnDRzu6BIUB6/I9mLH3b6Uw6y7NLppY4QfFvQc2NZMlw4+cGjI3Ahd
 8jUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEfpbxeZcLq08bPUblisXkYsOC/42SvN+XfYwSrdt9CUsAIXW08q7aHb8HmXzniM8/Wi6IPeGj9IvxQ@nongnu.org
X-Gm-Message-State: APuU4Z+pwKrFzpPrPd+BkEgACn261p7hKaO1Xc8x4V/jaIaNh6mcnvvl
 xO8D3t8t5QYhwKiYtw4dVj1/1saboIhT/L8LeZ2cWaTPWwg/70U1GtwG7Jkj1ZREmFM=
X-Gm-Gg: AZFdTZdf5VyKhN4khQxeWXYxHH9Flxj7YOvOIXtTKArAVq0KfTmaHcH/9pUZwNCpzup
 VOQdNI+N7XXZnahLKLet+wG6hkcTydDNCRlDvJF7wpPj2c8zy01hCwgra70L+5v/nqY4t15m5ub
 802tFLVmUNqgK8VXc63P+sN/3h3mfgklzHT0mjW3a27+DQbZNFrDllecH0E2ZZPFcyYFc9Pm8cp
 zAHrkqI+CCqRYcB5dzZB/I6n4YpgWXAa1fRURDsTkEeSWjYDTZSL1PRa4aa+iHGWIhZJUTFvwGK
 sVDn0u/YnW2qp9nPlOhrPwMzphfsiaka6F87TKNv74Gv/ZSx6qaSyh3SPYmBJYOat+GZ1mkj5h5
 lSTJwYT/r4a19N7BLWeQcAjY29/m+yBoF0nGZgfuLhhwTXdJoHiW+5rG7lJYdf0Wf0882xdEEQJ
 Q5GMxBWUJB1NCZahU87DPydQ6tYxYBJGxjKsL5sSk4EDrVMjovEpt37VCftypVrFXWM9EfolDpw
 y8h2oQnYpsv8JS6tWcdX4Mxd5W2HJuNz1k4pxFWGCr9epym4eTzq9HzsK6JbPHEe9XpLShXCp0J
 2vDYB6ygZxKvp+O7whfibt5QODxR51jVog6yJDDQ7Qv7IxZGbZ5N7pMSVg57K2OuzMhJKV2CFlT
 s1wtGj9iZEk0XAA9Fnl8bwmLoP8JnlGi8AwlYWiiu/j+8uSrYwo7AGu909mL32SHj7ROk+ZnenQ
 u4C15vISaPt1x8ng==
X-Received: by 2002:a17:902:ec8b:b0:2ed:2176:244f with SMTP id
 d9443c01a7336-2f03f1dfec5mr370172575ad.51.1796140875155; 
 Tue, 01 Dec 2026 08:01:15 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:14 -0800 (PST)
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
Subject: [PATCH v1 02/38] target/riscv: Introduce riscv_init_fp_status
Date: Wed,  2 Dec 2026 00:00:22 +0800
Message-ID: <20261201160100.1911581-3-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x631.google.com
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

Create a function to set all default controls for the float_status.
And set e4m3_nan_is_snan to false to follow the RISC-V isa extensions.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 44348ed2e70..2e5c27639b5 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -992,6 +992,14 @@ static bool riscv_cpu_has_work(CPUState *cs)
 }
 #endif /* !CONFIG_USER_ONLY */
 
+static void riscv_init_fp_status(float_status *s)
+{
+    set_default_nan_mode(1, s);
+    /* Default NaN value: sign bit clear, frac msb set */
+    set_float_default_nan_pattern(0b01000000, s);
+    set_float_e4m3_nan_is_snan(false, s);
+}
+
 static void riscv_cpu_reset_hold(Object *obj, ResetType type)
 {
     CPUState *cs = CPU(obj);
@@ -1117,11 +1125,10 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
     env->xl = riscv_cpu_mxl(env);
     cs->exception_index = RISCV_EXCP_NONE;
     env->load_res = -1;
-    set_default_nan_mode(1, &env->fp_status);
-    /* Default NaN value: sign bit clear, frac msb set */
-    set_float_default_nan_pattern(0b01000000, &env->fp_status);
     env->vill = true;
 
+    riscv_init_fp_status(&env->fp_status);
+
 #ifndef CONFIG_USER_ONLY
 #ifdef CONFIG_TCG
     env->debug_mode = false;
-- 
2.43.0


