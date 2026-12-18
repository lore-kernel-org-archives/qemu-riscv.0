Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B55B606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 19:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAbGt2ZA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xecYL-0007wd-H1; Fri, 18 Dec 2026 13:19:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xecYJ-0007wD-Bo
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 13:19:35 -0500
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xecXf-0007Ma-JM
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 13:19:35 -0500
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-94bc68130cfso198259185a.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 10:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797617922; x=1798222722; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=721kGJVTHUC+s99ldXDc4AZ+dnH+cv7EqIunhlUSsvs=;
 b=NAbGt2ZAyP+Iunu9g1eq7Fmll6bE8BmA9NUCm1kM9xq9NKjxpvoCPGLADzz33LcZJ1
 1uqHPMTjC/y5V0bX5UxG94pHBzf7bI5HKRzHqj2qWve1OLhOqE1lWH5UcybXyKo4WUHj
 zPr9MUejosv2rOFjHnN4j/1WDUlGOCSVe1ej4XhjkCfiNa7K0GoGe+nw02NlToYs7r6r
 0i/buyTNaRREkUmr3bgvJrHQFNMgipqoG3cdRePKvVYrZE+VFfPOIfyN90E1ChIcaK5c
 9ZNMDJtrkgA9d2yniV104VEbEb1C4zrC6tdpBa/tGShRzHmLIISmOOpUsSOaU98Hri+/
 RQ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617922; x=1798222722;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=721kGJVTHUC+s99ldXDc4AZ+dnH+cv7EqIunhlUSsvs=;
 b=Ug6w5J0k/qY/drdeQb5v4ojrxt9IVzBX13WYHOF1Thv1uKgCKK6EsoznFtefjXwO9d
 KNZdoxq+SAvnlh48oUgXlvP/tXhql+nUGP9HNG67QNrV2iUktAI4LYpr2LCg3OQRT6LA
 YliZWsipGaBUNlo1EvKFq71JpAuLL6wrg5e0rUyIS6X33Gb1jvscyzIoYyTBnc5FFLHi
 Vmp1xUJaD6SpPcqb+/GnwiASf92StILNTIiVA3XiFWKPG7pvyDK+/+E0RZq4Zk1lMMal
 f4CpYzfycCrzpR9+POBsXKt1TyME1/HHmJHslWji3l56lDsmjVVRzpDrK+WmWJSRLvAR
 KoDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErECLf/t4qEMUaRUfL42wMF3hFW4BG4dww/c50sjvjse+AvHa1S7xfkLExicBL5oCLFIBKhaQ34p5q9V@nongnu.org
X-Gm-Message-State: AB4q+uFiWlkI5xnLSKDilUzVMJD6nD5sKonb8m0HJh5gWhbxiZQyZvt0
 OrFt+eGkx25nCeNyJWi0PMjJIdGUaBCIOPbvvg+lc+nm6ym1O12S9nkrhAvs8A==
X-Gm-Gg: AZFdTZeeB+FcZfobpS3mPCAbDaer/GAfzfz82b4QOA12cY07zEwYPe/trJHUaKsKiPN
 ZJjBNJMHEDhRLnFqLVPvpqBhQJx5L73n4saNh9shoi7p9c2UtGUC8jRIW4D7ZLf6Gq7Y99fvVIQ
 MK32l1LGzT35N+Bnu/VNxQoAgZmgPuXp4UPS/yxzX0dF8GeQ7wo4f8m//PDHOni4Y2QVKpNL+tG
 pJBOgVUBxSRHtw2p9RpHjhZ9f19ugz3fwJY7mZDmXdwN1+FMOzJnug8MxmX4zB3l7gvffpvsrDl
 TaG+9Y5CHOXd0qi65Vqb5G3+P0aKgv6coV1JGgB8X7gCGG5O/q8C0TXGHyliGKM/smJg6Zw/Liy
 0Sg8p1CqUZ0Lj7b94YXKyyY0Z16LPN5EwApLTn2hWeEb5UkdDi17khHUhI3V1OhbgxjMGctUR/W
 zz00xff0wnZ4MC+6g03gvhybx0fEWgs7v+P7WK4RwgjqTPn3LzSqmm1XhnPbOsiTYQDru1OjnP4
 yiF/jRk1LwvL/1/SpnIXBC9ukGStF11hz5PF1hig1EkPdv96PhMgZguYu0NNTTFRawFvq0oQOtE
 FD+87LJE4OOjbXOXx3ZxbilTABOeRSndsXf2YRtJ5qe71Rl+ntJg4kZyROdtFQWgT7wEfDUmE0b
 IMYvcXGXFQe0GZRWGe7sj7pKQ3OChKfw=
