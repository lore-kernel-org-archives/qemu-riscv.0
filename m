Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3740606A31F
	for <qemu-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 11:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mJF/z9j9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiVYu-00064P-5w; Tue, 29 Dec 2026 06:40:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVYs-00063K-2a
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 06:40:14 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVYp-0003Ex-97
 for qemu-riscv@nongnu.org; Tue, 29 Dec 2026 06:40:13 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso2131909a12.3
 for <qemu-riscv@nongnu.org>; Tue, 29 Dec 2026 03:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798544410; x=1799149210; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=61tc4S4MDvcyoOCYNdFtc/Q4n/JN4hoNOGTDadg9NRc=;
 b=mJF/z9j96O2GUS7mw4FKz9Hfvh7Jye7zCll7gvTGJHSQXrLXyBQ7okTtdyCJi+ciPw
 3OakHdZ+oRdBSVfuJU1IHywaOjhjd6HmyZC9ebqi5Kurb7aYrkVvxYZga/4tu3d73bAA
 5bL5kiqrJobMFj7a7nSzBetNdH/L8Uqzsz84yV0YTTYIYNgutn9OYftM1otmtSh9Zw0z
 kqCkekYKkA4XpWlbC9VXdeGfdGJ1AxEZOPMzI6Ldjc9lwvrhNpibwyMQyB1AlZepubK3
 2xD0cXU6064bZngoB8OMIt/Q7toAQwCYJX8qmBts1Ui9mvu+LbASGexDB54xkDQDLemA
 oCmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798544410; x=1799149210;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=61tc4S4MDvcyoOCYNdFtc/Q4n/JN4hoNOGTDadg9NRc=;
 b=h8lyHV/axUauEV+PaS+wQHj092e0y7uqVvPBlgJffgaM+1zRE47X2bXo/qEmL0AGsJ
 sBuS0jUQLu4hbaZHpjrKItiZQU5NPSfGkigEkU5aDwPXcUgUY0SNdATDBWbWoV2y+MR8
 CPhlWo4H+G+m5JMD29qteQmq1DqcMBrRFBbw4uzTo5xFywiv8aXAzAWrdp/psqOhgpfQ
 2nHaw+b5nf20rjjuk2tvfnLkq5FgWiX4uCz6oxJx5amqRfWs0+VgYg6xpAxnrqIy9c64
 yjIWh0caFL8+3lvJdCjz4qAxr9NE4jz7PSgdXoXgY4cuJkXPuqxNcpoNmJzifeWDsEzb
 JaSg==
X-Forwarded-Encrypted: i=1;
 AL+hErGmbH5cCPIIvH2+NLGkZOruo+Il76LPz/O5Gak3QDILFwP2Aza8PgH5yjxIUcAolHTcpPdKF0bO5M+j@nongnu.org
X-Gm-Message-State: AB4q+uGoRZRb/KOGK6B3F+6RmLDIajKC8TxN3XIMB4koSStZ0WdeQdxk
 uNLE6tMaZEjE4oQzCp6TwCjQ8cXH9BbglU/wIAHwk7tP4v/TT1FfgfiNFDaCt7MSQ/Q=
X-Gm-Gg: AZFdTZfklAf+3gwUOsMa/uKC5C8FcJugz649A2FyjCePGTU7QBv5PpKISatpQbD8VMZ
 EuGf9eLf6LpsFs3Km99X5grxtg9a3UomD8ED+PLu3mwhOD3aQiO7E3kqxu0feJPLuMGFpj5nwuX
 jpVtCyVdhG71ItxOcB/orxCuJ2gsVZSXfGItfHXp3JqazloULjX8SAK8X7Mb3LjA/IatflmL57m
 TIR60AlOtBehecspXRV2P/y5gay5HY7WJKaDaU+e6h3UywvIFSriFCf0aQ0HQL7oRwAIiPFyy7u
 hTeugUbZC1xmRUFcsRCf0koeoPiXZV5ICtv2iYtuOu9Lt7I0VzctbApFrBjOL86fO8lTy7mUmxo
 1GAEupEWzfoBDSWNj/SdosSDU4YCLRSRVAxYj6iZmhq2kGsfmkbK/9l26UCTxdyyJwSYmI5ealr
 g63Vbmes48iv5H1hCMiYktvhxnJthq40+Q+Hm60iIH0biMnkhjft+cllLSmI1H7JUdJzS2VuM91
 SYoxC+/2YxsgrkjEMs2iNXi9DqNGgrbShpHmKPVDRhIj35Og75D7r7mpN35mrKVqUnCbLyzPjWq
 aeyjsyGGw9if+B957Py9H9d/vdZmTsuLBQStYxAo0HGRmHqfnNi/AW1omIJLR6lJsw==
X-Received: by 2002:a17:90b:2e8d:b0:3b9:7158:3cde with SMTP id
 98e67ed59e1d1-3bbbb48dd4fmr16813338a91.30.1798544409545; 
 Tue, 29 Dec 2026 03:40:09 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c27e43c6sm52575650a91.12.2026.12.29.03.40.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 03:40:09 -0800 (PST)
Message-ID: <892e37d1-165a-4a26-be9e-e97d8d22b9b4@linaro.org>
Date: Tue, 29 Dec 2026 22:40:00 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] tcg, target/riscv: Add gvec support for vector-scalar
 min/max
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x532.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 20:04, WX Chen wrote:
> This patch series adds gvec support for vector-scalar min/max operations.
> 
> Patch 1 moves the gvec min/max opcode lists to file scope so that
> the vector-vector and vector-scalar forms of each operation can
> share the same opcode list.
> 
> Patches 2 and 3 introduce signed and unsigned vector-scalar min and
> max operations in gvec, respectively.
> 
> Patch 4 uses these operations to optimize the RVV instructions
> vmin.vx, vminu.vx, vmax.vx and vmaxu.vx.

I've queued the first three patches, for tcg/, to tcg-next.


r~

