Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02CE606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8o38pPo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoGnR+B2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xirfO-0000uo-J0; Wed, 30 Dec 2026 06:16:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfN-0000tx-0P
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:16:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirfK-0005fc-Ib
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:16:24 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9lvx02722305
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ld19g+YtkPxAzkli5yVBP3+f4rW/Cxdgqq9CjHZx5p8=; b=k8o38pPoc4FXSfI5
 iVgABua0yGrIDcJhVUCc/gw0AcMbCZjOkXzQ96rk5jiykWkVqdaOsQcMHrg9p17L
 zrR4tS3+1dIg2O1CPNVIVRlBdAJngMKCFLLvpC4dctvESSgrWcvW75+PBOAiuFUX
 pRFBzszxFH9GOd8G7QVSzdPv08/FmNAWEeWKMYCFYgQOV0ViPsN0KbkSSus2x6sv
 jTwcAuETMDNbhPLeaYADNWl2XG9U+1mMOb7TRP02bx5Pose806n0IrFMcun2DeGx
 Uj+peqzFR0bb/oZ6M6zyC1RehFbU9mRr3xolc/i0tJk44x9/eInX+VpOPlB0hTAv
 3r3o8g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89k67w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:16:21 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94e82c0d587so1118932185a.3
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 03:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629381; x=1799234181; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ld19g+YtkPxAzkli5yVBP3+f4rW/Cxdgqq9CjHZx5p8=;
 b=MoGnR+B2eHW+UOnq2EGJBjk5OC9u9wQ8QGj4J6LAcY3zWVaufTkcM6c8vFma0kMkU1
 LZOk6U3ptPETXdRha6DJkCEQ8sQIyctRGVgppKDcPZJae1ZqjsIUVfKLCKkHkV65WH1A
 pm9EGSQbNVoc1Z80gmpWxyi6LUBVO/DWobfmqXlV2gQTFGX1bZSHSFVLReTJXctZkCDb
 FYBcV9VTnQw+ALNu8iumZAUEwZebNn7SQjQl/nRMhtbaNbbjoLum9xwtVixB+N6+hlI+
 oFWS3kqdwzmrmfirezzrEIovrShIRCR3BJwBXS6m9mB6gagFkokMzSyUxguxH2AkQRYp
 PfPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629381; x=1799234181;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ld19g+YtkPxAzkli5yVBP3+f4rW/Cxdgqq9CjHZx5p8=;
 b=EK6aQzbeaSFa4SRnUXUbi1p5H76yVv8MKoehFKcXYozY6sL/3BtlcOnRlS60IGM1R2
 OE6GR4fz5HrxMs9HYctnPOGMnXMtvRbVBw9FaqzF+NzX2jlhAwosu87U3+0DfDiuI7Oz
 XWLcPA1dnbAUfTSK7Nl3E/GWicr4GbtjiB/pgDMEk3pxXZDctCDkKMwshxj+gpkcdWUT
 r+CdFhj2CBXh4anjAWJNhQESYXQRjTIkXKL/TEtbGV9RaNmG+G5pTTznmUw9XxTRzaUv
 Cfew7IgYEC77ABTjMIXpvboT3ju0iCeYW5wmG+ZZHvXNfqjny9BM5ePagtmO5fFP2wrB
 h1OQ==
X-Gm-Message-State: AB4q+uFqtkF88KAIdaFNwv72KywcMjOIsru9EMTMgcb0SlD7LRhPGSZo
 kr2gHZ00LrPQXmViSKZfF4x0UAVi9tY7rjRX9W9+ZkpAeOpMrmH1FlZm/fOcBccwihvoc+6Xllj
 zvlrsxW1ZPOWAYDW3bKnclztjcwR2B+H9HDiV+FliaI1kQHBFR9gY7KdqnA==
