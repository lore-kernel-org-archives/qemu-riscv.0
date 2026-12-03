Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79FB606A334
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GxwfosTd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3/6gFZg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAYG-0002L4-8c; Thu, 03 Dec 2026 12:25:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAXm-0002G3-7j
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:24:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAXk-00036t-68
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:24:29 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmfKN3919257
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:24:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U5xruR4eE8xIdGODAdgDok6eHdooY7EKQVoBTXTt40A=; b=GxwfosTd5xWke/GV
 pXICus0U5EcAhamBsoxzDdEeaxpvz3+fEtdqVnORh4GY+PMRhx+t5QB/qQrudWu+
 AmuKEpg+12ZNTTLXm5fZtVoR0VG9xvSyjxHWUFczvAaRyyr3vRDJABKcW5OSeaIw
 x1puIaD44gTbY0mF1LJHJ6094uqBGCMV2hSyooSvVIn+JTpLdQBppX2lCr/sOxA4
 ryLHR93/QMISaJmx2Iw0SOueWTwp5sfD3aPLYYehcX94eqsO8S998SQMU47lBXwK
 4UnoHLkY/kp4QVLm6K+Gmpo4TtVphTXSl7Vpe75unoWT2qkeIUDAd9CpmnPvn3Pz
 ft27NQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq1dnc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:24:26 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1383723dfddso54270c88.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796318665; x=1796923465; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U5xruR4eE8xIdGODAdgDok6eHdooY7EKQVoBTXTt40A=;
 b=f3/6gFZgVh68i3V0mtMIJD6va0yQymHBvcTABwte4PlKWhXjC92srKo9CA7ZH9ftPu
 Y1A/cP1CHaDofz3GgLALjdpgPGea7rFGc9PnDnZMjwAxf32xjeQJ1NSQSMttzIAlMbDt
 IymUJP/JidPT0JTRgxd73pBpu2i94oKh/X71zzXh16jivsbN/3v7r8CiwQVUP1GGwUYv
 ZDAsGP4PInC4z1xIuptlupe8MIOphs0XbP8IZ70/J52OfLzTlOEshKDTyS1XTx8almNd
 8vKfPYhdH3Brviqwjsja3BCUOkH9Z1eZUP8Yf+//JSh3fdv96O8O5ZEUij11pKElM/af
 9zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318665; x=1796923465;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5xruR4eE8xIdGODAdgDok6eHdooY7EKQVoBTXTt40A=;
 b=HeAQuy+3bUQ+FLLT26ipRUnr2VQ/LuKKGMVsuZtWdsuosFjpdlR1p/2vxPCJKsccFs
 64qO/begu9KzBG/ZmpxWLeCmHKZayysvSlxhu3Lgb2UQ1ii0SD1sO0HPzcsAO4IUPnFC
 8fvGY6Hp+i3Z7zWuTSw/3uuQonDsO13CWJAy+Ioav1Ql1mBTAH9B+IG+TO+kjbSTjkYi
 KbvVHDcHeFizuBRqujWOJqe7ekx/EzRF1GWaQhBvxrc1VajFmGcHjyURH6sJNoYpa6bQ
 nkB8zVVdKlL3UnevgcXsUm1bG/P3vt68K29j+anOG5TzZW5C8lpTOBmKRAfF7jFio8dm
 gcDA==
X-Gm-Message-State: APuU4Z+Orlsgin5PQOpm0dK/57rGGUJCY4ixwoLCjVQMl2DaVqUd7Gu+
 59XqzOMPKsiAkkQsYlqA7rSFL+zsn0HPm07bmkG7Vzv+vi48m6b5TQbHoiUSVGHwhudzcFzl3Up
 Sz+hnoYogTLRrZysBraGTI6rOhN+VJVB+8WVlRfLcwjJAznFQ8TcVcvsObg==
X-Gm-Gg: AZFdTZcezYE9raC5KloLM2PQV7SuqE/sDW5ZXwloFC7aJKOAvm6ghJy0kcw0fBJv3iH
 12soa45S7azUTTzF5qCcY21mU/KX9T7ss1ewBmiBquCSrni0sLffEaHOR6Ccny80oNS/cXWuA5e
 bCYfydTA//JmVs4mXva9h83iV5nQtawI8SjUKFOXumZPOAgmdY6OFYPDF/a59E5bCIPkLLpHDny
 YPBQjxcAaKnlVta2E79J5ep71mBN+/rv1mR9jf5LPoq54H5zrtAvQFOga+Pv69oG989eJifnyri
 Pzzx2Ps7pYRxJT1wnOzXRUQ27NDIeUroxCvJtNsRfBza+MFS5E2FVthJ8pwgt9neiFKVH2GUFzy
 A2XcJTBjgy+asX7BrTNbyv2JBY2fcazRKfb+vyjbP5XjieCPa59VhuohGRPS/izxHdDGXN+FhE3
 dRw/W588o=
