Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC08606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 21:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBFrHd0D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PAWLIVbB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc7lL-0004gi-VT; Fri, 11 Dec 2026 16:02:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7lJ-0004gD-M0
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 16:02:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7lG-0008AO-Ti
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 16:02:41 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK78SK3882867
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 21:02:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5Yca5zAaBUkTrQp/aUeQ64FpBy++oUtQ0NrdGfgmly4=; b=FBFrHd0DRmLDUFOI
 dXUMKN3wNHPH+mx2RN0mZEqb6crGtpgT0r+o0P9/ZRc2hBfaMt3qhFO77+0ZSo8S
 TG5wqimJZsrOstTWQGA/fZDk+qj81yoX0lP3kv9+YAJse094HPX5mTzZmeuGF+AF
 iRBmoOYCXaZrepN1dTnxKTstdgVii8eqhwtaGlQaCk0JQZznN3oQ+KOZHSPBhKfl
 hgGwJCrUXJoLmr3uLX+AWgESarjC+6ER4Gfbct5af+feRWyOccBENj/y76rw/LDw
 oN6suyUB1bWfCwuejveQLihapjo+J1gbxpBhG8yMzlc54a0cpLDL3P7p4U2c5Gej
 MKTjdQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp098m96-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 21:02:36 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cdb91e288d7so1405025a12.3
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797022956; x=1797627756; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5Yca5zAaBUkTrQp/aUeQ64FpBy++oUtQ0NrdGfgmly4=;
 b=PAWLIVbBz5ma0tdGuxuHBPXmeaVh9Hf1IjSg5afEozUOiPm8y6KPDHxq1O8zgmXhRh
 69F5MkXFoSiTh390A5c+qxj6xZKzu9wuxRP5Wat/ybIqOdxQC3xOebTr+LTZsevE7Bff
 yQK151WGivL5rm5kcluyAIxFcn/7ZCrnuBwS4821/htbBSdBHg0gFlZaqzo13WNQSsBG
 WAFNO7cQiIi1/Ab2VoT/VWAszmDixTpjpJo9w7jl/0iwaBR9a9YOTwSV05SCeVS8ikl7
 fyMHBHFy1ktjXnwessZojwfiBqZ8xefdDikdZ+CNDdK/x/nq8g+ZmPwMLDsHdYpSFd6i
 3ixA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022956; x=1797627756;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5Yca5zAaBUkTrQp/aUeQ64FpBy++oUtQ0NrdGfgmly4=;
 b=AhmCOwY/JNWeihZQhGtV4i/g3YhSrsdMRSSyEWngf0nzda89+t1P7OOuule4gWZVMr
 vryt0r7SqGVixUj9lvwxG7bnhkMVxyif1s2t9jfI7XfkIwK51HnPYWnzkJNYRgqXa1l2
 MoGDRoYKK1pWtkUY5PZnjYo8nM9Q7bxa9DmfzoX0qYTN7iEcZtOz5N79Y8Wib+AEdHAQ
 ZROJQfrPV1UReuQfT+jy9tP3nWyBIlRZEo6HVpcV4zyRZHWTq557zGRTDem+oz63e0S1
 dXpEy5FJae/vlXBXh3rK2tHxRhWd93c2SeidUrvmTvVZsYM6mGvnqr/OWHFv8mf9dBvW
 g/qg==
X-Gm-Message-State: APuU4Z+FQB/XFeNdw9Pdt2C68sLNq1PUPX9QZ6CbY5ULqUvihU3hOaUR
 xNJPai3UzP1OAc6ifMFz71fDXrnSrDj8ua0MLtNLeAlZhjLcDBi8fx2A2fC6hs8SO8R0VquSf1d
 ztOvs2cWk5leqMoXbJbTGvH4zrMFDV3wSi2nghPDMuvlcrBnQdjw2KL/Ytg==
