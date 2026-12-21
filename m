Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2496073523
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 18:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YERn3ORE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfiNl-00079U-Ej; Mon, 21 Dec 2026 13:45:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfiNe-000713-IR
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 13:45:06 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfiNc-0007no-Jp
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 13:45:06 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b8dd58ed59so247167b3.2
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 10:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797878703; x=1798483503; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=O6VH2qh05tkZMy3xhBzz/9PzXveHz25Molq1jNsOTK0=;
 b=YERn3OREqtMEg2qS24/+eQ4+yPBeWVSoU/b7rdZVEvskSR4YQ9R70HJp7GRMIKGJDl
 4wVzQFqd7kNKLl2S9Z+lTRlzUpFsEpLEVyLk3XuWC0+5GgvsNziyqzhuDDcN0Cxg50Qa
 vENCEeY2JVVCZJN+5oetSXl/OlZU1L5M0JWhpbsbOM77gNytj0BeQw0wCdh4C2ECgYTC
 1RkLe3SoAS6rMWq8zYYiV7xe+sGIJdzmcFsOYDvLsGmrLagTJx/YW/jsDnX0nOGQ0rfH
 2UPZBAF5J7eLUBOADZBQW4Sg7/UQUDeZqmZQZDeHMMG0h0gD2SDp/mkuD/suoipjNBfi
 CNmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878703; x=1798483503;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O6VH2qh05tkZMy3xhBzz/9PzXveHz25Molq1jNsOTK0=;
 b=tpyPg0/PXD5zv0NB84UOYwqvnUCnEKrsZagsEAY1OkmrMVmJivSJPMlh/Ywy3SlWVn
 cYptN1K0hf3Pn8wULsg/ZIhtw8p9RaXInoZNa4tzC6XLMR0VlII3zPkzqufQNFMvbXDP
 JQ/4Qkc5DMf2sR+F3RV37vQ57N36ZEU7v/VWtGEQ7ihC8lUKk+sRNWtDuxwoePyjoqxy
 UhcIwfMPs/TcJ1Hrf1DhVMBeQ3XdTKzhvw06zjCpKYgG7ZqlALabZDERgRxglZ+8/VYP
 ufffhYLqQWZTAAndu2WrOBCcsdQ34f6QG6uf/O4060VeQE/oNLv8pxgJ+x4h9ANdFLln
 I8Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErGnb8o8TTqyFVdNuG1cJkSaGrD/9M6TPBatHocT4BV9RC67xNBS0hbBSRuK3ED1K9ORPUsdrTRPPcUR@nongnu.org
X-Gm-Message-State: AB4q+uGqsigx7jppzfWIHli605xae7yCbWUiyVddYdMPGsMVLHTKzjhI
 aQGWwAgOWlbDrw4U5KX21kz7rWVlxlaFP0J6I/f+5ku+yaSYiTgdBjZgI26R16toVeA=
X-Gm-Gg: AZFdTZd0OQJfWxa5dv7RmTss03O25Fgdq+fzffZrdSqQ4jgAUK62y00i6ffHGrV/VpL
 J/UsgE2Wlh324V3bsVmDGlNCwbojBds0eal6x8/LlUL9lfHTHbEwNHtAbBIk1gRIbXoTiUaX+cN
 MPDnFZkUkyOH2L1NyPzff4ktPzZZUhjuh5pMuBnQfKAHu4kT6HJhE61cjdVJ6fzdYt+zhkbhLEL
 y0xF3GdrOuM8zZz97ZcEmJVQcZcbE0Hcd/Cn8TEVkHtvtbEyQnPyKg6G/KA4KYUGfd8RSlVOBTn
 fwTiLYP36YNxBxX4/ZkwEj2mt+eOnTsmQY/w+Sy2ZJwkhc3lZumNhYs/3C1COyTeA2k+ixDT0/O
 /QYowgY7DVZ90pv8LL0/Tc0lgMQn8ym9tUlvyoCgBt8H/3752c5ALIDGf7PxSR3Z89kelLRpagE
 nbNnhCuswJ5ARBzjR10kZHdXMVxn6SwIYzQCpWKLfTTeik434YrYROm7cKLkqLkXxI4kw74ArJm
 WTKcLFZ0w8syga2t4LWQ2iUdCMHgcGK/3p0ptGRnNC8pypN0KpSZpOAH4dTjU3o4+K37H+5Q6qF
 44D44kXZJkeADNiE7OGDuCEcaX5jfejYi8ljICL43nZQNTP61ISYvFTq4c7n9Qdxd0iReIqYN/H
 oWFbTU8lti7sGd5hB3fbyVzDpvSv2ugU=
