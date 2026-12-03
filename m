Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A94606A330
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 18:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7uFDjc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8dbpt6J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZBXQ-0000uI-9k; Thu, 03 Dec 2026 13:28:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBXJ-0000th-55
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 13:28:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBXG-0000Ab-Rp
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 13:28:04 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3IL6dE2792978
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 18:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DzvCqINBhflBc4AWWZDzOHFyKB3aYEyvaTiS7K0/5ds=; b=P7uFDjc727J3R+RN
 BsotWZU3A50W0XUFbLnIkXuF0CLRaKoL4SzMbQa0vDdvhw5btw2C4wIj2BpJscAw
 o5osu6AErwq/T7fbq3t95vZR7epdoqVm0mmH9MgMoZ+fHMWLmSQ0sgL2vbhlwiWo
 bXHzkeR3fNmUjUAOAAO49pKVdokmwTX54pVbN2IgDT/w8CJZrI1+EGdqY27AL6Rx
 iCAbprp5hHAo3/1tQL4yACB6K/tcwQvneEYAqMjSEwnX/jHLT07Rh0jOxWDQ6zIY
 0cQg01V3V9eKREUqxrRTB6s3CIggYnHx0IqPxZZP55Zmn1CB+5l95IrAtEuV4aQI
 MhCUfw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dut61x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 18:28:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386c3309469so47669eec.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 10:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796322480; x=1796927280; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DzvCqINBhflBc4AWWZDzOHFyKB3aYEyvaTiS7K0/5ds=;
 b=G8dbpt6J7i8Q1X7fPsilfwPpJwAp7P8XRtSOE+ZsEPV5WLGQXeXrCMeh7+Lghr6Tze
 SjacvKLfm5e37QhCE5OPZehB43s+3trvctMjv3Q7hh0KBIcZ9YTYzILxSFTPAp4r0gaF
 AjgLnAUROVP20g/SJT0T1vzi99s7/lJAmNwuCSpjtpqcQcy4YtJLQk4Yu30Qbm2H82fI
 n7zHRqCIp8djUZOsaZUMymriisYagrTDZwNTskv4Rdekg44iL3ETjPJFgBMdSe4QHZhE
 DMl6b79/1zXgUe4GvFvURwJjXG6s5De8Qlqtz9HeOFK/3fZzgoqnzXfrlOwegCmRfjPc
 nHFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796322480; x=1796927280;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DzvCqINBhflBc4AWWZDzOHFyKB3aYEyvaTiS7K0/5ds=;
 b=EVSbLAC1D1jAArPlV5bI6IMsx2r0JbBLHp4CHcYa+LsqMF3Fv0YSDOdIJLkyC4hm16
 cWujHDDUxFK7OHWqCwWDw3tVKItOyNpa2T0/DyQp9iJxkq7cbtOHQ5s+9+SFwV/X2Sxs
 woA/og0VU/YzefTTHjGTGKoXqbENTAnrBIZ0DM8GmeEv0btuqKDI8L5pBcKm33xf5EWD
 C6HWHLBhiZeRVAjfIDCEdGOvK+bvq59zTHME/nzZumWehfAebiNpAiqYgOe7RjKcFsXv
 kLreAXASaCfO+gsnefDUVzDa2kwB/y7YZiI2QVA7GKitoty6ARmMgrG+Oj72PThOW4Ed
 yczw==
X-Gm-Message-State: APuU4Z/J2z5HJIcZwevgfy+fiwRnbJOYl/kraBL+jRf/xPfHJslIGlJV
 qjo4q+C3YpOxL0gBPqNmCsc+aXywyeGJAwqEHrgysUshMXVgvA75ByXZSBBkhczW5DbA1mztJf3
 CCMl1eDpY3OHTIzWHJVYr6EoS9eRFe+pPrYdqFGHKKGg5DsKNU7my1LhbVg==
X-Gm-Gg: AZFdTZcDLI30m46u/MPKVc92Tk56GxWRsZYa5YF0S4JP4AbS1os8zWR9ZBYh6EkAOtF
 CFIwsuw9dD8cA0Y9/jphust3xUO6YR1yMojbKcgg0lYmTcFc/I/uvrOwn1RCzU8mrUw7TePYIQS
 Rl/rrKbUBy6nCQXRySLtMa4Z26BXIB2GwBe+SstZ4NNyjRA9lYTofq6doRYQvjO7NwMtmPhB2bY
 mvHRhnzCbHbkLZoHZ4TnohianZA7YXmftVOB7yFYy9IoMzeVXAsz2loi5mvKnRqZ/uU3ZIfSqHm
 Zzsmjuc59s3/hDfk280sr7SWJajthBW7he3dQheaAgE7KsaUOBlKqfY7ed+64bHllwKXqwl3Oii
 6YOExcM9jY2TaSfNKnFGVMLgrAUpAVuZTT2PMT4Qr7T6Qoh8jU6dkdmJ8XY5iA+55Lxv/4l3KXC
 RBnBhnOtk=
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id
 5a478bee46e88-385bc4ee6c2mr40409183eec.37.1796322479643; 
 Thu, 03 Dec 2026 10:27:59 -0800 (PST)
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id
 5a478bee46e88-385bc4ee6c2mr40409157eec.37.1796322478948; 
 Thu, 03 Dec 2026 10:27:58 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38707b612cbsm80729949eec.4.2026.12.03.10.27.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:27:58 -0800 (PST)
