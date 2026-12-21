Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2DB606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 16:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irZEES2C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQzAkzkL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfgdm-000686-Uy; Mon, 21 Dec 2026 11:53:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgda-0005uK-2f
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:53:26 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgdU-0001SD-7w
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:53:25 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQvJu1569683
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZdFnTKfOY1o1jWmD3LwHUSHXZ5Nu1JzQ6GCLqeD6BU8=; b=irZEES2C8Cl/8QtC
 PCNQgVHARzqdK5VVBrNl8IgMj/tuzyCHUQibgUZlRUM7/J2sFPilap1tw1oEk8dT
 9xMWCUQqBce4DE2TroK8rlId46gTfHGUlfjBGMP31H7Chzen07grCiUg//r5XgC5
 nhjZRLQlZ+HOqx2cReIafRA1EZQ0t2i/62HCdoYiHxbnGpQ/f2Uztp4+uD/+ToDs
 rB+CTC1ZcBYr0hAywSaUmeP6lYwaLva+oMNsysWQaLSeF6Ovq7ACrvG/IjZplOSw
 pbSfJXe8dnRB8ZuUqfOA8YWLqB6KgNPVRO7xxo81IXLk5AlJRxLzvRtGpiyuqlDf
 JPXD8Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rj2b9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:53:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95275a70b81so54368985a.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 08:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797871997; x=1798476797; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZdFnTKfOY1o1jWmD3LwHUSHXZ5Nu1JzQ6GCLqeD6BU8=;
 b=MQzAkzkLGsFNt+Y2k3QEa3XMsog6ZdEGZMib/vmDMothdtFcC/buKMQndLzj5i2mHX
 +9leLDjyyEPSLBeE1hWdCz/hTtZVR8aQVctVeuZt3EvoQOGklbro22vvfsppLHLxDI9H
 isPSAqlQy51wEd1cgZ+oragnFLs2aetEL88tLqjVLvsSWI/odUTxO/roAv5m1+C8xvpE
 AXUHy+9D0FTeEI0a3/1hjSGzuoMCzOddb08HX+2qjO+A1NQ8h8RmtLKzUSD33H6OnP33
 7TVpfR/DbB8stHqcUZ6VX68vOVgresPXK3UFT1B9OKQCaNwNH14sdJxDDF1rMdNdmU7/
 8tVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871997; x=1798476797;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZdFnTKfOY1o1jWmD3LwHUSHXZ5Nu1JzQ6GCLqeD6BU8=;
 b=tVeVTvz+fVvQa//lxsM47Q17TWAOhn1jAcF9lRbLHPppBCRrSy8xTj/4VyzKjxB6CY
 pq67kJGu5ilzncvXxX0/uNLRAD4vVjv2ch2syK0meGi2FOXkVMMr5+82t3pzNxd/XeCm
 LZEv+BvCVEVa9VHgDqIJ9M8cNs9/5tpcSYkuDLzJGoT/k77yU5NgEyB+W0+GojwwSpu1
 hW5RaqOe00e674AlsDOX6rnd4+0EnO8Cl3/MxZIOO3zlsjK9IsY6/MxFgL+/ArCLhMWr
 8gKuEO3G4d3MpLiws6FWO8CnwPRcNM3JNFItCXhHdozix+DcRj5K/qHZuHgqpjDVp1lw
 iv5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHOZdsnsoc0WHPyCxKoefKDWof+nyCVEMRnGvOG9XDnp7ii30gZsiUjdps1xWjG2DBOvnOgz42szJqu@nongnu.org
X-Gm-Message-State: AB4q+uGdnQSOkD3AOMLyRH46Qgs6o1TAHMNoYplvgbWPdxQaQ9oUvPyp
 CDJddRxU83sJ8jRSKVhtHvBT+IgUoo9WVaYHKjLRDPIukzj35G/t9ns4icwi0W73+JnYHxKnpzp
 UC5GFOmd2y3Q8A5oyZwZV8AhrJqMEPnfxVNvY0YYfWGiKqiuUgmCsuYtUGQ==