X-Received: by 2002:a05:690c:78c:b0:8b7:84cb:c0e9 with SMTP id
 00721157ae682-8b8e344e71dmr25161357b3.88.1797878702766; 
 Mon, 21 Dec 2026 10:45:02 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:2edd:6d24:e1e2:db5a])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b900c2d90bsm16127277b3.13.2026.12.21.10.45.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:45:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND 1/4] docs/system/riscv: Document the SpacemiT
 MusePi Pro board
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Chunyao Li <2799485837@qq.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com, 
 alistair.francis@wdc.com, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>
In-Reply-To: <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
Date: Mon, 21 Dec 2026 12:44:50 -0600
Message-Id: <179787869016.2639237.26233980276907714.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:15:27 +0800, Chunyao Li <2799485837@qq.com> wrote:
> diff --git a/docs/system/riscv/spacemit-k1.rst b/docs/system/riscv/spacemit-k1.rst
> new file mode 100644
> index 0000000000..59ce9a66aa
> --- /dev/null
> +++ b/docs/system/riscv/spacemit-k1.rst
> @@ -0,0 +1,84 @@
> [ ... skip 31 lines ... ]
> +------------
> +
> +Firmware and Linux boot require an external QEMU-specific MusePi Pro DTB.
> +The DTB must describe the eight K1 harts and the PLIC, CLINT, and UART0 at the
> +addresses listed above.  The default RAM size and eight-hart topology should
> +be used; the only supported RAM override is ``-m 16G``.

Does this boot the unmodified upstream DT? I don't think you need to describe
components that are already in the upstream DT (PLIC, CLINT, UART, 8 HARTS,
etc..) If anything needs to be disabled, you can mention those.

> [ ... skip 25 lines ... ]
> +
> +For this QEMU model, build generic OpenSBI with
> +``PLATFORM_SPACEMIT_K1``, ``PLATFORM_SPACEMIT_K3``, and
> +``FDT_HSM_SPACEMIT`` disabled.  This leaves OpenSBI's generic hart-start path
> +to use IPIs for harts already running in firmware.  This path has booted
> +Linux 7.3.7 with eight harts and a serial console on ``musepi-pro``.

I think you could shorten/summarize the last 2 paragaphs a bit. You could just
refer to the OpenSBI config (no need for links), and mention what options need
to be enabled/disabled to get it to work.

> +
> +An alternative tested firmware is built from the SpacemiT OpenSBI K1 branch
> +at commit ``fe3b1fbb9a216d23a70988ee516ee60771417a7e`` using a generic
> +configuration.  That source also needs QEMU-specific guards around private
> +CSR and cache operations in common code; disabling the platform options
> +alone is insufficient.  The guarded firmware is intended for this QEMU
> +model and has booted Linux with eight harts and an interactive serial shell.

What guards are these? Missing custom CSRs? Please document them. If getting
the vendor OpenSBI to work is not straightforward, you could even skip this
section.

>
> diff --git a/docs/system/target-riscv.rst b/docs/system/target-riscv.rst
> index cc0ef4b64f..4bd4e661cf 100644
> --- a/docs/system/target-riscv.rst
> +++ b/docs/system/target-riscv.rst
> @@ -74,6 +74,7 @@ undocumented; you can get a complete list by running
>     riscv/riscv-server-ref
>     riscv/shakti-c
>     riscv/sifive_u
> +   riscv/spacemit-k1
>     riscv/tt_atlantis
>     riscv/virt
>     riscv/xiangshan-kunminghu

From looking around, I don't think this exercises OpenSBI's HSM                                                                                                                                                                                                                                                         
driver for the K1. All harts are released at reset, which is                                                                                                                                                                                                                                                            
different from the real SoC's behaviour. Can you document this                                                                                                                                                                                                                                                          
somewhere?

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

