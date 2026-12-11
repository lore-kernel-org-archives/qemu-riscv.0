Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171A606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 17:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UCJpb0o9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTDlzO4j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc4aq-0006c8-Hn; Fri, 11 Dec 2026 12:39:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4ao-0006bk-6Q
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:39:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4al-00076n-D9
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:39:37 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuLax418057
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 B184FxnpHTZpzRgaZM0OUrWYwPwIJ6LBEUysxY9Lh+8=; b=UCJpb0o9+7ce3l6+
 WVD9zc4FF88DmRMUqk5ZEdXXp+bfxx6Gjn6QN5cQ3ATSJ/gZv7KEpwHHUQC9wtou
 r2aArkouVStSEoFMGwvdsakhH0Kr4jlGB/vBryy/VXBmSSANTt0fLViicm89p00p
 VOw8Jgfc0vKOpY4atTIJuuv9bHEuAzpGfoxCEDtA10tlfvLJHur4mYvgni1CiEGC
 DuNkPU3ASFc5ubzc5vv7H7FXJQWAS6RxAY6CysNX7Hjj3djxaWUOTc59BUVH3j+v
 kBQ/sAYs8DY9BQ19riJeV/3mX9o76NVfpALo/5lbivXVzr9lM2dh1tm8bZiNNUGQ
 c2i33w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdch4q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:39:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so382003885a.1
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 09:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010772; x=1797615572; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=B184FxnpHTZpzRgaZM0OUrWYwPwIJ6LBEUysxY9Lh+8=;
 b=PTDlzO4jvd9LX8Mq92RD0/RzuFet0Ff34glp9eGH4W9P82OQNH+wxUk+dP7PnZgteU
 9GIPu9bGRjJ6y/sGZwgOXcXApvw6gVYbTBiOr/YqGig2z19SCKYhGk7OZzjPjzJ4SY7t
 CZ1w0JNyOZfpKydVOawZiptbDbao0qDJ6zuUPDU5eHz/x7mxBTadGzgaY3F49zgNGNPq
 /gAE+dco+785yOZOdOZPWHDB8Efn83j2RnSTeEFBkyVA4EMge3JFXpex5sLaGs1VizBD
 mKmGuEyGlGZebiRCA0g2/g5aO5WBp2FnSjgOSTANcGT9I3RzXscTSJLKulr/Ws2jih6A
 AdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010772; x=1797615572;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B184FxnpHTZpzRgaZM0OUrWYwPwIJ6LBEUysxY9Lh+8=;
 b=CUdhbbOhUJsZg810Yc+XCoJhfdSaW7geWADH1L8v1Ls/od/foyyxUS1hTo4Eg0uNOi
 owZnit7zYI91wrGTQ1CfwsM/DnsYBb5DLuGmfhuAPrSqPBy9nKOpfwvw3rbVGwpYMaAS
 ClTpEi8iaJN8RWMBDGl9gFtkukj/pY1VXpH3ukfx9KcKSEW3DCNY3r4/0+aJJkD3Ahn1
 Yw/p93buUkzdFtch73+HIfwdKW/bbGOpYr04aS7B0EklaZ9PzO25HPvD7BkPacQpGGjp
 2mKx44BUx2bNhkATKEu12EBDUHe8h5/pSywjmQo41R4zKgm3KMAc8jl8Zod1Q8JaCVsT
 ZqGw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjUs1BH9/ieRPGSt90KF9+VHARELULLZS8pC2qPNG8gyrBPOAi/HBSBnE0YSOutqmBKnTV1J+n9m1e@nongnu.org
X-Gm-Message-State: APuU4Z955Ikac4SMfxV0gaCtBlX9pt949SuTh3SIFrxQL+QWseoXY3GP
 l+3GwoejkCLgdfbi8TjgOCkZEXtFRy82VG49z1SE2Wp24+GSY2/BFLTyoyak5XJjTisC83rOxMr
 P+Fs3Uwvv8fc10Al90IVMLsDNb9BLCjjNCO4/uIryiAh7Buc4pCOnOg+wig==
X-Gm-Gg: AZFdTZc5JmEBnUaKcMksNWFQgHBI8F2HvRMQVE9IFuJXw4p1jKOJqtyAeLdTcIuGOJt
 uVTRCqX8L+gjN0Lk0pm2AIh4unSGi4oSkWaTTn8CtfGTrkKqrRW3K/9kWdsHmmOrSGI6z2TAdZT
 QfOmrA/PNkiEauFZ7TnSZHop17z7rNYZb/n94rb20+htpH/JWIZIwNcAgNjlteysHcHqK72XFnV
 TWe+X80vIMpUmKnn0eHMryazFdiS6O+F+XWmbJK3LR8jMwZpKRSb00DEP+7//7tcx1aI0zV0YWv
 uYBN22fTFMZo1zAXUGv+uZDoq6fXX6Ce7qnaBdY0bsCEGVdcKc+2j0W4sTTihsGZyxOX/s5hntF
 sWpK4Cfpe5Z2+C2I6ugmvpF5akHVqRJ47zDiZ+jauhmpylirn+2cc6KHwTAI6rrTBYUwlLnJ4zZ
 7A/1ttD2M3sw==
