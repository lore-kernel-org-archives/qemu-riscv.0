Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08785606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 20:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ai3VBLzi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdMcfBkh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc7gj-0002Y7-8Y; Fri, 11 Dec 2026 15:57:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7gb-0002Vl-Rq
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:57:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7gX-0005kk-Gt
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:57:49 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7liL841169
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:57:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9kojRSXMY1lT6i5D+/9VusVlId4CL6HaWHi396J1mgo=; b=Ai3VBLzitqtLgbUP
 6cYzu6dW3bnpzYAhBBHg7Vs0BRWsnfQd3pKcb23/pIqSG6uEPRzL6imCi2S7WJsp
 /V+WqUAJIcvUV1WhYwwQrq5cXzWMHw0hDNNfPFDsYHFtBiDAEaBCmd/LmmRBbt5F
 rz24CVGDYyknbU1nNot8OCuQWKVmEXrbix7RYIMksr71u+mfGMSLugbbRHnCoEbH
 CUgPM7Gcdwyq4cI7FHqU4+NXd0lR/A0Mh5mWSIQ05C2cVcFuH4s1RUqQRpLPnanS
 q8LlPHu7WugWWfW/1hqkjVd6dvEllhbu3i5zVC9ih3VsjtcqE9lejN0Wmhw2QUNI
 6dfq5w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6brhsp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:57:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-934963b2bc0so234576585a.3
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 12:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797022655; x=1797627455; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9kojRSXMY1lT6i5D+/9VusVlId4CL6HaWHi396J1mgo=;
 b=BdMcfBkh4rJcY5ObeWR5irtDgqyL3mGNu5Npo+f1XLUL2Z9ZUgMeWKcoJyzQWdYwdC
 awxm0sitd9+2kcRD1y5ozAF2YJHAUx4u5f35RgkaaF58qLgY3p9ulvchREE6sRD7yeDv
 MLku/GAKj5KLOFuWCMSlW6e/ZtWaY7dOJHirIh+BauRTRiO+TLG8QAE00QziT3lWOoPY
 1uK5PhwTDRkZCBYvQVRNMFEjzIv9M73SFw98Rg5yPAIADCILDTt8zANyx3xCtLUiRRM1
 lmYLHlsrf9+l7FMw10r4JOIr+mMJps6OPinPwr7namlVddK3ONTRRj1Iu4m+MHTMqy6n
 arIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022655; x=1797627455;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9kojRSXMY1lT6i5D+/9VusVlId4CL6HaWHi396J1mgo=;
 b=vGuvJBZA8XIu/MPfVnxMYCr5XuPztLc+I4YgXAmuQGlS7psXCj561VvIr4G2joO9ol
 3q6QKUXPHcWr8s/c6HHZeXAPEU2MrLdOQUCyR5PzzCdW5tA13cZWi1fMEWdu0r5L77kE
 A96XfmjH8/i2ogZCMvsVm7yf9MMxzjQ7vf7EBWkD6AoSZIW7kSqKX8KBRdC4sdmMvwS6
 syU3aCh+Lu4uAR+OCD7krq1wy4PslPjcY8O2qZGktMa4O3yjgw61xvHF/khIXvD6l8Q3
 YHRdvHzTskAUHcqKKgVvkv3Hew/B+tUKwF5WcjwRA7GSsUQ1TpBaAFeHmxNbV1nPmMdV
 uKRQ==
X-Gm-Message-State: APuU4Z9fYPb/vYKSEV97sp2RTSr0jhySBOXxRGWEEDKlFse4k2KqKApF
 +IkEJU747OyxPytllO3+XYufQ4EpJTt+PHBHTB3XVq2G4JsiYW02wZj+fHoS7uzgk9NUN6umbKP
 eIjBG+E8mnzEDKv9B4kn3SxAGEpq/tgcxLv5Hyhi3siIj43v3Q+9Xje2FrhWz0QbrJA==
X-Gm-Gg: AZFdTZdq1HLhR5gKPX0sPU+AuZ0Q5BQhp3k4kZuKEdJ7BBUzOARqVflAvPJDUHM3pVm
 Fz5xjnAjeOcEStxj/HMM5ZSc6cy/hCzJqH53zbla+CzrARsKTMRvbDdsdPNcw0LK/+qsZnWmcQA
 3W6CrnhflSnOtYKEJXGPqX5YAajDxHKanamfsBOMoBrn+oryTDC/MCX4qU3ft/TSB+U5ltjzyio
 whwaJnw/Oh/+/ZCve7PuZzWxMdNgjDrK+T5clphClWRMIz9S44EVDxhu991v2qYLxEMqVs9r2D6
 lBsQHawsIWrhQr40eEpyrRqb2/tKDfbw6kcdPIbDIYicOfJROMUKVmBp8yF1tw2FIaRbdpTma8l
 sI7m/UQhPcWQQfY7fGCLs0qENUrqFYyFu2Vgs7U6f9YDaTGM/+rbmoE0JHXxGw0no5izx6Z2ln2
 I2O1CP5bj70w==
