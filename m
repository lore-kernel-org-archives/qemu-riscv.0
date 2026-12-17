Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1620B606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 22:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Zv4/zn1A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeKOA-0003mR-Ms; Thu, 17 Dec 2026 17:55:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeJmG-0006Az-10
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 17:16:46 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeJmE-00008E-9c
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 17:16:43 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b51871c5c4so109357b3.1
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 14:16:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545801; cv=none;
 d=google.com; s=arc-20260327;
 b=qDpBNx2M2hVygDMWwFDVPo5YWH6GZxarccDXf12nO9r4Z0IzyGzLZ0otrwlrfAGH1y
 p0MPXUEHlb/tn2KQzFF2O0CdlMS12esLBTVdOPhdxEQ0+9/1odsq2PAe+5xSwwM9CAeh
 FYc2WHMgQ+gza6jjvLpu/ZYuIleH1X/aAmEZQpXp8j8iB4G9zxcvgrydf1p5KzSXso+l
 7BM1Vd6VgWAhF4fUI3GsMyuwHAwItRihRTjG/i0DlvGn5CRux+ri/Yy+skkdfP5uig8S
 uGGTjC9kbnrwtCmGFfaQqLLpVxe4r4izsyJxyK3cfmgMFJeMz/t7a5OuFZl0bdFPoF6Z
 ovIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xAoArRCGUSxLlM/u3v/sf1mZZUU+6qfcPgqIilnoUQc=;
 fh=ty/WpzjwOZDaw6CfLwY7Bh+IVtyskB+cGMcBqxejKWw=;
 b=OM2n7Vi9gesQMLVYbs9FE/zv0a9k165nZnqKtLvdpLXr0uUr+fAtgo+40kQgX0rDTm
 3ZO8Cs23L8ByT9mdM9C93aAP+oV8bS09HQsnyEvEF1SS4FuT/MABR2J3z1PwAUZSovpc
 T+scY+rNuC8U8HMshT/jTTa7aEsXAyiSlZRwHNDEbcDUBOWbZSb98ehEcb+hZKx5+uNH
 F5WvlXC32Az22g0hGXjbSRIOCkW3WzyqXscQhFAauXnAedJWmaVmyTXEPFaa24QrZ9Zi
 O25yoL/LgklilWF8plQk+qvEfEHuG1PGbCTn3NWGr4J9mvqfCCBUqfxz6o323skmXtYS
 oR4A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797545801; x=1798150601; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xAoArRCGUSxLlM/u3v/sf1mZZUU+6qfcPgqIilnoUQc=;
 b=Zv4/zn1A26bHOc9A8YQrjmNOAI99nAg/Me9miWpOug57gpZouCXHX9VwWX0aB4Gh31
 LT/lk+dt3JXNRU1dmMOEeoF8jRRv1+wP9eSMDpkxqYcLltrL7eaqH80WFKVCHCd+yiae
 x9tBSFRuuvAK3rSHNKXrfiA6gtaeMogvgIUBl/kChDPpHqjWUNRF8LU6WdRTqUdu0AL7
 Bx3Pzx2ptjdAKHKRWkNMrsTTp5NFGNJBs+orw32YHacti8IQOVEF0f/SlKO0rJwT7AtK
 zPM7klpUeGWSHd/szORNmpLumF4hsWtC3mrMO/DUxW0PS3vVCkPZWydMMYA/BHtipmSP
 GbwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545801; x=1798150601;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xAoArRCGUSxLlM/u3v/sf1mZZUU+6qfcPgqIilnoUQc=;
 b=ChlLIPcl3NS67e5QbL65/gL41Pih6C4FmfFG9Ijp0NjcgkdPGy8BkIbyuj05MgpNhj
 z2fEPUQNNvUhHjQGqaTyzTmtv8OWsMFmDuBl7zvDgkY+MgENRFjUPAgEzOmDB91ws9K2
 yWabd01m7VysPJW7DyaqsCVW1IQeD7JLku1Bl9axFSWO4zvbkuuvos7ipmHRcZtfWzOl
 sNcIAle+et/2+JCcdBjRLLUQs7VudFMTNw/+UcqVvsyQ1cL1rvNzsu5CJpz/5DXQbud+
 sI0/wm4KBuBe/5rn/a20D7fBcOdKjLo6g+1TMPop+7iZlOaC9nk7qVPP/SOBiUiddrh4
 wEZA==
