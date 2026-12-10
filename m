Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2DC606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 04:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=KWwOK19X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=egNvs8Rw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbVgd-0002jT-P8; Wed, 09 Dec 2026 23:23:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVgb-0002jK-NN
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 23:23:17 -0500
Received: from fhigh-a5-smtp.messagingengine.com ([103.168.172.156])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVga-0005Gy-4C
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 23:23:17 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 919831400056
 for <qemu-riscv@nongnu.org>; Wed,  9 Dec 2026 23:23:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 23:23:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:message-id:mime-version:reply-to
 :subject:subject:to:to; s=fm1; t=1796876595; x=1796962995; bh=Ku
 bo8nLsv1Z82lQ1gQo/DHKlXCrN2EjyrHk9L7WipT8=; b=KWwOK19XOp7GOMXvHq
 5sLfOtEX9gTcV+oVIX/hNlKEbsZRnWNfixWUxoRpPl+vLv7nqXOlyJgH63nVBZgz
 8kS4XnFTRIHQsgLG5fWSeR4VvktXRZviJVCOpRyRK4AXSqKUJLKAGOFRKtNliLby
 UXyIMgXe1jmxlXNXMS67FJsC+cuJtE0zC+JwNE3850HfL0MEJKyZ2g0EBDI1qTLy
 oTQfRIWz9GPAbzG6bRPogHRl+653BVfixLTTndhUrWeycfwuQ4wwfeOGxqIBpuYe
 hRcuTX0L9ubycFoooRnF5022iL4YMEE2T8wcxsOqlYrzM6+tXNirw9rYnzCNCe28
 pX0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1796876595; x=1796962995; bh=Kubo8nLsv1Z82lQ1gQo/DHKlXCrN2EjyrHk
 9L7WipT8=; b=egNvs8Rw6T+fEFdz8K0GjxEXZjeBXAxCyGExW64XjsOPXp7FcvS
 OwhS5n38StqJSHEBIysdHwoanAv9xH2lep1Gi3fwkJQIblTnLVkP3ISFsCYRz+QQ
 IIKj74upu/3uqrbIH9ciH555vw0scevHnR0bXINUcOV6NQtfq5OZWDjXKHUieabR
 SNhjaHIRKWFjUMkZGMBqrdWs8wGTjCPPwJd+Bd5XsXUfH5R+mwJVVLiXGQWxIgxl
 znP/uS2lbNv+Jku/L/3hTgzlyk+qigVooWDKIvXuk5A9ifRh1c/nfS8tHRkiMN6A
 zlQvcHt4DgPezW6XF1atO0thkKmBv7Y6JRA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796876595; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtcmlzY3ZAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:Knoost/ftmeYQ9laSCVbXPvcymWWECw6t/ZmlCjQqE/XE6D
 PHVnWksZqwE5PIY/pRYYf8AxwcQvtpvv9AqIZPQ4KCsHMV+anxwMvX6mwNRO5bZo
 bJtouOM1WiRCEKmE0ApaMdhkFeyplMXIEbTX3aGpgKrVZQMzHiG6B5vlqbufId71
 Hmmnhxjj6d+RIOeLL3NQX2sHBh4aFohreyMDqgqYRpHO8f/kIJjflGfKGWFSNEdJ
 CT65jZgZSV+ZtvAvhbZvowDP0LOOaXg2N8o6vCffTVnZ0WcLhc9t2lljAxpNkmht
 832NBOpXNFot7AJ/a77TAXYZqfziwioHuC4DHeg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=content-transfer-encoding,content-type,date,feedback-id,from,
 message-id,mime-version,subject,to,user-agent;
Message-Instance: m=1;
 h=sha256:bq225i0lHhZc8+9kMNZsV7ARMjPAw40/q0/N2TegIDM=:Kubo8nLsv1Z82lQ1gQo/DHKlXCrN2EjyrHk9L7WipT8=;
X-ME-Sender: <xms:MykaayclrkH-uv5K52Y2eaVb79uEcwR0NWMixLLxT85hdIyoPB_Vww>
 <xme:MykaawCwL8ZkqpWnmZA9eCWhYKBbBFZ_3KT5IeeO98ZAua3y329y76L5ziHHqhAlI
 8FioeuyYOuOSwKg4NPGSlXUnmWUNrhCvz9--uPi43Lh1I1gW5kb4BLZ>
X-ME-Received: <xmr:Mykaa8lPu8x3VQi8H7EqBwrCtHq3weNToMP3qxQBScdLpRhCilLIyKL1ZyiePZB4v4UoloA3fAk2nuDYNEh-PIOiGqo>
X-ME-Proxy-Cause: dmFkZTFhO3v/8JBB1AV7/aU4ce0l4FbZTBjt2NU3vEHlHlkQJ5vLwpq2rS7Rg8vzD9jCRb
 4qTEHK30APjmjAAuDXPM24dSP9epKS0oML7/hNafZw5SHksuKPVwepbVxujciKJpjiUa2O
 u5QGDQEWui7g0glhmBXe1no3IjZJWtPAJozKU0yqS2/AHEb4oMvFDaRBGAcRqvMyrsdfeA
 fcjlltuXAFabMDS910UprNMEG5vgohDRBo6QQdCON2Oucba6Zk9fhUcOtX8ryKJONC9SIA
 Znumu6j9SSswsmT21/4M307KlkI5g9pd1H7vPrSIe5d5F+sLTeRRl9KXC/ShguiGgnDHBp
 FDABf0mTfweaSvsFVyjdiXbPMvFG3T3NSVF2r0xr5uADRnS0oqBCBbIBmMftsT/ixkGSp6
 zXnjHZDc5ikuEubTsd5qo9x5SXiVNmnxelwxuHXOzd0K7MV3+hakafgheC5oQRBXwdgqxt
 Psl9b4IaT9tltVDNe/tywqyLnSVPRRDNoEKueXtnQoRcIiOO97/NNOlY2+Mc9zgQEtbiKW
 pzawRawmPOqs+VDObbpX+52iF1kOK4MyPpYiNOAMdFzV3Zq5zje1o2jutYtsEHQ0cNEK3F
 E0LDaiyyv1NDBU/whuDxhrLp/6fZidMGBu8iQk+7hVWRCtTaOojyTbgZQETw
X-ME-Proxy: <xmx:MykaazfqlcTvCa9uUHUit6WLogxu1OL1mY2WA86H3agfaN4SUf68FQ>
 <xmx:Mykaa4QeX4_Cjdr6I3bacnI-SdItnfwwpATE1_0tukvavwQpvkdEmQ>
 <xmx:MykaaytUJ675McqcvJ63qH33mlA4_drehm9ABZNFsmNf3gXX2257Jw>
 <xmx:MykaaxeW6tIdtiX84bFUOZ6m2rORhWXXEWMo4hS65HtMVMGYRqE2ZA>
 <xmx:Mykaa8Xay3zb6Csub0LQ47g6hOUvpuCDgWWnoMHYaWZu4W-Rt1PlS2Gm>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:23:12 -0500 (EST)
Message-ID: <aeaf5af7172fd6ff7bdb322dae0702fd651ae77f.camel@alistair23.me>
Subject: QEMU RISC-V Community Call
From: Alistair <alistair@alistair23.me>
To: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Daniel Henrique
 Barboza <daniel.barboza@oss.qualcomm.com>, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Thu, 10 Dec 2026 14:23:11 +1000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.156;
 envelope-from=alistair@alistair23.me; helo=fhigh-a5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

Just a reminder that the RISC-V community call is on Tuesday.

Let me know if anyone has anything they want to discuss

Alistair