X-Gm-Gg: AZFdTZff560ueDWY+wfZ1hEDg/gFoLS5tVuRGfwKgMzaP3RHN1vehKFaXUjvteYL+to
 2xMzfToDqXOwPA/FV9rmyT+aV1qRBqUiIJeWAydY9BMPkecTlN0uK91C7nnee0hIuyNxh9c58Fh
 romJTzSgXQqrr2Lwq88B7gTcW3JBze1U/SK3E3Tz1hPkMCtP0iMRR6zosh0kwf6GcXyC8EvIiGv
 7T91KEvx9b5v6AJoPyHmNbB2Krgzw4Ykmqpvcw1zJOYSb6yHXT2WhCQ3KosDjJ90U/2mlX9KgUf
 mXjrpqa9OpIYvtvsAyl0syMk9MQSS72b4xBIMtnoVhcRB4tOvgIDM5NpqcTs+8lU7/13YCSnSTQ
 Tjt2Z/nUGuoN1RQ9pWs7XX7yh57TU7bduvPJ9r7HYbNjabGNNwKujJixv4KB0fKVI5L7cyQOtH+
 5dNZVySbxyAv1Jz8Rb/j8k
X-Received: by 2002:a05:620a:1a15:b0:945:c3b7:e704 with SMTP id
 af79cd13be357-9562c6ca6cemr4655744885a.39.1798629380611; 
 Wed, 30 Dec 2026 03:16:20 -0800 (PST)
X-Received: by 2002:a05:620a:1a15:b0:945:c3b7:e704 with SMTP id
 af79cd13be357-9562c6ca6cemr4655740785a.39.1798629380074; 
 Wed, 30 Dec 2026 03:16:20 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9545394e5dfsm2244446985a.4.2026.12.30.03.16.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:16:19 -0800 (PST)
Message-ID: <3f7ff22d-7f23-497f-9b42-9d39ee76a959@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:16:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] tests/tcg/riscv64: test misaligned Zalasr accesses
 with Zama16b
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179862047803.893444.2732522687925845030@10xengineers.ai>
 <179862168554.931936.12448235090564617405@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179862168554.931936.12448235090564617405@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX8oI8+Zo02nbS
 c5aIBxeyBdwA2wMBZCcbJM2vQMRwhbSt01zGCUUJ8B1SBOgOws90TjN5liBbSTkCSOLjXrSHj+a
 0H+8vG2jim65IYVj9ODBKkv6QroDPlEQiV887hxcChk6hd25b04L68b4Ntr7HB4GO/uBalepW1z
 EGU8fnK3bGXyivCbOekJ6KYyGiD9kk7E0DrGhME4wSsM3vQggEI/EK+18QBlZsoG7nWZBrS0JmU
 7HaOIM0YLRqNrhHRlq26zpFGbqUhLVKEPzy35nBrEKT+eT99iaw3qOqxg4L+Ak4EoLsZYyEM1AH
 vsNRnP7se3Xn6yyTcuYehag0ztd7ZOUf/30Vr56pv1IF0n1GkVMNPfL83DxEOrf7PebtU6uVas9
 9A3ZpmJJmf0fDB78F7XQV953xuNEtkOdALsv2X28KX1gdl7Pts9rZXUZTO+kLxhdbCwVWa7UuxB
 BMf5hNnyfEL5ttRPbjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX6Utq43LviiD7
 43SdDD68GMDfqSPUXB2HloKYFPwpLRdaV94HsE+qUgOU5CRoXEgyVZAd/Vv2+sBtHS48VK1dqSB
 3u6yWguiQD35ZQCAe8SCUVFhZxvn0K8=
X-Proofpoint-GUID: osufSctsYKUXwKM-GQHpfiWNDssS8Opx
X-Proofpoint-ORIG-GUID: osufSctsYKUXwKM-GQHpfiWNDssS8Opx
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34e805 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rIaOdG3e__x_cDQkPRgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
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



