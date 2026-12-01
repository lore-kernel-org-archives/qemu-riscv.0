Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0F3606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IHCfw1Vn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYQIy-0007f0-M4; Tue, 01 Dec 2026 11:02:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIW-0007Ly-Kp
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:41 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIU-0000Lm-IH
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 11:01:40 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so104371435ad.3
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 08:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140897; x=1796745697; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aFieVq3xnkmQsDy0W1DA4tfXxXrH5k5OXBgo2b43Pb8=;
 b=IHCfw1VnaZkaCQcY3dhX+Nj6STVsAbp//gXOx6jf60jUhCWYGVaO6xHSFP8H9mHbKN
 euHtGpu34YRQc9N+IjU1/rvDhj+8GLz34gnDL1wqKnsdI5/fOwYsXCgi+/ruJ8F1MH/i
 f4gMtq/OqIRepKF7CJ/ZgqO80+RP2vRiqs6Be4zVc1KZP1trEHKATP7fApJma5ac8v88
 BX/CT2LwQhSnacCA7mbp+y4cGsnIKbvrzjFEq9G1HB2aarhjgs+/1J4L8NsRc4VUIMqE
 fOCHw7o0KMrIuuzwKV3/bEJmuIzgpWMvCd8f0MvMThq4FAPrxUoIXxwVoje99VoRnWlK
 nx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140897; x=1796745697;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aFieVq3xnkmQsDy0W1DA4tfXxXrH5k5OXBgo2b43Pb8=;
 b=RB8DG9cHTuSnx1rZY7jcAGE9fPdRtJwEz7Pbw0PXb7T7LpFA6rjnJffSBLM7fuUiYQ
 wW0MICaKyvcC1+w7llRaOgmm8xCoHeWnmKT2uUXwGT9u/lurDpKPb34dHYUAfbJYUq4Z
 BZvnTgxKMiI4o8vvFkImK3SA+3vXB+1D4i+2fOyHsnG92CmAYRy16covRy8vG236iKxA
 ER1N77ZgPahL7L7moadkqZQzSgtkYrm84Sbs3wVnBWLzjb5+lEiPQOWQZ+sVO56hFjPM
 o2ziGPdkQ0at18zkS7NaaU999blJd+MusfUs7ziPVnMkXOtJkEzCei1L9wisaBTPx02u
 N3fg==
X-Forwarded-Encrypted: i=1;
 AL+hErGpUACkwWuSyrODsliD5P4h41LELXelYQiKX0DwuXHtbtLxIdMKFamzbx6JojsNeF3G8u110fkTlnYf@nongnu.org
X-Gm-Message-State: APuU4Z/FGdM2zSIqIKKWNU2Ihsv3VaRIvNk5B9X2LOSfc900hJy9VfMI
 if2noZMsrIbFZ83T9lGyVW0ogG/xFJnm8LOiu8AWSkIcqgXuL01SLCbkjOSZUEFZrUw=
X-Gm-Gg: AZFdTZfZ4YCUCkHpi9Jjd9fbUqdkF4iXGBgyNa1XCquInp6vCaG6dbwjrx5gYlq6UTH
 3mfPbF0RCFEPZdTIiQs2DbzKfYlkl1Rg48lJ2rYUo9PcANk4b8oDJ7XRj45mDKZOQzXWeBfKB8Z
 XHQqnmJLvqHexIK5Aw0K2pPxsB+Dj1moTnMbMJ8+t9VCpkYNdqfcis6b+6XmcIdk0qwxsbOhBgg
 yhBszNZLfPnb+aIVkgpeh+gy7x2LlW7Au72brAR4F/pMko4RX5L2njaBAFRNMBQqr0SIV1ZEMCB
 Ng3pR79U6IF4j9/Zmokoux6QDVnP3aWBZvEvbQaujuak4QOv1fhbFlUZf2NNnvwtsOe+t/z0nc3
 cjWWXPrVFrCCDX5e5/m6yc3GiwvJdsd8Pgk2Dq1X0XZ1xdYfnA23aWBtisews+VP7pJEX79rbz+
 Ql6vVDlQXCPCwI+VDsOTYIT9tghESV210/cHYfe2AHMAk2WF330u89TkvlM3nFnE2xLmRiqlMiZ
 yvDhL4dJYtelajnKWMnOicQn1x6pC8lNZGbKMvOLsSjUs4deI5bACBz7pUclKj5KdIKmaMYn0ek
 J+CYwi7TaNbmzrFJkMUl63sgpsJ/OfURCVoSPeTUWKoRtI3d8UhDvdTMCm2oZtspB8drbzTp3Qu
 ZlLgv5GsNn/mU4geeHSG693cBFuCo02I1wwnBLDRyajs02YRZuzEjvbyPbuslz4yHIK7ZO2ufYH
 zjTm0NImlZ0U9z1g==
X-Received: by 2002:a17:902:f545:b0:2f0:3123:8995 with SMTP id
 d9443c01a7336-2f03f1e856dmr452409025ad.22.1796140897084; 
 Tue, 01 Dec 2026 08:01:37 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:36 -0800 (PST)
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
Subject: [PATCH v1 09/38] target/riscv: Add Zvqwdota16i dependency imply rule
Date: Wed,  2 Dec 2026 00:00:29 +0800
Message-ID: <20261201160100.1911581-10-max.chou@sifive.com>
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

According to the Zvbdota isa spec, Zvqwdota16i requires Zve64x.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 2edaeabf3c9..652e508f12f 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2876,6 +2876,15 @@ static RISCVCPUImpliedExtsRule ZVFHMIN_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVQWDOTA16I_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvqwdota16i),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve64x),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVQWDOTA8I_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvqwdota8i),
     .implied_multi_exts = {
@@ -3089,6 +3098,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVKS_IMPLIED,
     &ZVKSC_IMPLIED,
     &ZVKSG_IMPLIED,
+    &ZVQWDOTA16I_IMPLIED,
     &ZVQWDOTA8I_IMPLIED,
     &SHA_IMPLIED,
     &SSCFG_IMPLIED,
-- 
2.43.0


