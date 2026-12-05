Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD41606A322
	for <qemu-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 01:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hNoq2e8I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZeO5-0005g0-Cs; Fri, 04 Dec 2026 20:16:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZeO3-0005ev-Mj
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 20:16:27 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZeO2-0000g1-2j
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 20:16:27 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce1304755b3so229260a12.2
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 17:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796433384; x=1797038184; darn=nongnu.org;
 h=content-transfer-encoding:content-type:subject:cc:to
 :content-language:from:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tMiW148xNsP3CBK4Gvzwu1wgXG0sb1eikbxoktN0ljo=;
 b=hNoq2e8IKQDFcZl+0Mmr6KkuvxhTGzb677spcH6EJv+/2EhTBubL4em0f4kABje97z
 qtehWm7/FQSi8q3N2R33KN7NceK+S7tLNfECvDW8WjzXNu514Q2uQ6427dnRv/QKr12A
 2yO9PG0yQjztbsXN9lYiTs+7VJg8vwj5d9zw+N4Ov9yU2wd7Iq3FdqBqS2qr04OSMd7Y
 DDEs7Vc//UyBCdKjsA3buy/D2fbh29gDckgKsU1AN28GtafDZALLjki/W+zuzfvUAbfB
 o66VOj/SkPYjG0GzfcsCjK8OYf8Ws1q6f+RHynKGbJKSXeFohsOdCTJGSxHyI0NeZXwF
 2T5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796433384; x=1797038184;
 h=content-transfer-encoding:content-type:subject:cc:to
 :content-language:from:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tMiW148xNsP3CBK4Gvzwu1wgXG0sb1eikbxoktN0ljo=;
 b=sJ4aQWK9VU7aQzlzy+HpnCIcCMQ3pYNP7ce/Hd64vmPv6i4I18OJ6+P5QtOAXNJrxp
 yiQNSJ2PcBHZpwYOBngwooCTnV4lu+Um4mWPgDxtfwLlGdqBuQFwEtCy6i3+0ZTTfaY/
 ZJRhr05RHvo7wt29Rux54VDStgCvFLZvQYSttybYTgwRT7Yfd6oo8ujTNCAWOTYPchaB
 eCUuju3xcZeZ3HF6lPvQ0XXSCIGuHlpFRkfraTYoFr/oKAL+iwcVtuxEHAEOOcUh/BHD
 iu3513puur1ljhPiOuXEf1QPHcvnUruno/5Q5fQCNDh8HnXX2WTqTo71po4xO3uDp098
 cA5g==
X-Gm-Message-State: AB4q+uEevinwE2Nv0/rV9tXPK274PKkYLD6M903+dSLaUff7UepOeuI7
 vnJrMndpRHwqOmwJs6/jpzy4jOQPVr4sl4fxe5iIacmG5cdzN//NWwPs9OspUJx5WgM=
X-Gm-Gg: AZFdTZdeN88NtT8lBcZHnyZD6f7UwIMIkojt2LZNx0L7RiBJrDF/4GgI2r9hhIUlHN5
 Y+uuv3q56pZI2XhaYMcNDLaVuQVA272eVpbRx0qZcoyAAsTKjEcyro/5zvypcN+cumzZCGU1XBp
 1NSuB6TxMFvpOUAa6wFnGf5sMT+q2EW/vdk+hQsBu/uCgK2LaqY/Di0kc3Q7t7QSg1Eu0Vh+uRs
 8j9l+AW0e1JIGq1Jed7xmS/9TdJ+7Z4naWbc1Mu3gQa6B+l8exHDPv7OtZdlZptL6N3HGwVrWcF
 mhPhxqK8tfLWX/OeAqJy4v+m9Tzhd5i4tLwm3TG9o78JpevMd5rakofZz7cS27ERtw+z1inkUUl
 TpDV9QwsPCcFqdcLVkMNbE61EBEI8FPRuzekDV8oMmB/+HjcorreFrxvWQOq9kVZ0JtkhH7QArd
 yJb8seNoWdIbYHzOIetirV4eqPfvxUxuYwurbbnhqUore2QO9E8loJDtFnMWmtVdvGHWu2dA69t
 30S82IIv7S+SMme1pC1+1Uh3ufDXQKT+6F3VP5dVuOMfaoQqacGOsvK7a4N0aBIEsJaxj+EYaXb
 XMbZICfiBprVxBG+jnC23B543r12YejImtTxQv1Vbsz6PDI8OwzBS2/DCqo9AZUuZzg0Dw==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id
 98e67ed59e1d1-3b5e06844c7mr3483361a91.40.1796433383982; 
 Fri, 04 Dec 2026 17:16:23 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6164c81a7sm812165a91.0.2026.12.04.17.16.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 17:16:23 -0800 (PST)
Message-ID: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
Date: Fri, 4 Dec 2026 17:16:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
To: QEMU <qemu-devel@nongnu.org>
Cc: "open list:RISC-V TCG target" <qemu-riscv@nongnu.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: tests/tcg/riscv local failures
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are

https://gitlab.com/qemu-project/qemu/-/work_items/4473
https://gitlab.com/qemu-project/qemu/-/work_items/4474

which have not been failing in CI but do fail locally using the host 
cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)

> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-aes                                               FAIL             0.27s   killed by signal 4 SIGILL
> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-fcvtmod                                           FAIL             0.25s   killed by signal 4 SIGILL

Any chance we can fix or disable these before release?


r~

