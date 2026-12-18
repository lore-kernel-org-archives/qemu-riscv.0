Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E12606A6A9
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 12:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Noy5MRP/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F4fZbl5g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeXW1-0003aW-5y; Fri, 18 Dec 2026 07:56:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeXVy-0003Zv-8z
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 07:56:50 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeXVv-0008Ct-UK
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 07:56:50 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfmZ33460791
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 12:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MzWPh18Sg4OFlwXusqO18T5Eta4cJx5Ue1Qd8X4L4rU=; b=Noy5MRP/8BT3bMOT
 bImgBqV2iyATA8nvC0ZJOYtr8OJy1Gb5CruIIgfUF72uUtX5YiIDzHPqQjXe2U0e
 qnqUcJnCOlrO2jhE1uYCuK1RyzUMOy/RZbGqSSUPkGManyCLMBJAYEh+D2bKNnOQ
 8uPbkplp9N2OqtUbHIoISaxEee3E1MhXepwDFTQl38Po/gwrlEW6lFzRJCD/y1j4
 KTFRQd8LTK03fXhahT2JU0FGXFE+OwHOu0nE/bVgk4UDp88v0mcPbguF5uOOzQ0E
 3o9DM5gyTSFLJE/h2VzvhTuHWTotwKquKcmYlsd/V10eowLYAxoUGVOX8I74xWH+
 oq5uSg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9jmd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 12:56:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92422c9f7fdso20662776d6.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 04:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797598606; x=1798203406; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MzWPh18Sg4OFlwXusqO18T5Eta4cJx5Ue1Qd8X4L4rU=;
 b=F4fZbl5gSJRHpERmMWH0gE88s5wgrtKJLuvdanhCyNF/wLjaVP+XPudyD/JXEpWsxq
 /w0p2/KPBahU14Svwg87kFNYHzxVQAwmQIuVTq17ZpNxdq56pweTvzsoIxzqp3VdlMuY
 KklD9w+bcvXitd3ruyvGc/r1TLVKUkK1Ig8Gnor9n/EeV5LT3e9cibiC7Rid99MWK1Pd
 gsA0wKSiTWNcUgmQ3bZZ8CpJnuH2d6T5sXV8yc8h+0EYlSZhZ4XNnpU3qT0NG8pEG6+t
 JfKecfGRk2WWcUUc622s4deWTAdaetl9J7yDMzvKw4qQgtCuaWRCNxJd7GlGrgt1d90Y
 wPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598606; x=1798203406;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzWPh18Sg4OFlwXusqO18T5Eta4cJx5Ue1Qd8X4L4rU=;
 b=STeD9C2VeGhFBOr2vNRSDjTgwmqIkAlvAE5E4Ic1x/ZV/oPvvhRjd9hOEvgPHIroim
 U8SQ4N2yck1Xf250Cop6oU5bkITHNBMvm6ngRnjjqC84grEIcIi5rnmLEw4mkyY8qiuW
 zSKS/zkRx3uex1KB7KksJyrjPLqbsVPpM9UB9yvqPbabv3kFDiQVAoPNuyyZjUP8+2D7
 kQeXyqih5Ynt2YdeCJmFG0Fa2FAwMzDtrDRGFlBRPmRrORyVFbf8IeXK8RrQAZB6cWLY
 gxCmdjZ0AUzfX20SQjcSFXCShCv+JbgCV+JT2QlUAuuXP+kmExv8HndL2vFbTueuSU7o
 fumg==
X-Forwarded-Encrypted: i=1;
 AL+hErFr9uDxhQi4LGm1d6ijioxpCON4Ugmq6ydFgVdpcS0tHQv2wQxEfpchrQ7C7ZRAwseYFldG46F9QeUU@nongnu.org
X-Gm-Message-State: AB4q+uGDsgDxRQKUuNM9ErFjNvwSM51PeolJbaX5wF3x9KAoK4ukNwDt
 r9aAbF5TqcLx2oNoamc2BW3X0+CtOe7dn26lZjXY9X+J7KDnlYxzdOjov1Rjecb8+CLuq7plZJ7
 41BTI8fLdWd15zoY/4LoUwXkKtrZE0NF2gGVuhPkhqYtd3Ta8BubbBPAwNw==
