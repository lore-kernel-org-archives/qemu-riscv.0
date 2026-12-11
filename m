Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE92606A31D
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 17:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZWoIZMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEm3/NFL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc4bj-0007H2-C7; Fri, 11 Dec 2026 12:40:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4bJ-0006rt-4W
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:40:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4bG-0007AQ-Sn
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:40:08 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuMTe2553298
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:40:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /zRJkBS1pbYlNI1x3DLchA9SBhQHy4ntroTfsUEEt5g=; b=kZWoIZMBgwxOH1A/
 E0bmyM7QpOtHJaPChThtDLVdno8JA/bDlaazerQa0n+IPMT1fUgbYdlBHzA4dQ5x
 h8O0Xt5BzBT9hONOBU54vfEWSQ7NIsxJXgvch6CAjKkDK9EhD4rAs+OQpU8nSTt4
 CC1BSllw10FU6kdG26M60Sgm9BuzEeEeI4MuqqwQazxMFlo0XXG4MN9vXTF5GbMr
 2x4WOoRYAETSCJdd7aCazs9GWdPUfPqCFhm6hoUSyQz/ZrPaP5XVtuEM9iYDkLea
 l8vJBnYwHcj6zmwdR8yG40afoL4r398cf1B87Y8mNFvaowUD+nrjmJzBFfDz1YGi
 An2OXw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2hqr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:40:05 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921dd762487so32446196d6.0
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 09:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010804; x=1797615604; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/zRJkBS1pbYlNI1x3DLchA9SBhQHy4ntroTfsUEEt5g=;
 b=AEm3/NFLLOXe8hn2DoiLTP6SWyshYmQYdFHQI/Cjn+29mpjYYmM3soY0muFAp3By1d
 cL615rmIXMGp8tVUU/sI8Xh/LcpB+WMn72WOyBkpwArUi6Iz36Wrj83deL4TzgkOIu5g
 zT64l2oEurDRIoqPmkpGwFLaBsPAhn18GHBnGKu9m52eCDWsd0hb1YhBUmMcjqHxfULv
 zgniWHW+v+zy35B0R711mBs9kb58p6dpsebIX02Q2KUIw4Z1M/ErtpYd+28xqyqZn3BV
 UtUwobIwz3yVbfAm1y6n28vXgTKmCT99IJMAbcXnTSD+7FVb0ISEFTRvG0S5y1Ou4YIw
 tnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010804; x=1797615604;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/zRJkBS1pbYlNI1x3DLchA9SBhQHy4ntroTfsUEEt5g=;
 b=mHjKTLy2+cBFGUC2visrIjhCU6aAg6mYCUbM0wMZXgETTptZjjepJIOVPrMrnljjBG
 I7NW4eQPBWn13cQyBE9hmHnn8kREj6XZn+ARQdNfNmH2oSfgWhxqSaBpw6FPEVuHLLUl
 DEhuKbGng+OoxGCZvJL+X1lTvB/ndF8wb2vJBZtdRhPxUyMgwYcnLVI0OQS8I7AkgL+c
 SkRFo89IotxyLcaZpxuKQMcSgd3myND6C9YZUUxyYoWDQOSS0DUam+sOI/pGRmm/Gwvc
 KZPwByFc8bmblCvTfv5ns2waKF8PfZ7pvL6e0oQzc19/zLKW4q+nI4SDnrsEQNVGZ4y/
 C/lw==
X-Forwarded-Encrypted: i=1;
 AL+hErGsVVdMZkoW4ylB5BaDhRvB7FfnIKiaNwC2OwiLoQk3QSsCjilah+f7AjhJ1iUSPq5q7Rbj/rFampVW@nongnu.org
X-Gm-Message-State: APuU4Z/Hg5kOD7xC3VmrwB6Dj3k+MC53c1bvvFIgjbzMFW9xaspaCVUN
 t0vJbeWv5sspnuFfJ6RYjOp/SRx8iL+K8nqrBrGPalQm5FmQPpfV846Recx0d+VqRwxf31xZ4ZT
 j6uxmdmoTWBziP4l6sT5MbgWiURQ40dEN8lpiPIIzB6jwMCth5tFDXP0MVw==