X-Forwarded-Encrypted: i=1;
 AL+hErE3JpBQE69KEtVd6en0ppGNafdRkP/Ner39V/epvrncoyeYCat2aBjcbkdiCxotx/CJXNgia8scB4cU@nongnu.org
X-Gm-Message-State: AB4q+uGcT676DlFuuDn3UTpWMPAcLoqkjVMuyHfq8BBr8iqy+2ON0Z+D
 2GEPjsw2OK6zNeEfsMa0cjJhyTMqTjRdC58OukMy2fskC2U67MwH8hLo2y+y9P08bB1WaMiNA+Y
 D2IN2CeqmdmdZl74Lea+Tiz7vZGcpNJQR3ytfgPlNIQ==
X-Gm-Gg: AZFdTZfGm0v4mpNNpz5lyGWo8+2l36sQmkTPeieEVal+DSFRPxYVjm2Gdse91Ow/4aN
 5mLqLujPkh6wofHgIK64eO4Td7v0KPCvcF91snYmInzaRfe2HGWjlngtmPazofODDsEtyhgzyD9
 Ho3wz4LpBALRE723aSkQ3gC7sQei1bF0591Z3dRbTP517p9Q7WJv+STm8vWf0SeaYHaKiNlsItg
 5kronNct6NV9Eg9Q57+kkk/NHgKfq42zFFEIw4mZmJsMmCKr9PBHs2nmrLWSHl64SwgfKSl+ef7
 hoF/rLHToVmH0GJEJDvfwtDZEXkwOan/p/oJd7/dEuUlAcWS8DFSoFv4Ms4A+wJ0u0/5B0T84tl
 b20fnDc/clUTLFMyOWGHE1vcIcyUK7EGjzocdDQLx3wiDG4tD8gUA3Jfr8Ap4icPdYqwyhGJ737
 TbBb9RhfeSDuLQvf4kJ7oqJ2ZI1rBrqQIlfOCr7QdvC0u8qg==
X-Received: by 2002:a05:690c:f8d:b0:8b4:cd96:e2dc with SMTP id
 00721157ae682-8b7d86a7b91mr13661307b3.3.1797545800999; Thu, 17 Dec 2026
 14:16:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-spacemit_k3-v1-0-e911d6e88542@oss.tenstorrent.com>
 <20261124-spacemit_k3-v1-3-e911d6e88542@oss.tenstorrent.com>
In-Reply-To: <20261124-spacemit_k3-v1-3-e911d6e88542@oss.tenstorrent.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Thu, 17 Dec 2026 16:16:30 -0600
X-Gm-Features: Aa3M54p26GnaNxkHMsGD5FU7I5xM_IZBfT7PYN6Q0Mgn6hpaZ6HKgBaX2IopJyU
Message-ID: <CAEev2e-u-hnvqOtgPXGHv0_AX_5h1y33pgbQjG9vsHY_AWMo8A@mail.gmail.com>
Subject: Re: [PATCH 3/8] hw/ssi: Add Spacemit K3 SPI controller
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 8:37=E2=80=AFPM Anirudh Srinivasan
<asrinivasan@oss.tenstorrent.com> wrote:
>
> The Spacemit K3 SPI controller exposes 2 register regions. The first one
> exposes registers for SPI operations, along with a LUT where multiple
> operations can be programmed in one go befor execution. The second
> region is a AHB memory mapped window into the flash. Only read
> operations are implemented for this window.
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  MAINTAINERS                      |   2 +
>  hw/ssi/meson.build               |   1 +
>  hw/ssi/spacemit_k3_spi.c         | 273 +++++++++++++++++++++++++++++++++=
++++++
>  hw/ssi/trace-events              |   5 +
>  include/hw/ssi/spacemit_k3_spi.h |  49 +++++++
>  5 files changed, 330 insertions(+)

I plan to rename this model/file to fsl_qspi.c. The k1/k3 share this
controller, and the linux/u-boot drivers for these are called
freescale qspi. So I'm guessing that this IP is more broadly used.

