Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56338606A69D
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Y+ktRRly
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xg9j3-0008AG-CF; Tue, 22 Dec 2026 18:57:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-00085e-Sh
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:39 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ib-0002fp-Aq
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 18:56:36 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b8f515db4bso11937727b3.3
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 15:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983791; x=1798588591; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LvRH7gejgUJXbSXTHpBxIYFVVYuOah0GURMy3U1curw=;
 b=Y+ktRRlywOelc8F4kjL3QBjGFj2W5xlE7yfkj1wV171sAi9h7IL3sHEBacBR7xeAc+
 Hl913ZPNwH4dYaeQuuPfJ4rv2h7brOR/bNW/0nDE+bsacn/HmplAtSHnaz7sUgPBLKJD
 rpQ0Z2z1uFsqrw7nxrokk9CXaOGsdbjIQJt2QbvkKTOc9fOVCMNiQtgcUo3M7gcWqMrE
 puWT3tW5l+u/qfKZOAB+0+V8fFILOLdPBTBMop/tyy+PbJfCYDET4gYxF4SqHnd91kUD
 mHtbordAHL28yEVwFtaEesG3Z0RC9vG0ck03EVpIK+i4h0eK8aDC/ALjW+8SYTAfPV9J
 pwDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983791; x=1798588591;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LvRH7gejgUJXbSXTHpBxIYFVVYuOah0GURMy3U1curw=;
 b=aJNU/DMWA4poavbHSIvoLyz1+OED0Ddp15PXlMNmvL70cQtDObzS30XNo1pnbeHtUX
 /AtzNkDVMoQlzod4a+SWy5dyKjaoSD/j1UeAgxeJn4Fy8oJ62Br/yQA+soXWxhcR1T33
 Fsx/c+a5eKgNH8/qUkRjUtDLTggnkK1XSwjhpjPdH4qgCUD7iZ5Wz+DS0i0YjrDsVXrh
 uSXCkUOwGCPlIhnh6LdPE9LhQ8sLNlvhHX/R4CrGrOO/T9KCnfwLH033VnVfV42UAcGp
 zaQGnZxps+Bmx3FbC7eD6kRhC4tejAOS7Gizq6R3SQfgcM3D/ytAXzRRX+FEyAAgVPSM
 sVTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWwzEqBNyi0PEmFuE4jfGKuivpuDyNf9TmrNCCpxYcLMF5p/J7iWuJziMhckjc54dWQXs7RlKxFPgV@nongnu.org
X-Gm-Message-State: AB4q+uEhxjlDpDpBHRb7GStJvhR5LYmFKfsdGEtGnDVVsFZ5Vqk9S098
 ++9YoIGLCUb7Las7Irk1g02wip3ugiA/GEygARkVka9uDoyIQWXkKrU9KFlP9toT+kZsHLzwpzC
 oh/qYgrk=
X-Gm-Gg: AZFdTZe9smr9CZqfQiuIiA5yz1g2zIYfEX/U9iShtrBM/LNDsr0eGvTrkWM9LSXY0WJ
 AxCDn6Mxxb1B7iktNeoHUcl7fLDx+p+YfjM+piUjYoqC+CcBMckVAwc6cAGZ2WLIl7TQkH3RIG7
 tQ3kdUloESxQfPqddha5L4BCY0v4povt5EjcI12rNqJI0RKVMHPDM7x5NCWKWSRBDA060T+iWXY
 EbINXLQCpVzKV89rNMKsGym3m1Mi39irdaHthbPRMN0HU1yF3epUxseKp6BZvOTZkufZLECHCBW
 QwOFhSbloV6reD/0Rk8FrKQikJf9M65oZRCuZAG0IzFuGREkNe76tQ17xyMQLq4ce8ivs6WcguL
 amU2rALYloZhCLjJ+T6uHorb26khX0fgo9TJnHJ5InUq6m/0iv+01dcUsWa64D0BD0MsZyoZmh1
 9eSBpnFlWUeTTu5b5vqUNJYC7erYGutLiqKmd1jIUqM1eKRqC1A0l2h42w802ClTiD1GVyI0PVF
 gEKkcQe6T7DPbIvDRkTHqyDYo05yzWOigYNHsoVKjCgbXBaDN3JEikOJQQHSZeC9a+BNPRwhNaU
 h1kfJ7kKMW0oxGRc6gR52FcerUNBphgsUj2oWEsVN6rjpP7ptNauMPjgcAwEH37rFLr2yICtzY9
 FAlFFiLszok0Jb3XZshHBSoNwuKJ3YzHegOCbPkgVTP+gkr9/Zzs=
X-Received: by 2002:a05:690c:a581:b0:8b9:10fa:3b01 with SMTP id
 00721157ae682-8b9193989cemr8044157b3.85.1797983791101; 
 Tue, 22 Dec 2026 15:56:31 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/9] hw/block/m25p80: Add Macronix MX25L12833F flash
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
In-Reply-To: <20261222012301.201324-5-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-5-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377160.625402.13168060586123342530.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1133.google.com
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:22:56 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> The MX25L12833F and MX25L12805D use the same JEDEC ID (0xc22018) but
> have different part names. Both are 16MiB devices, but the MX25L12833F
> also accepts 4K sector erases and 32K block erases [1].
> 
> Add the MX25L12833F which is used on the Atlantis evaluation board.
> 
> [1] https://www.macronix.com/Lists/Datasheet/Attachments/9273/MX25L12833F,%203V,%20128Mb,%20v1.1.pdf
> 
> [...]

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

