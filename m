Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EAC606A32C
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5bXmmZZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RkVvsE7l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZS9K-0008ST-1n; Fri, 04 Dec 2026 07:12:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZS9F-0008S6-K4
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 07:12:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZS9D-0000sA-DZ
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 07:12:21 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIZ052224096
 for <qemu-riscv@nongnu.org>; Fri, 4 Dec 2026 12:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6rP8jZISQwW8PN5PA6c51TqNKL1dZPqNChVMIU6tyn8=; b=O5bXmmZZhbuxbz00
 j7CDAPU8l3Z6rnNUotM2eGA0sWQZHLr3z1tFZVhOP5CveXvE2NUA45VFWpwEhNei
 Z2H0+uvjqPcSA03LSlbpoRFFKPX6slmFxHSi7A1Cil/nJSOwZWtUgKamfL2p7Jtk
 uluMMf/VZB10jUAosozTP0aXw7hLFtGdrEkcirsgH1A1ac33cuylWL6dcPCZzxn9
 WsSxzC+rVjC3v29yZ9UU5dZSoxA8lKONnSWOWMB1sVRrxvMc0aw2oeromcaJIHwR
 2T2BoCUAlUdVX3Q9i0VdS0/h16zwFuWnQeJmGrXOa7l1LlJVEXURNPKS9TUuI4ls
 q/UFnQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rh7mq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 12:12:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b41b099809so801447a91.1
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 04:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796386335; x=1796991135; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6rP8jZISQwW8PN5PA6c51TqNKL1dZPqNChVMIU6tyn8=;
 b=RkVvsE7lxi9PKGVaEALXh+3uwzXccODzngTb7ECAHyDELKL6xyjrVG2hYsTK8UjXE6
 b2vYnCm7w2idn7UezkWk/di0r3nI5JNN48Ay1iCuViO6ekUxQhhYBBufXAqNVsThgU+C
 Xjxnr3MtOSDl9TYClYvTw5v+xU45nGIN+WokYMovfbiLYwyoBkeSqQ9mFZuHCOl8lrEn
 GMDuZUW5KGGaFTKDrtDFCi02+MKO1NnIokd7ZRIOY3fgfcfFypElci9KpBAOCEsdab30
 KJivNX9ceiDLlgASJy226iYBXa5ultYhNrdLPYbhA26mCN0bz1Xk4lh0Skfz0N4VlQKU
 /ybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796386335; x=1796991135;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6rP8jZISQwW8PN5PA6c51TqNKL1dZPqNChVMIU6tyn8=;
 b=b8sKopZtln4cEI8hINE2GTsnWDaudXg5+MeBKd5kqBdOb/MJ9IRs17yiHxzUAYYNP6
 qSE8RvuCPE/2DQVljF73i2FDFS8KLWx0qhU4sqGQTz3/5UysHqZU19ef73Wx3HgVy8Lz
 lwci4YeknxMENN13uJQKKyz7VAqqywnIk8V+1arkEw/kF78OPTuFc9Fgafq5Lqzvc58w
 eaDYAI3dzZcR9KLdzYIIFpi+tZ+44jHxGKe9OMBuStxvDVfN2agvf2fBqRUFPKIUpKwV
 YciiFfSLX88TYDTU10eQUNJABJuDuYCS+ln7+ZCRrjjeffPCNcLAXzBIq7nkgwC4Gfge
 4YHg==
X-Forwarded-Encrypted: i=1;
 AL+hErHIeFKKA6TbVVmgqVhAwFVHue0Q0CybgYZoszo+yNWgDE5LWU1KM7P76tMO+urxv/OZdAw3IjCQXNEv@nongnu.org
X-Gm-Message-State: AB4q+uHswccAAn6kbp51LD/jVDtta37QXfzhZaIZbnGKDwlzbpMMw4RI
 UZT85O0VNhc49tnmbacBCGkbmbitk0pwkGVgd5HBpOQj743pzVKedwg3KDVB7MG6nS/mMLC1lVG
 t+qUWdMD4hS//zcw19Y3EJ7cLEsBuXuDX/kmO8wk0mgAzqDBF0UgMUPh8sQ==
