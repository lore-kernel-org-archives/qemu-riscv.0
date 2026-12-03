Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D3F606A32D
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 18:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSdhNOQ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViMJR2A2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZBcW-0002RJ-Dn; Thu, 03 Dec 2026 13:33:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBcT-0002QB-UI
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 13:33:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBcR-0008Ol-Es
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 13:33:25 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3ILDYU893479
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 18:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oHz7nTTzK2s8XYWVx3+RolfQ8FPZRZYiK8k+sXjlLfk=; b=TSdhNOQ1RWfrxz97
 930Mys/FJ4TQVcx/z1OApFmYuiF347a8sDH3YWhdG+tpycV+DWXvDZqepc+bVrNh
 bb8AVwYng1+NFU4m72LPgpnfrBIpRf7BIY6pCF11zJaZSjetsN7ULVKSZ3m4fmlN
 eq7ouG2RvAUa3RzHHZXVSJBSxIMQBAa/RZGHD3gp3oQ2sK4jNeEOKcCESmRa42JA
 R5dZPZtihcUtGtGVticxdllFu2pgI2bmxNe6vdDonk8t/+a3P6GF69GWwisUUoiG
 aXYPitHgTLOjvcg7ZZpAdlHmEQoMZ/dsTHld/FazMKFCefr+yiIT+USHiqNt88Dx
 WWEscA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395k5nv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 18:33:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso102287a91.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 10:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796322801; x=1796927601; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oHz7nTTzK2s8XYWVx3+RolfQ8FPZRZYiK8k+sXjlLfk=;
 b=ViMJR2A2SPCwEDGmnb/r+9QDDbIfBIHaCcZdXmnT5CLHFrjKvpeDZKHkP3rZP+Jh5S
 9/BD7/xH7jrHBvHS0aOrRK9JSrFJ2sLJ58OIUOyNGtSn4VYRAajK+PSfXftO53TyHhW+
 SetZO6crRjhe8VHXISj6VU/0KrK6Z5PtnwwcqpqfggxkGN4GfwfVPHiuJ46yM8gjP9tD
 Xyd3Nju5kyTYdeml0mnAB66n3KBloZbn+G9jjQLzl0Y+T9ltNMeCAGOULsVHgmINhJii
 izulHPgz9Ug4mxySlAS5ePiIxrnTajPUktRyjWM1MAEoHZ44rtrOgjqMspTn0UzDr/XH
 Dotg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796322801; x=1796927601;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHz7nTTzK2s8XYWVx3+RolfQ8FPZRZYiK8k+sXjlLfk=;
 b=MMtEEwVgAA1tJ0o76ENtqGSZt9f6qxTpnGI3Gs8fl6S3QgzV4yyrfMibSOE2/1LByG
 NxWKQGgNWDiPBEwhXidrehPqzzQyj9hdrFrrbaykbsmCocRKFFHM/cHP8D2SWrdDQ0lf
 D1Zylcda0gwWtoPefRaw2DSk+PWoaToR2gTKT/WXn2bElD0f+GEnqy/fHliXPvgRx0kT
 UAt5wzt/h/4guPN7YnwKMHJIJbiMRHIWAOj0H2jNck8YKnN8g4RXUq1t78IBfbVzo/ku
 84kQ92SYVYnwTE2i/EztKV5kyHEfajygryAc9P7IZ7M7sxn2K+JmOOjgJ5DRXNa5uWKB
 zLOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH5S7WLsYoefVErjzInxdOc54iq66JmnzcgGNL/R8CDegEU1jod6DH36vLx77ijbwGVExQByvPEwbyF@nongnu.org
X-Gm-Message-State: APuU4Z/Fm/MzcTDSVQCaJYVY5F6x2xuyR/DRWyAziYMMpNDHB/ujeaW3
 WmOVex2aSZXj7uzsFOSNjlXQtl+sXPfPtTOyklLsGPrgpTtEUNRJ0JKsSt4Fb43OPLbCHzaKUEZ
 Tiw6HNZWqvML4JPwCsPdPOpYTRFzM3Lei9WwtDOZXEOxj2tbcT0M828snMQ==
X-Gm-Gg: AZFdTZfIaeOjzo1sW9HKejeAde5PlmUBTMpPBT2XB3727JYXgv/c//YJRu+w0kLG2kA
 e5kj+HOdwpkrUmEh1d7CUxH1/d10bVlt11VK7aSU0d01b5JJptKTfHlTyPGYZBR1V6rJzIHX0PJ
 jzQeUUB33UsNiNuYTQ/F88s5XT2t/h5KEIVDEsX8TSPlu477IIjsA/OTjK1nZfEdFQrv0ZUhCMQ
 Ld/BMTDMvNyme1okGFBjtIAhOJCMLFSUottoaSDD9Ky2q3mfgwOFoaiagkFK6ch5rX14c9Qt5Eq
 WUzAB5S7+k8to31Jj+/UbiTOoqgUMPg6giO7RFqKcq1EFV7CbT/u4jvfFr+mOj45KQOCfmENyVX
 TCe02zrWGeZXEDjj5B0pdzzp4j6zHvpvQeVM39QZyjJdA9ppewbB8xIKC0deh6bxaSztBrhJc5i
 Yr0oA0aeI=
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id
 98e67ed59e1d1-3b41c8ff71dmr63703879a91.34.1796322800563; 
 Thu, 03 Dec 2026 10:33:20 -0800 (PST)
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id
 98e67ed59e1d1-3b41c8ff71dmr63703840a91.34.1796322799929; 
 Thu, 03 Dec 2026 10:33:19 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e74esm5566722a91.6.2026.12.03.10.33.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:33:19 -0800 (PST)