X-Gm-Gg: AZFdTZfMNER2tvxwlrv0F7qnZyIsZDh8zLgNVkjBaIHSChMPe21hcl1c79H2O1DYOUk
 LIep5aWqAbheo8YdXGWqKmjJihmrKYHVVzhfJg6nANgqOxmrliNzOYlcesdnSb2IZVNdrPx63m0
 0b8/khiIFjTNxteuncPQ3N0pjnpB7GThAk96pZUKx4nCNWhv7jOVZfzx0WzNPL7JZ/VkCGejWkZ
 TdKfXDkPwpayXFtwTCLLKzm5wc3PTKPXVJG4CNItEF4FZib3Z1krsW9Ypj2LMuQs5azLM2WIqdt
 paIc1FkQSWOdP8+j7anlhWDZ5c4BibmYqAtyVnWY0OGf+vtywFPOjWn0IZ2M+NPfhfLe+sUAtaz
 tKDhc3BvAtegoYwS6wtTJZB2CnrICjuwTtf9nJInLqZckBxVUu6PVhRTIXTa8Ujry92e+eTHcOw
 0/FkNxx/P9uA==
X-Received: by 2002:a05:620a:28c7:b0:949:f895:1845 with SMTP id
 af79cd13be357-94ae6e3cf6dmr520823085a.74.1797010803959; 
 Fri, 11 Dec 2026 09:40:03 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:949:f895:1845 with SMTP id
 af79cd13be357-94ae6e3cf6dmr520816185a.74.1797010803258; 
 Fri, 11 Dec 2026 09:40:03 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c01c7bsm282643985a.23.2026.12.11.09.40.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:40:02 -0800 (PST)
Message-ID: <2f420d29-9d08-47b4-9460-abe80f9684bc@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:39:59 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/4] target/riscv: [ms]cause tcg tests for x-rv128
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261203192759.470258-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261203192759.470258-5-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203192759.470258-5-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX2O8G2bouNatz
 8mnguUQ+7sboPDaWN8FmyOYWbRdAn55L+OTaTb02FJISb0eFACoHf3YuXhI39O2wIdIQ4Un7Qsw
 6xRviNvSihRXMEfP/t/0q74SDDHNjZE=
X-Proofpoint-ORIG-GUID: FuFyo6pE7B7nRLI29PyZ00DcHXN_KyfK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5xUgPjmPSzcX
 pSXVXGR8NqJJdThU08NsRd3TgVJOAJp9Pm0EmtP+54qsJnYI1qvQj+s0g0T8aWVeTe2EQ4/jW9T
 ELygr/uOCMjwOf0KA2XLVwlpApQ1efnRaJFnwZN3mizzAalDNr+4JAo3/bDQlxz1XiZ9jqlqp1P
 BEERC6+jbte+XWP40w6bxhEUHcEgmTXjn0vDj3qHujoaHC9AYuQogHflO4kR20v2PtxsXL9sihB
 JbC1djR8O0kV18ZosR+vwt5hgsxnP7uKFCEYcmED5QR4gsZXu/riLuwyYnAmTC1jgR6LsF9jq1z
 5C6Mo5s79f2pKk/4nhF/SRvnpGU8QoQ5hKPeliq4+8dHkbKFHwMK5CGI5SJThfFAhIEz+Fv6j+R
 Y2YQqLAx7cvwOqLvX+LH3tQvoI7/2hgWgQ7hXxF8dHhWrfv3gQM3FU627lO8UaGCEndlcb4awtF
 O9IgrNZe+EWMRCbxD1A==