X-Gm-Gg: AZFdTZft3KHLw/mPXCpB4i4KOkHvlXHX8rjCs/F33eMN4R7XVIWVlBYD+U8icCYaVoJ
 MpJ10Q6N1nntcrCSUXBkZVJhk7XcF4pdrYUeRtNmRm/Ik+9ECywPuyBJwUU443H9OqCqqyWbwYK
 izhStPm5ln02R2K+/pW6s1R3h6Yvlvs+/uiMpQrF9SNH5+IWEsAToMxdXpVxAHGv4ZDuTwe935H
 87OErnIyd7gw+kwcm89DASZ6veLT+zUb5fcBLvyEF3fOPudGWtp3Oq1tXjRaaV6qVzGZSGgWGSa
 dFgtx6OYb85ZB/ci+oMRjmkyaRt3fzcLbJKWoGRxVuUCZvAdOoe1fn4bG1m6bIE6oLTrOOWNa0N
 wpBVMXDBWANnUMiSzEuxbUkHIMkMYCS5dX08/boS3GevHrPaiBAJJDiv1hUHkC7r6veT3dDWobZ
 bFtStfIZs=
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b5e0680dfamr1560779a91.32.1796386334614; 
 Fri, 04 Dec 2026 04:12:14 -0800 (PST)
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b5e0680dfamr1560752a91.32.1796386334010; 
 Fri, 04 Dec 2026 04:12:14 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5de13b6c3sm1702677a91.0.2026.12.04.04.12.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 04:12:13 -0800 (PST)
Message-ID: <ec9f0db0-5fd0-4cd6-9cf7-de495dde1585@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:12:08 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: fix VS-mode sireg access to a counter
 exception
To: Juliet Mathis <julietmathis2004@gmail.com>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Chao Liu <chao.liu@processmission.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>
References: <20261129080854.1860-1-julietmathis2004@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261129080854.1860-1-julietmathis2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3xlTPUAmfJHPQCPNwWHT9XShaekxFQsk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX6erIGntDCvQN
 H5ssde14lOrvsWkU/2bsZl/F0kZYqTgqvrQHCjCxFErepc3yIaPHnsL5rOvW7nJT2mL1+HW3Q6R
 5s9of0L/fmWDel2bPBdX+We7OaUXyDs=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12ae1f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=yJv9NmXLwbjXFyBoxyIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 3xlTPUAmfJHPQCPNwWHT9XShaekxFQsk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXy3IvO8eOIK/H
 0OhtGhNMfAihgqHsQwWG63iWwSXqhkmTe7oU+vVib4LlxOhH8gR1G58yPMDAt+eGLX6eieFs3LZ
 WAgM8+hcUiYv9QfQ8srsF/sWqY/iZSpN0Y5hIHApq6ZETaTkhTNhzaG9krcm6QX+pAPt8ZLPc5H
 Xcz7Pig3WVfc9SgPvF8IbS2d8/elVHB1A6vEz4hGu9ahWPa0e4JKGDhv+mAR1LKbVcms34GwBka
 CkXLXah0qka5556OdEE5yqQVktSPpIw48JrNUTz+magZFZMuvMzqq8qSMD76tAmQY8bAU5LPeE2
 7bTmTCtM/M0P//9q6Nrz+xsUeAJ8CNCd7XhSswiggGIvUZskV2rRHOmFvM9rG6PoQACJcnjG4+l
 mgnZXsvwk6SbMDPb+ipSK/edn+ZYjQ2MH8+x4kQwnZq7q9rMXyzTMObaKvTU+QzPMqpBNNp+blQ
 CM4QW+IGP3Ls8K7Jryw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 11/29/2026 5:08 AM, Juliet Mathis wrote:
