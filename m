Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C3B606A329
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcW2k9iv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdSbG-0002hq-7s; Tue, 15 Dec 2026 08:29:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSbE-0002hL-IF
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 08:29:48 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xdSbC-0003mQ-NQ
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 08:29:48 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8dfe4f1128fso14641b3a.1
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 05:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797341385; x=1797946185; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K4BNVRrPAsWh8lYQ0ZZ0uIQ1LiSjVuAjGUN5ePBx8Qc=;
 b=TcW2k9iveCJVpJ1eUJwNcurws+jlgKdEk8LEGDt4TrIMU9UGM3B27mkF+457gPKkNp
 CupEkrtrd2283iA60nhW+NMZbNQxqmiEOa1TSrHgL0Irc3gwvlgBL2YVdHewDcI0n7YA
 o6cZhGTNE9ynU/JBEwaQ7mtawinXs7WzB0Phl75mRLMwrD/UwGjRli+LUDT1eBqkhYb6
 zNsG09NGpTooYEZKg8V+bEEbq/oEDPd5UIJohcUvXmQJkWXT/sdQ984dy+x0VFSjMC1y
 j0F9tVaHLoVnjW6VTr1SBWmrh1aRSrmZloclOzblkiV+BpWDttKWvmV2+ieXgKbi1OJ/
 dcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341385; x=1797946185;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K4BNVRrPAsWh8lYQ0ZZ0uIQ1LiSjVuAjGUN5ePBx8Qc=;
 b=F/mdd6E/fJ6Cca0+xgkgbV3/X3VEFEABKFu3XvUYPYn77AGs0ypJ1cn+ALC15R+WJg
 WSuWQ+0IEn0sKQ/uVDJLOpng5Ln4EF4MvnfgrRTmK+EyLdQbVHfHKY22Sm3fVbqPEHq8
 6FmT2pPXs7ju9dXA6DOcZqHvjxVjZTH97+16353VRiRqQXmn4iesnopltcUSjxNAs9zH
 Db/RLuezPSYriZIKCqGNDajKGLQ300P13iMsZ5P7v64MS5I809uM4fokW00RgBCpEHs+
 ynrxWsWcxddl09ctbbSJnkq9TxlZ5ZxbJYgmqnqkPtEs2UUj19pDRiIcDrnNn3c+ybKA
 3VkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErExgOKvWrY3xuzzmwDuEoFXTCVqoYpsYhibDLyu0GWrO32X1mUkE3XK/1vFhOScC/2ScKwcs8I+JCFY@nongnu.org
X-Gm-Message-State: AB4q+uE5oGvZGWrM5jjjMG6JQ+KAG+WH0j5WokkBauzIH3Jg0Vzf7BYt
 Jh3cIJZf//7oJD7PyRn32fDbcv4b45YKa1K+dWw7NQ22SckxqYbRP9OG
X-Gm-Gg: AZFdTZexw63NYlwmqtyvSILT3GBsAS5vpFGbz3VHcmmXlzTjQi8cfnabZavXIBzrfrL
 fvtchsNMgQRk9JaoEPmFn0HFbC/SvuAYS2hP60v8s9cjs6GT5PK8pkehrFFShe1+w39swtZ6l4H
 bAPoQ3rAcgsDdB899h7L03Dfres4l45a7uar1XRj4P2bzK9qPvoUT81b1YgEXm3iVAjFoswX1E5
 lemqQU6eOeVbpKeVUvicZftZbbMYaK9/D4m1WgH6yivsKJ+7KvE76JUzQ9l6m6LiFJZoxqPRqi4
 nvxQqXVJi0FLKdKgaqRHTu1MilLDYJimE+WIcIC+l/16s10ZAy7IqrDFFXDL27jR5z5PIHkdOYM
 ePMn2PRvG0Ef8yXC1O2xLcAlZkxF9fA1Sa7B98eoXjUYdGkIsdz7i+fJOUWzsKPWHekP7j+SML0
 p2POfvOILcJVq4y4EotN/S53+MGd9XtJaCVvfO4+7bFlwKxJZmA+piUyJbuo/4eBZ/Q1oIXYNWE
 sBBihWzOtE8u8gkPYZApSmc+QfNjvEy9D2VnJkGa6m6FuxAEXP3tNOnK9H8lGAbrpQNJnbbjX+R
 XWrlPYHlkk3UUvBARpiZUCbByrfeMiRuFO+hTlwQ948JRRymRtgha8y7oH3sT7Z/SRc+pVLbElq
 +VUOVzbLycdXSDKvDaFGRnJxgK0GEcTvaiK7YHTDlVhQ=
X-Received: by 2002:a05:6a00:6f9b:b0:8e0:916d:c6f2 with SMTP id
 d2e1a72fcca58-8ef4e284b9dmr2420654b3a.3.1797341385057; 
 Tue, 15 Dec 2026 05:29:45 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([123.116.41.212])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef887666e9sm2124971b3a.22.2026.12.15.05.29.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:29:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 0/3] hw/riscv: add SDHCI support for K230
From: Junze Cao <caojunze424@gmail.com>
To: Xin Xie <xinxie908@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Weiwei Li <liwei1518@gmail.com>
In-Reply-To: <20260729105904.272939-1-xinxie908@gmail.com>
References: <20260729105904.272939-1-xinxie908@gmail.com>
Date: Tue, 15 Dec 2026 21:29:34 +0800
Message-Id: <179734137466.5774.18153913382773095690.b4-review@b4>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=caojunze424@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 29 Jul 2026 18:59:00 +0800, Xin Xie <xinxie908@gmail.com> wrote:
> The Kendryte K230 contains two Synopsys DesignWare Core Mobile Storage
> Host Controllers. The K230 machine currently exposes their MMIO ranges
> as unimplemented devices, so software cannot access SD storage.
> 
> This series adds a K230 SDHCIv3 model based on the generic SDHCI model.
> The model reuses the generic commands, PIO, SDMA and ADMA2 data paths
> and provides the K230 0x1000-byte register layout. It implements the
> documented capability and reset values, read-only Preset Value and
> extension pointer registers, writable backing storage for most PHY and
> vendor registers, and an always-ready PHY_PWRGOOD status bit required by
> the K230 SDK reset sequence. It is worth noting that K230 documentation
> describes an SDHCI v4.20 controller, while the generic QEMU SDHCI does not
> support ADMA3. So this model reports v3 and does not advertise ADMA3.

Hi Xin,

Gentle ping on this series -- do you still have time to follow up on it?

If you are busy or no longer plan to work on this, would you mind if I
pick it up, address the review comments, rebase it onto current master,
and send a v2 (keeping your authorship and Signed-off-by)?

Thanks,
Junze

-- 
Junze Cao <caojunze424@gmail.com>