Message-ID: <1e15f975-2969-4bd5-9da5-5e3029b8545b@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:27:54 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: raise access fault for shadow stack
 accesses to non-SS pages
To: Christopher Elwood <christopher.elwood2024@gmail.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261126063219.90134-1-christopher.elwood2024@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126063219.90134-1-christopher.elwood2024@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LHPgc9pM7ZRDEzY0OoKS_6Y6ZwdRBZlw
X-Proofpoint-ORIG-GUID: LHPgc9pM7ZRDEzY0OoKS_6Y6ZwdRBZlw
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11b4b1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=C9jiqhVyGvJ6MUJuhwoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX1QjEv863pqOA
 s3cqwilPR2Y+9Y2Wlx04GqvD9QWjFYHU+nxgMu4kfqcFIITcfbSQDy8csTrNxBM5SUTLru5NNgq
 nLCXo8KwES8V1KjD3Yn7AUu6haHac8SJPxscNFb8tqyoRz3LwjDnt8TScH+cyZo5G3ulgaFfR6G
 qgreRtxDArIVro9obinHBOYvNHcq2GmRX3L/Fus1WNQLWdl3UvphEKxAf4J9eBjx8tDOlT/JvWr
 VwvcWuLACGX8Tnw4TB7o3Bn+ldAuZ4OcsSYWcxmLTETb1fR1xYxKEVpociWKxipzUr7MJRubf5/
 1lEvFexksOx68XsL148yJw5LXka6ywQaKLsHRuoNn8mzWYqX2/xQO9Bx/85MO8/MsjSXLHZIUha
 X4+YKdQFMfs1VRnxAde0YIoSmDlGHe3ymuxorrdgYV2DkIAlY3AgUtpJ6P7ZzfqZmQFRrpGSdiK
 AMIiNVUJnk07NYl/BNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX0RYRaQFEqQ9E
 hgFWcRJrKxw0pZ8CIkvfLXiu6GXQH6wdbqrMobI4C07qxeZk2o7rrnSYCo0xB6PqRGAhyFwK4K4
 BpaWH+WZ3h2bFvU0eQyTItW2w8OJMl4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030073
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/26/2026 3:32 AM, Christopher Elwood wrote:
> Section 15.1.2.3 ("Shadow Stack Memory Protection") of the RISC-V
> privileged specification says:
> 
>      "Shadow stack instructions are restricted to accessing shadow stack
>      (pte.xwr=010b) pages. Should a shadow stack instruction access a
>      page that is not designated as a shadow stack page and is not
>      marked as read-only (pte.xwr=001), a store/AMO access-fault
>      exception will be invoked."
> 
> QEMU does not implement this.  For sspush and ssamoswap.d in S-mode:
> 
>   - RW (xwr=011) and RWX (xwr=111) pages are written with no trap.
>   - X (xwr=100) and RX (xwr=101) pages raise a store page fault
>     (cause 15) instead of an access fault (cause 7).
> 
> SSPOPCHK loads through the same MMU index, so it is affected too: on RW,
> RWX and RX pages it raised a software-check exception (cause 18) when
> the loaded value mismatched, and on X pages a page fault.  It now raises
> a store/AMO access fault on all four, which takes priority over the
> software check.
> 
> Handle these encodings in the leaf PTE switch of get_physical_address()
> and return a new TRANSLATE_SS_ACCESS_FAULT result for shadow stack
> accesses on the first stage.  riscv_cpu_tlb_fill() reports it as a
> store/AMO access fault.  Read-only pages keep raising a store page
> fault, and G-stage leaves are unaffected.
> 
> Tested: unpatched master vs. this patch on riscv64-softmmu, same base
> and configure flags.  Reproducer from #4622: exit status 255 before, 0
> after, all eight cases raising cause 7.  Scenario 3 from #4379
> (sspopchk with a mismatching value on an RW page): cause 18 before,
> cause 7 after; scenario 1 (unmapped page) stays at cause 15.  sspopchk
> on RW/RWX/X/RX pages now raises cause 7, and sspush, sspopchk and
> ssamoswap.d on SS, read-only and unmapped pages are unchanged.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4622
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4379