X-Received: by 2002:a05:620a:29c2:b0:93c:6534:d04d with SMTP id
 af79cd13be357-94ae6cfdca9mr577793085a.35.1797022654512; 
 Fri, 11 Dec 2026 12:57:34 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:93c:6534:d04d with SMTP id
 af79cd13be357-94ae6cfdca9mr577789985a.35.1797022653898; 
 Fri, 11 Dec 2026 12:57:33 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4be0fa1sm318317185a.14.2026.12.11.12.57.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:57:33 -0800 (PST)
Message-ID: <685440c3-e665-4540-a4b0-0c4b18c9cab4@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:57:30 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] tests/tcg/riscv64: Add nested-PTE-read
 access-fault regression
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <10e5cb7aa2e05caa1a3a6beac931ef7d8f2c0122.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <10e5cb7aa2e05caa1a3a6beac931ef7d8f2c0122.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c63bf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=K_Jj9v531VHe1_jctVIA:9
 a=wek6cj1fPxVbWzS9:21 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX/FDF5UtjbwCj
 McEIJpNncc3SDgSlBH+Fe5czEMcXNOhpraeimT9ulsvEq4Fz7j0+2VAekvuCvw/+HE1+WeTMF2w
 REUpJ+iSMIuGEfck3OgNArk1ewPMr7E6y8hRanEeG4fEJd5VtTEYR0QQ+/nN6GgE4b/J3VgvuL8
 QRd2E/ns9dirnduLuZXQezcRzaYybmNNsSktIX1JeB8Z7ZLqPqvE+P64tAhb8/EkW5JJtcx2RYh
 gQfbrke0SBQqno+B0CL0jK4n6tHVIfiihDv8CpPDc5fSRrI+4r06fTNciJFi9CIy99+z8eGGIOD
 HGBj0qTcAKC0cZ6MqtOaYc4sVBUhIf3yIkfIAexUCWhBwEu50AtmsnSaClOpULU0GoG/sDQOjhi
 i9cYr4rCw9reXHT6dFWiY1SrH4MgjUuFi7AqDUZp+s2GxsrKevkIvwih8Z5rYC9WsLl5tWOnUCL
 wv9uDzRwDMg43158WbQ==
X-Proofpoint-GUID: GcD9AefhUMTM7E8DlLo5Ku1nlpV_kSY5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfXxalB5TpZExkK
 ThrSY3kAuQB4CuPhP3b3VByms1uz96sB+mGhbyX4Mb5edD7bcMNMEWxNQeSFYwHa18hGFb0nqyC
 4rK+JD5PGfQ7e+eIhpAs8kOIYIx9dZc=
