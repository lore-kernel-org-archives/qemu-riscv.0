Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955BC606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 16:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNwnIiHn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ag9A54l3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfgcq-0005FB-S3; Mon, 21 Dec 2026 11:52:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgcp-0005Bk-An
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:52:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgcn-00031G-G3
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 11:52:39 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFSAHI2884606
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:52:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /dgr/HBTAp2EKr0oCXyM7HPxaBhx/7uWSerxOJ8TxFI=; b=QNwnIiHnSElT4TVF
 Vo8irI7fVNhD8MT09qXskd0TZYs5RuCdGP/n+GZlqM6QF2LVtf8OTNRw2rqsiCvx
 VdlWRetmGnCwE6hJOaY75m/LnwIaTGMTZToToW6+K2x2qbZFVp2vZnJZLZpblV9C
 apLTK1j0vKQz7b0cID/DVJQ9FdgWBwKWpIHhu/9es2FFoyRDdvrdfNDxWw4M2R2p
 S0vmFX8ZUGz2EBGpKuPE1bV1w/Z1kqRwOym0IwYmGbIQmwLfkLqgoFT8KZ3cxcwJ
 7hY9kVaTB+MUKbrMW42nZJh+U8pn5hrkxt1IgXd5fFWEk5Pirv/JJRlktfGZ84Pw
 8/P5NQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1ja30y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 16:52:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9545d18b186so280095985a.2
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 08:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797871954; x=1798476754; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/dgr/HBTAp2EKr0oCXyM7HPxaBhx/7uWSerxOJ8TxFI=;
 b=Ag9A54l3b3rbTwrKz8w+AOnY9VDQtY31U5gZ2tQGTGazMA8yJXpcta/TJ3pBYJG9wf
 Ix6lyFRGN/0jJVhajjwvqo7KlmtcOz8FhidRIr66QrfMNKp7G0MykYovTUqYpGaaKxW4
 PcaJ5wFzv2J2hNUDFVgfoUoYWfiPg4UP0yNuhVQ+OmD9krX4x6q2mO4lPVwuZyaFLIzZ
 5QIhxiM+fmD9/iKhao1olVFGorK4E2nA1VKi4gtC772CQnm9129MAtmJZgZkG3N9bt3v
 auFF/yVOHsPZ4FuvbbZlSY0+bcVHGsu9ocltS8Wrz42qjBtGB8votYT7MHB/OTH+5Sno
 H2ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871954; x=1798476754;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/dgr/HBTAp2EKr0oCXyM7HPxaBhx/7uWSerxOJ8TxFI=;
 b=pqj2js7GvBIzzqGsSo7a5o/HjWu+ddDlvsahaLMEkiozQ4XGMfJfMk3vpLT73xh5iz
 JmUpZfwSguOHp1EW58afst5/ltwjnmB/o09cNJPEV+awOsb2WCR0Xbb0cXQA4RCTOlVr
 LjdwWLQQzO42JNzm0aMEh76DQRwDZ6Mse9BUjACDtbL3VT/OnOoN+b297O/3EtEBXj0h
 Z3fhKODESBAls/hXrO93NBrKGfDLmNgXy/NTQ0QeXGp5ALaFBRPd4GKHZ6sSiiS+/u8z
 pVxVQNxMUaueuWMitoRlLcDhzlkKmZu/l6CUVWDqcVJ3vVPlmOW7b7itJ+ZbsBlasqoR
 SfKg==
X-Forwarded-Encrypted: i=1;
 AL+hErF6U2xohQeLofjUzD/yicWDqkmuxZacfBME7Kay7t5jmkvHQ299xp+/DmEczHD/z0PI9+wC0vvgzEk1@nongnu.org
X-Gm-Message-State: AB4q+uH1gGsmmMdjE/+gCXYVmuJMMhdYYwQoIP1YVb0s9n9fOBAEeBO4
 PtJetC/aj0lfmzHgVoc1SCvLGBmw7FEFkqhpgrB+V4HE8r//JN04i7pX9z6mkIzOH+DwMByRZNq
 w01qAENq1eKTeK1vjjJ6U+Jza/hMHeF3pRPyt4/NujjH2D7uaRMxH0u6HRA==
X-Gm-Gg: AZFdTZfMIFp0AfMtqeAo6tC011BIaq9VuJyurJvqsaWqNVjkF6KBEzx1S+cmhFqB1ZN
 To3AOJxYyCC4WF7e+wVgKF6ZmKhYZsAMwkO1CqZwwPtgE7cE3E1Pv8rRQ92dDN5MdLVUNUpmOKh
 N6UTSxOgIpLQnD2fVTWwJc10epAbsOzVg31QvbLCRU6mdhvjoiucUHo7lBbEBRMe7jgj0aJ4Y+y
 kjVZNr85okeXufOdjjwAG65O5xAU4ykD24YSd+BqvCbzTzIZbh9KY58HLqh9VjDY5J6Pvt7tPhM
 D3PHMYHvua1dEiE20TiFHIOmJp1zq7nlZPPefzr1K/n7jtRKd+GW83NnSXo8mbJmM+pFHi4qZUt
 /WevUk+hXffGp6rX3WLrN6pztkGZ3DWK9jCDedNn3UbEqjOKdDzTRzr0g8YMuIrXABDav6HhdoU
 Z0A7E2rOouud5V6b/DMw==