On 12/30/2026 6:08 AM, BilalAli10x wrote:
> Add a system test for load-acquire and store-release accesses that are
> misaligned. With Zama16b, an access that stays within a 16-byte granule
> must complete, and one that crosses a granule boundary must trap. Without
> Zama16b, every misaligned access must trap.
> 
> The test is built twice, once for each case. A trap may be either an
> address-misaligned or an access-fault exception, so both are accepted.
> 
> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build    |  14 ++
>   tests/tcg/riscv64/test-zalasr-zama16b.S | 259 ++++++++++++++++++++++++
>   2 files changed, 273 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-zalasr-zama16b.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index f3e3a90e..46f5a330 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -75,6 +75,20 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-zalasr-zama16b.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'rv64,zalasr=true,zama16b=true', qemu_args],
> +  }
> +}
> +tests += {
> +  'test-zalasr-zama16b.S': {
> +    'exe_name': 'test-zalasr-zama16b-off',
> +    'cflags': cflags + ['-DZAMA16B_DISABLED'],
> +    'qemu_args': ['-cpu', 'rv64,zalasr=true,zama16b=false', qemu_args],
> +  }
> +}
> +
>   tests += {
>     'test-sdext-sigill.S': {
>       'cflags': cflags + ['-march=rv64gcv'],
> diff --git a/tests/tcg/riscv64/test-zalasr-zama16b.S b/tests/tcg/riscv64/test-zalasr-zama16b.S
> new file mode 100644
> index 00000000..a4a0f64c
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-zalasr-zama16b.S
> @@ -0,0 +1,259 @@
> +/*
> + * Test misaligned Zalasr load-acquire / store-release with Zama16b.
> + *
> + * The misaligned atomicity granule PMA applies to the Zalasr
> + * instructions: if all accessed bytes lie within the same granule, the
> + * access does not raise an exception for reasons of address alignment.
> + * Zama16b makes the granule 16 bytes.
> + *
> + * This source is assembled twice:
> + *   - test-zalasr-zama16b     : run with zama16b=true. A misaligned
> + *                               access within a 16-byte granule must
> + *                               complete; one that crosses a granule
> + *                               boundary must trap.
> + *   - test-zalasr-zama16b-off : built with -DZAMA16B_DISABLED and run
> + *                               with zama16b=false. Every misaligned
> + *                               access must trap.
> + *
> + * A trapping access may raise either an address-misaligned or an
> + * access-fault exception, so the trap handler accepts both.
> + *
> + * The instructions are emitted with .word so that the test does not
> + * depend on assembler support for Zalasr.
> + *
> + * Register conventions (the trap handler only clobbers t0-t4):
> + *   s1 = expected misaligned mcause for the next access
> + *   s2 = expected mtval
> + *   s3 = trap counter
> + *   s4 = base of the load buffer
> + *   s5 = trap counter before the access
> + *   s6 = base of the store buffer
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +	.option	norelax
> +	.option	norvc
> +
> +#define CAUSE_LOAD_MISALIGNED	0x4
> +#define CAUSE_STORE_MISALIGNED	0x6
> +
> +#define A2	12
> +#define S4	20
> +#define S6	22
> +#define T6	31
> +
> +/* l{b,h,w,d}.aq rd, (rs1) */
> +#define LAQ(w, rd, rs1)	.word (0x6 << 27) | (1 << 26) | ((rs1) << 15) | \
> +				((w) << 12) | ((rd) << 7) | 0x2f
> +/* s{b,h,w,d}.rl rs2, (rs1) */
> +#define SRL(w, rs2, rs1) .word (0x7 << 27) | (1 << 25) | ((rs2) << 20) | \
> +				((rs1) << 15) | ((w) << 12) | 0x2f
> +
> +#define LH_AQ(rs1)	LAQ(1, A2, rs1)
> +#define LW_AQ(rs1)	LAQ(2, A2, rs1)
> +#define LD_AQ(rs1)	LAQ(3, A2, rs1)
> +#define SH_RL(rs1)	SRL(1, T6, rs1)
> +#define SW_RL(rs1)	SRL(2, T6, rs1)
> +#define SD_RL(rs1)	SRL(3, T6, rs1)
> +
> +	/* Point s4 (or s6) at buf + off and set up the expectation. */
> +	.macro	EXPECT cause, base, off
> +	li	s1, \cause
> +	addi	\base, \base, \off
> +	mv	s2, \base
> +	mv	s5, s3
> +	.endm
> +
> +	.macro	RESTORE base, off
> +	addi	\base, \base, -\off
> +	.endm
> +
> +	/* The access must trap exactly once. */
> +	.macro	CHECK_TRAP
> +	addi	s5, s5, 1
> +	bne	s3, s5, fail
> +	.endm
> +
> +	/* The access stays within a 16-byte granule. */
> +	.macro	CHECK_WITHIN
> +#ifdef ZAMA16B_DISABLED
> +	CHECK_TRAP
> +#else
> +	bne	s3, s5, fail
> +#endif
> +	.endm
> +
> +	.macro	CHECK_VALUE value
> +#ifndef ZAMA16B_DISABLED
> +	li	t0, \value
> +	bne	a2, t0, fail
> +#endif
> +	.endm
> +
> +	.macro	CHECK_STORED off, value
> +#ifndef ZAMA16B_DISABLED
> +	ld	t0, \off(s6)
> +	li	t1, \value
> +	bne	t0, t1, fail
> +#endif
> +	sd	zero, 0(s6)
> +	sd	zero, 8(s6)
> +	sd	zero, 16(s6)
> +	.endm
> +
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, trap
> +	csrw	mtvec, t0
> +
> +	li	s3, 0
> +	lla	s4, buf
> +	lla	s6, sbuf
> +
> +	/* ---- Loads within a granule ---- */
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 1
> +	LH_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x0201
> +	RESTORE	s4, 1
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 1
> +	LW_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x04030201
> +	RESTORE	s4, 1
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 10
> +	LW_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x0d0c0b0a
> +	RESTORE	s4, 10
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 4
> +	LD_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x0b0a090807060504
> +	RESTORE	s4, 4
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 17
> +	LD_AQ(S4)
> +	CHECK_WITHIN
> +	CHECK_VALUE 0x1817161514131211
> +	RESTORE	s4, 17
> +
> +	/* ---- Loads crossing a granule boundary ---- */
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 15
> +	LH_AQ(S4)
> +	CHECK_TRAP
> +	RESTORE	s4, 15
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 13
> +	LW_AQ(S4)
> +	CHECK_TRAP
> +	RESTORE	s4, 13
> +
> +	EXPECT	CAUSE_LOAD_MISALIGNED, s4, 9
> +	LD_AQ(S4)
> +	CHECK_TRAP
> +	RESTORE	s4, 9
> +
> +	/* ---- Stores within a granule ---- */
> +	li	t6, 0x1122334455667788
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 3
> +	SH_RL(S6)
> +	CHECK_WITHIN
> +	RESTORE	s6, 3
> +	CHECK_STORED 0, 0x0000007788000000
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 5
> +	SW_RL(S6)
> +	CHECK_WITHIN
> +	RESTORE	s6, 5
> +	CHECK_STORED 8, 0x0000000000000055
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 4
> +	SD_RL(S6)
> +	CHECK_WITHIN
> +	RESTORE	s6, 4
> +	CHECK_STORED 8, 0x0000000011223344
> +
> +	/* ---- Stores crossing a granule boundary ---- */
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 15
> +	SH_RL(S6)
> +	CHECK_TRAP
> +	RESTORE	s6, 15
> +	CHECK_STORED 8, 0
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 14
> +	SW_RL(S6)
> +	CHECK_TRAP
> +	RESTORE	s6, 14
> +	CHECK_STORED 8, 0
> +
> +	EXPECT	CAUSE_STORE_MISALIGNED, s6, 12
> +	SD_RL(S6)
> +	CHECK_TRAP
> +	RESTORE	s6, 12
> +	CHECK_STORED 8, 0
> +
> +	/* An aligned access never traps. */
> +	mv	s5, s3
> +	addi	s4, s4, 8
> +	LD_AQ(S4)
> +	addi	s4, s4, -8
> +	bne	s3, s5, fail
> +	li	t0, 0x0f0e0d0c0b0a0908
> +	bne	a2, t0, fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +	/*
> +	 * Check mcause (misaligned, or the matching access fault) and
> +	 * mtval, count the trap and skip the 4-byte instruction.
> +	 */
> +	.balign	4
> +trap:
> +	csrr	t0, mcause
> +	beq	t0, s1, 1f
> +	addi	t1, s1, 1
> +	bne	t0, t1, fail
> +1:
> +	csrr	t1, mtval
> +	bne	t1, s2, fail
> +	addi	s3, s3, 1
> +	csrr	t0, mepc
> +	addi	t0, t0, 4
> +	csrw	mepc, t0
> +	mret
> +
> +fail:
> +	li	a0, 1
> +_exit:
> +	lla	a1, semiargs
> +	li	t0, 0x20026		/* ADP_Stopped_ApplicationExit */
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20		/* TARGET_SYS_EXIT_EXTENDED */
> +	.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +	.data
> +	.balign	16
> +semiargs:
> +	.space	16
> +	.balign	64
> +buf:
> +	.byte	0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07
> +	.byte	0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f
> +	.byte	0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17
> +	.byte	0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f
> +	.balign	64
> +sbuf:
> +	.space	32