X-Received: by 2002:a05:620a:1729:b0:949:723d:f7ce with SMTP id
 af79cd13be357-94ae6e5acc5mr476361785a.30.1797010772336; 
 Fri, 11 Dec 2026 09:39:32 -0800 (PST)
X-Received: by 2002:a05:620a:1729:b0:949:723d:f7ce with SMTP id
 af79cd13be357-94ae6e5acc5mr476357685a.30.1797010771821; 
 Fri, 11 Dec 2026 09:39:31 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f2e3csm285425585a.38.2026.12.11.09.39.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:39:31 -0800 (PST)
Message-ID: <b304a06b-6f2b-40ca-81e2-c5448610eef7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:39:28 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/4] target/riscv: fix pmp sanitize error for x-rv128
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261203192759.470258-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261203192759.470258-2-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203192759.470258-2-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: GGmviwCQxe5RIY1mLweZlQTBPuWe5zIH
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c3555 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=_EcbVLBAEgHsPYbzsSwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: GGmviwCQxe5RIY1mLweZlQTBPuWe5zIH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9xsTyMigyrFz
 MQ3CJv5lKYz5/zUDe27sfs3HoViQOMQGSe8JEKmFLV6/eennofya52FKW4CjtX+LSHd0GgU/Y/y
 PD4S8oD6ZGHRPfet1H2tyb2lxYGbCisyCqpBvGhnRaW4pg+OnIvO6vKzW7UV3Pg5OhviXgDXiaX
 /8kaj4nabpSIutrVz1KAwIix+ZiwDo6QrIpGQCIwWU8dv6orlKT/IWQVV1pHgxVCkUG3ojiQjvY
 2knQ9JK/kCadBI5pVXcs3knvFT8Mf9OJH6cRR177XhNGO2pXG9HHztme5ywIowiDept+WmbaTv6
 a8hiaNl9h1red5I/yEY3tMoobeBB7L11Xxc85iQfEwIF07i8PrH8IytpiM4QVnHMcl8c0SmrkhD
 A0o5dgm33i/bxEix6b4KprDCao2rqL0zz43Wjl6kM6NeYb/KpTV+4ETyz5CjSuKO+WUd0is/DOJ
 bFkV1/7vfSmPp3ga+oQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/47sUEJiGXet
 Df0/NifU9xcP7CZCHkmM0N8Tb9dkACJ2yhKvxivy0n7ZpIKsak37klIG7gAaLgigpivVs2MeVZp
 Puk7iZk5SGGgUHvndrSkceOC45LGc0A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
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



