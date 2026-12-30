Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9E2606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GhC5+wWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TW+5b5C1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xirhV-0002HK-OY; Wed, 30 Dec 2026 06:18:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirhU-0002Gn-Dq
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:18:36 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirhS-0000ah-Pl
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:18:36 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9lo502722204
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 18usS9w0no4lsdvn+8R5QVhnysxPPVoGHnwzBJH6nzQ=; b=GhC5+wWZ5YH6VMXg
 WAfGvkIOV73mL26SzxJjl1O4NfznewuKyildNIv1c5FcdMRWVlqu7jklkMy7gOHf
 SyVvq15iO0NHATpu62tkL/DJDiyMkGsjrHhHWWE67Ezz0+PCxXJJK/KbdriDIN6K
 fOglW+iRP/Pyx2AFxzwBRf33QsDozvR0EygCuLLZNyD7oTH2FZgRu876QpsgLFhz
 5J+smAE+kI5Uwo27IJYbB7BMsKLrokqfa6Npc5UazkKhU2l1ZMxGSWSTd7fCSTTR
 IsKGvejkJw20SuHklYbXlT0HgSFj9N7UpNWKw2JF88Rsiw0yoBkHaNsEiBgVI/fZ
 9wzOjA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89k6ch-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:18:33 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92483bd9ba5so110100436d6.2
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 03:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629513; x=1799234313; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=18usS9w0no4lsdvn+8R5QVhnysxPPVoGHnwzBJH6nzQ=;
 b=TW+5b5C1LFuPsSgW11XF0KNronuOwgctCZRoSjgf8eq1K+mevxIBYcB1HcqmQfldyY
 f2c4PC5+TDNv0i1b11n7Hn+nPm8zz5NcUOqC1dw09oszipHNNs3/rQivlVsYK0d6V6A5
 r6BIFk+mGNWeEvINLJ5qFd/tIyNBSAM4U441tKgw0vejcurZH6Oe29T9hRyF5JW5TmG7
 L0jb7XpWbwUvCpXIYMLameOsTxcVCvjfhEFignWYN00X6v//Jf5CwPud7unDGCTc8LKj
 Aij+5RXRou7n25f6xOr93OIBwhuHghL0AyBCQqKLvtPo5rmSErniirAbGcty9CDZ6dzP
 g+Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629513; x=1799234313;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=18usS9w0no4lsdvn+8R5QVhnysxPPVoGHnwzBJH6nzQ=;
 b=CYjXwkYQah1YBM2GEviqBdDL3N/ivWj/PsQ1FzFFjpHUVAoCI61eEWqF3tgeiElR6j
 WPpS/nnVSJKubMFLfsDyfkdpPYVUrSMrRHzfguc5czBFP6a6AqTTDFNVGTgZHp+qPCgi
 /Eg0DyMUutsFICTnxlJ1EDnMcAu5XvJzr2BEZGnlGtV2FREeIfMNL7EjhotljwWv+HKb
 Ewf6w0w+U1/piiL3EgnqS2gfuOkZODn8cdpHdZgULM5G7YYwKgPfUNA1wphD0R0x/Ikp
 wSsbLtb4a3aZy9NWmzv1bVzxtnHx/xXCStTuCJ3ocQuEHf9F1/KEecRll1w2mQPCT7e2
 5zrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGQahGDUsnegH0Zqvrklj1e7WlsTPaJ3R3fzMPampk0P0tmL428wDktAXL7fC3I/NP/Y8tSQ1cr8ghl@nongnu.org
X-Gm-Message-State: AB4q+uFVITm24Q10mgMrSOL7huDF06E72A7H3L5nlqMKZjuVbkEPdFrk
 3C7ld66FYt94aCCmatCsMjUKybYv5v8SuMs6YvnTWnM7cerK9o5DokluaJ99tSc/svYDSEHpx+9
 QjuQEc9cvoRXvPxRmqQr0MIqaxg4P94oXdl7HaOzo2odjWR2pqvkhvj7b9A==
X-Gm-Gg: AZFdTZcmXeuQcMkQ0IWExt7LxRTvMKt3RZymH+pRIOBff34sFiLN2ckvikOCARDFuPK
 e7M4bA3L69I5f3mdP2oJ/N3xAZHbziaZ33J2Tuz3HkyXkK0HGL3TihWKtIlwNsPYhkJa6XOhWNs
 5PYYYC8S3dSRlIuyc1/5UQGZzSjOs2N9AomYeKeOmDlJdZ5ysTLA+PhMLgTrEa5TW5jxDG4HcL5
 0TeQOqa1gtt+rLqmWl742vBUeTXt3wT3YWUcWi/ffvVl2G37/rDTKGuCR2WNUGF4M0TaV8xBqPW
 KUjEn7h2gnmRzCILvJCAhiwHHI5yxNP5I1AT5ifidZ115tip94rYHeWnrSeBKYspkds0DRdaH7a
 63KxH2DJDZgBtJlxw5p8HxjQaUp3PolMYmq2xN0hsl7d/nW5rUWkrQQSCS3omxaBX5+O4q+Tv8a
 wXWjy4ZqB/yNuJkEZVpqHJ
