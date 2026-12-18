Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B1E606A32E
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 11:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=neBg1sUc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ak20U9mf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeWSC-000636-E1; Fri, 18 Dec 2026 06:48:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWSB-00062G-8X
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:48:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWS9-0004iy-9k
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:48:51 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfsX82436770
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:48:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WAEB+8CLRBYaU2JYJPlEz1YWwAuRH4ikO+hZ/GM5ugM=; b=neBg1sUcr13afGC7
 zuq8iot5Ekq0jXL2lUUUWyQKZV31NqFPfWxyNGibvO+q6/Z9ysk+TViKniz8EwGD
 Pl8NdaIXxZOY+aiG15ycBMDshqqHwoc/kTwSMoTflWJJPyHbPXnzsVTCUYr5b1YV
 BmlGmdVsrYBN3E9odtzlQq28G36hrXj3uZeMaUZuMNnn6sTslIod/S0E9ZU9edX6
 +cpBR8A6qywqpx4y9lEbyfMLS9DvR9/y2CXEXH+t4xslVsWIt0yECPARhZuj5jpN
 aoCjqaL6L9kvzfZXaXUBS9VAg1r3f++3F4gja5rjh4qlJL+7mQSEprjh9eJGhrSw
 N7n+0w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2e15-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:48:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a7d3639f5so341186385a.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 03:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594526; x=1798199326; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WAEB+8CLRBYaU2JYJPlEz1YWwAuRH4ikO+hZ/GM5ugM=;
 b=Ak20U9mf5HlWoBR0XknFxkkWESjosCLBBf+EDV6X3WTMmLIJS97cHhY93s0Y14Kq8a
 IKuQ0RdG9ne78xF3D764vWHZQ7V+Nyb/7zQjZz9qj2s6NCfcXhOT8W+BPFVRGeneo7ig
 bBqlWDaJIjIg5yE3hksjGn0Lm6hwbS2LLPQky1o0wR2KZGXn7hEqWt9fKxWNnHjDaB9J
 euKn5mWds2OtrxCcrtAyVVUa3z6q/2B/xS5GD+A4uvqJwFN/+KMm5RPHNoLPmuzz7Swx
 I9EwHBIrirgfozb2qYmctT+bamRVxVF5lDCtCO+6C/6FGBvLV5onyaCVYit/kSMocVwX
 NWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594526; x=1798199326;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WAEB+8CLRBYaU2JYJPlEz1YWwAuRH4ikO+hZ/GM5ugM=;
 b=fawbfH6MA+HqHNhqhgoG57amADWAmhNhOOk3hrFt5j3trH8dA4TrD6DYe5KaiSKpla
 8bs1fcA2VDw4ugqHOr/w+ifyy1bIswZ6PlWN7CsZG5rfEY31KgUBVNr+BmTmKXa+oFUX
 ib6xM4uZGHbGaSw7F+OyFHzwoY3vL4bNdRKFX+UK9Hw2WO4cqtC9SK0RNqN/7aVEZLby
 l62oT9gC639jex+mujiICwQc9kuruGWn2/Bxr37nVKJcHNIuG7snCOmAYth55HiuPcom
 BJNjN0ATETjVTZlyqAva51ZsU/5b7gS//1p0JL2xfF7HS9MX2HKLGHjwg5DbkANU9aut
 HPVQ==
X-Gm-Message-State: AB4q+uESghIvu5inUpQ7SI/MiKqdDtE5czsZtQmpEi8fLW0EJNY5cozw
 rONejMkqhgdbKDpUDYTq0emvSf6rP7vzrb58BcX5sedmkiTKo1T4TiA/k3P+YddzWY4gT9oH6P+
 PaAojuJaMl6qPO4p0Jky9vocfO2YKCM20vYsIxcwXmUVSmRBOWxoJBL7ngQ==
X-Gm-Gg: AZFdTZcYMVB8/VZBOPRgZso6a5sZ1pIAE67ZUgf06ryYRaAjqL9Mss0R/pBokZ4etY5
 YqtwfYMmJ76/QUQvpK5f2rU5M9dn0bvJfVIdZtvdiDu9oTaEmDaUjWbOKHZbRQwWV/oT+6XjwOm
 wftpimv6d3ipXd2wSD+GfoZQOogWBUzMcX2+9frIN3083vjY2FtpF/iRc430Tv+Nh0nZz9rRvzS
 56tzx9NJ+oIMucJ3ONmyu0Dvb/qU0Qj9lkD4zyzOJZ+cnK+/z72iSL/mceLbl4tqhFWCwIhN77f
 hFWBaQ4qU1RaNhkwJNAwzMTjUvj8VRNyMhJYjLYi2mQviUPwbmnQL/2Z9kMIfHooQ7+rfijV97T
 iMOlnO32fFVe5fH8lvdzvdkvLl3YrPoGBaS9yXbm23yKK6Ebaakp1XC9+3OYW1XfWqjIc1NUV7s
 S1SibVl7UMuBv+2dUwIIdFhrYxcPXPplTAdivd+A6NX8TpEZfA+eo=
X-Received: by 2002:a05:620a:2888:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94f116217demr897333885a.34.1797594525863; 
 Fri, 18 Dec 2026 03:48:45 -0800 (PST)