X-Gm-Gg: AZFdTZerMbdJAVtJTP0RwSuypcY4cEBvp8mchpD2WCrAhH85hTpgU81eCwPhYwbMe/J
 HqNJ29H3n/bqWpwbQzeT4ffVSyZ0TlRzic/Vt1ayqML4c4Pz8t9WI8ypRVvMZlV9x6/O76AzyPQ
 AkIeJi2cpduPRU5qvRvqNlu+O6JAkxnyhGQql8YLj8ZbnbfzLFcVhGDXAr/ZYJK2zqplmtgC7lS
 2aZ5X0ihUHY0zz1BqeOgKXEmNNgn1GCBkNQ6QbafhMql6Crmqwma4lBrUHqjeBcMt5ywr5FUIDE
 QJA9FotHNR1P0s0k+UX5w/LFsj+ssb8hwps3oZSrsNWTxh1L6j5ZNSvrg995vDIbVEH1rM3wshr
 3jSQUDEQF6i4quQ825N6MGiO20ItQOC12kNtoQSKqSUyMrvWMGnvb+Zc0f2UzC5CkRolv4DXIOn
 X0eCN3J4IBky9wyb3YBQ==
X-Received: by 2002:a05:620a:450b:b0:93e:6481:c8e0 with SMTP id
 af79cd13be357-9559eaf3c03mr109968585a.10.1797871997521; 
 Mon, 21 Dec 2026 08:53:17 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:93e:6481:c8e0 with SMTP id
 af79cd13be357-9559eaf3c03mr109964585a.10.1797871997007; 
 Mon, 21 Dec 2026 08:53:17 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dfee9c40sm597967585a.34.2026.12.21.08.53.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:53:16 -0800 (PST)
Message-ID: <fecbd4aa-a816-4e14-bbdf-ebcf86afc395@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:53:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] tests/tcg/riscv64: test Zalasr load release ordering
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-5-f14e5172d1bb@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-5-f14e5172d1bb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX0CaIsN936QN6
 NP2rLFb+zrPvXXY/n1c645oQXTqR7lxG4G0j67NkC3IbyAv0zYFx4vswtDkiJzjM5lag2+gI6EE
 8GHkzXi3Ys4YHJTOs4FV6UjzeBuGFjTryXMT0nAI2QIic5rwkxmNHZHHJRkoC50otiW/Jete3tz
 NNe+Njz44j220GnCiQDKW8TBuJWnM5PfP0BGGq7q7SBN1IYcC97pI18XncctdCma+KgXLf9KHxp
 7gbJE5WN/13GwupOvNRmvyHb88CRFaCROtKD4eRGHLr9B8d5fnhcTJ+yYo4X+r8eiAsoUM2zLBX
 ytMA8umuerDZKoijAqM3RSVd4Qdsa+RqFZVlahlWMkE+JsGrG9ssXUVZYoCZ4AW6O7VUYKOvvjo
 AQabXRjQtaIAqh520TUYAVNm8KAg1RZpoXRpMINGzX2eO06fCHOmOmJFDJ5GTfStW98t62w6kcs
 yPvSqA+7q3k217NHSKw==