X-Received: by 2002:ac8:5f07:0:b0:560:2b42:655e with SMTP id
 d75a77b69052e-5606c48767amr118477281cf.47.1797871954234; 
 Mon, 21 Dec 2026 08:52:34 -0800 (PST)
X-Received: by 2002:ac8:5f07:0:b0:560:2b42:655e with SMTP id
 d75a77b69052e-5606c48767amr118476891cf.47.1797871953677; 
 Mon, 21 Dec 2026 08:52:33 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a63ccb4sm67879511cf.6.2026.12.21.08.52.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:52:33 -0800 (PST)
Message-ID: <a758800a-9f95-4f58-9ebc-5d12f8f0b228@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:52:30 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX/xr6BGcbF9Sa
 vDAXGc5d6ibPlPnk/YLwxWLXVbm/CwXb4cw3EGvswmkcJs7fkdlBJrAdOhhtXP+mc4AV+TgFqHn
 qm93UgaBqyiTk/8XIY4FUR6cEagfBU8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX1h9dAZcZRuCA
 +uGCxjTZduXbN2aOOmQCvfeGHawD5PHeUCgivGQdq9XtkTYdbtMloguMk7es0jnW8ByJ2mnKjjJ
 2XID8rcOaDteLctFMcOU+HHiloxkgyLRSI2Qnr+YlOW3HihHRQxz3Kews2GqgxZlmV3wywLDgGY
 WS3OhzD78NTzo5BVUaCQjxqiVAtQKoAXAWhqd2glfKzfIfSG0UhhrJmdk7G34TLdwVOmr3pQdOp
 A5urdi1IW3f42XPS/t7cqfhpLFQZdeUbqvovmHDAx1mf+IOADE+z3NuQpkxM+hGTPYpGnGidu1h
 l+3RgI2uyapca9AwSol3M9XJbdEbBzMEu/K/dHGFXQUrYb7bvs7dGz82QJxEJlDgnY2oAN7oemF
 XO70eHiiV0rEubl9C5fxkjqvBdtp4K6Jh+Q9gfae6/spcW+bzDZl5k6YpQqhCombgwpiCjcLw9O
 qNFWuLViwhrPAhOpArw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b295953 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=_DCz4t5mNKEQEMcTGWwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 1cQkT6fP437-DNoSQJEk8R3YEu1bszLt
X-Proofpoint-GUID: 1cQkT6fP437-DNoSQJEk8R3YEu1bszLt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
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
> The RCsc ordering required by RVWMO Rule 7 was fixed in gen_store_release.

I think it's worth mentioning you're talking about commit 1f19e0dea1 (IIUC).


> But in gen_load_acquire, a release ordering of RVWMO Rule 6
> is needed for .aqrl instructions provided by Zalasr: lb/lh/lw/ld.aqrl.
> Current implementation doesn't provide any memory barrier before the
> .aqrl load instruction.
> 
> Add a memory barrier before the load instruction to satisfy the required
> release ordering.
> 
> Also relax the memory barrier after both .aq and .aqrl loads to
> enforce only the ordering required by acquire semantics (R->R and
> R->W).
> 
> AI-used-for: code
> Signed-off-by: WX Chen <wxchen0913@gmail.com>

Please also add a

Fixes: 26154585c6 ("Add RISCV ZALASR extension")



> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


>   target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> index 28d9b13c55ecf48a6fbb3ba3c7f384b5e978659a..9dec4bcb879d79d5f44b706bbc93ef0cd60efdf1 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> @@ -22,7 +22,6 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>   
>       TCGv addr = get_address(ctx, a->rs1, 0);
>       TCGv dest = get_gpr(ctx, a->rd, EXT_NONE);
> -    TCGBar bar = (a->rl) ? TCG_BAR_STRL : 0;
>   
>       /* Check that AQ is set, as this is mandatory */
>       if (!a->aq) {
> @@ -32,11 +31,16 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>       memop |= MO_ALIGN | ctx->mo_endianness;
>       memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
>   
> +    /* .aqrl requires release order. */
> +    if (a->rl) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_ST_LD | TCG_BAR_STRL);
> +    }
> +
>       tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
>       gen_set_gpr(ctx, a->rd, dest);
>   
> -    /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
> -    tcg_gen_mb(TCG_MO_ALL | TCG_BAR_LDAQ | bar);
> +    /* Both .aq and .aqrl order this load before later loads and stores. */
> +    tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
>   
>       return true;
>   }
> 


