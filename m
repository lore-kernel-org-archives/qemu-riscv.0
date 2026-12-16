Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CD5606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 11:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UjIyceAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6nnyJZF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdnVS-0005ON-6g; Wed, 16 Dec 2026 06:49:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVQ-0005MR-OE
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 06:49:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVP-0007kG-55
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 06:49:12 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbabQ2936034
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WMJSC8IdULLrEMiuNVF8lLEw+CexFBvCXHDj7FLY0Sw=; b=UjIyceAkG0DTb9iv
 oEGkSs2DutLPNIVr1yM/ImEUAvXPLTNFrH0MiOh19mYZPYalrEiMrRSuX5rgc4hK
 FW6rKsQjEoWkcjbss2Z4jkMBesGI6rElh93T1xBkfLIVyzCr0+TammkmvuagP0Je
 DV6VYvPZ1SJC4xl3HARUEuCabO+Jd4pEF4zD4YfQZY/ipgvkDFLqGoid5ci0uF72
 C65kliFMuAfPiECkkKUh8bf5Ytl2DvZ92YT2JkoVavFSUkFBSG5Nj3gUTsWZrG1i
 Czg2NE1FSoK7OwdavG6WEA5KBIKpx+8mVF828KUPRYDSUAp5AQZpcqO1gr596J3b
 4d1YsQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gpv1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:49:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94d50bd21f9so157699785a.1
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 03:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797421749; x=1798026549; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WMJSC8IdULLrEMiuNVF8lLEw+CexFBvCXHDj7FLY0Sw=;
 b=F6nnyJZFXRgJbwnl0MRr4b6oa0+Fh0ZAnxvYwOEeyIGxi87P09MWw7RUv3tCv0fHcN
 6wKYqvKGouU3N1YFqM5FUKiKTHdfqnKLgU0w65WYJZjT01Rsyir8xBQLsLwP/Uj+z0Ni
 1RzloRigSYN+aWG3CBFrsv+GjCvwxBJB1fn9AikbeIWqh+i6Uo/uJMAQuh2t1e8B1fyn
 O2wZdWe3ey62zxStBmqnGviyDe3lH7zNDAp2F6JJf6sne+2W91d55PKGeHcjgbmfHLvU
 fviuszpQGmAOMh3GxabOOJnz6c3TlWyTehZfSlRGNGHDrCvg/8BzNaBuFe2kgLf0YBXX
 joeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421749; x=1798026549;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WMJSC8IdULLrEMiuNVF8lLEw+CexFBvCXHDj7FLY0Sw=;
 b=u+7pEuJ/kNEGmy94dZpRofQti+4Djo05JJz6eSEsB9yhxKnA34XgTgYBoL/eKGQn+F
 bjo7z8ejNKd/wcerYvH70rX5gu466Xrj1A31d4vFM9qH+B6WOl3dFI/f6xSFon9Y5mCT
 kk77Qe+297meua+VunyULLf79GzyaHt0WkwngyELXCWYfwHDSck3KlgsvvgojUjrJ2WN
 csWmHv5Q/EJrXnR/zrWEnHGBCpI5wWB4qImhk4FX1hFyQl5Oqky3KYGi/Co72S2Gh/WM
 ZECAi+9JvPazOVNE8NgSlZhdzZ7CmHPmMoAw+oVzS4nhB2roiKpjkGp0icPYZdU4gso8
 cZkw==
X-Forwarded-Encrypted: i=1;
 AL+hErElwB9+N33PZO+xm/RdqTrkCTzVY+V+LsKswLIQtQzEYjGjbgkr0/dUxqFBESB/eBYw2dB8emZ1yCDx@nongnu.org
X-Gm-Message-State: AB4q+uFIIQ9a7WuCc789syeBJJTPh8+0BufEiJIr/uaZWlH88N5KqVdf
 dwh2b0wGfZ12pY0R9JK1fq1gaw5TqHUmi7GFRAfL859e/fjpSQ/hpsMe2pS2TK7Nrsts9VFGnOE
 EgKuSc2DhulhCsu8elxsPGczY+OGBQFPmcCTrNAmGX+RPPnqz6Oh0DRTV4A==
X-Gm-Gg: AZFdTZeY838qUap1BD7P4Z7qoFkXB3ULIM+8FLqMRKWOQNQCrM+xu1gNIFCPXYJiQyG
 tEZ1qZEyCHmu2feK/8eYrlP2fyTRG6MEI1Lk+0Ql0DXUj92MDDNvkoK/puK/MkjJmrbuOAcwsI4
 srI95uZcBxsLgEUPUQXNlgovcine/7hLSdEF8L9rRtixRFuWEmXzjiYDt9KCw/fM8xZLzUsy+Ko
 M8mUJ/BwCuoercEZIqe1+dYGc7OpEtxGffoQu6/DnPj+NPLMtIv5q3zKPwxUwacd/N377zfZfVW
 Hn/I8HTUWqpPbqBt4LOuAeo2rHy8fOAlqDI2sVkmATYarxk6f2+N4sv2sSAEFaE5x/3XWonMaAH
 3oPw1fJZNU93NJCKQYFDilqw7TfwkfSePkzLz1AoW6APzn4UXvUhAJX6Jgub/mcsZbdebuzSB/0
 y1Fw2OKkcqIqey5KVw76PvDHMeh917psiRSsVgnDjPTLcUR/Y+RK4=