> When counter delegation is disabled, the counter range is unimplemented.
> Any access to a counter while in VS-mode should raise an illegal
> instruction exception.
> 
> Any failure to access a register in VS-mode raises a virtual instruction
> exception without considering the value of menvcfg.CDE.
> 
> Our fix raises an illegal instruction exception on failure to access
> a register in VS-mode if menvcfg.CDE = 0 and vsiselect is within the
> counter range.
> 
> Fixes: 5e33a2082715 ("target/riscv: Support generic CSR indirect access")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4830
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---
>   target/riscv/tcg/csr.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..ed9ae72c8c 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -2923,6 +2923,12 @@ static int rmw_xireg_csrind(CPURISCVState *env, int csrno,
>   
>       if (xiselect_cd_range(isel)) {
>           ret = rmw_xireg_cd(env, csrno, isel, val, new_val, wr_mask);
> +
> +        if (ret && env->virt_enabled && virt &&
> +                !get_field(env->menvcfg, MENVCFG_CDE)) {
> +            return RISCV_EXCP_ILLEGAL_INST;
> +        }
> +

The fix looks right to me but I think we can do better with the placing.  The
VSIREGs are are defined in this file in the csr_ops[] array:


     [CSR_VSIREG]      = { "vsireg",      csrind_or_aia_hmode, NULL, NULL,
                           rmw_xireg                                         },

     /* Virtual Supervisor Indirect Alias */
     [CSR_VSIREG2]     = { "vsireg2", csrind_hmode, NULL, NULL, rmw_xiregi,
                           .min_priv_ver = PRIV_VERSION_1_12_0                },
    (...)

The second parameter there after the CSR name is called predicate.  It is a
callback that is run every time any access, of any kind, is made to it.  Every
time we do anything with CSR_VSIREG we'll execute csrind_or_aia_hmode, and for
CSR_VSIREG2..VSR_VSIREG6 we'll run csrind_hmode.

A predicate is supposed to map the cases where a CSR is not available/not
implemented, either because a certain extension isn't present or because a
certain precondition isn't met, making the CSR unavailable.  The bug you're
fixing here seems to fit this category.  And the gitlab bug seems to agree:

-----------
Spec, smcdeleg.adoc:105, norm:Ssccfg_hyp_vs_access_sireg_conditional: "An attempt
from VS-mode to access any sireg* (really vsireg*) raises an illegal-instruction
exception if menvcfg.CDE = 0, or a virtual-instruction exception if menvcfg.CDE = 1."
CDE = 0 makes the counter range appear unimplemented, which smcsrind.adoc:274 would
leave UNSPECIFIED, but smcdeleg.adoc:105 is the more specific rule written for
exactly this case, smcsrind.adoc:282-288 defers to the extension that owns the
select range, and smcsrind.adoc:279 recommends illegal-instruction anyway."
-----------

Thus, if we want to make VSIREG* unavailable when menvcfg.CDE = 0 and the select
CSR is within the counter delegation range, I suggest something like this in
the predicates:


static bool xiselect_cd_range(uint16_t isel);

static RISCVException csrind_hmode(CPURISCVState *env, int csrno)
{
     if (!csrind_extensions_present(env)) {
         return RISCV_EXCP_ILLEGAL_INST;
     }

     /*
      * If vsiselect is on counter delegation range and menvcfg.CDE = 0
      * the CSR is unavailable, throwing an ILLEGAL_INSN excp regardless
      * of VS mode.
      */
     if (xiselect_cd_range(env->vsiselect)
         && get_field(env->menvcfg, MENVCFG_CDE) == 0) {
         return RISCV_EXCP_ILLEGAL_INST;
     }

     return hmode(env, csrno);
}


(NOTE: not sure if this compiles)


For CSR_VSIREG you'll need to do a csrno check because the predicate is also used
for vsiselect.

Also, if you could take the opportunity to do the same change for the SIREGs (they
have the same restrictions with CDE = 0) that would be great.


Finally: note that all I said above implies that rmw_xireg_cd() is already doing
stuff that should be on predicates instead (e.g. checking for smcdeleg and ssccfg).
Refactoring rmw_xireg_cd() is out of scope for this patch - for now let's worry
about adding new stuff in the right place.



Thanks,
Daniel









>       } else if (xiselect_ctr_range(csrno, isel)) {
>           ret = rmw_xireg_ctr(env, csrno, isel, val, new_val, wr_mask);
>       } else {


