Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF22606A32F
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IDlJ3wl5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQKI-0001bm-Lw; Tue, 01 Dec 2026 11:03:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJJ-00085d-R8
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:33 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJE-0003lY-9u
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:28 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so73236205ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140942; x=1796745742; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OskDBzsIwAaFCbIzzEyNR4b76UvTSu4r/RX2x3enXoY=;
 b=IDlJ3wl5q6cp8N5+Rcsgk1TNCFS12YX0jp01EHef5iqOROGtPUwcUKwXPXOsclOo6P
 LMjFRgw3JuQW4USKLRRlMVzrbhwh/VFsTIe7jl4NSwI2AFFYQrHk0wbgProU9kiVMt1C
 8W/rv6dcmD+zPTHeE99jq6xq9/HRzOZXo8N/3xFOPYG5zL3HSEz7jJsrciiCuTaLaSsU
 fw5xQ0Aj5bj9Bg80YvSQn3m7k8IBgOv2XUqaZCBSiqNTpsO264y/5O2M31M8hN1rj6nb
 XNYNWNuS8NHtTqQKPKgn1aO3L1Z32WvI2ku3OrrwRVfSsqr2/m9/ZvkCDCl4llZD6otK
 ydsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140942; x=1796745742;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OskDBzsIwAaFCbIzzEyNR4b76UvTSu4r/RX2x3enXoY=;
 b=Dk3fvVWvN7CrRt9h2bQjmGZPbTlqFv8Y8ISYWoDKLZvXrKVV5CvwCqXZQZPZzXTARU
 4fss103Jjx2E71IquNEu0HzjfYayAA9R/6wYFUqheUwzJK/T03i98wTAy6qkeByHfJ38
 o59OC0nJt6DC/Ia+uFiBWSMfZQj/HEajlBsSfrCrXZXBdTykjwsmwps/14SozCxBZg0v
 lRZExPuMvt+G6hIZd80GzpcwzUgVKZi05VHefK8Jy/p7bO4yD6n01BnQ5kMXT91BZZho
 M9DceG215K0iHZKOAUut6TBaVLB3g61aiUVlG6awirZS0KVZAltuQl46BBBO2+7mYa/g
 5c0g==
X-Forwarded-Encrypted: i=1;
 AL+hErGIKg0NhahMpi1bAIpP9ZTDMFEcESos1prGTudk40+9Ee3K9eCoJbmc8egaVcywTWV3VsGoatVpb952@nongnu.org
X-Gm-Message-State: APuU4Z+5u8NwKsPY0Al0ZVByiiVueQ4CnLdfy3j8Sl6SDUZVv5HcIC81
 uqaMWj3a4INEWjYgpUhlIj/n5d6eJwGeJ2euZvLMhwuYmZEKBZ1J0EvesxRuVh9FvIw=
X-Gm-Gg: AZFdTZelZI9giNvrafRho+PkvqL+rmCg1EKNzPTOVcyP4Af3HtaDHMMOrtuDbaF379h
 BLnADuuA3SbcQUUcIElLo2mGEU8X6fZuXAIPgnFLXUgvEER+pme/ErKCGbH1AFL37gcRqPb6n9m
 f0NRyQuwDsM0vN9ehfxX+8Ryzv8FBVPtiEXIKQEzSvFLkqey557VNX+RFVWEIdJPOqtFK9Iie78
 yvRjVhXEc0mMjxfQSpvaGL/VXS10R+p+gIIfcSb2HgGm/0gbwMqmb9Xhmo9zGkxqhvS/cuJLftS
 NC4oZM4HNVDBD3PRXw9x9Gwuf6LsSg7Y2hLpVn74BwuK+ylklTvXKoNrD4uM2qTjxuqTtZLeWDC
 GH01C5kZNMaeUlzt1zTOE+1PG/9InwzFnmf2sUI3yGrs6zV6aqsJ7rGuM6yfkIF+8vOKQ/SSh5l
 TrIEFtDJFx8G3I3P1Thdnr17LixRtj+8HAT5uvpm8+Zt0n+YhoLFnK13qje+cpy052zqVnO+vXZ
 wfCfjK3TfRuPoRGh+VJy5bR38i34CtrG7pavbELC31x2cnPcdIbPXv71IeU4E9LdqHph0F4vJfb
 CU54CJWY1k9Xe21aoLOsUTghCoTVV/bbQ0vWMvLi0Sd4ubvOUO4Su8xZ3te58csGqBIHUXAtoEz
 k8r6xOJFNTtLass7L3XkH1eI9ezcb2pZu/ZuwDweI8KCqtORisrWolC3DOHUrJZviCr28AOZuAf
 Lc9udL6d5W0mueaQ==
X-Received: by 2002:a17:903:b4f:b0:2f0:22fe:65e5 with SMTP id
 d9443c01a7336-2f03f1d0f8amr362453935ad.60.1796140942046; 
 Tue, 01 Dec 2026 08:02:22 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:21 -0800 (PST)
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
Subject: [PATCH v1 23/38] target/riscv: Add cfg property for Zvqwbdota16i
 extension
Date: Wed,  2 Dec 2026 00:00:43 +0800
Message-ID: <20261201160100.1911581-24-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62e.google.com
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

Add CPU configuration property of Zvqwbdota16i extension which depends on
the Zve64x extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 2 ++
 4 files changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index b8fc8d2ac8a..8f0908db28d 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -254,6 +254,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvksg, PRIV_VERSION_1_12_0, ext_zvksg),
     ISA_EXT_DATA_ENTRY(zvksh, PRIV_VERSION_1_12_0, ext_zvksh),
     ISA_EXT_DATA_ENTRY(zvkt, PRIV_VERSION_1_12_0, ext_zvkt),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwbdota16i, PRIV_VERSION_1_13_0,
+                                    ext_zvqwbdota16i),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwbdota8i, PRIV_VERSION_1_13_0,
                                     ext_zvqwbdota8i),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota16i, PRIV_VERSION_1_13_0,
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 3d822432d48..83a3d8a7f9d 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -108,6 +108,7 @@ BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
 BOOL_FIELD(ext_zvfqwdota8f)
 BOOL_FIELD(ext_zvfwdota16bf)
+BOOL_FIELD(ext_zvqwbdota16i)
 BOOL_FIELD(ext_zvqwbdota8i)
 BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 782e38b608e..8735cf94f35 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -716,6 +716,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvqwbdota16i && !cpu->cfg.ext_zve64x) {
+        error_setg(errp, "Zvqwbdota16i extension depends on Zve64x extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 0e3ed41d433..0c876377b50 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -42,6 +42,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
         riscv_cpu_cfg(env)->ext_zvfqwdota8f ||
         riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
+        riscv_cpu_cfg(env)->ext_zvqwbdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwbdota8i ||
         riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
@@ -101,6 +102,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
     case MO_16:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
                         cpu->cfg.ext_zvfwdota16bf ||
+                        cpu->cfg.ext_zvqwbdota16i ||
                         cpu->cfg.ext_zvqwdota16i);
         break;
     default:
-- 
2.43.0