X-Received: by 2002:a17:903:37c4:b0:2f5:7bd4:c728 with SMTP id
 d9443c01a7336-2f57bd4c7b3mr18281445ad.61.1797615602830; 
 Fri, 18 Dec 2026 09:40:02 -0800 (PST)
Received: from google.com (61-230-28-125.dynamic-ip.hinet.net. [61.230.28.125])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56697sm99737045ad.30.2026.12.18.09.39.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:40:02 -0800 (PST)
Date: Sat, 19 Dec 2026 01:39:57 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, qemu-stable@nongnu.org,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
Subject: Re: [PATCH] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
Message-ID: <ayVv7b5C9rpFCKkx@google.com>
References: <20261216100855.34564-1-munkhuu0825@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216100855.34564-1-munkhuu0825@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::736;
 envelope-from=visitorckw@gmail.com; helo=mail-qk1-x736.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FSL_HELO_FAKE=3.296, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Munkhbaatar,

On Wed, Dec 16, 2026 at 06:08:55PM +0800, Munkhbaatar Enkhbaatar wrote:
> While looking into the implementation of Milk-V Duo I found that its

Thanks for the patch.
The code change itself looks good.

Just nitpicking, "While looking into the implementation of Milk-V Duo"
feels a bit redundant, since we can tell from the subject prefix or
diffstat that it modifies milk-d duo code.

> timebase frequency 10MHz does not match the Linux timebase frequency
> 25MHz.
> 
> https://github.com/torvalds/linux/blob/master/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi

Also just nitpicking, the file name or path in upstream Linux might
change in the future, so I would prefer pointing to a specific version,
such as:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi?h=v7.3

and marking it with a Link: tag.

> 
> Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
> Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>

With the above changes:

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
>  hw/riscv/cv1800b.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/riscv/cv1800b.c b/hw/riscv/cv1800b.c
> index 9386c40de8..7fd971966d 100644
> --- a/hw/riscv/cv1800b.c
> +++ b/hw/riscv/cv1800b.c
> @@ -19,6 +19,8 @@
>  #include "hw/sd/sdhci.h"
>  #include "hw/misc/unimp.h"
>  
> +#define CV1800B_ACLINT_TIMEBASE_FREQ 25000000
> +
>  const MemMapEntry cv1800b_memmap[] = {
>      [CV1800B_DEV_TOP_MISC]     = { 0x03000000,      0x1000 },
>      [CV1800B_DEV_PINMUX]       = { 0x03001000,      0x1000 },
> @@ -79,7 +81,7 @@ static void cv1800b_soc_realize(DeviceState *dev, Error **errp)
>                                 RISCV_ACLINT_DEFAULT_MTIMER_SIZE,
>                                 0, num_harts, RISCV_ACLINT_DEFAULT_MTIMECMP,
>                                 RISCV_ACLINT_DEFAULT_MTIME,
> -                               RISCV_ACLINT_DEFAULT_TIMEBASE_FREQ, true);
> +                               CV1800B_ACLINT_TIMEBASE_FREQ, true);
>  
>      plic_hart_config = riscv_plic_hart_config_string(num_harts);
>      s->plic = sifive_plic_create(
> -- 
> 2.50.1 (Apple Git-155)
> 