You mentioned below that this is a partial, not a total fix for 4379.  In this
case you can't add this "Resolves:" tag.  Gitlab will see a commit with this
tag being merged and will automatically close the bug.

It is ok to refer to the bug, even adding a link to it in the commit msg.  But
you can't add it in the "Resolves:" tag if the patch is not a complete fix
for the bug.

> Co-developed-by: Tarun Patanjali tarun.patanjali@utexas.edu

All emails in these tags must be wrapped around <>, e.g.:

Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>

> Signed-off-by: Tarun Patanjali tarun.patanjali@utexas.edu
> Co-developed-by: Rishab Pradeep rishab@rispop.dev
> Signed-off-by: Rishab Pradeep rishab@rispop.dev
> Signed-off-by: Christopher Elwood christopher.elwood2024@gmail.com
> ---
> Scenario 2 of the reproducer attached to #4379 (M-mode ssamoswap.w,
> mtval = 0 instead of the faulting address) is a separate problem and is
> not changed by this patch.
> 
> The new check is made before the U/SUM and A/D checks.  The spec says
> U/SUM is enforced normally for shadow stack accesses, so I would like
> confirmation that an access fault is the right result for an SS
> instruction to an RW page that also fails one of those checks.

I believe U/SUM being enforced normally means that page faults takes precedence,
i.e. the new check you're adding must occur after U/SUM and A/D checks.  Otherwise
we'll access fault in cases where the spec demands a page fault instead.

Also, for this bug in particular we're touching hot code that is prone for regressions,
so I believe we should grab the .asm testcases from Gitlab and add it as TCG unit
tests.  If you want a reference on how to add TCG tests you can check the tests
added in this series:

"[PATCH 0/6] target/riscv: Fix wrong behavior when G-Stage PMP/PMA fails"


Thanks,
Daniel


> 
>   target/riscv/cpu.h            |  1 +
>   target/riscv/tcg/cpu_helper.c | 23 ++++++++++++++++++++++-
>   2 files changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index 49a1186bdbb..2dd76837a7e 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -139,6 +139,7 @@ enum {
>       TRANSLATE_PMP_FAIL,
>       TRANSLATE_G_STAGE_FAIL,
>       TRANSLATE_PMA_FAIL,
> +    TRANSLATE_SS_ACCESS_FAULT,
>   };
>   
>   /* Extension context status */
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 58e98e975c2..d8af744068e 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1438,6 +1438,19 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>               return TRANSLATE_FAIL;
>           }
>           break;
> +    case PTE_R | PTE_W:
> +    case PTE_R | PTE_W | PTE_X:
> +    case PTE_X:
> +    case PTE_R | PTE_X:
> +        /*
> +         * Zicfiss: a shadow stack access may only target a shadow stack
> +         * page (xwr=010) or a read-only page (handled above as a store
> +         * page fault). Any other leaf is a store/AMO access fault.
> +         */
> +        if (is_sstack_idx && first_stage) {
> +            return TRANSLATE_SS_ACCESS_FAULT;
> +        }
> +        break;
>       }
>   
>       int prot = 0;
> @@ -1780,6 +1793,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>       bool two_stage_lookup = mmuidx_2stage(mmu_idx);
>       bool two_stage_indirect_error = false;
>       int ret = TRANSLATE_FAIL;
> +    MMUAccessType fault_type = access_type;
>       privilege_mode_t mode = mmuidx_priv(mmu_idx);
>       /* default TLB page size */
>       hwaddr tlb_size = TARGET_PAGE_SIZE;
> @@ -1877,6 +1891,13 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>       if (ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL) {
>           pmp_pma_violation = true;
> +    } else if (ret == TRANSLATE_SS_ACCESS_FAULT) {
> +        /*
> +         * Shadow stack accesses to non-SS pages are always store/AMO
> +         * access faults.
> +         */
> +        pmp_pma_violation = true;
> +        fault_type = MMU_DATA_STORE;
>       }
>   
>       if (ret == TRANSLATE_SUCCESS) {
> @@ -1903,7 +1924,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           cpu_check_watchpoint(cs, address, size, MEMTXATTRS_UNSPECIFIED,
>                                wp_access, retaddr);
>   
> -        raise_mmu_exception(env, address, access_type, pmp_pma_violation,
> +        raise_mmu_exception(env, address, fault_type, pmp_pma_violation,
>                               first_stage_error, two_stage_lookup,
>                               two_stage_indirect_error);
>           cpu_loop_exit_restore(cs, retaddr);