On 12/3/2026 4:27 PM, frederic.petrot@univ-grenoble-alpes.fr wrote:
> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> 
> UndefinedBehaviorSanitizer reports an undefined behavior due to shifts
> larger than type in the handling of the pmp configuration registers for the
> x-rv128 cpu.
> Adding an "i128" version for the functions accessing the pmpcfg registers
> to properly handle the 128-bit case, and make sure only legal accesses to
> these pmp registers can take place.
> 
> Fixes: 444cffd37b69 ("target/riscv: Extend PMP region up to 64")
> Reported-by: Peter Maydell <peter.maydell@linaro.org>
> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/csr.c | 16 +++++++++++-----
>   target/riscv/tcg/csr.h |  3 +++
>   target/riscv/tcg/pmp.c | 38 ++++++++++++++++++++++++++++++++++++++
>   3 files changed, 52 insertions(+), 5 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..c3ef16cf1a 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -775,10 +775,12 @@ static RISCVException pmp(CPURISCVState *env, int csrno)
>           if (csrno <= max_pmpcfg) {
>               uint32_t reg_index = csrno - CSR_PMPCFG0;
>   
> -            /* TODO: RV128 restriction check */
>               if ((reg_index & 1) && (riscv_cpu_mxl(env) == MXL_RV64)) {
>                   return RISCV_EXCP_ILLEGAL_INST;
>               }
> +            if ((reg_index & 3) && (riscv_cpu_mxl(env) == MXL_RV128)) {
> +                return RISCV_EXCP_ILLEGAL_INST;
> +            }
>           }
>   
>           return RISCV_EXCP_NONE;
> @@ -6508,11 +6510,13 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>       /* Physical Memory Protection */
>       [CSR_MSECCFG]    = { "mseccfg",   have_mseccfg, read_mseccfg, write_mseccfg,
>                            .min_priv_ver = PRIV_VERSION_1_11_0           },
> -    [CSR_PMPCFG0]    = { "pmpcfg0",   pmp, read_pmpcfg,  write_pmpcfg  },
> +    [CSR_PMPCFG0]    = { "pmpcfg0",   pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                          read_pmpcfg_i128,  write_pmpcfg_i128 },
>       [CSR_PMPCFG1]    = { "pmpcfg1",   pmp, read_pmpcfg,  write_pmpcfg  },
>       [CSR_PMPCFG2]    = { "pmpcfg2",   pmp, read_pmpcfg,  write_pmpcfg  },
>       [CSR_PMPCFG3]    = { "pmpcfg3",   pmp, read_pmpcfg,  write_pmpcfg  },
> -    [CSR_PMPCFG4]    = { "pmpcfg4",   pmp, read_pmpcfg,  write_pmpcfg,
> +    [CSR_PMPCFG4]    = { "pmpcfg4",   pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                          read_pmpcfg_i128,  write_pmpcfg_i128,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG5]    = { "pmpcfg5",   pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> @@ -6520,7 +6524,8 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG7]    = { "pmpcfg7",   pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> -    [CSR_PMPCFG8]    = { "pmpcfg8",   pmp, read_pmpcfg,  write_pmpcfg,
> +    [CSR_PMPCFG8]    = { "pmpcfg8",   pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                         read_pmpcfg_i128,  write_pmpcfg_i128,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG9]    = { "pmpcfg9",   pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> @@ -6528,7 +6533,8 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG11]   = { "pmpcfg11",  pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> -    [CSR_PMPCFG12]   = { "pmpcfg12",  pmp, read_pmpcfg,  write_pmpcfg,
> +    [CSR_PMPCFG12]   = { "pmpcfg12",  pmp, read_pmpcfg,  write_pmpcfg, NULL,
> +                         read_pmpcfg_i128,  write_pmpcfg_i128,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
>       [CSR_PMPCFG13]   = { "pmpcfg13",  pmp, read_pmpcfg,  write_pmpcfg,
>                            .min_priv_ver = PRIV_VERSION_1_12_0           },
> diff --git a/target/riscv/tcg/csr.h b/target/riscv/tcg/csr.h
> index 53ba3b4a4d..40396bafdb 100644
> --- a/target/riscv/tcg/csr.h
> +++ b/target/riscv/tcg/csr.h
> @@ -91,6 +91,9 @@ extern const RISCVCSR mips_csr_list[];
>   void pmpcfg_csr_write(CPURISCVState *env, uint32_t reg_index,
>                         target_ulong val);
>   target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index);
> +void pmpcfg_csr_write_i128(CPURISCVState *env, uint32_t reg_index,
> +                           Int128 val);
> +Int128 pmpcfg_csr_read_i128(CPURISCVState *env, uint32_t reg_index);
>   
>   void mseccfg_csr_write(CPURISCVState *env, uint64_t val);
>   uint64_t mseccfg_csr_read(CPURISCVState *env);
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index 04df53c234..7ca60bf854 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -564,6 +564,28 @@ void pmpcfg_csr_write(CPURISCVState *env, uint32_t reg_index,
>       }
>   }
>   
> +void pmpcfg_csr_write_i128(CPURISCVState *env, uint32_t reg_index,
> +                           Int128 val)
> +{
> +    int i;
> +    uint8_t cfg_val;
> +    int pmpcfg_nums = 2 << riscv_cpu_mxl(env);
> +    bool modified = false;
> +
> +    trace_pmpcfg_csr_write(env->mhartid, reg_index, int128_getlo(val));
> +    trace_pmpcfg_csr_write(env->mhartid, reg_index, int128_gethi(val));
> +
> +    for (i = 0; i < pmpcfg_nums; i++) {
> +        cfg_val = int128_getlo(int128_rshift(val, 8 * i)) & 0xff;
> +        modified |= pmp_write_cfg(env, (reg_index * 4) + i, cfg_val);
> +    }
> +
> +    /* If PMP permission of any addr has been changed, flush TLB pages. */
> +    if (modified) {
> +        pmp_update_rule_nums(env);
> +        tlb_flush(env_cpu(env));
> +    }
> +}
>   
>   /*
>    * Handle a read from a pmpcfg CSR
> @@ -584,6 +606,22 @@ target_ulong pmpcfg_csr_read(CPURISCVState *env, uint32_t reg_index)
>       return cfg_val;
>   }
>   
> +Int128 pmpcfg_csr_read_i128(CPURISCVState *env, uint32_t reg_index)
> +{
> +    int i;
> +    Int128 cfg_val = int128_zero();
> +    target_ulong val = 0;
> +    int pmpcfg_nums = 2 << riscv_cpu_mxl(env);
> +
> +    for (i = 0; i < pmpcfg_nums; i++) {
> +        val = pmp_read_cfg(env, (reg_index * 4) + i);
> +        cfg_val = int128_or(cfg_val, int128_lshift(int128_make64(val), i * 8));
> +    }
> +    trace_pmpcfg_csr_read(env->mhartid, reg_index, int128_getlo(cfg_val));
> +    trace_pmpcfg_csr_read(env->mhartid, reg_index, int128_gethi(cfg_val));
> +
> +    return cfg_val;
> +}
>   
>   /*
>    * Handle a write to a pmpaddr CSR


