Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6CB606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=TvA8CON1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQL8-0004Fy-P1; Tue, 01 Dec 2026 11:04:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJX-0008GK-Lj
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJV-00057E-W1
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:02:43 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so73238815ad.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140960; x=1796745760; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T35NvzoLbOfDvWeYqE7cc1AuHOcsGqzNMLynHJ3OKI8=;
 b=TvA8CON1a9TBW/aYAyjLDPr65xJnJq0ZWMfb1XsfXiA6FPWkiJbjQhzUMg5W+r++IL
 Kq7g6ihgPNlxCx6rJ6vBeWto0c10Xbnurnl6uGbdxmyap66qKFsbhIHg/Nm4ENg/2Dni
 nEn0r6FYp/BupqMf4A/erV9ZEwSyxIWFQCndgG5HGbRgcXt4swU9Bd/GfMkielZQn8pq
 dZZG1QQLhmBLjcCkWeX8B8FgJGBDOqG76jiLFfr4ylA6UILHMOs2sgWWXj4Z2sviMhmC
 aUA81T8GD+7eWYOtcKzF3B7vpXtcABxm13oXxsVNJbplwn/BW1hH0LDL1kYGm7u9eW/N
 U1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140960; x=1796745760;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T35NvzoLbOfDvWeYqE7cc1AuHOcsGqzNMLynHJ3OKI8=;
 b=TovKqRIJFyzNGz5/nLsPxCpawzso41T2KaJjjU9YkO5kPNo5OQwPEuMXXC+PEM216y
 SXPz5ZgnuxSoImXkdHqmqaT3ZQwriUhNzqG5qIlkqvjZcPDp2XD5n+LSyeZbJc5eBs74
 fXO+JQ2mXLXS2SIKDA3WCUQhqY4fkQ1hH/RSUWvjEUfHa9H/jY3+ZVP+UIqp7PfQYdk1
 mijvphl3ZjX0HEywIHhBLAhJEESlszMMejnf/IMgD9zPdOcF2xyKetu0gcvSNePXa1+O
 O1SWDzKAV5lsihyL0lgtXSWzxWIayO8wlBgNPYZspZWUWu5wfIeZTiT8ZQjPe0doqHsb
 /UHg==
X-Forwarded-Encrypted: i=1;
 AL+hErEqfsgsi5xfuVkTAYpsfD9dET+bvf2+vwXFCD6EPLAvfShrJM9njnhyhA9VELu6sSMAeJb5KZ51SAak@nongnu.org
X-Gm-Message-State: APuU4Z+X7E3MT6OfRQXfLRtfT8IJmfDqfSo5Wlzl4KEFP9OLfxFWsnxv
 JSegpF+gmI+hAt93yBEnTpj1mMYppp8vETx9iyxSI+5UlN5eZFzrbk3yuQNwbmOjIfI=
X-Gm-Gg: AZFdTZcFxhL1ETL1hb16EtiCYR0RjNUpIoROfImuL98di3qzktsw+NOSLpdk9xwa2/Q
 ro1e9FhqjyqmezFyfDslLm1Ko9q8n7g+rFqoghXcP9G8v0Ebij6WpybbqxLl7K1pZilgZ9MftIg
 eDHA149JMa+Yg1L5JLtmm+M/84b5DEtRjkDhst7BFzdLlb/LqEx7I0Z70GlAWWyrDmCEeoyHYOp
 nArKxFx+LSY9rFTFtJrG3YQM/ipuC5JqsjvbpuPnlWl3ZJVGvFs7kGuGVjg7Ktcz474iSASlF1e
 AsnZIzLUavzNYYSNl6FkKYIpR9Jp0rDmTg/yioyYHRCNuhDh7btSNkQvSR67ui0w++usNxBV4GD
 2PxsMDNp/ZKSud0mYjajBKYXhCnsUYZDLTTKx9KvTLKlV3iKbcnLHi2uU8oa579hTLUKvpDpTEC
 Wddg95lVGukLluno3p8cuSe+gN8fyNqX1K6Y8BMc43NqqXyfXFB2b55BuB02dx6OXSsGurjIRo2
 uDLo5wSaHQT80DN6GHx9UnZKtfm9MeryNsbH7pGtG3ymdFR/NHdVGIEvDYMQrgy9RTi7RQq7fdJ
 jHMBV55OWAOgD0ffXj44GYF7O0iqVC6wm3Tuc5sGLeJkkbdQNa4JM3C53BYfmfrrnNUlTWtOIga
 4WldtplLcam/TBhRfU0kZVk40VtrH0PceoFgAx2jheD2upjkO8Am/RAj5+0nXqi/Ig7ybMOdBxy
 2i3OpHWMb+rzujDw==
X-Received: by 2002:a17:903:b0e:b0:2e8:e17d:c8c3 with SMTP id
 d9443c01a7336-2f03f1da4e5mr365228245ad.62.1796140960473; 
 Tue, 01 Dec 2026 08:02:40 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:40 -0800 (PST)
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
Subject: [PATCH v1 29/38] disas/riscv: Support Zvfwbdota16bf extension
Date: Wed,  2 Dec 2026 00:00:49 +0800
Message-ID: <20261201160100.1911581-30-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62b.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvfwbdota16bf instructions.
- vfwbdota.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 1 +
 disas/riscv.c        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index bb01ebb8a6c..b24ffb45d8e 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -608,6 +608,7 @@ OP(vfwadd_vf, "vfwadd.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfwadd_vv, "vfwadd.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfwadd_wf, "vfwadd.wf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfwadd_wv, "vfwadd.wv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
+OP(vfwbdota_vv, "vfwbdota.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vfwcvt_f_f_v, "vfwcvt.f.f.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvt_f_x_v, "vfwcvt.f.x.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvt_f_xu_v, "vfwcvt.f.xu.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index 0534b8f4d64..af41c2204f5 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2647,6 +2647,7 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 36: return &op_vfwdota_vv;
                 case 38: return &op_vfqwdota_vv;
                 case 39: return &op_vfqwdota_alt_vv;
+                case 44: return &op_vfwbdota_vv;
                 }
             }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
-- 
2.43.0


