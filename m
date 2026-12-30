Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0165606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 17:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k39BREps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBzPTwVj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xixa7-0001Yl-I4; Wed, 30 Dec 2026 12:35:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xixa5-0001Ut-Ue
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 12:35:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xixa2-0006uX-NK
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 12:35:21 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGpuQs2331834
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 17:35:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 017JMHy09GStcj6a+BASbCxT7oBXVqMsT8edELdOIds=; b=k39BREps11GsP/lU
 A9/fOx4804nexBt450nF3l5/gWavdNdPgiV7AyeVy7ZlRbj8egYykuGbiQByG87f
 +Zau0/6rMmmh51LjtZvvwaAgKKqY2y+ZXP/rYvjo/cB7IL9uAaAfGUd7Zxs8klA/
 hO8fvOftf60VFZy2pf5E4I6usWUsrtlf5cJQyGLsmi7VcrCYfyeFRmI0ArOx6mBP
 Ti3X3+jx15F6sX7rkOYREzW2GnVutvEigoIc8K+6v475roRiNretg/jnIc+Lf6zb
 lZVc5/DpCjCW2InCNDCI1W4FD03ZvetMJVhwPCTfY+9EhE1VVplKXlaO32y/pONU
 pCILAA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayt3j9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 17:35:16 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso113793716d6.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 09:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798652116; x=1799256916; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=017JMHy09GStcj6a+BASbCxT7oBXVqMsT8edELdOIds=;
 b=EBzPTwVjFndoLjCxq3PmCUYPXMlZw1lLhspd19l+ZqhnXeDLzXaXxr++MArLtBADAQ
 PHRuXl3saY+CQEmzvjKr+yurxbXj59UVfM76xZdwUwTmm18ll3X81vB+Xca75sHC8id7
 fqIGQiSW97KqzxZkBKJ0t+56Fp71f5iN0d1R3O/DogKx+Dr5786c1Xc4BB7dVXlu+i1Q
 iuiLgj+qVvumOtGlhui6PQwap9a3Ok+AeWnY/7SsX/Fx5F3hTMn5Q78+DGDMce5zobv4
 7kT3wa5b9+FakmvNyX9F1OoA11hZtwZBjuKgg1b5nFFyCkG2eQwXNMC41ilQiv53lRCj
 bluw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652116; x=1799256916;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=017JMHy09GStcj6a+BASbCxT7oBXVqMsT8edELdOIds=;
 b=dmU3aYYCOsVpQWh7jkJvKG9F4lHdHpavxj469C46GnzOCYT+yfdxxGcWAjg6SzFrFV
 v+vNTqV9Uk7OFAc0VacWDURSDV2q7Dvq/AOMkDf3QPm9IwQnQjP7Ni6OIBhk+xO2pznL
 5YM+CY3Rgl4VJN/rQPWRpMdFnyLNdU5URbCZtOqfQ8VWI05hLMnk38H3++nlkrtJDWYz
 +C12sPwQV753gHJvs5ps5IU0W6NXKCy3EtIIoLGpHn3w6QgCmFvQEaqiBmlQJg3Rm6GL
 PH8Sz4Gq8ugagXrEed3M5h6ql0eTx0rafCtrpqci8Nn3+eKT+UBr8jTbsPqeeG+llX2Z
 nIrw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjfoJSqaJlrFuzBMF9UxIePDFzT95frQKc3R41WMoJfHa5uTUJwCcfvwgrqVgM7XqdRHWZ+ebYMXep@nongnu.org
X-Gm-Message-State: AB4q+uHZODM1m7fap/foNMFTxuXFLJgmCGPN9vrDhA7KSUVDSXp4kCVM
 63BL3IFU6+1SZKsejZ9HmLHWppC26IJRB99gYsQv+ih6B/jbBP6TamAVOuWYG08Nb+cUfZZvncb
 +qjHeuscnSWYPrkGF76tXwUTtM7M64UYocWtFcLNUsfoOAAojhD21nTk2KQ==
X-Gm-Gg: AZFdTZfdKIGSf4WboKBndf5UYPbhCIOL5/WFk6YMXsGrYy8Lx7BEIEVjJlPhoXCnqTb
 SimoL2Juh6JJENDy1pEXj0d3YeqYJDeMpJWFcPLVH5uOKtQLAfYZ2Md97ld2R6B4b96O+PPBypp
 iCcEmuvCYYCpT3LkVDGGtH9Icih3V7gI3DZjBEFhs9vWEhiiP84aZ3CavFmai7/C3NRE7YVfPT8
 rSMLeREKzfM51lTJc3sLgijN3Q8fyDnEHcnWUvf0r9A6g+seHbsFVFooJ6i9m8mdjaAFwdUdKNS
 wCfXGplDgbhDKw5njIoNdL+4jMplLZs7yellSDQGSQ/zQYJhko+u/lJnvDP8oKrRvxBqYDOKjpP
 ECFc90aV/zYv/bpnMdojtgjc7/14WB3vfEbnp3i6Zl34d/ulASEJXtC5adZHIfaJTp1EWf1oP0T
 33vBCUDamRt9ntycxS5qYK
