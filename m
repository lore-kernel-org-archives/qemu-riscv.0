Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91692606A336
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDfKwOYZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfwtR-0007Ar-3C; Tue, 22 Dec 2026 05:14:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xfwtP-0007A4-Dn
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 05:14:51 -0500
Received: from mail-dl2-x04.google.com ([2607:f8b0:4864:38::4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xfwtN-00054V-TH
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 05:14:51 -0500
Received: by mail-dl2-x04.google.com with SMTP id
 a92af1059eb24-1b61ec6e4e4so238610c88.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 02:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797934488; x=1798539288; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BP2zCEaHdgEw/OoOPkItPNf2AhzxM20nbzL+If52hAY=;
 b=gDfKwOYZX2Lg+vbv4zPnT0gfqPJOhsABqgGact+HJ2N/lk6/oBplm4t7xc+oxlnkhz
 t85atwUKBGSgyjaJG7yxf0H1gQIVYKNBTqNbUYRWG2WMud8Pnsis6IQI3Epg2F7/5CaD
 UNr8vOcXRPPwWTH2mcymGMJwawCsT87ULExKUbi/nJ4Rzt5W1nl82cNbJCr5RC+2+Wtz
 Z1bFhCMKMNr0GhzGPMbISIGCKugSuXtbVtt+m4y+8akGODnDsZeZUZ9l7Zqjr+Sw/oht
 FBmKQDSkOi2H0UpOOnlYigMscQ80i4mPpocBEeU4/2ilxEyAN4+ScMh3BjXyyFwC/rU/
 Do+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797934488; x=1798539288;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BP2zCEaHdgEw/OoOPkItPNf2AhzxM20nbzL+If52hAY=;
 b=FILLiyaHAm8r8KWKTsyvlhbLdwsmV9vGM9O7qdtJVO3OACWPf/nL2+nEm8rbHrBdh9
 vBkRJp35USH+nreFJNLDJC25NK8iZMRwgz0WiFPyjTnOnRg0D4yRz5Xb7wIePQVJ9UcR
 w8jSCKtDcm8nSM7xdj4+Uh1PpwlMN/UTGtc1EJDBOO/HvTfngfh4Bg920jiP06fhaSko
 f5F6xndziwuW3L9bs2QQYBiu3yBMdmiwmktEd3aP/rfvbvMa4km4BQEN35QYz9S9pPQw
 DptIjefLS4VO1YeAbPh6Flfpr7wzyiX8IizsEnnhSI18s8RTYA0f53XSCv6FkqTvdWT5
 uXSg==
X-Forwarded-Encrypted: i=1;
 AL+hErHgD1tAYNDOzTe4QwthVl35abEX48dxRJsZ9mIIXZAQhOeGtAilqG0awVUqqz8a48wqnGC9Gz1PT8YR@nongnu.org
X-Gm-Message-State: AB4q+uEpvD79owl2mQdyxe8Vu+z3/v+XzZ9U72eEsMqvjBTTl2vDeqp7
 U2e+hC9UUn/lr9eKl9TSTzrD6jMbbjN3gTd1Cd4eDwxF5vHcWXsXkZYD
X-Gm-Gg: AZFdTZfMFDZR6r/hyOzS6mytygXTc7yT13MMrhXCza7Ys0q1dhmwRVsExCjrlY4bL7a
 NyiP9s6zWRDc7k2g7VklIU1mChaCBu7huAGQhsYD6dv21Awo0sqRUT5krH1xKLE2KsStWAqOusA
 szdiUiwltctryAlG0yh21SYHkGsHRJ68ORBQTL20nj7ikfEfGLT0Po+ucnPEQ9Typ+zFmZNfNl+
 XNNNl6UzIQJOkhlzpu8U9hbnE1hPtfDf65PpYjpDR9ORRhQ6BgTDP6L6ORgpGb7O++8jwml0a5o
 +r+f3gqyO6by4QvCp7UwRXrZmzJgGpGZctNwAJlkoCwh37d3Sfdf+UK2mpHdezFEvjKdxfCHoMk
 x9AbCnggfzk2+cwSKnpv6BojIZgVpNbOlny+aAQlJYRxn8JKchTnyX6c8oRx//9zMRYIiUDwoOx
 AZdbGGNHY5JGivJ9jUfDErxXXuBGoIt26yuxvyn1+KqBYYft9AAgRN+4JbLxK8DfuWqHbqq6N+1
 GJ6cdlxxOxrFWxunhW5sO+SSaevHVz2Z3v6202LBw89hGQiC9iQLhMmvvbfsgoExneOT4E1znTx
 ZGiN/75hI753Qni7htWgPiIMH3i7VHAJCdI8nAQDDEGUA4ZJO7Oe1SrfVVuiWHxNrmF/VWxVi0U
 K/A==
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id
 5a478bee46e88-38b278d06eamr2096686eec.15.1797934487581; 
 Tue, 22 Dec 2026 02:14:47 -0800 (PST)
Received: from world ([108.181.4.107]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3652besm33547475eec.19.2026.12.22.02.14.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:14:47 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: Re: [PATCH v3 0/9] Add Spacemit K3 Machine
Date: Tue, 22 Dec 2026 02:14:41 -0800
Message-ID: <20261222101441.62002-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:38::4;
 envelope-from=w1355457260@gmail.com; helo=mail-dl2-x04.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

Tested v3 on a9b089acb7 (riscv64-softmmu, TCG).  Everything passes:
the K3 functional tests 4/4, the riscv64 qtest suite 19/19, and my K3
machine qtest 5/5 on top of v3.  boot-mode=emmc and boot-mode=ufs also
reach the U-Boot prompt.

Tested-by: Zixin Wang <w1355457260@gmail.com>

Thanks,
Zixin

