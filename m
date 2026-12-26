Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B5A606A31A
	for <qemu-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 16:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=DFVuYQj0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xhUZC-0006Tb-Go; Sat, 26 Dec 2026 11:24:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhU3x-0001go-PG
 for qemu-riscv@nongnu.org; Sat, 26 Dec 2026 10:52:09 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhU3s-0003E9-5Z
 for qemu-riscv@nongnu.org; Sat, 26 Dec 2026 10:52:04 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so29856765e9.2
 for <qemu-riscv@nongnu.org>; Sat, 26 Dec 2026 07:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798300311; x=1798905111; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5Cn5pJG6gwmvae4TkEOA8SKoMchqmZcD9tfdza64xts=;
 b=DFVuYQj0NbI1Q5yb2R48XLS04lZT4GIaLakCil2C1SMPdTvnDhE2HVQ9YRA0gCVXqc
 u/7ywiFbKOlmsUKUwhpNLA6sxJw2wY1D0M/kTolMhjrwN4JqrKgLZdifedGWqyNSbzv8
 637pGYuKE96+AN8AeQUshIxfyd4tz39nn+ehLCPNB0lvEC+zFUGhv1ZJZWIETtfE4PbA
 3pLpfPc9Gj18usHIFKfzCinxYhOdgN4pBt0Hp/vjVUuKkgR3Xqnr26HFi9mOCaBMy8ew
 rMLd5fzLmb3kBuLQq5Qt+5HHWTQ8LXW+JMMYmAiH+1agDewVpB9nzPbpOWWqkAAHv0z7
 apIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798300311; x=1798905111;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5Cn5pJG6gwmvae4TkEOA8SKoMchqmZcD9tfdza64xts=;
 b=cUvXmNKwQtz6XhRtkFN+6Q5ivjXpWTd4dw1cX/5VsNmS9VQqQ7Wd1+MQMXq96jwZR/
 VTD96fSBTxzmku6E8wfAaLszJ0KpfzPu7jyxqe5gruJL7yuGweNAPXHm4ma2WkHlsRe5
 lOu4fxdZBrJTJJcfyrT9vrwdn75ng6cv5Enaw76PZArNnT/B+hGIjiXu/822fVShEm3S
 5gdIg9DdJmIonFzYWbyZK6OMHHGs/iJBGrf7kEzJIh669fdTyu/E57eCaLqU0GgQtSQU
 1qoF6fJilNIEHBZd2lTaJ16g/vXoC7jS7HaD14kPFHJ9KhJmb7GX62fOS9DcbaM1nroV
 2+uw==
X-Gm-Message-State: AB4q+uFkbI2zImTMt5ApHTXs8RmCdYYntFAUaxgSZN5z3w7pdS3hgqO2
 pJtReoZgBF8o1IpFXvgQ1rUJl7+z0fikHfUCxrYpLpFO4JpkgY04AJImHhefnou65eg=
X-Gm-Gg: AZFdTZeBVWz6cNSZZO5+zsmJiDam8ekmL7Rb/2Uhhth2ESN15P3rI1M7/66Por6JT+Z
 nK3ZhpmTZ3KtW1A7qDdcGYsmqdZQLTnM+Kq55/akFzwOXbrqOb2jhS05BifhbBFKhyJkmsqUeFL
 3gyS5PQTrPxdZLH1GksBGmDdz3F7xA6XuDvB8jRO2c1kdg2oqosd0EYqWMopizNsv50bwoqx4hX
 biQ4MjyZfDeb2sWSh28tpDbCBaHZp77EcIHGY/1L8pzkzzFbvYyjw38Ak/UdMUiFuZ3EuqTkHZp
 XxfqryGx3oLtw+GGWFmmloRr2afJg6vjgqfuK1v3sGc1+pGZWIENa7ZAotN0rHLcKSTPjCYJQko
 J2OSD2WnS67DFh7RaBMyuUEAbQ3eYrzanOM1zrlaBezIkChmHhPkLmIf4pqY7BeUPfWDVUx9Nt0
 QLg+9xKOYdoWwhgOh9kVOGthaAV6srjyCAB6H+0hjJISBwb25Q0SZOItql7U8F8pf6hL5ibXPCV
 O3/yuaF5K3Mhg/AoBoh2u/ukP0ucWZlz6P/bxNs4MSI2pUkG5iNAUy2BIZIym+aqVS0eecgICKX
 8Hts9O/9RioFZV0y2vxIwIhlN9aqacv+yNBNYLRPVSrgoT+WYz+fTAdLvaCw
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id
 5b1f17b1804b1-4bdcf89132emr231420695e9.6.1798300311715; 
 Sat, 26 Dec 2026 07:51:51 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm518668055e9.15.2026.12.26.07.51.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 07:51:50 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: use the RNMI exception vector only for traps
 from M-mode
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Sat, 26 Dec 2026 20:51:47 +0500
Message-ID: <179830030773.2316723.11989728782522126405@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 11:24:13 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The Smrnmi spec says that if the hart takes an exception while
executing in M-mode with mnstatus.NMIE clear, the pc is set to the
RNMI exception trap handler address. QEMU does not check the current
privilege mode, so with NMIE = 0 (its reset value) an exception taken
from U, S, VS or VU-mode also goes to the RNMI exception vector
instead of mtvec.

Add the missing env->priv == PRV_M check.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5273
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/cpu_helper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index fa891a9..e31b14b 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2446,6 +2446,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
          * the RNMI exception trap handler address.
          */
         nnmi_excep = cpu->cfg.ext_smrnmi &&
+                     env->priv == PRV_M &&
                      !get_field(env->mnstatus, MNSTATUS_NMIE) &&
                      !async;
 
-- 
2.43.7


