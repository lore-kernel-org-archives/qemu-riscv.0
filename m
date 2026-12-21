Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE1D606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 16:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TefchPY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d7JDHE+h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfgdS-0005iL-Jz; Mon, 21 Dec 2026 11:53:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgdC-0005cO-KA
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:53:05 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgdA-0006gR-DE
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:53:02 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQFIE3773887
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sBH0Yb+c8WJUjhGzpbl9c0BMKN6KuBwR23hunNJEPgI=; b=TefchPY8NJq1Eex3
 vcvXTlwFid/KrxD+YdbpsM2vc+ygmK25iEDRaqO0qEL3vAmnG6gLdn1B6Db+aAZ+
 ZUX9rUOCYnpcgtis/TdmzcjlvJIvhm7dzALycweHfDgfuzS8/+TLR8G97giWeRo4
 BR0J8fPdRCPaOZdz8KK2UpHXPNgfbhEJVmLtSorHmvxnOmUR/hNcNkUZljzPFlXv
 r10C2HfFMxzyt9uAxvbEIQCkdNMYjBNvToflMIK52Oq4iEWM9+/GoHVyKkpZeU2l
 7xdGbZr1yYRcJgYL+cORc1Vk1qIxKZ9XdwFcxvK2csLgQR92edff0Qqd4n2zpRrg
 k7filg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0f8t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:52:58 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dd7f167864so257333137.3
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 08:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797871978; x=1798476778; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sBH0Yb+c8WJUjhGzpbl9c0BMKN6KuBwR23hunNJEPgI=;
 b=d7JDHE+h3nTEegTL/6RPG7EreJiLu8hNcAhOyAjl0Ttt478q2odBUBxKEceDndlody
 JKbF9oIbO7X2o3SUXg+d68mToktbX4rinH8y8HR0j2+WxFaTvJznuheEtLUg0vNVucr6
 8dPDoyAanBJzsicjoWWs+aIrxPm70HfGETBf+VHyKMJj3OTYL5xDzZclamTMzUCHAIvo
 LXD4dvQfZrvf8JswNpqxqD7hkSjPCZUNHzPChf0xGTEsweS0/GIiJ8SX6h42jMHCWFB6
 M+vKCaI4DaEhJvvzWJrRUJxv3qAXt7eh9SGYfmh7n4YoJsX/1btypBrDowRIXyaWaEIH
 zsuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871978; x=1798476778;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sBH0Yb+c8WJUjhGzpbl9c0BMKN6KuBwR23hunNJEPgI=;
 b=kqYgD/rVfW1vGCxg2s+bTprINS70HpCyXn5PYOPjPhWj407h7XCNtgd46bv7K+xbUp
 WVDFx9B/Qh33CqPoBWQbdLfVIUJee4EcEgwgtg38T0bBePRBgUgE8vl2WrBkqX/axx4q
 Du+1URkG4/T/j1c9NdSynDyN7bGlVNKFIx+Y69gtsfv4uPGSFbw2NI1ylhWUElmGmTzZ
 CGGQk3KHiZaOl3rzUqKQvYGNHIZlQ1yxvzYwTRYIkMHqop9cvSWk/9sBwjonnjrXCyLd
 JTSkBoz9FadSe4gyPNgTjnrfany+RR08HA93lCuccY1GPXmYcATe24UphdNDB9u9o43E
 aRSw==
X-Forwarded-Encrypted: i=1;
 AL+hErF9SMHw/TJEoBsxEjcZuJQSpL6QKyJxJW0Q2DuO0lGCU0apN/eiDKd6BRxgviO7REq/MTc492tnoQrV@nongnu.org
X-Gm-Message-State: AB4q+uFsBCCRLONbzegagCnUKgoWaKqWj8eVqG1vI5gGWRqw7i3YMpW5
 pL2ucxT6EVRSRU+PIYIRxWg6XoIJFCwOFM1j0XWCg/xfz6bj8W2IltZIPuv4fGdtcSOz5K8kMhJ
 4MpwJ8rvR7yF9IGlUtJ8zLVfM8hs/huI1/bLi1fjMs5DCLD8UyWR1nGk6rQ==
