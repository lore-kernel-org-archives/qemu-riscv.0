Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A83606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 23:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=FMfnDE+D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg9j2-00089z-R1; Tue, 22 Dec 2026 18:57:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-00085d-Pw
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:38 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ib-0002g3-Cu
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:36 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b7d6fd7eb6so13593077b3.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 15:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983792; x=1798588592; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oMrVKMlB6J1Me0gcW8xlFvKIJ/YQJiyTWuDT+cnCrMY=;
 b=FMfnDE+Db+ogcrvg4dh+wJ/klZY3M5gDZSLJmP1i5hz4CNuhpeu46DL7XA9+ZHh57Q
 z4YsPTnHTsqNh7587hXHOe559sTwGuEkMpOxeJGrB5k+wyC6Xsf5RsR4opE7crnAz7Rv
 Zz+en341R4BhADx+PI420ld9I2sTBin54wvnyt+hJ+//byCKUS67fzKac3jf56XhlC/B
 ANSjHMLDNXgHTl8KAMExKSggd49fqsrwOLNiGvvuXhk2rkqLPcES9l1bWhU42rfEzAFM
 cNtXDMMPt75JplU5ht+RjMJoZv8+5W27k0zd1bgvyUWiGx//UGTapuKkrQjuvuoKW234
 Iirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983792; x=1798588592;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oMrVKMlB6J1Me0gcW8xlFvKIJ/YQJiyTWuDT+cnCrMY=;
 b=xUdQkbm/BhFrgEaFq6uko3m0hoJju89xWZVruTpWyLhKPVo9XFGXLlkIISw5Whq5Em
 514pPKUaOA+SRvfvuTt76Ob1D40oVwVNIsK2LfaNL6tzwOilL7alaPi9oM1B3rtGs043
 Dvbwd7mBEsSVPENWa0l4xU1S1xAD2t036wK4EaYbhNTyphYFfyGpxrj/GMhAPyisAKMn
 qxLlPgJoPdiGXxo8M3AZsDy2H+ajFMxxPwuSja3OWteO4eST95cNQv5sdpb8bhGWMZnA
 VzVM76SBOf+yVvlU6lfXr7xxqouXkbQCtjJTjocVCMLXsxEyrfUjNZwtv36QTd7vy30T
 8CIg==
X-Forwarded-Encrypted: i=1;
 AL+hErGP8t6CzQ71aRNf97MvKooyzjCFHosxpeXgQlRGvvZMzdoqxCV+oBFT4eceHDZuqC93gM/g7i1IIMPR@nongnu.org
X-Gm-Message-State: AB4q+uHJiJBDjM8hXP9yaD4zfFE5fUyk9g+5jrN/Xvp4Mwg2Cz/w79mB
 9DTllrTSMtiEcRyxPxhxICuM/j1vLvS7uClC7SUr5SCbqAuJGKuZSc1qz2jlsGH+1ioZcyFfVRW
 ev8e0vG8=
X-Gm-Gg: AZFdTZf97ThN6Xts/YWJ3bEPE7tNvNoWF0ql0mmjmNLL1p0HuUfJzUeuVhuf/WedHxu
 K26vIFVXnlGRKDKaRvQ94+adFv+HNwPAdwqV4ann8pcHR0lmqc/fjP501q/6UBTtA543oyO8dMo
 g2y/XvlWC4XXPHHqAj+FqoCD951BoYiyfC8GJgCDu9A2aTvC9ca9lkov4tgeA2tr3U0uJvZcLsd
 XJGzZcpanuDZCx28bVgdRvfOjw0XlGXn0R7+RL34vh5QfsCpNfO0RQyvE1ulD4IxebgcPL8AIGS
 jK+DuZ/jpoXnT5WisRGRTPc1/3Ste1x2pLE7Vg7tS5GAiTMmsC1jXR4HCgoGqtUiCHj5ULx7nbY
 S3KorP0ldRtQa1iYOPrO7rzyk2XFBbWRj0r3MYAcIvLFMxjFZRiXRUAdwOfM9xFgHdKTn9Cbi8T
 Fbyvse6+HBUSH0zgmAJttXQ3xwv3hVPVmy49ep7imkTqXK+qg45nlK7VPGhYptNyHa/bTJmYlWP
 QrdGDtGTuhTX8trujEwNqeN1uo9XiWl6qyz92Vo5Lx92GTHK8ufe84oohkyT++wWu9ABz4gBuH8
 UQ3kEPPld887ucsYrVVnAN0SgiIakxE1t6OqJOkHCfno10Nv5KpA7HqRZAPsmB1Dxy18VUto0Sk
 Q/wo4uOdWWl22cxmvcMOmarcl7gn1bw==
X-Received: by 2002:a05:690e:168e:b0:682:230e:4a78 with SMTP id
 956f58d0204a3-682230e52f4mr2211d50.84.1797983792104; 
 Tue, 22 Dec 2026 15:56:32 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/9] hw/misc/atlantis_prcm: Add boot mode property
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
In-Reply-To: <20261222012301.201324-7-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-7-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377160.625402.2813669747274047190.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1133.google.com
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

On Tue, 22 Dec 2026 11:22:58 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> Atlantis has 3 boot select GPIOs which are sensed into an MMR,
> RCPU_BOOT_MODE_CFG[6:4], in the PRCM on external reset. Each pin state
> corresponds to a bit in the boot mode field. RCPU_BOOT_MODE_CFG[5:4] is
> used by the bootrom to select the boot media that firmware is loaded
> from.
> 
> This adds a boot mode device property to the Atlantis PRCM to specify
> the reset value of RCPU_BOOT_MODE_CFG[6:4]. The register value mapping
> to boot media is removed since it is machine specific. The Atlantis PRCM
> just checks that the value fits within the field width and writes it.
> 
> [...]

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