X-Received: by 2002:a05:7022:ea8a:b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b5cf4ca7c2mr2040155c88.21.1796318665193; 
 Thu, 03 Dec 2026 09:24:25 -0800 (PST)
X-Received: by 2002:a05:7022:ea8a:b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b5cf4ca7c2mr2040119c88.21.1796318664331; 
 Thu, 03 Dec 2026 09:24:24 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm163124469c88.14.2026.12.03.09.24.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:24:23 -0800 (PST)
Message-ID: <17cf0c30-9484-4a7c-987c-e600ea5def4d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:24:20 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fix Sstc STIP/VSTIP handling in shared CSR
 helpers
To: Mingjie Zhu <zhumingjie.123@picoheart.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Yang Shen <shenyang.young@picoheart.com>,
 Ziang Wang <wangziang.ok@picoheart.com>
References: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX/+sfLvWnUfRN
 +h4SJz8PzjFvxnn8YVHcu2+I45a3gnHbgaHtOmfRxTvw0oOkP2HbSUVOdsO+iQO0PMdhqjsBkr3
 Uzrd51bn7vhaXMAiWXAPe0voVabKDUE=
X-Proofpoint-ORIG-GUID: gPHNdi5USHEE2O64W-46tbSpOOJ4FT2I
X-Proofpoint-GUID: gPHNdi5USHEE2O64W-46tbSpOOJ4FT2I
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b11a5ca cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NEAV23lmAAAA:8 a=TxhyHGSeAAAA:8 a=2TNPKRVUOwK42EEldwoA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=VRTRSrWG77IPp_BSX07q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX+CUnsfSuTYW8
 6PPrLHAPRjXhkZsj5OhtZofteRtXpqkrZ0XA2n45gkxSbPUBORbL3l65onmPhC+nE/+e/XGRLq+
 m6Ffof5NkL3W6OS4j9PQ/J9vF7FxkfGLPXRZMNz3YTS029KHddrnokOiQXjTePWfduPoLDVRetR
 mRZyaMU5pw3jiUufp6c7X2aYtZvysatq1q2YV+LzAUupZ9Zwm8S7kibJkRVyTYDo8T/+7Bt0Ya/
 vNVESRYr0TIdns3f+9hogiejr+qa5+CWB1KUE+Q5bVcmpJi94h8sgrxYmp9yIzBmhrn21ibmMyB
 cVK+mBdmiQpkh5q8ZrjJY9wDMiJ8SqJ/R/JAaMitA7WYK85bduiVH7RBziLt/xLgX+PusOe4f2U
 ubIcgaB9dUdc/eQOSfge69N4GVckLDnJ2r+qq8sgl7wvl1WOrDK52uAQDzwiJWe3QlqN+d5VTC8
 k45eloNlzdrYagYMEgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030069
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We have some code changes in mvip64 and friends that are already queued in this
tree:

https://github.com/alistair23/qemu.git , branch 'riscv-to-apply.next'


Can you please rebase the patch on top of that branch and re-send?  Thanks,

Daniel

