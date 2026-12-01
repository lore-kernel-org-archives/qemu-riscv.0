Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9292C606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 09:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnEb0DgH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYKBa-0006FF-Q7; Tue, 01 Dec 2026 04:30:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xYKBY-0006EL-5J
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 04:30:04 -0500
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xYKBW-0000Co-Lx
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 04:30:03 -0500
Received: by mail-pj2-x06.google.com with SMTP id
 98e67ed59e1d1-3b4be95e0afso4282538a91.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 01:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796117400; x=1796722200; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m2bseeO4JXOEVGedATshVjF67tRXetvq3rLk1DdL97w=;
 b=wnEb0DgHP3sssWTOhSiK8F3RqpctzzjkvNE1RCFsk5oylOKvYICoUC6qhhDFa4dUkA
 vCAnnSBfuQVzjxQtDhQocIqFl8wDYMI1HJJy7kms8ROYXlYwlu4XVeozchCv1AbcjlG1
 TG4uM6lNcfynkoW+2PdjuAgnzJ/QdGv7evZXQ+jdeAIaYt8kR6HOQ6QUnZLmR00RK3w6
 eG0iXD7SAMyam+wPXlmoSBa9qOqo9hEo2Ue1KA+yLOY8cFePaQe+ZO4eXFEEg8G6EJTO
 Bu0zBxLn9PLs0EJc8g3d/r9KsH4D/1ApkK5NurIN/8l5gwDNs81cwAnNRwvAlvnSaqCq
 AX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117400; x=1796722200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=m2bseeO4JXOEVGedATshVjF67tRXetvq3rLk1DdL97w=;
 b=A5ZNDucA0P8dPJ6/NVAqCMmxxi/bYOm1/bKKnPV67+h1BOY+9yAMXiIGATREnzsZ/N
 uCsxQtS2Jk/YlZyc3O01dwxwID/otkgPHxgig5dt15mm7/eSg/SsQsVMeP52bGQ5KuQA
 vUs2Oz1qML29dnB7XDtEueQ2dop2EUL5ieTtcpCg24SOK/vfLyFCubokLKGasqVAJzrP
 0+QiDRseTQsQkeNSN0oSAC5GnNcFkjE5/BAJDQPmtUaS+YnMnQyEo2AIRWmLQA1K9XlN
 TSWDr3Cxj/Ti5nTjqcl2AtKMxKBpk7w3kkhXByQXysw/camRDxVs6U8LepK84uH6SWP8
 4twA==
X-Forwarded-Encrypted: i=1;
 AL+hErGfwefNdpO62TM3CXyqY854BEAugQe/jIV3M9Mkdo+0J47HeNtyzJEdK3ny01bFnVMthWc8Y9+xBjQN@nongnu.org
X-Gm-Message-State: APuU4Z9bmI5e3s2hYN+1yEIrANeV65eLEDy4B68LtHxENMkJRQElHZjd
 e7ni+Mnua+hw058XMYzeq7uDuIpE2pJ0OSlJZ+gwkCDE82Fw7Scv0/6Nop/4OhnhoXq346DU
X-Gm-Gg: AZFdTZekjW+bToII2skfIQQG351bTeiEi9Cfdby1zXKIEyORgoNq6pS88aXkoE6QVwa
 XwlpFUk5nyrgWFu9Poz9uuOx9RgbrXxWhs8fmaE0JlgHvfbzzLqdFHWzd9CIhT4ux0PBhkSBspi
 CroT875eq3doYr42j403Jcx2Sq5XaDNkXYTFdB5Lm26gfERp6lhHZv2wRTqMIuZ61G8pk+dyqGr
 8aRC/rcfvbwdI3PA7U4U5vDI+swqKueckoKzVmODXHM6z/TPcM/sfO2sM2aJCDlPjfeCQIXoBpO
 B1cfAyetmk4D6fxt/CHIGJ8mVjouaX/qOZMmnXNWj+8cXKeT5Ivu7wzVhZr55KoKoGJZGah2JJw
 vqculaxuUSZ5j+Rh4FNx+nQ9q5Sp1SmBHoHej+VFLpnSrBWPvQwT6hQhQox6YODEpa9D4iZII+J
 9opC9rD3I7GdTplQ7+CHs2AlbKs897AQOPpQsPapdeQxVcb3ETz+nviAX1ILSplp5+Zbwo4e1Xw
 9uV1mwWsEkdxmcSDJ7WlSXl/gi6KdeGPNDef0qpXzvRKTNVNz3QDHyeeM21oh0YdTRIVSSEBtk7
 /p0gse4Y+yV2ESFa9xIzBOBMBg==
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr33405868a91.6.1796117400417; 
 Tue, 01 Dec 2026 01:30:00 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm58745119a91.1.2026.12.01.01.29.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:29:59 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Subject: Re: [PATCH v2 7/9] hw/riscv/spacemit-k3: SMP support for Spacemit K3
 machine
Date: Tue,  1 Dec 2026 09:29:47 +0000
Message-ID: <20261201092947.806339-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129-spacemit_k3-v2-7-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-7-462c078463e9@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::6;
 envelope-from=w1355457260@gmail.com; helo=mail-pj2-x06.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

While adding an address-map qtest I found that reading the M-IMSIC
window crashes QEMU:

  $ printf 'readl 0xf1000000\n' | qemu-system-riscv64 -qtest stdio \
        -M spacemit-k3 -bios none -display none -nodefaults -accel qtest
  ...
  Segmentation fault (exit 139)

  #0  0x0000000000000000
  #1  memory_region_read_with_attrs_accessor (mr=..., addr=0, ...)
      at ../system/memory.c:464

This patch maps the APMU mimsic_overlay over the whole 64 KiB M-IMSIC
window with priority 2, but the overlay's MemoryRegionOps (added in 4/9)
only implements .write, so the memory core calls a NULL read callback for
any access in 0xf1000000-0xf100ffff. This is the same memory-core path a
guest MMIO load takes under TCG; the firmware in the current boot flow
just does not happen to read that window.

Adding a .read callback fixes it, either forwarding to
s->mimsic_regions[hart] with memory_region_dispatch_read(), or returning
0 like the IMSIC MSI page does.

Thanks,
Zixin