X-Received: by 2002:a05:6214:62d:b0:922:4632:114f with SMTP id
 6a1803df08f44-9249fd93b67mr470127546d6.47.1798629512830; 
 Wed, 30 Dec 2026 03:18:32 -0800 (PST)
X-Received: by 2002:a05:6214:62d:b0:922:4632:114f with SMTP id
 6a1803df08f44-9249fd93b67mr470127216d6.47.1798629512376; 
 Wed, 30 Dec 2026 03:18:32 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-926608ba563sm150093386d6.11.2026.12.30.03.18.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:18:31 -0800 (PST)
Message-ID: <a5617700-ecaa-4516-9741-26556d140195@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:18:29 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv32: Test VS timer interrupts when
 toggling STCE
To: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
 <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX8r2TLuqI5Lyf
 qMQ2UICsjwcSt636Wo2n0lodIy4NGeJpp6kUgpuCzdlnaF8X/BPcJZfNRRqW75vjdSXTsRS4Gi1
 mKL2BSL7CBAQylgfONjLlamZCNjtfsgdpTtEZiHlBkpAbzOY8erHdjps3W5WKI3YFpnFXy8PJLC
 zp0HWjCrdr0TCfUEFXjEFN5/+8smYmjElbMeSW5/KKSDf7U0eNWgbJ7llK3X5p/gu/d5u5QZosz
 KLUMBnp+GTbPE10OkS3ToSOBhhur4jb8w/CeCMbqA546o6ihnAlfNtW/I+CIXdUqU53YoGbC4Nf
 5QfNgUpcWm92qoYEe5fRpM97J44ufoobIcPX08wZRP2Op//ZMTDB9CQ3b5QAdufNumnBqTG1h7b
 2PlA9ca/11hB0FK06G487Pa+4Z1wLwgSk2ELzdFD+gBOG3Hf4VQx4ZD0fc9KCKAXG67AMXbfzaK
 8K2NvAnIvJrFf01Oz5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfXwMnAdpE7RSfT
 1NGy4j85/S3RW3hVOhxTva51unqqhdC/tcyOPCXmg0R+GVlhbyMmIgRRZusaAprvQu40sX+ZLD4
 ZJYHBkIluR1/sNXC4WLXn+l6+JCWrgM=
X-Proofpoint-GUID: czGh_zfjrFJrMRRjvOWpG_WzP1xTmEnR
X-Proofpoint-ORIG-GUID: czGh_zfjrFJrMRRjvOWpG_WzP1xTmEnR
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34e889 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=jweOamKI70Yv1TbffVoA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300042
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/2026 8:37 PM, Xiuyuan Zheng wrote:
> Add an RV32 regression test for GitLab issue 5146.
> 
> Set vstimecmp to zero while henvcfgh.STCE is clear, then verify
> that mip.VSTIP is initially clear, becomes set when STCE is
> enabled, and clears again when STCE is disabled.
> 
> Avoid rewriting vstimecmp between checks, since doing so would
> trigger a timer update and mask the original bug.
> 
> AI-used-for: tests
> Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv32/system/meson.build   |  5 +++
>   tests/tcg/riscv32/test-henvcfgh-stce.S | 45 ++++++++++++++++++++++++++
>   2 files changed, 50 insertions(+)
>   create mode 100644 tests/tcg/riscv32/test-henvcfgh-stce.S
> 
> diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
> index 44388af..400a93b 100644
> --- a/tests/tcg/riscv32/system/meson.build
> +++ b/tests/tcg/riscv32/system/meson.build
> @@ -23,6 +23,11 @@ tests += {
>   }
>   
>   tests += {
> +  'test-henvcfgh-stce.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
> +
>     'test-mstatush-mpelp.S': {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
> diff --git a/tests/tcg/riscv32/test-henvcfgh-stce.S b/tests/tcg/riscv32/test-henvcfgh-stce.S
> new file mode 100644
> index 0000000..5eacfe8
> --- /dev/null
> +++ b/tests/tcg/riscv32/test-henvcfgh-stce.S
> @@ -0,0 +1,45 @@
> +/*
> + * Check that toggling henvcfgh.STCE updates mip.VSTIP without another
> + * write to vstimecmp (GitLab #5146).
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define ENVCFGH_STCE (1 << 31)
> +#define MIP_VSTIP    (1 << 6)
> +
> +	.option	norvc
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, fail
> +	csrw	mtvec, t0
> +
> +	/* Set an expired compare value while the VS timer is disabled. */
> +	li	t0, ENVCFGH_STCE
> +	csrs	menvcfgh, t0
> +	csrc	henvcfgh, t0
> +	csrw	vstimecmph, zero
> +	csrw	vstimecmp, zero
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	bnez	t1, fail
> +
> +	csrs	henvcfgh, t0
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	beqz	t1, fail
> +
> +	csrc	henvcfgh, t0
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	bnez	t1, fail
> +
> +	li	t1, 0x5555	/* FINISHER_PASS */
> +	j	finish
> +fail:
> +	li	t1, 0x13333	/* FINISHER_FAIL, code 1 */
> +finish:
> +	li	t0, 0x100000
> +	sw	t1, 0(t0)
> +	j	.