X-Gm-Gg: AZFdTZfipOb0Dg9v9fVs61f/15VB9omt9Hng9TefRkY9ME6RrJMZ53NibkcmBbfHl1C
 FM4HX7bvrHCQE7dVNIBrhh7Ib7NFN1DHo1LuEP04pihuaY8HsMSO5M3k4U2OXqbq+Eedq04qGyN
 A42PaPTSGaojPCShTSJqnYxBeDv0fERLa5AX1iJcwxZF1fRMhlOzC8iMEeIXLTM6KmLhZIGfsTE
 9XVci0RgexN9zgEh2EY7IvThveUX4egH2U/hcLDta3ng2su0AhC8pLDQovmR9u0qtSzhOvtsJLl
 W3EA4IZlM67dWcoMklu/KfDOdFvPeUdEfUJLJ2z+Ek6Zz1BDBRVUcQpm7rkkF7A6zhZYyrrSix1
 t4J6GTVSvXqiCG/aNVCw/nyLqu+aIrHOIIPSgbGgYvSXVdmwA83SH3CUnR3EB3ovaLGBWjEo57T
 i1l1kk6h0gCKaVGPhIWA==
X-Received: by 2002:a05:6102:50a4:b0:7dd:7bc2:d001 with SMTP id
 ada2fe7eead31-7dd930c3474mr2009938137.32.1797871977536; 
 Mon, 21 Dec 2026 08:52:57 -0800 (PST)
X-Received: by 2002:a05:6102:50a4:b0:7dd:7bc2:d001 with SMTP id
 ada2fe7eead31-7dd930c3474mr2009928137.32.1797871977052; 
 Mon, 21 Dec 2026 08:52:57 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7dd9089d0a1sm2347400137.5.2026.12.21.08.52.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:52:56 -0800 (PST)
Message-ID: <63d1d91b-11ba-4a23-b0a7-0f6504e129db@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:52:53 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] tests/tcg/riscv64: test Ztso with FP and
 whole-register RVV accesses
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-4-f14e5172d1bb@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-4-f14e5172d1bb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX8LAb/6+idAve
 nkJjLMWxmpNH89tUIYgY6RWQwXMrUJoWqgvb87KdAlhavt9yW5yWQzdwEwMN6fB1Ca9ao7uH1zG
 vSzQf/j5SVtJf44Y1KfFwNfpJUKc1pmWpNL2v4Cxd9vVa7+vHP/aUgePpOTtUirx0uOFYzakGwl
 J+Ud+S0fVPA3W51AaZBzBhjAz6EiKOkdVl+5qTkZ5Zz22ynHc4l+4ZW3dWj75kMhdpzRFv+w8DQ
 Yj3IaNFVz954LBHCk1/IqVuvfRUPw/YOBJBDZR+RptczZmih+zqBN5yPIH7E5Z5FjRaDueVaiXl
 Gyhnc4wSX3jW5xJxTI2jL5KhLh9VmodARFVdBB29meIvPgnEBjqeRRVkYKH2mACcug50VHZRUY9
 EJmFP+Bzg/6bAON4h6MHsEwbodtpBaw3hd2g2ZCIteS6e+47r1feorvI8WVRJ51vJHaN2Z7mwip
 jBXMHdRGz0YnIrbfzVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXxvkCgzVBKQbv
 LtTuZgPpXJuDl8GCLzpxyOp0B+xn10l5lNiht674/Pbq3kVZLNtjoEVpd8SIwz93S+d03+w+DeL
 tDRGHETPs7dxtEiLfhqXByf78L3/iVA=
X-Proofpoint-ORIG-GUID: -B9vEDcp5eSGQEsZJYsTQ2NuIeeHlWQ6
X-Proofpoint-GUID: -B9vEDcp5eSGQEsZJYsTQ2NuIeeHlWQ6
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b29596a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=BQGgfbqFUdX-q1TKTzQA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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