X-Gm-Gg: AZFdTZciYdnghhLG23Zwf1H2vB3bIEXxbKTvG5xC/anDTMwc0yE8iNqK6d/roMxla5q
 nn6Wx2Cdw3TffiXFqyoiB+uajC+U2WWa3U7XrHLr6PKNuLGoFD3QqQXCFleSqxE/MsJe0AsgWJs
 ajz+uZKHCkdjpcuV9cRjZaGvmY3k/x4auVYivfToIcshOLeCdNqTy3f3EHFQR6f4TuWQcV6MAb/
 s+mBMM3zn6JcnJXQMRI5a2nGg7n5T7WINLe1jWve89chdcKC1/vuWDaG8b7AWA9nYj+aR60oITj
 HrJhTiGpI7UmgM2P8YKbjDp+I9/N7AOa1n5cjZsf1oMREEIvAIo+YekOrQVIEow6yjNQqH0bt9P
 adJIF4gze2QteEYy+Aa1gdamgcQXufnBN5NANQODZumJGlVK47txDbTUAsX06rzqzY62PSwP/nr
 ZOPTFqv1zABJIMPd3xpA0kYm1WzcXsY1AGUrwgk3SOqxwymoryL14=
X-Received: by 2002:a05:6214:8608:b0:924:3760:c8f1 with SMTP id
 6a1803df08f44-924533a86f3mr97420616d6.51.1797598606075; 
 Fri, 18 Dec 2026 04:56:46 -0800 (PST)
X-Received: by 2002:a05:6214:8608:b0:924:3760:c8f1 with SMTP id
 6a1803df08f44-924533a86f3mr97420196d6.51.1797598605533; 
 Fri, 18 Dec 2026 04:56:45 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92455fd410csm34345466d6.24.2026.12.18.04.56.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 04:56:44 -0800 (PST)
Message-ID: <54100dc5-336f-4c9a-a174-59a5d0bf0cfe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:56:42 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] target/riscv: return leaf size from
 get_physical_address()
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Wang Yechao <wang.yechao255@zte.com.cn>
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
 <20261216-riscv_tlb_page_flush-v4-1-4b5ace4c4658@baylibre.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-1-4b5ace4c4658@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4lWuX_5YoiX5VYCaFiIRkeyGGeZwHkwa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXwAELCk1d1ImL
 9iXpVT+qKVAn+fH6X624LCClXnZsIBFVLvQO2K2FgEHxBNp64yYnzkJv5Vyd52R5CyndW3q+Ofs
 pZVi5RDgKUu14QY5hy3B0z3Aoan8KzY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX0CbnvwQUFv7t
 wBSwb66q+2kJLxVqryY2g2VuzA3FKY+Yg3VCSShO+K09Hj9/Nx2lrxR5jcMZELBx+fV+jlWx3Sn
 vSGS9AkdWW1CKRElRc6lr0x8/Sqm76X+ply/6zeKxLQr23l82C4i9yMOgJ8KZwBC+2Uo7N90Sq4
 OvJDghRKN7BtlBYFw0xI64JFw/2TdketOTZBrNeVWdlsALSInNz1wNguhkwXtxB9XcZTMusoJZb
 tgiDj6gHMwaMOgknvI5b+txDKO2Irv2/SpdbqkC8A65WrkL8c8dZk0U17z6bUZU1/f3fCdvLf/E
 jdgjuMV0OIbi6yL/rgUnuiiDDIfH8aplB2G1mQQwoxa+tANfxYQ91aCvUglAHlgzqojER1Iu4Um
 1peKTpbFZwc+r4NC5jI3C4Wasn8eNMCCyP4vvTj66a1gG28spLO1kqH0mdQYENa9b81nHud4JL0
 M+8FE4pjCH2XCJUqS5Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b252d8e cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=1RTuLK3dAAAA:8 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=tqjZjYgp-EAtLLxFKW8A:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=kRpfLKi8w9umh8uBmg1i:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: 4lWuX_5YoiX5VYCaFiIRkeyGGeZwHkwa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051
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