Message-ID: <40ca6015-c1ea-4e83-8bea-cf4c5911f5c0@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:33:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] tests/tcg/riscv64: Add nested-PTE-read access-fault
 regression
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261126075350.13022-1-zhiwei_liu@linux.alibaba.com>
 <20261126075350.13022-3-zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126075350.13022-3-zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11b5f1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=SRrdq9N9AAAA:8 a=K_Jj9v531VHe1_jctVIA:9 a=wek6cj1fPxVbWzS9:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX+tUJguBLcES8
 DAaUvKWlFLfKByP+yvOOg3PqgaGoSadggo4/5GPE8+gHUH9dCD2gu1USzd0xPl8g8S0qUJ7p5um
 myjf0SltoN99DfP9J6A1OzoUVKrzhIV6NCElbFnHGnCYlkUj3ZQUbWvuXlxzAN3jsGOIFpSkCoE
 vruPRUVnT10B0bTH38/G/q8hb+j6a76rf0EnRCHRs0uutXeT9TUrcfngoTrfrP2JGHrbz7o6jSd
 fuSdKRligZ2UQ/gNz40KK+vB1F7zsEDKDj6Dic2YDvCdd9sAJ5l+QX1LWZUZhgwbrucjNpUYmH7
 UC9Q1+b5JHmHVQjOPCq3eBeXtnDhiLLCeOZa2NTfOcIZdfV7Ap1gN5FCRBDG416IduvoMioekrM
 HUvmCqwivs/srDR4/iGF0/hym51LA+SSiufnN+n/KIHsVnjfowhIU5k+aCbZilPA3i9qMtrVtAC
 pn6DhM6x+OBQy3vUBDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfXwps38xMuhbC8
 MPvhU+6M18aaQOZ24RK2pXctRPtmrwc39wrU4kTQrogXy1PH+9gOpDJvZB3Pd2QRcJ6HG6CJAj7
 2xcPW9KAP8my9xXtzFenRDNPJj3SwQ0=
X-Proofpoint-ORIG-GUID: n5ewW71K56v8wk_rx6CreWsD4bhK5jcQ
X-Proofpoint-GUID: n5ewW71K56v8wk_rx6CreWsD4bhK5jcQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030073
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhiwei!

On 11/26/2026 4:53 AM, LIU Zhiwei wrote:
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
>   tests/tcg/riscv64/system/meson.build         |   7 +
>   tests/tcg/riscv64/test-gstage-access-fault.S | 225 +++++++++++++++++++
>   2 files changed, 232 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-gstage-access-fault.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 3c8b018d9e..645bc8576f 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -16,6 +16,13 @@ qemu_args = ['-M', 'virt',
>   
>   setup = {'cflags': cflags, 'qemu_args': qemu_args}
>   
> +tests += {
> +  'test-gstage-access-fault.S': {
> +    'cflags': cflags + ['-march=rv64ima_zicsr'],
> +    'qemu_args': ['-cpu', 'rv64,h=true,svade=false,svadu=false', qemu_args],
> +  },
> +}

I'm afraid this won't build.  At least in my machine:

$ make -C build -j 16 check
make: Entering directory '/local/mnt/workspace/qemu/build'
[1/90] Generating tests/tcg/riscv64-softmmu-test-gstage-access-fault.test with a custom command
FAILED: tests/tcg/riscv64-softmmu-test-gstage-access-fault.test
/usr/bin/riscv64-linux-gnu-gcc ../tests/tcg/riscv64/test-gstage-access-fault.S -o tests/tcg/riscv64-softmmu-test-gstage-access-fault.test -static -MMD -MF tests/tcg/riscv64-softmmu-test-gstage-access-fault.d -Wall -Werror -O0 -g -fno-strict-aliasing -fno-stack-protector -nostdlib -ffreestanding -Wa,--noexecstack -Wl,-T ../tests/tcg/riscv64/system/../semihost.ld -march=rv64ima_zicsr
cc1: error: requested ABI requires ‘-march’ to subsume the ‘D’ extension


I think the .S test requires RVD.  Adding 'G' to 'march' fixes it for me:

-    'cflags': cflags + ['-march=rv64ima_zicsr'],
+    'cflags': cflags + ['-march=rv64g_zicsr'],


Thanks,
Daniel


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