X-Gm-Gg: AZFdTZf0TEOb08cjzK1DHZ8dylzJoSpxxHU330Mfg4saclne7fpxupcKNEQBgQUbs06
 iU7lm4waR9W603cmHcwafC/nvxX60MltHGAOo97dgFnWZ54GQ69Vp/Mrp1lA9UFlclReL9AM7T3
 7l2+vWowkiVc+W0IPiFP4Zehc2rJnGfO9dYanem24oScqE7prlBD3+lfjz0JvodDQPdiYfx6DWo
 heot6yqfOz7H+QcdYHb41V3F4tknTdDndJWeHR6SbNl85vRZyYria4/WNrwC1WmVKqjgAtEiO7S
 U9aZdrKzpRI+xPS/dJ7Au/JbBXHT2hP8ndMXoVDt0RX5Qo+bZYAyq3tVjLkjWNUquvvG/bKodcb
 4vXah1EtD/g4iQr6StgeDBJLesqQlz5MGrJbNlMr+Rg0U/BciPDCu6Xyu8eaNK7JoO7XyM//95t
 i8+3p8DX6kLA==
X-Received: by 2002:a05:620a:45a4:b0:949:6476:91db with SMTP id
 af79cd13be357-94ae6e641a4mr584575285a.42.1797022577879; 
 Fri, 11 Dec 2026 12:56:17 -0800 (PST)
X-Received: by 2002:a05:620a:45a4:b0:949:6476:91db with SMTP id
 af79cd13be357-94ae6e641a4mr584571585a.42.1797022577146; 
 Fri, 11 Dec 2026 12:56:17 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3eefe0csm29894346d6.35.2026.12.11.12.56.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:56:16 -0800 (PST)
Message-ID: <c1135565-73ee-464e-8623-729d86a3562c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:56:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault
 outside of get_physical_address()
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 chao.liu@processmission.com, Palmer Dabbelt <palmer@dabbelt.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-7-daniel.barboza@oss.qualcomm.com>
 <021be7bc-2856-45b8-8d87-5b345c5f9701@linux.alibaba.com>
 <08c74395-60a9-46bd-b6ec-e511d603102c@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <08c74395-60a9-46bd-b6ec-e511d603102c@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: KXoC-kilYe0T81GLXGI8Z4N6m8moHVL9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX9rXJMBHmXW4S
 2LjO3fe0M1LsRW1mh7qVo0iZn4NW+yJaXUEdPIAxs+FT8bGwkUIqieGjZI5gOXRDuV9klX5BoOB
 o+1XEFlEljvvh6/M+J7sAeUyctvnvbkgOtzc1wz9rVVb95B6+Ni3bLszjHSHotkaKwLei4vpz9N
 uvzJ3BvqaxIBWEHkjilb/h6mD+qjoeTzZsPEd+VMl0rf0W20wjwOe1eaFOJdjxfptmYQgH9fsGf
 lni+7cDc/lXgq+GZKi8f7mi79vTt4YTk1DonTMT+Yn1Wf9Pf8srbh3805cGlx7l/cOFTWGjqPFh
 sHf8Ab+L3P2kLQ3hRyon2W5Kd/FuKYwIw7nxF1hW2TLmBxjLLvkvr9hyGUMVAav+RJC7Yky3eHf
 ARJP75LuC95fKhMlK5JGkwESbbjgFBA8Jcd2y/f03PYf83vXahBrPBq6XoLNJWALYw/4Cl7xHdS
 BH1xuKBRMdRzQXmS/SA==