X-Received: by 2002:ad4:5e88:0:b0:924:3fe6:f0ca with SMTP id
 6a1803df08f44-9249fc88f38mr443792256d6.30.1798652115507; 
 Wed, 30 Dec 2026 09:35:15 -0800 (PST)
X-Received: by 2002:ad4:5e88:0:b0:924:3fe6:f0ca with SMTP id
 6a1803df08f44-9249fc88f38mr443791646d6.30.1798652114840; 
 Wed, 30 Dec 2026 09:35:14 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92499e66774sm237788966d6.44.2026.12.30.09.35.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:35:14 -0800 (PST)
Message-ID: <091fa94e-183d-4ef8-a715-47c1a0b32a42@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:35:11 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/18] hw/riscv, target/riscv: initial e-trace support
To: Alistair Francis <Alistair.Francis@wdc.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "antikostya2@gmail.com" <antikostya2@gmail.com>,
 "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "chao.liu@processmission.com" <chao.liu@processmission.com>,
 "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
References: <20261021231346.2452179-1-daniel.barboza@oss.qualcomm.com>
 <e9fc8f95af8b496179b449b5551db0128d0b312a.camel@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <e9fc8f95af8b496179b449b5551db0128d0b312a.camel@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX2TzmAJi8tdC+
 piRYCjB4N1BnXMKOIqcxyiPDXszX2+7K1KPNeYbF+ClSh2Z/31mnvgsYdtCNXrh9fIz8yo8+Yzo
 9hcbeIMoM8LVatjRC76p44b040SmLho=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3540d4 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=V1jnuoLLAAAA:20 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=d54SmWIYNtugzQG-BaoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=1CNFftbPRP8L7MoqJWF3:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: WaN3yORdZBQ7VBXkEVukMqAn-bm9fz3y
X-Proofpoint-ORIG-GUID: WaN3yORdZBQ7VBXkEVukMqAn-bm9fz3y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX47r3eSWDPbCN
 rO32dePd0PM1B5QOYfyW2e/axKVjM6HH2iUpWeDQQcosWkGtcRo3VyKOVD4C9l0R8gwN/d26z2I
 ffWMRjphXejr9eZPYdB+eU6+dpgeQrJbEUIr04OBqyD5mbYWROCTzFmYUXjtcxyDj9bP9LzU1g5
 re8WVrKj0pAoqxf9QJPxMbB0t3lJLNzEApWo0OiWsdEJJtRtV4EsgsxO3oQsvzguPwrIDUZ9HBe
 4BdCZg0+n46f1JUqfo+k/+pSHoY9CWEE/r7icWS3HKzE3s0RrKwmvviMfv2HgvAB3zid9IXde6y
 uvF8vQuknuvC7e2qEt7HL+CGxHVk67FeT+AzidO+vWpbP0rSlnZKdMialnnPpeKfpmgrOjRlrCl
 nopka/F5e2qftbYJBx6Wr7pl0M2jAbOZxvy7bR1g2sXQAwIpN7xcajQoCuZL+u4WkUaL7Bk53xi
 +f7geTx/IsokpK78a6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300067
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/11/2026 12:53 AM, Alistair Francis wrote:
> On Wed, 2026-10-21 at 20:13 -0300, Daniel Henrique Barboza wrote:
>> Hi,
>>
>> It's time for a refresher of the hwtrace/e-trace support for RISC-V.
>> It
>> has been awhile since v3 and we have Konstantin posting patches to
>> implement N-trace on top of it.
>>
>> For this new version a couple of design changes were made, most
>> notably
>> the FDT functions are now hosted in fdt-common.c and we're using an
>> EXT_TB_FLAG to enable/disable the trace session instead of using a
>> TCG
>> global.
>>
>> A new patch was also added to describe what we're implementing and
>> some
>> design decisions made w.r.t TCG instrumentation and encoder
>> parameters.
>>
>> This emulation is being used to support the development of the Linux
>> RISC-V
>> e-trace driver framework.  Newest version can be found here:
> 
> Can you link do the documentation?
> 
> Is this based on
> https://github.com/riscv-non-isa/riscv-trace-spec/releases/tag/v2.1 ?

Yes sir.  I'll add a link to that in the next version.


Thanks,
Daniel


