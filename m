Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B646606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 16:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=tAhH6XSx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiwNp-0002om-9s; Wed, 30 Dec 2026 11:18:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiwNo-0002oW-Em
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 11:18:36 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiwNj-0002WW-Ig
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 11:18:35 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so57642725e9.1
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 08:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798647509; x=1799252309; darn=nongnu.org;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PkatbZViFQcXC2dcmtValikosYsgjrFLhYWU8FJi68g=;
 b=tAhH6XSxYgWdZ6/Eb/pKrMTkL0QkoTYtZJ+pxN3jSFY37AK0MnATSQ4dH/CLjxbURs
 rWeQCQx1ZWlVy5jpaUPMHQG/23+uOAUm4YQg1vMPok/DtnkvovvthvsXFhnP9Ng8CgO/
 H05NxvuiuttuflGk8OfY6wkk/1pbAt1FaegJW9rLKGhj38WUkbYsO/knBhyYMgU56r9h
 nd+wC6kFkUoXCMIzxR53aad9dJcgJYDh5IA40RXobFyN3sjht0h4d5HcY4giRDeOabXJ
 K2EuB+EnauZ6RnL6AlLmrGvRpIQhIgwvCURr+gT9ftaL/nVVlVosoxs76ZY0ac2zYdlD
 KeSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798647509; x=1799252309;
 h=references:in-reply-to:message-id:date:cc:to:subject:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PkatbZViFQcXC2dcmtValikosYsgjrFLhYWU8FJi68g=;
 b=GV1A4gAU3UgQrH9jnMhHq9ouYGddEta6PUYUzw3HCaxYg2y7mzmMcu1USVVp2+nHOl
 altBgbxImZhCT/71iBN9Ig3D6S61IF2s2BbEVEwbMvhaRdrGww9xYKCLRityKRJyAeoU
 iTqSprRix1TFqwhCSrK7hRpMiPwYelvhaTKEFj3nRboNREqiIsgXuGltPRayL5mNLSm3
 bW6KdUN2nEZT6jrWbMRvvDQn69V6E1KbEKR9t6bOp8yyEv9xe6D9SYrLhVE4lGROiKja
 5c1rFVtlkyNPyG/+oJupST6FP7OCuJDNVLyC6HaVd+nX+AXaFamv+xMxP2JWIFSwQKKS
 E+ag==
X-Gm-Message-State: AB4q+uHCK149FRfLVrGRQb2wckQB6deMZKBLEOhovT+4xTaCl8cI76Wr
 Acl1YNAA8kklCmiM6L5UZKQHpbajhxRQTKWpXkRYL8wyiHBSnlwpl9Fm8gWXzNJNS0s=
X-Gm-Gg: AZFdTZfk8NgLxssRS8CZvvUdbyzSS5vqvNXIJVx19gmE0FjP8nPn1SvrBrK1d+edr90
 fRjzxZ99GA6MwWYQT9ZT57covEjZ8WA9QZSF6oM6pxYzJd2ihH4nopH4rbPywq4FwWltKXSoU6O
 j4i8XwYx0DUmKMz4jah9TvXn232+wIWCO45Rcw9TugBJR+iqD79s/fSnjs5S+oNokjCAW8GOaV/
 suimTveT5SQ8jwjCEn7u1Tcgx6MrlaEUv91gQoYlWS7CsUxAFCSc5/sC2vphqxJjg72YhU/5ypQ
 Cj/mNCPeM2KElGCF1dltvMJJ4jg7rrNZZ4DKGxPQdKm5muHAqod0p2RI4AvLepCELQhtisOYd1P
 /NY6gzrJ07wUNeU9ZU0kaW3jZXzWJpAtVhsgFrIuBaxf1ch9Zya0wCYHF+YZxiUnwPxSMF6fwV/
 5hFV6D1rK9PB3Yzd1dPHMBPsCqGsepoQbcASy94+7HUtEvTEuGX3PkPH8hGzFTSclKEnHEvLq4K
 68KwFPfme2Qqnj0cWlx836tkqoVe7uuBw6G+YkgSJ0BHXeA3KF72ZPqH2q5InHryN3R1va58UHL
 ive3etP8C7uwP0Hq6ixacsOH60udmRBjaY9X/feUwSq5KggJBWfhCrbso4sX
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id
 5b1f17b1804b1-4bdcf8ba046mr446931995e9.11.1798647509458; 
 Wed, 30 Dec 2026 08:18:29 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm802383265e9.8.2026.12.30.08.18.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:18:29 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: Re: [PATCH 2/2] tests/tcg/riscv64: test Zcmp push and pop in U-mode
 with UXL = 32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 21:18:26 +0500
Message-ID: <179864750622.2823261.6061266329501088981@10xengineers.ai>
In-Reply-To: <68a123b7-ee65-4651-9abb-6e7ec88b08ea@oss.qualcomm.com>
References: <68a123b7-ee65-4651-9abb-6e7ec88b08ea@oss.qualcomm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Daniel,

Daniel Henrique Barboza wrote:
> The new test is failing when running with "check" and "check-tcg":
>
> 376/494 tcg+tcg-riscv64-softmmu - qemu:riscv64-softmmu-test-zcmp-uxl32     FAIL  0.13s   exit status 1
[...]
> I.e. 'mcause' is not '8' during one of the traps.

Thanks for running it. The test needs Rishab Pradeep's "target/riscv:
apply pointer masking to Zcmp push/pop", which the cover letter has as
Based-on, and fails like this without it.

With UXL = 32, the sp written by cm.push is sign-extended to 64 bits.
Without Rishab's patch, cm.pop uses it as the address as is, and gets a
load access fault (mcause 5, mtval 0xffffffff8020010c here). That is
the trap right after cm.pop in your log.

Here, with this series:
- master: aborts with "temp_load: code should not be reached"
- this series alone: the test fails as above
- this series plus Rishab's v2: the test passes

If it is easier, I can send a v2 with only patch 1, and send the test
on its own once Rishab's series is merged.

Thanks,
Bilal