X-Proofpoint-GUID: KXoC-kilYe0T81GLXGI8Z4N6m8moHVL9
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1c64ec cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=SRrdq9N9AAAA:8 a=M1x4iz0-JFJK-BrqJcIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX4sXjjUsx0E/e
 xhXFtP07ZxvWPSuaONxgJIGfqu6lpxWwT1TZ3dFSDtIslAaWywFOJNQ2n4spir8Jk+2FFKFMyjt
 5TGL6ZQ8aZ9XISM90gWZ9e4eh75lMZQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110083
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/2026 11:15 PM, LIU Zhiwei wrote:
> 
> On 12/11/26 9:56 AM, LIU Zhiwei wrote:
>>
>> On 12/10/26 8:01 AM, Daniel Henrique Barboza wrote:
>>> riscv_cpu_tlb_fill() is setting env->guest_phys_addr_fault in the second
>>> stage error path.  The issue is that the function does not have enough
>>> info to do so.  get_physical_address() sets guest_phys_addr_fault only
>>> when we have a TRANSLATE_G_STAGE_FAIL, leaving it as zero for all other
>>> cases.
>>>
>>> What we're doing in riscv_cpu_tlb_fill() is setting it again for almost
>>> all second stage errors.  Commit  6c9a34424713 ("target/riscv: do not
>>> set mtval2 for non guest-page faults") attempted to fix it but it fixed
>>> only for PMP errors.  All other errors being thrown by
>>> get_physical_address() are being interpreted as G_STAGE_FAIL errors that
>>> would set mtval2/htval.
>>>
>>> Even if we change the existing PMP check for a G_STAGE_FAIL check the
>>> code is still moot: guest_phys_addr_fault is already being set by
>>> get_physical_address() for G_STAGE_FAIL errors, meaning we're just doing
>>> the same thing twice.
>>>
>>> Let get_physical_address() be the only place where guest_phys_addr_fault
>>> is set.
>>>
>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
>>> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
>>> Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>> Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>>
>> Zhiwei
>>
>>> ---
>>>   target/riscv/tcg/cpu_helper.c        |   5 --
>>>   tests/tcg/riscv64/system/meson.build |   5 ++
>>>   tests/tcg/riscv64/test-htval-zero.S  | 114 +++++++++++++++++++++++++++
>>>   3 files changed, 119 insertions(+), 5 deletions(-)
>>>   create mode 100644 tests/tcg/riscv64/test-htval-zero.S
>>>
>>> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
>>> index 0689bb731e..7676132ddc 100644
>>> --- a/target/riscv/tcg/cpu_helper.c
>>> +++ b/target/riscv/tcg/cpu_helper.c
>>> @@ -1835,11 +1835,6 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>>>                    * level exception
>>>                    */
>>>                   first_stage_error = false;
>>> -                if (ret != TRANSLATE_PMP_FAIL) {
> 
> Hmm, what about TRANSLTE_FAIL here? Invalid G-Stage PTE.

TRANSLATE_FAIL won't set env->guest_phys_fault_addr.  get_physical_address() will
set env->guest_phys_fault_addr only in two places, both returning a
TRANSLATE_G_STAGE_FAIL error.

In theory this patch could be changed to 'set env->guest_phys_fault_addr only for
TRANSLATE_G_STAGE_FAIL'.  But, as I said in the commit message, env->guest_phys_fault_addr
is already being set by get_physical_address() for this error code.  We would just
set it again, which is unneeded.

And, in case get_physical_address() changes in the future and env->guest_phys_fault_addr
starts to be set by other error codes, this 'else' path will be outdated.

I believe env->guest_phys_fault_addr should be handled solely by get_physical_address(),
and anything related to it should be dealt with inside the function.


Thanks,
Daniel

> 
> Zhiwei
> 
>>>
>>> -                    env->guest_phys_fault_addr = (im_address |
>>> -                                                  (address &
>>> - (TARGET_PAGE_SIZE - 1))) >> 2;
>>> -                }
>>>               }
>>>           }
>>>       } else {
>>> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
>>> index 3eec2cc6d0..8f6fcb3fb8 100644
>>> --- a/tests/tcg/riscv64/system/meson.build
>>> +++ b/tests/tcg/riscv64/system/meson.build
>>> @@ -191,6 +191,11 @@ tests += {
>>>       'cflags': cflags,
>>>       'qemu_args': ['-cpu', 'max', qemu_args],
>>>     },
>>> +
>>> +  'test-htval-zero.S': {
>>> +    'cflags': cflags + ['-march=rv64gcvh'],
>>> +    'qemu_args': ['-cpu', 'max', qemu_args],
>>> +  },
>>>   }
>>>     if 'qemu-system-riscv64' in emulators
>>> diff --git a/tests/tcg/riscv64/test-htval-zero.S b/tests/tcg/riscv64/test-htval-zero.S
>>> new file mode 100644
>>> index 0000000000..fd1f71e87d
>>> --- /dev/null
>>> +++ b/tests/tcg/riscv64/test-htval-zero.S
>>> @@ -0,0 +1,114 @@
>>> +/*
>>> + * Test that we're *not* setting htval/mtval2 on G-stage
>>> + * guest page faults.
>>> + *
>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>> + * SPDX-License-Identifier: GPL-2.0-or-later
>>> + */
>>> +
>>> +#define INST_GUEST_PAGE_FAULT    20
>>> +
>>> +#define hstatus_SPV    (1 << 7)
>>> +#define hstatus_SPP    (1 << 8)
>>> +
>>> +.option norvc
>>> +    .text
>>> +    .global _start
>>> +
>>> +_start:
>>> +    lla    t0, hs_trap
>>> +    csrw    stvec, t0
>>> +
>>> +    /* Allow S-mode access through PMP.  */
>>> +    li    t0, -1
>>> +    csrw    pmpaddr0, t0
>>> +    /* NAPOT, RWX.  */
>>> +    li    t0, 0x1f
>>> +    csrw    pmpcfg0, t0
>>> +
>>> +    /* Delegate faults to medeleg.  */
>>> +    li      t0, (1 << INST_GUEST_PAGE_FAULT)
>>> +    csrs    medeleg, t0
>>> +
>>> +    /*
>>> +     * Set a mock G-stage translation to an empty root page
>>> +     * table.  We want it to fault.
>>> +     */
>>> +    la    t0, gstage_root_pt
>>> +    /* PPN */
>>> +    srli    t0, t0, 12
>>> +    /* Sv39x4 (8) */
>>> +    li    t1, (8 << 60)
>>> +    or    t0, t0, t1
>>> +    csrw    hgatp, t0
>>> +    hfence.gvma
>>> +
>>> +    /* GVA == GPA.  */
>>> +    csrw    vsatp, zero
>>> +
>>> +    /*
>>> +     * hstatus_SPV so sret enters virt mode V=1
>>> +     * hstatus_SPP so sret enters VS-mode
>>> +     */
>>> +    li      t0, hstatus_SPV | hstatus_SPP
>>> +    csrs    hstatus, t0
>>> +
>>> +    lla      t0, vs_payload
>>> +    csrw    sepc, t0
>>> +
>>> +    sret
>>> +
>>> +vs_payload:
>>> +    /* This should trigger a guest-page fault.  */
>>> +    li      t0, 0x0
>>> +    ld      t1, 0(t0)
>>> +
>>> +hs_trap:
>>> +    csrr    s2, htval
>>> +    bnez    s2, _fail
>>> +
>>> +    li    a0, 0
>>> +    j    _exit
>>> +
>>> +_fail:
>>> +    li    a0, 1
>>> +    j    _exit
>>> +
>>> +trap:
>>> +    # Any trap is a fail code 1
>>> +    li    a0, 1
>>> +
>>> +# Exit code in a0
>>> +_exit:
>>> +    lla    a1, semiargs
>>> +    li    t0, 0x20026    # ADP_Stopped_ApplicationExit
>>> +    sd    t0, 0(a1)
>>> +    sd    a0, 8(a1)
>>> +    li    a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
>>> +
>>> +    # Semihosting call sequence
>>> +    .balign    16
>>> +    slli    zero, zero, 0x1f
>>> +    ebreak
>>> +    srai    zero, zero, 0x7
>>> +    j    .
>>> +
>>> +    .data
>>> +
>>> +    .balign    64
>>> +cbo_step:
>>> +    .word 0
>>> +buffer:
>>> +    .fill 64, 1, 0xa5
>>> +
>>> +    .balign    16
>>> +semiargs:
>>> +    .space    16
>>> +
>>> +
>>> +# Root G-stage page table (16 KiB aligned for Sv39x4, zero-initialized)
>>> +.section .bss
>>> +    .align 14
>>> +gstage_root_pt:
>>> +    .space 16384
>>> +