X-Proofpoint-GUID: bFYmDdH2c8mcVl2uA2rWgWQu62ROyvau
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXyHy6vz4t/iDE
 m+PFVoc3P22ZgMmxfFRI7/bLAzG6zkBvdMzjhbpOEVvKlIhEL7phjmkP8Q2HM6jXMqSI0MIy/Xk
 bAWsdkjLjv7vezEELUNJT2mAynHdsL4=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b29597e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=h-hUOV1qwodXPJ8qngsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: bFYmDdH2c8mcVl2uA2rWgWQu62ROyvau
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 11:27 PM, WX Chen wrote:
> Add tests for zalasr load release ordering, which requires R->R and
> W->R ordering. The corresponding instruction is l{b,h,w,d}.aqrl.
> SB(Store Buffering) for W->R.
> MP(Message Passing) for R->R.
> 
> Run this test on RK3576, Aarch64 Linux 6.1.118, 1000000 iterations.
> Here's the result:
>          Before fix          After fix
> SB      24804 (2.4804%)     0 (0%)
> MP        818 (0.0818%)     0 (0%)
> 
> AI-used-for: tests
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/meson.build   |   4 ++
>   tests/tcg/riscv64/test-zalasr.c | 150 ++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 154 insertions(+)
> 
> diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
> index 0eae651d7b91472c323aecfee3faa58a8e28810e..07e695b9fe2b1485c614a7e04381cab8e174c0c9 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -17,6 +17,10 @@ tests += {
>       'cflags': ['-nostdlib'],
>       'qemu_args': ['-cpu', 'rv64,c=false'],
>     },
> +  'test-zalasr.c': {
> +    'cflags': ['-pthread'],
> +    'qemu_args': ['-cpu', 'rv64,zalasr=true,ztso=false'],
> +  },
>   }
>   
>   tests += {
> diff --git a/tests/tcg/riscv64/test-zalasr.c b/tests/tcg/riscv64/test-zalasr.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..cb0bea89ecf41282a8acad6d9ed2f9d614ed11e0
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-zalasr.c
> @@ -0,0 +1,150 @@
> +/*
> + * Test release ordering of Zalasr loads (RVWMO rule 6).
> + *
> + * Store buffering (W->R): each thread stores 1 to one location and
> + * reads the other with lw.aqrl. Both loads cannot read zero.
> + *
> + * Message passing (R->R): the writer orders its stores to x and y
> + * with fence w,w. If the reader sees y = 1, its subsequent lw.aqrl
> + * must see x = 1.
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
> +#define ROUNDS 100000
> +
> +static _Alignas(128) uint32_t x;
> +static _Alignas(128) uint32_t y;
> +
> +static struct {
> +    _Alignas(128) unsigned int seq;
> +    uint32_t value;
> +} peer[2];
> +
> +static unsigned int sb_failures, mp_failures;
> +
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
> + * Delay the first access without changing its address. Keep the
> + * address of the following lw.aqrl independent of the multiplies.
> + */
> +static const volatile uintptr_t factor = 1;
> +#define DELAY_ADDR ".rept 8\n\t"                    \
> +                   "mul %[addr], %[addr], %[k]\n\t" \
> +                   ".endr\n\t"
> +
> +static uint32_t sb_access(const uint32_t *src, uint32_t *dst)
> +{
> +    uint32_t value;
> +
> +    /* Encode lw.aqrl %[value], (%[src]) for assemblers without Zalasr. */
> +    asm volatile(DELAY_ADDR
> +                 "sw %[one], 0(%[addr])\n\t"
> +                 ".insn r 0x2f, 2, 0x1b, %[value], %[src], x0"
> +                 : [addr] "+&r" (dst), [value] "=r" (value)
> +                 : [k] "r" (factor), [one] "r" (1), [src] "r" (src)
> +                 : "memory");
> +    return value;
> +}
> +
> +static void mp_read(void)
> +{
> +    uint32_t *addr = &y;
> +    uint32_t r0, r1;
> +
> +    /* The release annotation on lw.aqrl must order the two loads. */
> +    asm volatile(DELAY_ADDR
> +                 "lw %[r0], 0(%[addr])\n\t"
> +                 ".insn r 0x2f, 2, 0x1b, %[r1], %[x], x0"
> +                 : [addr] "+&r" (addr), [r0] "=&r" (r0), [r1] "=r" (r1)
> +                 : [k] "r" (factor), [x] "r" (&x)
> +                 : "memory");
> +
> +    if (r0 == 1 && r1 == 0) {
> +        mp_failures++;
> +    }
> +}
> +
> +static void mp_write(void)
> +{
> +    asm volatile("sw %[one], 0(%[x])\n\t"
> +                 "fence w, w\n\t"
> +                 "sw %[one], 0(%[y])\n\t"
> +                 :
> +                 : [one] "r" (1), [x] "r" (&x), [y] "r" (&y)
> +                 : "memory");
> +}
> +
> +static void *worker(void *arg)
> +{
> +    unsigned int id = (uintptr_t)arg;
> +    unsigned int seq = 0;
> +    uint32_t *src = id ? &x : &y;
> +    uint32_t *dst = id ? &y : &x;
> +
> +    for (int round = 0; round < ROUNDS; ++round) {
> +        *src = 0;
> +        sync_peer(id, ++seq);
> +
> +        peer[id].value = sb_access(src, dst);
> +
> +        sync_peer(id, ++seq);
> +
> +        if (!id && peer[0].value == 0 && peer[1].value == 0) {
> +            sb_failures++;
> +        }
> +    }
> +
> +    for (int round = 0; round < ROUNDS; ++round) {
> +        *src = 0;
> +        sync_peer(id, ++seq);
> +        if (id) {
> +            mp_read();
> +        } else {
> +            mp_write();
> +        }
> +        sync_peer(id, ++seq);
> +    }
> +    return NULL;
> +}
> +
> +int main(void)
> +{
> +    pthread_t thread;
> +    int ret;
> +
> +    ret = pthread_create(&thread, NULL, worker, (void *)1);
> +    assert(ret == 0);
> +    worker(NULL);
> +    ret = pthread_join(thread, NULL);
> +    assert(ret == 0);
> +
> +    if (sb_failures) {
> +        fprintf(stderr, "Zalasr SB: r1=0, r2=0 in %u of %d samples\n",
> +                sb_failures, ROUNDS);
> +    }
> +    if (mp_failures) {
> +        fprintf(stderr, "Zalasr MP: y=1, x=0 in %u of %d samples\n",
> +                mp_failures, ROUNDS);
> +    }
> +    return sb_failures || mp_failures;
> +}
> 