On 12/16/2026 5:44 PM, Trevor Gamblin wrote:
> The RISC-V TLB fill always reports a page size of TARGET_PAGE_SIZE or
> smaller in CPUTLBEntryFull's lg_page_size, even for superpages and
> Svnapot pages. This means that large pages aren't properly tracked by
> cputlb. If sfence.vma with rs1 flushed a single page, stale entries
> would remain because cputlb doesn't know the real leaf size. Do the
> following to fix this:
> 
> 1. Add a new parameter, ret_lg_page_size, to get_physical_address() to
>     return the leaf size.
> 2. Set CPUTLBEntryFull's lg_page_size in riscv_cpu_tlb_fill_align()
>     to the leaf size.
> 3. Use the VS-stage leaf size for the two-stage case, since guest
>     sfence.vma covers only the VS stage, while hfence.gvma flushes fully.
> 4. Keep PMP sub-page behaviour.
> 
> This change is preparation for the addition of page-level flushing,
> based on an issue pointed out by Wang Yechao, who found the same
> problem in a similar patch[1].
> 
> [1]: https://lore.kernel.org/qemu-devel/20261008070029.20239-1-wang.yechao255@zte.com.cn/
> 
> Reported-by: Wang Yechao <wang.yechao255@zte.com.cn>
> AI-used-for: code (outlining changes required)
> Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 64 ++++++++++++++++++++++++++++++++-----------
>   1 file changed, 48 insertions(+), 16 deletions(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 325012517c..3a938ece7b 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1084,6 +1084,8 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>    * @fault_pte_addr: If not NULL, this will be set to fault pte address
>    *                  when a error occurs on pte address translation.
>    *                  This will already be shifted to match htval.
> + * @ret_lg_page_size: If not NULL, this will be set to log2 of the page
> + *                    size mapped by the leaf PTE.
>    * @access_type: The type of MMU access
>    * @mmu_idx: Indicates current privilege level
>    * @first_stage: Are we in first stage translation?
> @@ -1094,6 +1096,7 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>   static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                   int *ret_prot, vaddr addr,
>                                   hwaddr *fault_pte_addr,
> +                                int *ret_lg_page_size,
>                                   int access_type, int mmu_idx,
>                                   bool first_stage, bool two_stage,
>                                   bool is_debug, bool is_probe)
> @@ -1133,6 +1136,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>       if (mode == PRV_M || !riscv_cpu_cfg(env)->mmu) {
>           *physical = addr;
>           *ret_prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
> +        if (ret_lg_page_size) {
> +            *ret_lg_page_size = TARGET_PAGE_BITS;
> +        }
>           return TRANSLATE_SUCCESS;
>       }
>   
> @@ -1183,6 +1189,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>       case VM_1_10_MBARE:
>           *physical = addr;
>           *ret_prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
> +        if (ret_lg_page_size) {
> +            *ret_lg_page_size = TARGET_PAGE_BITS;
> +        }
>           return TRANSLATE_SUCCESS;
>       default:
>         g_assert_not_reached();
> @@ -1252,9 +1261,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>   
>               /* Do the second stage translation on the base PTE address. */
>               int vbase_ret = get_physical_address(env, &vbase, &vbase_prot,
> -                                                 base, NULL, MMU_DATA_LOAD,
> -                                                 MMUIdx_U, false, true,
> -                                                 is_debug, false);
> +                                                 base, NULL, NULL,
> +                                                 MMU_DATA_LOAD, MMUIdx_U,
> +                                                 false, true, is_debug, false);
>   
>               if (vbase_ret != TRANSLATE_SUCCESS) {
>                   if (fault_pte_addr) {
> @@ -1537,9 +1546,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>               int gpa_prot;
>               hwaddr gpa_paddr;
>               int gpa_ret = get_physical_address(env, &gpa_paddr, &gpa_prot,
> -                                               pte_gpa, NULL, MMU_DATA_STORE,
> -                                               MMUIdx_U, false, true,
> -                                               is_debug, false);
> +                                               pte_gpa, NULL, NULL,
> +                                               MMU_DATA_STORE, MMUIdx_U, false,
> +                                               true, is_debug, false);
>               if (gpa_ret != TRANSLATE_SUCCESS) {
>                   if (fault_pte_addr) {
>                       *fault_pte_addr = pte_gpa >> 2;
> @@ -1601,6 +1610,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>       *physical = (((ppn & ~napot_mask) | (vpn & napot_mask) |
>                     (vpn & (((target_ulong)1 << ptshift) - 1))
>                    ) << PGSHIFT) | (addr & ~TARGET_PAGE_MASK);
> +    if (ret_lg_page_size) {
> +        *ret_lg_page_size = PGSHIFT + ptshift + napot_bits;
> +    }
>   
>       /*
>        * Remove write permission unless this is a store, or the page is
> @@ -1668,13 +1680,13 @@ bool riscv_cpu_translate_for_debug(CPUState *cs, vaddr addr,
>       int prot;
>       int mmu_idx = riscv_env_mmu_index(&cpu->env, false);
>   
> -    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, 0, mmu_idx,
> -                             true, env->virt_enabled, true, false)) {
> +    if (get_physical_address(env, &phys_addr, &prot, addr, NULL, NULL, 0,
> +                             mmu_idx, true, env->virt_enabled, true, false)) {
>           return false;
>       }
>   
>       if (env->virt_enabled) {
> -        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL,
> +        if (get_physical_address(env, &phys_addr, &prot, phys_addr, NULL, NULL,
>                                    0, MMUIdx_U, false, true, true, false)) {
>               return false;
>           }
> @@ -1776,6 +1788,7 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
>       vaddr im_address;
>       hwaddr pa = 0;
>       int prot, prot2, prot_pmp;
> +    int lg_page_size = TARGET_PAGE_BITS;
>       bool pmp_pma_violation = false;
>       bool first_stage_error = true;
>       bool two_stage_lookup = mmuidx_2stage(mmu_idx);
> @@ -1802,8 +1815,9 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
>       if (two_stage_lookup) {
>           /* Two stage lookup */
>           ret = get_physical_address(env, &pa, &prot, address,
> -                                   &env->guest_phys_fault_addr, access_type,
> -                                   mmu_idx, true, true, false, probe);
> +                                   &env->guest_phys_fault_addr, &lg_page_size,
> +                                   access_type, mmu_idx, true, true, false,
> +                                   probe);
>           /*
>            * A G-stage exception may be triggered during two state lookup.
>            * And the env->guest_phys_fault_addr has already been set in
> @@ -1824,8 +1838,8 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
>               im_address = pa;
>   
>               ret = get_physical_address(env, &pa, &prot2, im_address, NULL,
> -                                       access_type, MMUIdx_U, false, true,
> -                                       false, probe);
> +                                       NULL, access_type, MMUIdx_U, false,
> +                                       true, false, probe);
>   
>               qemu_log_mask(CPU_LOG_MMU,
>                             "%s 2nd-stage address=%" VADDR_PRIx
> @@ -1862,8 +1876,8 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
>       } else {
>           /* Single stage lookup */
>           ret = get_physical_address(env, &pa, &prot, address, NULL,
> -                                   access_type, mmu_idx, true, false, false,
> -                                   probe);
> +                                   &lg_page_size, access_type, mmu_idx, true,
> +                                   false, false, probe);
>   
>           qemu_log_mask(CPU_LOG_MMU,
>                         "%s address=%" VADDR_PRIx " ret %d physical "
> @@ -1892,7 +1906,25 @@ bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
>           memset(out, 0, sizeof(*out));
>           out->phys_addr = pa;
>           out->prot = prot;
> -        out->lg_page_size = ctz64(tlb_size);
> +        /*
> +         * Only TARGET_PAGE_SIZE entries are mapped by cputlb, so the leaf size
> +         * only influences which range tlb_flush_page() ends up invalidating.
> +         * If a large page is mapped, lg_page_size needs to hold the log2 of the
> +         * guest mapping's real size. A later tlb_flush_page() with an address
> +         * inside that region flushes the whole mmu_idx. Without the real size,
> +         * only the TARGET_PAGE_SIZE entry at the address given to sfence.vma
> +         * gets dropped by a page flush, leaving all other entries of the large
> +         * page stale.
> +         *
> +         * A guest's sfence.vma covers the VS stage, so lg_page_size comes from
> +         * there. G-stage changes use hfence.gvma for fencing, which flushes
> +         * the whole TLB, so ignoring their size won't leave stale entries. PMP
> +         * may also split the page into parts smaller than TARGET_PAGE_SIZE, so
> +         * tlb_size is used instead of the leaf size, making cputlb re-check
> +         * the entry for every access.
> +         */
> +        out->lg_page_size = tlb_size < TARGET_PAGE_SIZE ?
> +                            ctz64(tlb_size) : lg_page_size;
>           out->attrs = MEMTXATTRS_UNSPECIFIED;
>           return true;
>       } else if (probe) {
> 


