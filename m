Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13032606A333
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=M+skn9av
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg9j7-0008Cb-OE; Tue, 22 Dec 2026 18:57:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ii-00086R-5H
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:43 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-0002gF-CE
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:39 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b7d25a7276so12033717b3.3
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 15:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983793; x=1798588593; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QrrMQUWxj8wKnZLbIkVjH7MF2k869B/5P59kGigo7cs=;
 b=M+skn9avLHr/KluJrH99xlUwMKcfFEg/ZzvCdDvI69PIGYNFDiB2kq7iDB7DWLON59
 zCuBwMD22Uz/po+StHOPyGOWJJfaNYp5oQEY5sirNNMaQw+zdnLFLbgbd0B39Hlf2O1S
 fqwJxQ/N2qgJYonPUCo+OUMU7/UP9ULb/jbKIe631EYcU2PGwlmzMII2hx5K2YyPTnOu
 Ec3y8EEhszdktLryojqgQiKbcziQBMFezcsoTiUXiL8A+DtM9ihEd54Z2X7+si2pIwPU
 8YohoPb980SheXKfnA/feDejG6TQatIcbhM65c/GHK1GTTGkBbmxMxkhVxHAqT2iVtHq
 UEDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983793; x=1798588593;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QrrMQUWxj8wKnZLbIkVjH7MF2k869B/5P59kGigo7cs=;
 b=LWhfrRuEok8wTkBZrVVFV4XkcJbhvnJY+hYEdokybVoRhkkYDbKR7o2vN9Gzpxr0gF
 D+eRRoaD9lMsn1XBDkk83Hgw7AwZxRnD8OauKS+ir3rCJZruHUdBnn87kdcZtN9qr2WK
 Y854NoUR5/7CxgMsEbIrrjxLAHQ343HlB+lbnWqJyEj/1WEiKZhe8WHHRpQXkuBPX9lf
 29AVOO30eOrpPGCgwDNgOc+490HVCGz84V5WoNeTyjPLwuK5PY5dyQ/UT/bXvJzI+r/K
 Z+tCG2XtI0F0T3cQKyaGOxez7w72RFVMDfWdwCJiCruB0MrIOtKisBYBMjmQ5KRl5mry
 z4lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMUXEgz93zHnj/0a5OiOmv1gdq9+yFeNAzQdO0Jn87LuJJcKcyXubD6+fWVlhCiPJTnDTmiGc13F1f@nongnu.org
X-Gm-Message-State: AB4q+uGzWV2iZRao1BNW5cDw+VRjtEj/AE/pFNKSfitsfyXfK/n8rpUj
 WlRLv+9jrsmXUb5Khnpe2SXB/svisEgmLSmPEaIGpRYhpajcKibwk9cGdI/iaYVZmSt0+M+Qxd1
 uYcVtLi8=
X-Gm-Gg: AZFdTZc5hU4t6WsV+FP3eqqi6D/IrP30sETUXg8r9l5PqtlvTMcpNcZ8Df5g+1lnWg6
 6+R8U0clUS4HRSjhUXt/O0IkCCHYSrGdRBjUc6qhcMSMZiM57FCu0HLseVCIu13JimjENQYpK7K
 xuPNAZCJ1dIQlueVJZECO1yHD/FTcH7oLlLa9jnKRAmei0Lv0uxiUg7RJvSCAV6OUkFoYjexyUh
 3FyN3Vlf3i33jvv6KEKiUls9neqT8J5I+hVRa+k1Ipc8TT8yMxLMYSP5+vdnSnS4ae0pze6nqF0
 7z+5mBi2o66Sm9qvSWxORrazIPOuAiQsCi1ls7XP2R8n5spVObSaXgG4K/n1SNkBePrUEXb4nZ/
 rrtczIg4rdSNOnQKkr5JT0uujDottgZ7rOne6ypNY+jQy3KEAqw41CtUthQ2P52goSeIXLOsnLh
 N7BxuHm2yNgBW15b5oe4shqKjQK8kGMN42T2mWVuUz92jXpn3ycvzWXGU99E1/ZSk9caY0g/yAZ
 eDrz0mg1pEplm/Hiye3DtlsgFtSpxjcOIF5AAKGWuY69TYEKhdI7mTU8TedlGSZG8MDYS2QO5BK
 i0I6AkhYigFpgPph6wz9RzVN5SbjBTYAPAlIb8apqeuBBFt6Sk2GloAYe/tY4zmtZOXzrs8b6Eo
 nJGiChcBfRGG3vSvrclPmnyVeWmuOKsLXYl+bjR6gHnZRq9k23XA=
X-Received: by 2002:a05:690e:1202:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-6820ebdf884mr1080244d50.127.1797983793109; 
 Tue, 22 Dec 2026 15:56:33 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 7/9] hw/riscv/atlantis: Add boot mode machine property
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Portia Stephens <portias@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>, 
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org, 
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Alistair Francis <alistair.francis@wdc.com>
In-Reply-To: <20261222012301.201324-8-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-8-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377161.625402.8814149802629053950.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1130.google.com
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:22:59 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> Atlantis has 3 GPIOs, BOOT_SEL0-2, which determine the boot media the
> bootrom loads the next stage firmware from; Ymodem over UART, SD, NOR.
> The boot mode field holds the value of the BOOT_SEL[2:0] pins, sampled
> at external reset. The PRCM has a boot-mode property to set the boot-mode
> field but the machine never sets it.
> 
> BOOT_SEL[1:0] selects the boot media
>     b'00 -> Ymodem UART, b'01 -> NOR, b'10 -> SD, b'11 -> invalid
> 
> [...]

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

