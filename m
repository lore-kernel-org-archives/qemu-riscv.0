Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844966073D23
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 18:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Jk7lFHvJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfiNl-00079X-Kf; Mon, 21 Dec 2026 13:45:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfiNf-00072l-Uw
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 13:45:08 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfiNc-0007rc-PP
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 13:45:07 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b7d6fd7eb6so394337b3.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 10:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797878704; x=1798483504; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UxVQ+rcpV69DHbZp7Vdb97ycMdvWacqDSsqt2zeZF7E=;
 b=Jk7lFHvJUwqtaHUroDFmRYLXs+Cn2qIZlhkLXLSQtrcwV8H/OdzekRYcV2XaV8etEj
 wKcn/axc86xlYxnz5+8Pcb+BsAhWk6Jo1GQu+LvYYrlNBvDMbOwtFJmy/H+aDyCXv1Xc
 Vdjc/PQ4jV2kZ2tsJcw/rtZ5b7TuitUVUfuommYToVqcFm946LcnEqfvw0LRisjredIy
 Ob1hCKLjkeL48SvRJyzLeg6XASkVPiGNyq+TAZBt0umuSVcoQSpk1PLzhHX4DXVPDhPi
 zKm9zZEfHZ8ctnXGEurVosWGnyAW5Quh3WE6RPsj5LQdYdA+8kNnmRJXDXDtC3GVHC3R
 RWCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878704; x=1798483504;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UxVQ+rcpV69DHbZp7Vdb97ycMdvWacqDSsqt2zeZF7E=;
 b=Ir/PyQG1z25pasEbiZBftMNy6hfJxchupxYWRFtewmrjdUHj1wUKgvAdL9Bp4FnY5k
 7QA1rnQJAV+dY0BJkEPzGL1BeARTXuN535ygQE3VmfWrJ4fy5HgexISzogOXY6DrPlZY
 KAFfNiLYL1m6zQnDRkZFyY8nsFv0rhoKcXMhm/HzGZb9lBUtb/dOVdEyyDYpQqbi/fSA
 qGmcmpUWP0GQPirK6RKo2OJsDgSFHqKYuNzQo6vow1vt0SOTeFQcGQP43q5ExmjJUehV
 E0Jw3nffqvqrhtl7ffWSGMGIEqexm/4QCn/e7KHKCLcpilG+DrjxLkt751m0Fv0OXBY4
 neMA==
X-Forwarded-Encrypted: i=1;
 AL+hErGeGZ5jT6kZUXx5jSYhvQysuXT6oKVs5jzlAmyuqSJzpw2mtypD1J+HzLFK+HGMUmh6LFS9DIJhU3M8@nongnu.org
X-Gm-Message-State: AB4q+uEe2SNg5vt6j1cOCllvbFZRDpU/IwCF9ELR6aOhStWBkOZAiTw0
 ALL2tgskXC7m2jdkDEqOWD+cBSeGZCAPMUHGRGzZlkoVk79fvuFyfXky8DmFi8tyPn8=
X-Gm-Gg: AZFdTZcBKSjkdr3vVGSgKR/Ek5sFDeYONSS7Z0nvdV9iFmJxSkhxD86i5DJjIqhiGEY
 XbHOMudwmpz6raSYCS9lreCVQKlF5YF+Yo8nqSabFBWvYrnRmlLL4VsZtxdhlvhYlTQe2SOgaro
 ufF3F6ZycIdaPvImS9+9WmCCQdqQBeONpMWCj1YYlE8R0TpH4qHLDugFn3JlxzVBGV7RiVRtVYK
 TR8qPVdygOdGg5ljyRvNuVfWVREhnrN/Y8toLgys9pXmpxSwkbGR0TxqxOtpd6yjDmtZT9hcOOv
 o2FL6x90MAOqk5VAVCALXa7ISpamIHn4IeFHcuho7OwQ7OnNFOfu9pc5TbQKse8pU9QgLUCDuXV
 AVnzc8y/2rxOmAGFEuhI892U+2ehLGnGSK5/rOg7Qr/mvERW9JplpINxWtpbAqhXW+z13qIKlyr
 8b9yo1VfZQJEAedSkQdHSTURjpxl9F2z3ICkS2401c2CVdVn41N6Vb+DSEnSII2XBZg+Fdy0C+R
 uXIWVm3YR4HzZ/EaCDNR4GX0qzwMxb20+rLj5UviChcf9TcoOS5ZcGznZ33zZnmgSu7P+pKZASu
 IxlDIplJCZo7JSOVrjBC0muxFuuwJCs6n45wdDM1y6iI1FEseokve0sP5eIJY+H6xyXuBpYiyAj
 EqsxsR+Ig0OrOzV9xyGrUbaogKK3QAA==
X-Received: by 2002:a05:690c:7483:b0:8b7:b605:4f12 with SMTP id
 00721157ae682-8b8e4e8a1b0mr18644077b3.64.1797878703459; 
 Mon, 21 Dec 2026 10:45:03 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:2edd:6d24:e1e2:db5a])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b900c2d90bsm16127277b3.13.2026.12.21.10.45.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:45:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND 2/4] hw/riscv: Add the SpacemiT MusePi Pro machine
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Chunyao Li <2799485837@qq.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com, 
 alistair.francis@wdc.com, Paolo Bonzini <pbonzini@redhat.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>
In-Reply-To: <tencent_3681C75DDA24079826BEA027C6937BD41308@qq.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_3681C75DDA24079826BEA027C6937BD41308@qq.com>
Date: Mon, 21 Dec 2026 12:44:50 -0600
Message-Id: <179787869017.2639237.16394919393510540571.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:15:28 +0800, Chunyao Li <2799485837@qq.com> wrote:
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc4389..160f8a70fa 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1913,6 +1913,16 @@ F: include/hw/riscv/cv1800b.h
>  F: tests/functional/riscv64/test_milkv_duo.py
>  F: tests/qtest/milkv-duo-test.c
>  
> +SpacemiT MusePi Pro

These files contain the spacemit k1 soc and machines using it. I think it is
more appropriate to call this "spacemit k1 machines".

>
> diff --git a/hw/riscv/spacemit-k1.c b/hw/riscv/spacemit-k1.c
> new file mode 100644
> index 0000000000..8246763651
> --- /dev/null
> +++ b/hw/riscv/spacemit-k1.c
> @@ -0,0 +1,643 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * SpacemiT MusePi Pro machine

Same comment as above.

> [ ... skip 50 lines ... ]
> +
> +    SpacemitK1SoCState soc;
> +    MemoryRegion low_ram;
> +    MemoryRegion high_ram;
> +    int fdt_size;
> +};

Should this go in the header file?

> [ ... skip 100 lines ... ]
> +    }
> +
> +    return true;
> +}
> +
> +static bool musepi_pro_validate_fdt(MusePiProMachineState *s, Error **errp)

Why do we need to do fdt validation here? I don't see any other machines doing
this.

> [ ... skip 168 lines ... ]
> +    }
> +
> +    return true;
> +}
> +
> +static void musepi_pro_map_memory(MusePiProMachineState *s)

Do all these functions need to be named musepi_pro_xxx? These seem generic
enough to support all machines using the k1 soc. It seems like naming them
spacemit_k1_machine_xxx might be a better idea. You could then define
musepi_pro machine as a separate subclass of the spacemit_k1_machine. You
can look at how the aspeed machines do this.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