X-Received: by 2002:a05:620a:6910:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94d810dd674mr289779785a.81.1797421749231; 
 Wed, 16 Dec 2026 03:49:09 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94d810dd674mr289776685a.81.1797421748683; 
 Wed, 16 Dec 2026 03:49:08 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94e0e13d19bsm37671985a.38.2026.12.16.03.49.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:49:08 -0800 (PST)
Message-ID: <0ccf24e4-bb51-448c-a85c-be656a5907d2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 08:49:05 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv64: Add a sc.w and lr.w test case
To: alistair23@gmail.com, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
References: <20261216052759.902340-1-alistair.francis@wdc.com>
 <20261216052759.902340-3-alistair.francis@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216052759.902340-3-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b227ab5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8 a=6dqkMxcxVDHQvrwgoecA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: cyLEFMuUkcAXkZLbL00Wt-yT5VZfktRA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXxcNPbGCefyW4
 0owiSUz+kYavK4L74gLHtEME4n5deg2jTI4/Xuz/6VX8J8Vunmt/LaCuOpk0H0DUAT7VyGlS+Vp
 KtOPK6atolCfyRjcFhYirsw/o2n6Sfc=
X-Proofpoint-ORIG-GUID: cyLEFMuUkcAXkZLbL00Wt-yT5VZfktRA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX5lnZzpy/UFpy
 pVwdv0Bt0FbiLZ65MdhvhpTsLNQwTCxTfQkticUKiwFN50W2cQ0w1/34pB2FQkAC58rvvhnND6j
 cN0n1bf872nfLp5uNKPsdrso4GmF2B3ZFOqnc95BUT4tADqINKIR2w/ejbvClXUhUYNlC7i5oo9
 bSId1iXxrsJ6UQ4me1DkN1nlgtuk0u9U0Mkuap9/9HuaXW99xjSuiCB8K4tHfk+y7/dWQSqrhyF
 xO/z9LBYHN1EN1iPkWY2N9+UsVmwhOXiHLSS7aemZRRfDLNCHy7H7XSX/Yl24HU/aU8+wC2WlED
 u3ndkfKTdElpfrin5uEcW9iP0KYEtDMeUSISBS0M6bTVMQjAj/hKOuqWTEClVRL/FBVhWPsb/aR
 hKM4pF/fQz5djLh7bxpt/3OhhQwkYsuhklSWILSWyp7nEMHgp2G1sqUU8Xz9k+QUV553DSUNhue
 9MaeM5suXXDvGzC2PuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160046
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 2:27 AM, alistair23@gmail.com wrote:
> From: Alistair Francis <alistair.francis@wdc.com>
> 
> This adds a test case to ensure sc.w and lr.w generate the correct
> faults.
> 
> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build |  5 ++
>   tests/tcg/riscv64/test-sc-w-traps.S  | 80 ++++++++++++++++++++++++++++
>   2 files changed, 85 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index c6968dc37a07..4980e2ebf752 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -176,6 +176,11 @@ tests += {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
>     },
> +
> +  'test-sc-w-traps.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
>   }
>   
>   if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-sc-w-traps.S b/tests/tcg/riscv64/test-sc-w-traps.S
> new file mode 100644
> index 000000000000..53816b83ce9b
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-sc-w-traps.S
> @@ -0,0 +1,80 @@
> +/*
> + * Test that lr.w and sc.w correctly generate faults.
> + * Derived from Gitlab 4100.
> + *
> + * Copyright (c) 2026 Western Digital
> + * Author:  Alistair Francis <alistair.francis@wdc.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +.option norvc
> +	.text
> +	.global _start
> +
> +_start:
> +	lla	t0, trap_load_fault
> +	csrw	mtvec, t0
> +
> +	li	x8, 0x100
> +	li	x15, 0xADDEDCAB
> +	li	x14, 0xBAD
> +
> +	lr.w	x14, (x8)       # should raise load access fault
> +
> +_fail_load:
> +	li	a0, 1
> +	j	_exit
> +
> +	addi	x6, x0, -1107
> +
> +	lla	t0, trap_store_fault
> +	csrw	mtvec, t0
> +
> +	sc.w	x6, x15, (x8)   # should raise store/AMO access fault
> +
> +_fail_store:
> +	li	a0, 1
> +	j	_exit
> +
> +trap_load_fault:
> +	csrr	t0, mcause
> +	li	t1, 5		/* Load access fault. */
> +	bne	t0, t1, trap_fail
> +
> +	/* Skip next two instructions in _fail_load */
> +	csrr	t0, mepc
> +	addi	t0, t0, 12
> +	csrw	mepc, t0
> +	mret
> +
> +trap_store_fault:
> +	csrr	t0, mcause
> +	li	t1, 7		/* Store/AMO access fault. */
> +	bne	t0, t1, trap_fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +trap_fail:
> +	li	a0, 1
> +
> +# Exit code in a0
> +_exit:
> +	lla	a1, semiargs
> +	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
> +
> +	# Semihosting call sequence
> +.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +	.balign	16
> +semiargs:
> +	.space	16