> 
> Alistair
> 
>>
>> ("[PATCH v6 00/14] Linux RISC-V trace framework and drivers")
>> https://lists.infradead.org/pipermail/linux-riscv/2026-September/100456.html
>>
>> Patches based on alistair/riscv-to-apply.next.
>>
>> Changes from v3:
>> - patch 5:
>>    - move FDT creation code to fdt-common.c
>> - patch 7:
>>    - move trace_helper.c to tcg subdir
>>    - use "CPU_TRACE_RUNNING" EXT_TB_FLAG and ctx->cpu_trace_running
>> for insn instrumentation
>>      instead of using a TCG global
>> - patch 14:
>>    - use ctx->cpu_trace_running in gen_trace_branch()
>> - patch 16:
>>    - use ctx->cpu_trace_running in gen_trace_branch()
>> - patch 18 (new):
>>    - add documentation
>> - v3 link:
>> https://lore.kernel.org/qemu-devel/20251229184656.2224369-1-daniel.barboza@oss.qualcomm.com/
>>
>> Daniel Henrique Barboza (18):
>>    hw/riscv: Trace Encoder initial impl
>>    hw/riscv: Trace RAM Sink initial impl
>>    hw/riscv/trace-encoder: add trace start/stop logic
>>    hw/riscv/virt.c: add trace encoders and trace ram sinks
>>    hw/riscv/virt.c add trace encoder and ramsink fdt nodes
>>    hw/riscv: add e-trace message helpers
>>    target/riscv: add initial trace instrumentation
>>    hw/riscv/trace-encoder: write e-trace packets to RAM sink
>>    test/qtest: add riscv-trace-test.c
>>    hw/riscv/rv-trace-messages.c: add encoded trap message
>>    hw/riscv, target/riscv: send trace trap messages
>>    target/riscv, hw/riscv: send trace ppccd packets
>>    hw/riscv/trace: add format2 msg helper
>>    hw/riscv, target/riscv: send resync updiscon trace packets
>>    hw/riscv/rv-trace-messages: add format 1 msgs with branch info
>>    hw/riscv/trace-encoder: send branches info
>>    hw/riscv/trace: update branch bit in sync messages
>>    docs/specs: document RISC-V hwtrace (e-trace) support
>>
>>   docs/specs/index.rst                          |   1 +
>>   docs/specs/riscv-hwtrace.rst                  |  96 +++
>>   hw/riscv/Kconfig                              |   5 +
>>   hw/riscv/fdt-common.c                         |  70 ++
>>   hw/riscv/meson.build                          |   3 +-
>>   hw/riscv/rv-trace-messages.c                  | 373 +++++++++++
>>   hw/riscv/rv-trace-messages.h                  |  40 ++
>>   hw/riscv/trace-encoder.c                      | 610
>> ++++++++++++++++++
>>   hw/riscv/trace-encoder.h                      |  62 ++
>>   hw/riscv/trace-events                         |   9 +
>>   hw/riscv/trace-ram-sink.c                     | 263 ++++++++
>>   hw/riscv/trace-ram-sink.h                     |  83 +++
>>   hw/riscv/virt.c                               | 128 ++++
>>   include/hw/riscv/fdt-common.h                 |   4 +
>>   include/hw/riscv/virt.h                       |   2 +
>>   target/riscv/cpu.h                            |  12 +
>>   target/riscv/helper.h                         |   6 +
>>   target/riscv/tcg/cpu_helper.c                 |  26 +-
>>   .../tcg/insn_trans/trans_privileged.c.inc     |  11 +
>>   target/riscv/tcg/insn_trans/trans_rvi.c.inc   |  13 +
>>   target/riscv/tcg/meson.build                  |   6 +
>>   target/riscv/tcg/tcg-cpu.c                    |   9 +
>>   target/riscv/tcg/trace_helper.c               |  62 ++
>>   target/riscv/tcg/translate.c                  |  16 +
>>   tests/qtest/meson.build                       |   2 +-
>>   tests/qtest/riscv-trace-test.c                | 120 ++++
>>   26 files changed, 2029 insertions(+), 3 deletions(-)
>>   create mode 100644 docs/specs/riscv-hwtrace.rst
>>   create mode 100644 hw/riscv/rv-trace-messages.c
>>   create mode 100644 hw/riscv/rv-trace-messages.h
>>   create mode 100644 hw/riscv/trace-encoder.c
>>   create mode 100644 hw/riscv/trace-encoder.h
>>   create mode 100644 hw/riscv/trace-ram-sink.c
>>   create mode 100644 hw/riscv/trace-ram-sink.h
>>   create mode 100644 target/riscv/tcg/trace_helper.c
>>   create mode 100644 tests/qtest/riscv-trace-test.c