X-Proofpoint-GUID: FuFyo6pE7B7nRLI29PyZ00DcHXN_KyfK
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c3575 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=h7KggpOSDvJNWUNNbP4A:9 a=exOxqXt-cvd56-kP:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 4:27 PM, frederic.petrot@univ-grenoble-alpes.fr wrote:
> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> 
> Add tcg tests for the rv128 mcause and scause registers.
> This mainly checks the behavior of the read and write instructions,
> as other exceptions (at least in s-mode) are catched by the
> semihosting mechanism.
> 
> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build  |  14 ++++
>   tests/tcg/riscv64/test-rv128-mcause.S | 101 ++++++++++++++++++++++++++
>   tests/tcg/riscv64/test-rv128-scause.S |  94 ++++++++++++++++++++++++
>   3 files changed, 209 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-rv128-mcause.S
>   create mode 100644 tests/tcg/riscv64/test-rv128-scause.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 9edab1fd7a..e267fb25ab 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -53,6 +53,20 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-rv128-mcause.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'x-rv128', qemu_args],
> +  }
> +}
> +
> +tests += {
> +  'test-rv128-scause.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'x-rv128', qemu_args],
> +  }
> +}
> +
>   tests += {
>     'test-vle32ff.S': {
>       'cflags': cflags + ['-march=rv64gcv'],
> diff --git a/tests/tcg/riscv64/test-rv128-mcause.S b/tests/tcg/riscv64/test-rv128-mcause.S
> new file mode 100644
> index 0000000000..5dd7b543e1
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-rv128-mcause.S
> @@ -0,0 +1,101 @@
> +/*
> + * Test rv128 mcause update and access
> + * Author: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#define slli(rd, rs1, imm) .insn i  0b0010011, 0b001, rd, rs1, imm & 0b1111111
> +#define srli(rd, rs1, imm) .insn i  0b0010011, 0b101, rd, rs1, imm & 0b1111111
> +
> +    .option norvc
> +
> +    .text
> +    .globl _start
> +_start:
> +    csrr    s0, misa
> +    srli    (s1, s0, 126)
> +    li      s0, 3
> +    bne     s1, s0, fail
> +
> +    # Check UXL and SXL are set to RV128 too
> +    csrr    s0, mstatus
> +    srli    (s1, s0, 32)
> +    andi    s1, s1, 0xf
> +    li      s0, 0xf
> +    bne     s1, s0, fail
> +
> +    # Write some values in mcause (wlrl)
> +    # 13 is valid for both interruptions and exceptions
> +    li      s0, 13
> +    csrw    mcause, s0
> +    csrr    s1, mcause
> +    bne     s1, s0, fail
> +
> +    li      s1, 1
> +    slli    (s1, s1, 127)
> +    or      s1, s1, s0
> +    csrw    mcause, s1
> +    csrr    s0, mcause
> +    bne     s1, s0, fail
> +
> +    # Write an illegal value, but as for the 32/64-bit versions,
> +    # we keep it as it is
> +    li      s1, -1
> +    csrw    mcause, s1
> +    csrr    s0, mcause
> +    bne     s1, s0, fail
> +
> +    # Set the trap vector
> +    la       s0, tvecall
> +    csrw     mtvec, s0
> +    # Do an ecall to make sure mcause is properly set
> +    ecall
> +    # Set the trap vector
> +    la       s0, tvbreak
> +    csrw     mtvec, s0
> +    # Do an ecall to make sure mcause is properly set
> +    ebreak
> +    li      a0, 0
> +    j       _exit
> +
> +    # mtvec bit 1:0 indicate mode, 00 is Direct, what
> +    # we want in this simple test
> +    .align 4
> +tvecall:
> +    csrr    s0, mcause
> +    li      s1, 11 # ecall from m-mode
> +    bne     s1, s0, fail
> +    csrr    s0, mepc
> +    addi    s0, s0, 4
> +    csrw    mepc, s0
> +    mret
> +
> +    .align 4
> +tvbreak:
> +    csrr    s0, mcause
> +    li      s1, 3 # break
> +    bne     s1, s0, fail
> +    csrr    s0, mepc
> +    addi    s0, s0, 4
> +    csrw    mepc, s0
> +    mret
> +fail:
> +    li      a0, 1
> +_exit:
> +    lla     a1, semiargs
> +    li      t0, 0x20026 # ADP_Stopped_ApplicationExit
> +    sd      t0, 0(a1)
> +    sd      a0, 8(a1)
> +    li      a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
> +
> +    # Semihosting call sequence
> +    .balign 16
> +    slli   zero, zero, 0x1f
> +    ebreak
> +    srai   zero, zero, 0x7
> +    j      .
> +
> +    .data
> +    .balign 16
> +semiargs:
> +    .space  16
> diff --git a/tests/tcg/riscv64/test-rv128-scause.S b/tests/tcg/riscv64/test-rv128-scause.S
> new file mode 100644
> index 0000000000..823bdbac81
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-rv128-scause.S
> @@ -0,0 +1,94 @@
> +/*
> + * Test rv128 mcause update and access
> + * Author: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#define slli(rd, rs1, imm) .insn i  0b0010011, 0b001, rd, rs1, imm & 0b1111111
> +#define srli(rd, rs1, imm) .insn i  0b0010011, 0b101, rd, rs1, imm & 0b1111111
> +
> +    .option norvc
> +
> +    .text
> +    .globl _start
> +_start:
> +    # Check RV128 is running
> +    csrr    s0, misa
> +    srli    (s1, s0, 126)
> +    li      s0, 3
> +    bne     s1, s0, fail
> +
> +    # Minimal pmp settings
> +#define PMP_NAPOT 0x18
> +#define PMP_R     0x01
> +#define PMP_W     0x02
> +#define PMP_X     0x04
> +
> +    li       s0, -1
> +    csrw     pmpaddr0, s0
> +    li       s0, PMP_NAPOT | PMP_R | PMP_W | PMP_X
> +    csrw     pmpcfg0, s0
> +
> +    # Set MPP to supervisor
> +    csrr    s0, mstatus
> +    li      s1, ~0x1800 // mask
> +    and     s1, s1, s0
> +    li      s0, 0x0800  // supervisor
> +    or      s1, s1, s0
> +    csrw    mstatus, s1
> +    # Change to supervisor mode
> +    la      s0, 1f
> +    csrw    mepc, s0
> +    mret
> +1:
> +    # Check UXL is set to RV128
> +    csrr    s0, sstatus
> +    srli    (s1, s0, 32)
> +    andi    s1, s1, 0xf
> +    li      s0, 0x3
> +    bne     s1, s0, fail
> +
> +    # Write some values in scause (wlrl)
> +    # 13 is valid for both interruptions and exceptions
> +    li      s0, 13
> +    csrw    scause, s0
> +    csrr    s1, scause
> +    bne     s1, s0, fail
> +
> +    li      s1, 1
> +    slli    (s1, s1, 127)
> +    or      s1, s1, s0
> +    csrw    scause, s1
> +    csrr    s0, scause
> +    bne     s1, s0, fail
> +
> +    # Write an illegal value, but as for the 32/64-bit versions,
> +    # we keep it as it is
> +    li      s1, -1
> +    csrw    scause, s1
> +    csrr    s0, scause
> +    bne     s1, s0, fail
> +
> +    li      a0, 0
> +    j       _exit
> +
> +fail:
> +    li      a0, 1
> +_exit:
> +    lla     a1, semiargs
> +    li      t0, 0x20026 # ADP_Stopped_ApplicationExit
> +    sd      t0, 0(a1)
> +    sd      a0, 8(a1)
> +    li      a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
> +
> +    # Semihosting call sequence
> +    .balign 16
> +    slli   zero, zero, 0x1f
> +    ebreak
> +    srai   zero, zero, 0x7
> +    j      .
> +
> +    .data
> +    .balign 16
> +semiargs:
> +    .space  16