On 11/25/2026 12:56 AM, Mingjie Zhu wrote:
> From: Yang Shen <shenyang.young@picoheart.com>
> 
> With Sstc enabled and STIP delegated to S-mode, an M-mode read of
> sip can incorrectly report STIP as zero even though the interrupt
> is pending in mip. With menvcfg.STCE=1, stimecmp=0 and
> mideleg[5]=1, the unpatched build returns mip=0xa0 but sip=0x0.
> Delegated STIP should be visible in sip (privileged specification
> Section 3.1.9), and with Sstc it reflects the stimecmp timer
> signal (Section 12.1.3), so sip should also report bit 5.
> 
> rmw_mvip64() is shared by sip and mvip accesses. Its alias_mask
> controls which bits are taken from mip when assembling the value
> for the current CSR view. The STIP exception is appropriate for
> mvip/mviph, but the env->priv == PRV_M condition also applies it
> to an M-mode read of sip. The timer remains pending in mip; only
> the value assembled for sip is wrong. Check csrno instead and
> apply this exception only to CSR_MVIP and CSR_MVIPH.
> 
> rmw_mip64() has a related problem for an M-mode write to hvip
> when both menvcfg.STCE and henvcfg.STCE are enabled. The old
> privilege-based condition does not distinguish hvip from the
> other CSR views using this helper and therefore masks VSTIP from
> the write. However, hvip.VSTIP is a writable software-injection
> bit (Section 15.2.3). It is distinct from hip.VSTIP, the read-only
> OR of the VS timer signal and the software-injected bit;
> mip.VSTIP aliases hip.VSTIP (Section 15.4.3), rather than naming
> the hvip injection input.
> 
> On RV64, setting vstimecmp to all ones keeps the VS timer from
> expiring during the test, isolating the software-injection input.
> An M-mode write of hvip.VSTIP=1 then leaves bit 6 clear in the
> unpatched build, while the patched build reads it back as set.
> Within the existing Sstc and menvcfg.STCE handling in this
> helper, mask VSTIP only when the access is not through
> hvip/hviph and henvcfg.STCE is enabled.
> 
> Also drop the privilege-level condition from the STIP write mask.
> For ordinary sip writes, the outer writable mask already prevents
> software from modifying STIP.
> 
> Signed-off-by: Yang Shen <shenyang.young@picoheart.com>
> Signed-off-by: Ziang Wang <wangziang.ok@picoheart.com>
> Signed-off-by: Mingjie Zhu <zhumingjie.123@picoheart.com>
> ---
> Validation used a local bare-metal RISC-V probe; it is not
> included in this submission as an upstream regression test.
> 
> The unpatched reference was built from upstream master
> 8f66cb7904. The patched build was based on upstream master
> 2bfbe39d0f plus this change. These are two separately recorded
> builds, not before-and-after builds from the same baseline commit.
> 
> With the VS timer not pending, the patched build reads back bit 6
> as set after software writes hvip.VSTIP=1. When the VS timer is
> already pending, hvip.VSTIP still reads back as zero after such a
> write; this known limitation remains outside the scope of the
> change.
> 
>   target/riscv/tcg/csr.c | 33 ++++++++++++++++++++++++---------
>   1 file changed, 24 insertions(+), 9 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..121b7b9624 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3999,15 +3999,27 @@ static RISCVException rmw_mip64(CPURISCVState *env, int csrno,
>           new_val |= env->external_seip * MIP_SEIP;
>       }
>   
> -    if (riscv_cpu_cfg(env)->ext_sstc && (env->priv == PRV_M) &&
> +    if (riscv_cpu_cfg(env)->ext_sstc &&
>           get_field(env->menvcfg, MENVCFG_STCE)) {
> -        /* sstc extension forbids STIP & VSTIP to be writeable in mip */
> -
> -        /* STIP is not writable when menvcfg.STCE is enabled. */
> +        /*
> +         * With Sstc active, mip.STIP is read-only and driven by stimecmp,
> +         * so drop software writes to STIP regardless of privilege level
> +         * or which CSR view (mip/sip) the write arrives through.
> +         *
> +         * VSTIP is different: hvip.VSTIP stays a writable software
> +         * injection source (hip.VSTIP is the logical-OR of hvip.VSTIP
> +         * and the vstimecmp timer signal, which QEMU keeps separately in
> +         * env->vstime_irq and ORs in on read below). Blocking hvip
> +         * writes here would both disable legal VS timer injection from
> +         * HS-mode and leave a previously injected bit stuck in env->mip,
> +         * uncleanable from M-mode. Only block the mip view of VSTIP
> +         * (an alias of the read-only hip.VSTIP), and only when
> +         * vstimecmp is active for the guest, matching upstream commit
> +         * 3cb2edae7401 ("target/riscv: Fix VSTIP bit in sstc extension.").
> +         */
>           mask = mask & ~MIP_STIP;
> -
> -        /* VSTIP is not writable when both [mh]envcfg.STCE are enabled. */
> -        if (get_field(env->henvcfg, HENVCFG_STCE)) {
> +        if (csrno != CSR_HVIP && csrno != CSR_HVIPH &&
> +            get_field(env->henvcfg, HENVCFG_STCE)) {
>               mask = mask & ~MIP_VSTIP;
>           }
>       }
> @@ -4126,9 +4138,12 @@ static RISCVException rmw_mvip64(CPURISCVState *env, int csrno,
>   
>       /*
>        * If sstc is present, mvip.STIP is not an alias of mip.STIP so clear
> -     * that our in mip returned value.
> +     * that our in mip returned value. This only applies to accesses to
> +     * mvip itself (an M-mode-only CSR, so no privilege check is needed);
> +     * for the sip view an interrupt delegated via mideleg must keep the
> +     * (read-only, stimecmp-driven) mip.STIP state visible to S-mode.
>        */
> -    if (cpu->cfg.ext_sstc && (env->priv == PRV_M) &&
> +    if (cpu->cfg.ext_sstc && (csrno == CSR_MVIP || csrno == CSR_MVIPH) &&
>           get_field(env->menvcfg, MENVCFG_STCE)) {
>           alias_mask &= ~MIP_STIP;
>       }


