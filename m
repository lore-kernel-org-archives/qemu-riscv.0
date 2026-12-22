Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440EC606A33B
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 09:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIVZk+/Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfwNL-000859-0H; Tue, 22 Dec 2026 04:41:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfwNJ-00084i-OZ
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 04:41:41 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfwNI-0003fU-5Y
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 04:41:41 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1225201eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797932498; x=1798537298; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UbVQAJaBQ5HO2YW2gCurh6K7aLoN2DY7bp+ddmOgTxQ=;
 b=kIVZk+/ZJsNgMGmu5vh7nIlVY6W9fv5Txn8cdh6z3LuAWp37rfFqktuUCtK8JuE4b2
 75A3CGrxJhtgEexbGlwOtfrET846+24QOVLF+yBwmV5K/YifRtmQohpCKvQ3TsDc2X3l
 tkqN9yi6HQAJa09m5TJKX20dc+al2JsGnF+pSyh47OnlAgNdLYVeuDnTvBLq0A/vY7BV
 kP7+SsDuQIPDx1i8XcYRwKPaM/TMyQJbEbBjQDaNIwEL5odpt4jsfFhlBzRUX8msBvi3
 SKSp0geGonKFaK0uzTByxHPXVTvaMniZb52e0cB5NYgST14vSurJ8g7lEUrxciWrbPr1
 TJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797932498; x=1798537298;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UbVQAJaBQ5HO2YW2gCurh6K7aLoN2DY7bp+ddmOgTxQ=;
 b=tGqK56aqDo3oDcL2Qs+hh71Wgcm7Ss3TzApzQ0FoVAxSHGejc76rcRw602E7M4FRBw
 XQQ4IKzngEJajQU8Z+F/5QB1U3vTlVJAtXKJbajCWNfWL1sfiC6l6sWLwdQGg8vbsGHZ
 Hc9nmaAorRJJ2FFQUp0esraZSPjyfPlrUAY7LSQu0q04kQAh8fNqPvG6j+CVS9ERhNga
 hUr7zsPQO7wcE7r2kU4mOO+OyUcQSdcPrUb6/bZBmSCdiN/xXwmHbxw6FXTL/hntOyuL
 EQ20V9H1ARUMffv7RrpDSu92rxOu6LzG5dDuD389tt7GPVfdr1UbDufXdlKVQUoF5qhs
 GJWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMNbTuoteY6TNsyGzATtMFs4OQZ3Kb4PBc+xgYW68bsk9A+dXV745JgbOOFg1NmqWormYCrnfRA3ae@nongnu.org
X-Gm-Message-State: AB4q+uHj8nGZx0WDDdnDviXojl/iYCHCxrt8tHdNa6ZsdtbRIWRHyBfy
 mrMnE6oPJAqy4MkLXrwypXBAOF6FUb64gpLrFt0KyFYGWzX1TkyPM4bR
X-Gm-Gg: AZFdTZeOeIUCYab/UfXgxUVAyH/eUQbysQaCPxdcvWOb5K1q7ikmclDUGrasRhZ3tpr
 LzaGGwuS44VuyFyMz5G7pFH5wEx/Re1JMdh/Tr/FqmK93e1G2RCOeqDFLp/ChwQ+L3lDKRNKzKm
 igk4eUOGLLpRcXcZGG88gACG03jmND0j7ute3E46D4+HPXzLLp0OPHFqUEdhH9OJiRjcX8Z4QTu
 o4+VLMuwElq8cQUj5xSAUfCzzw0CShmlGJfwP7S96O9vDatJXMVGWdfkcPPnQ9HhiaHiODjSYq7
 HULAUmQQZP/rymt3rkkyDxq8yVO4JhFSNtSsXZ/BKI4NvcXgGPrsVNnER3foBgwlokOkLucuAvt
 gdLpeL8KT+mujfNNcDPmeP+zXupLzx5Sj/pztx2SUKiXYS2nqCw0TdMTL7e3HJfFhaIxQW7uzCr
 pOJQKlnD43dM6YmqhePeyTnSs5Ckb6PFGuB/lGpe4szRSralWEe9EkYMx0CO/2lcQkZNn8+pffJ
 AQgrTyxg4Yo5E+3pI8uRyZqvC7Vgqm60Zj2y3lwdqF1hcxwCs7ITgBXb2EE1zUHMrpC7bGECKH4
 JfaTPjJbgX/KJ022HTMCp0BL1X3QlhLH05r+QEQ1/nBHvC2LRS3Fns2+uGjRqXsRCjniQlBZAlK
 Ig70TUrU=
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id
 5a478bee46e88-38b181e771cmr2289665eec.2.1797932498303; 
 Tue, 22 Dec 2026 01:41:38 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337b35sm34524214eec.12.2026.12.22.01.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 01:41:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/9] hw/ufs: Add Spacemit K3 UFS controller
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261221-spacemit_k3-v3-2-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
 <20261221-spacemit_k3-v3-2-aa515cbd887b@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 18:41:24 +0900
Message-Id: <179793248493.1124038.17246420043491610128.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 16:09:34 -0600, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com> wrote:
> Implement a UFS controller for Spacemit K3 that is built on top of the
> existing sysbus-ufs controller. The K3 has a standard UFS controller
> with a vendor region with PHY registers overlayed at 0x1b00 within the
> sysbus-ufs device's standard register region.

Acked-by: Jeuk Kim <jeuk20.kim@samsung.com>

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