On 12/18/2026 11:27 PM, WX Chen wrote:
> Add a test for Ztso memory ordering, which requires R->R, R->W
> and W->W ordering.
> 
> MP(Message Passing) litmus for W->W and R->R.
> LB(Load Buffering) litmus for R->W.
> 
> Run this test on RK3576, Aarch64 Linux 6.1.118, 200000 iterations.
> Here's the result:
> MP:
>          Before fix          After fix
> FP      98502 (49.251%)     0 (0%)
> RVV     87566 (43.783%)     0 (0%)
> 
> No forbidden outcomes were observed in the LB test, even after
> increasing the number of iterations to 20000000.
> 
> AI-used-for: tests
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/meson.build |  20 ++++
>   tests/tcg/riscv64/test-ztso.c | 216 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 236 insertions(+)
> 
> diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
> index 68157aceec500b8c76c768c9b3f8eadde3049835..0eae651d7b91472c323aecfee3faa58a8e28810e 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -19,6 +19,23 @@ tests += {
>     },
>   }
>   
> +tests += {
> +  'test-ztso.c': {
> +    'exe_name': 'test-ztso-fp',
> +    'cflags': ['-pthread', '-DTEST_FP'],
> +    'qemu_args': ['-cpu', 'rv64,ztso=true'],
> +  },
> +}
> +
> +tests += {
> +  'test-ztso.c': {
> +    'exe_name': 'test-ztso-vec',
> +    'cflags': ['-pthread', '-DTEST_VECTOR'],
> +    'cc_feat': 'v',
> +    'qemu_args': ['-cpu', 'rv64,ztso=true,v=true,vlen=128'],
> +  },
> +}
> +
>   if 'qemu-riscv64' in emulators
>     tcg_tests += {
>       'riscv64-linux-user': {
> @@ -28,6 +45,9 @@ if 'qemu-riscv64' in emulators
>         'folder': 'riscv64',
>         'gdb_arch': 'riscv64',
>         'qemu': emulators['qemu-riscv64'],
> +      'cc_feat_cflags': {
> +        'v': ['-march=rv64gcv'],
> +      },
>         'tests': tests,
>       }
>     }
> diff --git a/tests/tcg/riscv64/test-ztso.c b/tests/tcg/riscv64/test-ztso.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..3ce05a73e65cedc29597ece9b0c88ded9d021118
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-ztso.c
> @@ -0,0 +1,216 @@
> +/*
> + * Ztso ordering with floating-point or vector memory accesses.
> + * Ztso provides default memory ordering of R->R, R->W and W->W.
> + * Message passing (MP) exercises W->W and R->R.
> + * Load buffering (LB) exercises R->W.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include <stdio.h>
> +#include <assert.h>
> +#include <stdint.h>
> +#include <pthread.h>
> +#include <sched.h>
> +
> +#if defined(TEST_FP) == defined(TEST_VECTOR)
> +#error "Define exactly one of TEST_FP or TEST_VECTOR"
> +#endif
> +
> +#define ROUNDS 200000
> +
> +/*
> + * Keep the locations on separate cache lines. Whole-register accesses
> + * transfer 16 bytes at VLEN=128, but only the first word is observed.
> + */
> +static _Alignas(128) uint32_t data[4];
> +static _Alignas(128) uint32_t flag[4];
> +
> +/* Two peers are cache line aligned. */
> +static struct {
> +    _Alignas(128) unsigned int seq;
> +    uint32_t value;
> +} peer[2];
> +
> +static unsigned int mp_failures, lb_failures;
> +
> +/*
> + * Two threads wait for each other before starting a test and before
> + * reset flag & data.
> + *
> + * thread_id: current thread id.
> + * seq: current thread token, which another thread is waiting for.
> + */
> +static void sync_peer(unsigned int thread_id, unsigned int seq)
> +{
> +    unsigned int spins = 0;
> +
> +    __atomic_store_n(&peer[thread_id].seq, seq, __ATOMIC_RELEASE);
> +    while (__atomic_load_n(&peer[1 - thread_id].seq, __ATOMIC_ACQUIRE) < seq) {
> +        /* Let the peer run if both threads share a CPU. */
> +        if (++spins == 256) {
> +            sched_yield();
> +            spins = 0;
> +        }
> +    }
> +}
> +
> +/*
> + * Delay the first memory access without changing its address.
> + * This increases the likelihood of observing a memory ordering
> + * violation if the required ordering is not enforced.
> + */
> +static const volatile uintptr_t factor = 1;
> +#define DELAY_ADDR ".rept 8\n\t"                    \
> +                   "mul %[addr], %[addr], %[k]\n\t" \
> +                   ".endr\n\t"
> +
> +static void mp_write(void)
> +{
> +    uint32_t *addr = data;
> +
> +#ifdef TEST_VECTOR
> +    asm volatile("vsetivli zero, 4, e32, m1, ta, ma\n\t"
> +                 "vmv.v.i v8, 1\n\t"
> +                 DELAY_ADDR
> +                 "sw %[one], 0(%[addr])\n\t"
> +                 "vs1r.v v8, (%[flag])"
> +                 : [addr] "+&r" (addr)
> +                 : [k] "r" (factor), [one] "r" (1), [flag] "r" (flag)
> +                 : "v8", "memory");
> +#elif defined(TEST_FP)
> +    asm volatile("fmv.w.x ft0, %[one]\n\t"
> +                 DELAY_ADDR
> +                 "sw %[one], 0(%[addr])\n\t"
> +                 "fsw ft0, 0(%[flag])"
> +                 : [addr] "+&r" (addr)
> +                 : [k] "r" (factor), [one] "r" (1), [flag] "r" (flag)
> +                 : "ft0", "memory");
> +#endif
> +}
> +
> +static void mp_read(void)
> +{
> +    uint32_t *addr = flag;
> +    uint32_t seen_flag, seen_data;
> +
> +#ifdef TEST_VECTOR
> +    asm volatile("vsetivli zero, 4, e32, m1, ta, ma\n\t"
> +                 DELAY_ADDR
> +                 "vl1re32.v v8, (%[addr])\n\t"
> +                 "lw %[data], 0(%[data_addr])\n\t"
> +                 "vmv.x.s %[flag], v8"
> +                 : [addr] "+&r" (addr), [flag] "=r" (seen_flag),
> +                   [data] "=r" (seen_data)
> +                 : [k] "r" (factor), [data_addr] "r" (data)
> +                 : "v8", "memory");
> +#elif defined(TEST_FP)
> +    asm volatile(DELAY_ADDR
> +                 "flw ft0, 0(%[addr])\n\t"
> +                 "lw %[data], 0(%[data_addr])\n\t"
> +                 "fmv.x.w %[flag], ft0"
> +                 : [addr] "+&r" (addr), [flag] "=r" (seen_flag),
> +                   [data] "=r" (seen_data)
> +                 : [k] "r" (factor), [data_addr] "r" (data)
> +                 : "ft0", "memory");
> +#endif
> +
> +    if (seen_flag == 1 && seen_data == 0) {
> +        mp_failures++;
> +    }
> +}
> +
> +/*
> + * LB: each thread reads one location and writes 1 to the other.
> + */
> +static uint32_t lb_access(const uint32_t *src, uint32_t *dst)
> +{
> +    uint32_t value;
> +
> +#ifdef TEST_VECTOR
> +    asm volatile("vsetivli zero, 4, e32, m1, ta, ma\n\t"
> +                 "vmv.v.i v9, 1\n\t"
> +                 DELAY_ADDR
> +                 "vl1re32.v v8, (%[addr])\n\t"
> +                 "vs1r.v v9, (%[dst])\n\t"
> +                 "vmv.x.s %[value], v8"
> +                 : [addr] "+&r" (src), [value] "=r" (value)
> +                 : [k] "r" (factor), [dst] "r" (dst)
> +                 : "v8", "v9", "memory");
> +#elif defined(TEST_FP)
> +    asm volatile("fmv.w.x ft1, %[one]\n\t"
> +                 DELAY_ADDR
> +                 "flw ft0, 0(%[addr])\n\t"
> +                 "fsw ft1, 0(%[dst])\n\t"
> +                 "fmv.x.w %[value], ft0"
> +                 : [addr] "+&r" (src), [value] "=r" (value)
> +                 : [k] "r" (factor), [dst] "r" (dst), [one] "r" (1)
> +                 : "ft0", "ft1", "memory");
> +#endif
> +    return value;
> +}
> +
> +static void *worker(void *arg)
> +{
> +    unsigned int id = (uintptr_t)arg;
> +    unsigned int seq = 0;
> +    uint32_t *src = id ? flag : data;
> +    uint32_t *dst = id ? data : flag;
> +
> +    for (int round = 0; round < ROUNDS; round++) {
> +        /* Let the reader own the data line and the writer own the flag. */
> +        *dst = 0;
> +        sync_peer(id, ++seq);
> +        if (id) {
> +            mp_read();
> +        } else {
> +            mp_write();
> +        }
> +        sync_peer(id, ++seq);
> +    }
> +
> +    for (int round = 0; round < ROUNDS; round++) {
> +        *dst = 0;
> +        sync_peer(id, ++seq);
> +        peer[id].value = lb_access(src, dst);
> +        sync_peer(id, ++seq);
> +
> +        /* Under Ztso at least one load must see the initial zero. */
> +        if (!id && peer[0].value == 1 && peer[1].value == 1) {
> +            lb_failures++;
> +        }
> +    }
> +    return NULL;
> +}
> +
> +int main(void)
> +{
> +    pthread_t thread;
> +    int ret;
> +
> +#ifdef TEST_VECTOR
> +    uintptr_t vlenb;
> +
> +    asm volatile("csrr %0, vlenb" : "=r" (vlenb));
> +    if (vlenb != sizeof(flag)) {
> +        fprintf(stderr, "Ztso vector test requires VLEN=128\n");
> +        return 1;
> +    }
> +#endif
> +
> +    ret = pthread_create(&thread, NULL, worker, (void *)1);
> +    assert(ret == 0);
> +    worker(NULL);
> +    ret = pthread_join(thread, NULL);
> +    assert(ret == 0);
> +
> +    if (mp_failures) {
> +        fprintf(stderr, "Ztso MP: flag=1, data=0 in %u of %d samples\n",
> +                mp_failures, ROUNDS);
> +    }
> +    if (lb_failures) {
> +        fprintf(stderr, "Ztso LB: r1=1, r2=1 in %u of %d samples\n",
> +                lb_failures, ROUNDS);
> +    }
> +    return mp_failures || lb_failures;
> +}
> 


