Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4920B606A31D
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0aCMSH7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdSWs-0008CG-NT; Tue, 15 Dec 2026 08:25:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSWq-00089Q-Q8
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 08:25:16 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSWp-0001JO-9E
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 08:25:16 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f1713db53aso1288465ad.1
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 05:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797341113; x=1797945913; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CKN5ckQWomNsoq1+vOb12OkJxNbrJQ88C24LU63lwCY=;
 b=W0aCMSH7NT8EDXndFoaGaSw8sXeSgppknOJRLmJPUL5pYZzm6fWwC1DsTdYkDDF7IP
 ydQ2/pqOSZe3VYqOJqhr/4z3ygX9PS79mmMxhQoAfxN9ozo989hBPemjvGpAaiOeSsao
 We5HLji/XsNblNPQc9tjbmUaj15skg4gb3qk6ES5UJfY+7TeQuXYbFSR3OpKb8GXhxBP
 jPv0Fz/B1KNm9rm8HpcZz4KFUf0Xd5qJT/OWTyiqq71T1MpW4G/xfbPvuhQGwHd0tw6D
 XhbEZeurq0iRgEORU05TrEtP1lQsDUtxm+blkA/k2/h5jHWklXg5CGAeDectxNqFPyGF
 8jKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341113; x=1797945913;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CKN5ckQWomNsoq1+vOb12OkJxNbrJQ88C24LU63lwCY=;
 b=SSJqsamH4AOvixKtiozqQUxnb//WQIWv+fGRdRic3zONXju9N4ZukTEoH6h5M/IBUp
 Wr+yqyaADx5LZW/U8dNZscDplnjr9ESEz5aqWiLi8WbS7+r2MuJ8H/luvns1dOo3mSTY
 jX5ibkDxoQTBd1CMTtkn1v/cZcjuHEqAsHt2TxzlX43LUmzkImnMkKSCpd/HSk7KfQY5
 lC6qLbZ4vsrXSaUvMx8L81StqrrESyZr+tiQ9aB/JJtGjZzeMxZ6vXtPIeSXHDPDh6+C
 QUzHFb11TcsrExB3cVP3xqGpoh0s43Zl2iiU9qjqInkyCOenzRPj/mhcWYubSeCbt0CI
 y2ZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEgGmoPkEtjTFbrlR+j1LpMWCHTOOGFl2f4U41mniGNQTiH9p7sBpuW24EO2QBPUY9Yh5EIjbEBvcu4@nongnu.org
X-Gm-Message-State: AB4q+uEvUcbktCJ4nQz03ZdHcjVehWgEcl3hY/SgFwCXGL/V1QdTyb1M
 /4MCD3+o7EeUm3XD0zAEh9OVxTCRTUjpKyI/YA/48Y3HcwnjfFfdd2G2
X-Gm-Gg: AZFdTZe3CSwju+PM56zpwGJE4TwBMpKNl3B1dYkKGy8EOMvCZbKU3aGXeDYVuy+Uai4
 yQxn+NcKE5JUYcRx+MIv7a/MBPEXlf15VVAIEpImEmnaMRToW6JI35sWZj42XN+o6sJ2BF59mBo
 5kVB3BN3iEfFGpvQhZjQ5i277iD4dZ1hGyUP3eBYDkS0hPjgNAnW0HOikQ9fuO/kJngupRV9kGt
 y6voyQnly1hCUeVWl82W5ClyYhj0qNQXp6BGEHz9Kvn6IU1E+USGeOa0b0tLADtYscyvht5B6zU
 Hd7y2hUd98QgX8S5MT++F/bVk5RvPOGYkutTSHMkRxcRtV/W0w3/uwi8BlemYobUxFENYpgpAKo
 WtNBbOsQoYXWXVWO/vh0umQxRXNlLnmz+T0BjdC0NgYDuBHTEOhgIO0qXr9dBKgLTo6RSD3qN2C
 QNCrTxqXsAz2x/uukJT+gWR+N7oOh7a9Lymq+IYHi6e0uxlVHUebON2wobLbCfA0GVs6GPZPR++
 5ag+3sqJZEqKYtG1L25IxAFOF0zbZ4Ckysy8kIMM8syvxpBaXfthFvHEvJRNFnoHyeH5lDNDaNj
 xdGRdPgHXxmThyaEXkuUkZW5uLzw3n30sM/lroZEua/R0u1RB/CExxaSLlHaGZjlarfCDhGnnH6
 xLFeTY3OYPM5pG40VillHKTHQgDItk5LSYaabUb9r7phr+bDUUAMoUEfFoLSPJOlT
X-Received: by 2002:a17:90b:4a8f:b0:3ac:9c37:9422 with SMTP id
 98e67ed59e1d1-3b931331f08mr3591841a91.2.1797341113111; 
 Tue, 15 Dec 2026 05:25:13 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([123.116.41.212])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95e36sm4159938a91.4.2026.12.15.05.25.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:25:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/3] hw/riscv/k230: add IOMUX register block model
From: Junze Cao <caojunze424@gmail.com>
To: Kangjie Huang <flamboyant.h.01@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>, Junze Cao <caojunze424@gmail.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>
In-Reply-To: <20260813135717.2758-1-flamboyant.h.01@gmail.com>
References: <20260813135717.2758-1-flamboyant.h.01@gmail.com>
Date: Tue, 15 Dec 2026 21:25:03 +0800
Message-Id: <179734110350.5774.10025846426628062837.b4-review@b4>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=caojunze424@gmail.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 13 Aug 2026 21:57:14 +0800, Kangjie Huang <flamboyant.h.01@gmail.com> wrote:
> [...]
>  create mode 100644 include/hw/misc/k230_iomux.h
>  create mode 100644 tests/qtest/k230-iomux-test.c
> 
> base-commit: d49f87606ac1a6e15701b26c1b16c5d7e948ffcb
> --
> 2.43.0

Hi Kangjie,

Gentle ping on this series -- it looks like there hasn't been a v4 since
the v3 review back in August. Are you still planning to follow up on
this series?

If you are busy or no longer have time for it, would you mind if I pick
it up, rebase it onto current master, address the remaining review
comments, and send a v4 (keeping your authorship and Signed-off-by)?

Thanks,
Junze

-- 
Junze Cao <caojunze424@gmail.com>