X-Proofpoint-ORIG-GUID: GcD9AefhUMTM7E8DlLo5Ku1nlpV_kSY5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110083
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> Add an H-extension regression test for the preceding VS PTE read fix.
> 
> While translating a guest virtual address, the VS-stage walker may need
> to read a PTE. Reading that PTE requires a G-stage translation. A PMP
> or PMA failure during this recursive walk must raise an access fault
> for the original fetch, load or store. It must not become a guest-page
> fault.
> 
> The test builds a small bare-metal setup and checks both outcomes:
> 
> - PMP/PMA failures during nested PTE reads report the original
>    access-fault type.
> - Genuine G-stage translation failures report guest-page faults.
> 
> For access faults, also check that mtval holds the original virtual
> address and mtval2 is zero.
> 
> Before the fix, the first PMP case incorrectly reported a guest-page
> fault and the test exited with failure code 2.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> AI-used-for: tests
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build         |   7 +
>   tests/tcg/riscv64/test-gstage-access-fault.S | 225 +++++++++++++++++++
>   2 files changed, 232 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-gstage-access-fault.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 3c8b018d9e..96a8ed4171 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -16,6 +16,13 @@ qemu_args = ['-M', 'virt',
>   
>   setup = {'cflags': cflags, 'qemu_args': qemu_args}
>   
> +tests += {
> +  'test-gstage-access-fault.S': {
> +    'cflags': cflags + ['-march=rv64g_zicsr'],
> +    'qemu_args': ['-cpu', 'rv64,h=true,svade=false,svadu=false', qemu_args],
> +  },
> +}
> +
>   tests += {
>     'doubletrap.S': setup + {'plugin_test': {'plugin': 'discons'}},
>     'interruptedmemory.S': setup + {'plugin_test': {'plugin': 'discons'}},
> diff --git a/tests/tcg/riscv64/test-gstage-access-fault.S b/tests/tcg/riscv64/test-gstage-access-fault.S
> new file mode 100644
> index 0000000000..61a0957270
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-gstage-access-fault.S
> @@ -0,0 +1,225 @@
> +/*
> + * Distinguish physical access faults from G-stage page faults.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +/*
> + * Nested-PTE-read test flow (virt with the H extension):
> + *
> + * 1. Set up the test environment.
> + *    Install an M-mode trap handler and disable delegation so every
> + *    exception is observed in M-mode. The handler records mcause in s1
> + *    and returns to the per-case continuation in s2. A failed CHECK
> + *    exits through semihosting with a unique code; success exits zero.
> + *
> + * 2. Create working VS-stage and G-stage mappings.
> + *    Build Sv39 VS tables mapping guest virtual address 0x4000 to guest
> + *    physical address 0x8000. Build Sv39x4 G-stage tables mapping the VS
> + *    page-table pages and final data page into RAM. Pre-set leaf A/D
> + *    bits so these read cases do not enter A/D write-back handling.
> + *    First verify that a normal load from 0x4000 succeeds.
> + *
> + * 3. Check PMP failures during nested PTE reads.
> + *    TRY_DATA uses MPRV/MPV for guest loads and stores. TRY_FETCH uses
> + *    mret to enter VS-mode and fetch from the same virtual address.
> + *    Deny reads of the G-stage root page, G_ROOT, with PMP. A load,
> + *    store and fetch must report access-fault causes 5, 7 and 1,
> + *    respectively. CHECK also requires mtval == 0x4000 and mtval2 == 0.
> + *    As a control, deny reads of the translated VS leaf PTE page and
> + *    require the guest load to report the same load access fault.
> + *
> + * 4. Check genuine G-stage translation failures.
> + *    Restore PMP access, then invalidate the G-stage mapping of the VS
> + *    root page. Require guest-page-fault causes 21, 23 and 20 for load,
> + *    store and fetch. Restore the mapping afterward. WRITE_PTE issues
> + *    HFENCE.VVMA and HFENCE.GVMA so stale translations cannot hide the
> + *    page-table changes.
> + *
> + * 5. Check PMA failures during nested PTE reads.
> + *    Point hgatp at the unmapped physical root address 0x90000000 and
> + *    repeat the load, store and fetch checks. The recursive walk must
> + *    return TRANSLATE_PMA_FAIL for the inaccessible physical PTE read,
> + *    rather than a normal G-stage mapping failure. Require the original
> + *    access-fault causes and the same mtval/mtval2 checks as in step 3.
> + *
> + * 6. Verify recovery.
> + *    Restore valid VS-stage and G-stage translation state, then confirm
> + *    that a normal load succeeds again before exiting with zero.
> + *    Keep the shared helpers and failure-code layout suitable for later
> + *    A/D-update and direct G-stage test extensions.
> + */
> +
> +        .option norvc
> +        .equ MPRV, (1 << 17)
> +        .equ MPV, (1 << 39)
> +        .equ MPP_S, (1 << 11)
> +        .equ MPP_M, (3 << 11)
> +        .equ VS_ROOT, 0x80400000
> +        .equ VS_L1, 0x80401000
> +        .equ VS_L0, 0x80402000
> +        .equ G_ROOT, 0x80404000
> +        .equ G_L1, 0x80408000
> +        .equ G_L0, 0x80409000
> +        .equ DATA, 0x80500000
> +
> +        .macro PMP_ALL
> +        csrw pmpcfg0, zero
> +        li t0, -1
> +        csrw pmpaddr0, t0
> +        li t0, 0x1f
> +        csrw pmpcfg0, t0
> +        .endm
> +
> +        /* A higher-priority 4 KiB region, with a catch-all RWX region. */
> +        .macro PMP_PAGE address, permissions
> +        csrw pmpcfg0, zero
> +        li t0, ((\address >> 2) | 0x1ff)
> +        csrw pmpaddr0, t0
> +        li t0, -1
> +        csrw pmpaddr1, t0
> +        li t0, (0x1f00 | 0x18 | \permissions)
> +        csrw pmpcfg0, t0
> +        .endm
> +
> +        .macro WRITE_PTE address, value
> +        li t0, \address
> +        li t1, \value
> +        sd t1, 0(t0)
> +        /* HFENCE.VVMA and HFENCE.GVMA for VS- and G-stage changes. */
> +        .insn r 0x73, 0, 0x11, x0, x0, x0
> +        .insn r 0x73, 0, 0x31, x0, x0, x0
> +        .endm
> +
> +        /* The original faulting address is always GVA 0x4000. */
> +        .macro CHECK cause, code
> +        li a0, \code
> +        li t0, \cause
> +        bne s1, t0, fail
> +        .if \cause != 0
> +        csrr t0, mtval
> +        li t1, 0x4000
> +        bne t0, t1, fail
> +        .endif
> +        .if (\cause == 1) || (\cause == 5) || (\cause == 7)
> +        csrr t0, mtval2
> +        bnez t0, fail
> +        .endif
> +        .endm
> +
> +        .macro TRY_DATA store, cause, code
> +        li s1, 0
> +        lla s2, .Lresume\@
> +        li a3, 0x4000
> +        li t0, MPP_M
> +        csrc mstatus, t0
> +        li t0, MPP_S | MPRV | MPV
> +        csrs mstatus, t0
> +        .if \store
> +        sw zero, 0(a3)
> +        .else
> +        lw t4, 0(a3)
> +        .endif
> +.Lresume\@:
> +        li t0, MPRV | MPV
> +        csrc mstatus, t0
> +        CHECK \cause, \code
> +        .endm
> +
> +        .macro TRY_FETCH cause, code
> +        li s1, 0
> +        lla s2, .Lresume\@
> +        li t0, MPP_M | MPRV | MPV
> +        csrc mstatus, t0
> +        li t0, MPP_S | MPV
> +        csrs mstatus, t0
> +        li t0, 0x4000
> +        csrw mepc, t0
> +        mret
> +.Lresume\@:
> +        CHECK \cause, \code
> +        .endm
> +
> +        .text
> +        .global _start
> +_start:
> +        lla t0, trap
> +        csrw mtvec, t0
> +        csrw medeleg, zero
> +        PMP_ALL
> +
> +        /* VS Sv39 maps VA 0x4000 to GPA 0x8000, using guest PPNs 4/5/6. */
> +        WRITE_PTE VS_ROOT, 0x1401
> +        WRITE_PTE VS_L1, 0x1801
> +        WRITE_PTE (VS_L0 + 0x20), 0x20cf
> +
> +        /* Sv39x4 maps the three VS page tables and the final data page. */
> +        WRITE_PTE G_ROOT, (((G_L1 >> 12) << 10) | 1)
> +        WRITE_PTE G_L1, (((G_L0 >> 12) << 10) | 1)
> +        WRITE_PTE (G_L0 + 0x20), (((VS_ROOT >> 12) << 10) | 0xdf)
> +        WRITE_PTE (G_L0 + 0x28), (((VS_L1 >> 12) << 10) | 0xdf)
> +        WRITE_PTE (G_L0 + 0x30), (((VS_L0 >> 12) << 10) | 0xdf)
> +        WRITE_PTE (G_L0 + 0x40), (((DATA >> 12) << 10) | 0xdf)
> +        li t0, 0x8000000000000004
> +        csrw vsatp, t0
> +        li t0, (0x8000000000000000 | (G_ROOT >> 12))
> +        csrw hgatp, t0
> +        TRY_DATA 0, 0, 1
> +
> +        /* PMP denial while recursively reading a G-stage PTE. */
> +        PMP_PAGE G_ROOT, 0
> +        TRY_DATA 0, 5, 2
> +        TRY_DATA 1, 7, 3
> +        TRY_FETCH 1, 4
> +
> +        /* A denial of the translated VS PTE is also an access fault. */
> +        PMP_PAGE VS_L0, 0
> +        TRY_DATA 0, 5, 5
> +        PMP_ALL
> +
> +        /* A genuine G-stage mapping failure must remain a guest-page fault. */
> +        WRITE_PTE (G_L0 + 0x20), 0
> +        TRY_DATA 0, 21, 6
> +        TRY_DATA 1, 23, 7
> +        TRY_FETCH 20, 8
> +        WRITE_PTE (G_L0 + 0x20), (((VS_ROOT >> 12) << 10) | 0xdf)
> +
> +        /* An unmapped physical G-stage root produces PMA access faults. */
> +        li t0, 0x8000000000090000
> +        csrw hgatp, t0
> +        TRY_DATA 0, 5, 12
> +        TRY_DATA 1, 7, 13
> +        TRY_FETCH 1, 14
> +
> +        li t0, 0x8000000000000004
> +        csrw vsatp, t0
> +        li t0, (0x8000000000000000 | (G_ROOT >> 12))
> +        csrw hgatp, t0
> +        TRY_DATA 0, 0, 16
> +        li a0, 0
> +fail:
> +        lla a1, semiargs
> +        li t0, 0x20026
> +        sd t0, 0(a1)
> +        sd a0, 8(a1)
> +        li a0, 0x20
> +        .balign 16
> +        slli zero, zero, 0x1f
> +        ebreak
> +        srai zero, zero, 0x7
> +        j .
> +
> +        .balign 4
> +trap:
> +        csrr s1, mcause
> +        csrw mepc, s2
> +        li t0, MPP_M | MPRV | MPV
> +        csrc mstatus, t0
> +        li t0, MPP_M
> +        csrs mstatus, t0
> +        mret
> +
> +        .data
> +        .balign 8
> +semiargs:
> +        .space 16


