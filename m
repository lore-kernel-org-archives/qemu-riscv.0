Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD41606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 19:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=DzfE9hsu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xduPW-0008L7-HP; Wed, 16 Dec 2026 14:11:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPS-0008GM-4p
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:30 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPP-0004pR-Gm
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:29 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b4d86f5328so20442237b3.0
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448286; x=1798053086; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WQErd8cELhzPSYyVsonQyNMm88XxtokMX/nPzisf5nU=;
 b=DzfE9hsuXg8BkibEPlQvQN/q32p4tNTafTO7GL78AZ6qPpVY2YvL4O89CttE9s4BZs
 Mq7kfacsyuR59pJmEDAHOtDW3PBHONA/ft7p3W2VpdHlGzeKoVUQXyb/UxdFXxSlPI9w
 Nzhk2lIBB4BBcqIgU3RVZXeYolb60n+zy+xCbwyDO8cXVzGjyncREb5acCPo16J4LnPi
 vkV2Ty+ga0ZH/LND40BHy/lhpuWpDDCJbab/ENIRGibMAAYAQscbhwaZK+5VRzKANKFO
 uSAl2Iq61uRakI3L0iXu42wyGAJjWTk+68S9TqBcfwjqVhwGpTm3JNYIPjNRulneoSCe
 mlMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448286; x=1798053086;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WQErd8cELhzPSYyVsonQyNMm88XxtokMX/nPzisf5nU=;
 b=VqyCFD62fqtZv+ZIHgXrQB4GIbiFwsCQu+RtNIpCRO0J6Z16QVQMeYGf0z1YB7jIqq
 XySbvq0KdqLW2y/a5ZJxisj+aJnBl+9s/KFPqLZ2kmmaTe47Og7SEDhRV/69jEJe6UIw
 7I/rM+ANtYAy/ne9bdWu03pOWSLZWfRnYMrLgk+fzLWQnB6HaoYYB2LzRA81o5LBko6H
 9uJqCqX0EMiZ7fztBkvla3MoHvi3/zm7Gh9iLk7plYHkcBxFciUwAYsuIktV2qE62HkP
 rFZFYeuZGkpPcacmuLta/YOEVd7puclmU2nW0ntRg6/ti9d7TuLmyZzZikk3CK1IqOxh
 c3uQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHhTuZys2BTjnByTCEW1BH2VTn2SBIVuc6lPPLCX/AdsSrT+a9Of71u9SqRXOazLc3QjiQTfc6nvkS8@nongnu.org
X-Gm-Message-State: AB4q+uEwFY/Q+5qFT+vo23zSVy+78ZmhKbWOfKzUU9H04+EyexSUVmHe
 DdUhIfhHun8ydZnZUIuZR7Q2r3SbxtKkwVr0boaeHj0QxyaqBoXJCaHyBR3Jux5S7Y8=
X-Gm-Gg: AZFdTZfjeockEvU8CsReY6N4g0Gq/n46pL0Gtaa0bj29bJ1mAg1DVmf7zS2jR03EZ4k
 Bp3uqEqtAzUqPimFYq7BOktKbU/TqvRJKUDWD2Vu5A6Chx/IbvdS9FIXNMfhMsekwR1VFCDzfkn
 VHRamNm6Q7fyrLNMYuNISg36P+T4/A0L58/bhcZvcVa1HMpo8z3msP+8pSJTmTXvVIaMxXgQTOk
 8XOBJgwH5rKvQ+cNzjy4XvjPHIcyMlicB6xMS1mIa4l21pDOVKW8dkjVdo/S7W5fQz58RDfyQeL
 6HxkPRAmf6Q/x4876BYvH3gdk70aODEoZlzo15REFlWIRE/gZ+4kHso+1WSTslnYP/b4o2zZQ1I
 4YquPIUVfjsaXzeMHDcCSUsVzss2kY3uS+yuc1EtXg770/NGOQrv760nRo3Ov3q6zGI+bsiMupK
 OnJX8s9XcqFj8ifEOJYn339Bsm58I/Iy3sUZQy7ljRxrwJxR2vWD4U+z2D8/gcWolvTguu0oWY7
 DpyAZfSnK7Dw2gmxMsn23I3TG26GIsGsbHODVV16ErY6CZR6ccP9SjFy7RNaFOhyZ2rms+4VLOb
 JlKP0Ch/BpWUrmcxOG13v9UPNr9npp42xm48INHl/N34/9v2hrr6tnx219q35NSFaDe465orS7M
 WP9VOYIwSgq7aJzVBtLR1sWSP
X-Received: by 2002:a05:690c:6603:b0:8b4:d26a:aa7d with SMTP id
 00721157ae682-8b7bb354be2mr16597697b3.56.1797448286428; 
 Wed, 16 Dec 2026 11:11:26 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] hw/watchdog/k230_wdt: Fix k230-WDT MMIO size and
 remove unimplemented stubs
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-3-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-3-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827750.1512119.1035292458510775303.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112c.google.com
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 02:11:34 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> 1. K230_WDT_MMIO_SIZE was 0x100, which does not match the 0x800 size
>    defined in the TRM and k230.c; change it to 0x800.
> 2. Remove the leftover unimplemented devices for wdt0 and wdt1 in
>    k230.c.

I think these 2 should be separate commits.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