X-Received: by 2002:a05:620a:2888:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94f116217demr897331185a.34.1797594525381; 
 Fri, 18 Dec 2026 03:48:45 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243d9de52asm57547676d6.36.2026.12.18.03.48.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:48:44 -0800 (PST)
Message-ID: <ded6fdbd-314f-4203-9a67-7e4a0002f295@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:48:40 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] target/riscv: Gitlab fixes super pack 2.0
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
References: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251d9f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VrWp2L7k0lmEk8hSy-EA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXyrZVDby7izP8
 Gwd9kOzCk8vOlEXpje0FtaRyzTmyXz/cZVCBVAU1HOgPW0orr1R622KVRtEcMSfLEJbVS56eX/R
 lcK7+Fkiwauy2tCi01a91hvR6QAd4Qyl2LDR/a7AATGhYNCewOozEYfcepUkVXKbJ0BzGdKdj3y
 LMWPrXxQ4VT59AH5utqYT+AOhJ43s7O/qFSLIB2r1VOglSBj+Qimb9LIA577HxnZ9QR2cKh543/
 OhCLuM0A0GiMHgmLz8dTzfQQ8ojzxUoc7+d3Es2TAiewJAc0RdD2d0iVhl5YWZi9vUBpL/iegQJ
 208pyuGHGBDuxdK7UNXrArl9CGcKPCeKbF316PDk9riWdKR/yB4t8Rp5PoqijiEAYEiJ8bkpsQG
 y9q/QDGQ8M3pNGsfFT8c3Kh4JdrE+nXxj7IN7wSfoirylQJ15dk+n1nH0gvqjtALm0DKfsDfv0p
 oOpX+3nE8V8gGyQaesQ==
X-Proofpoint-ORIG-GUID: Vix7zmNAWtUxvQm4QQrDPkFSUx7Eb_cH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXwhWKOmrvYOyM
 VMYW+U7hTJcq/0W5C1nmNE7zUdZGQPnzzg0RkhHu2DnuDuxZYKLfAZZtgpQP6zt8ASwir4cFsNZ
 kSUbF9YwvV/JmgG1yMZ6DcM20Jq0Hlk=
X-Proofpoint-GUID: Vix7zmNAWtUxvQm4QQrDPkFSUx7Eb_cH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Alistair, when you queue this up can you please also queue:

[PATCH v2] target/riscv: fix VS-mode sireg access to a counter exception

it is already acked.  The reason is that I have another fix train ready to go
that uses code from that patch.


Thanks,
Daniel


On 12/15/2026 9:39 PM, Daniel Henrique Barboza wrote:
> Hi,
> 
> In this version we removed references to AI model names from patches 9
> and 10.
> 
> No other changes made.  Patches based on alistair/riscv-to-apply.next.
> 
> Changes in v3:
> - patches 9, 10:
>    - do not mention AI model/brand in code and commit msg
> - v2 link: https://lore.kernel.org/qemu-devel/20261214162923.3653-1-daniel.barboza@oss.qualcomm.com/
> 
> Daniel Henrique Barboza (11):
>    target/riscv/csr.c: make htinst writable
>    target/riscv: do not write hstatus WPRI bits
>    target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
>    target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
>    target/riscv: remove fault_pte_addr from get_physical_address()
>    target/riscv: check excp_cause before using env->guest_phys_fault_addr
>    target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
>    target/riscv/tcg: use 'write_gva' to write mstatus.GVA
>    target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode
>      traps
>    target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
>    target/riscv: accept zfh and zvfh for fli.h
> 
>   target/riscv/cpu_bits.h                       |  11 +-
>   target/riscv/tcg/cpu_helper.c                 |  84 ++++++----
>   target/riscv/tcg/csr.c                        |  30 ++--
>   target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |   6 +-
>   target/riscv/tcg/pmp.c                        |  31 ++++
>   tests/tcg/riscv64/system/meson.build          |  50 ++++++
>   tests/tcg/riscv64/test-fli.S                  |  89 +++++++++++
>   tests/tcg/riscv64/test-hlv-henvcfg-adue.S     | 113 ++++++++++++++
>   tests/tcg/riscv64/test-hs-csrs-vs-trap.S      | 129 ++++++++++++++++
>   tests/tcg/riscv64/test-hstatus-gva-ebreak.S   |  84 ++++++++++
>   tests/tcg/riscv64/test-hstatus-wpri.S         |  53 +++++++
>   tests/tcg/riscv64/test-htinst-w.S             |  54 +++++++
>   .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
>   tests/tcg/riscv64/test-mstatus-gva-hlv.S      |  91 +++++++++++
>   tests/tcg/riscv64/test-mstatus-gva-illegal.S  | 113 ++++++++++++++
>   tests/tcg/riscv64/test-pmpaddr-reserved.S     |  72 +++++++++
>   16 files changed, 1105 insertions(+), 48 deletions(-)
>   create mode 100644 tests/tcg/riscv64/test-fli.S
>   create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
>   create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
>   create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
>   create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
>   create mode 100644 tests/tcg/riscv64/test-htinst-w.S
>   create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
>   create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
>   create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
>   create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
> 


