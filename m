Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC67606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 13:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yo1cgBVF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hM3Y1LDV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbdtU-0004O7-1z; Thu, 10 Dec 2026 08:09:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbdtC-0004MN-Gh
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 08:08:56 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbdt8-0008OA-1A
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 08:08:50 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA9I1MT008979
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 13:08:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UHqdwHnaj/m015vc3V+wmTACN5TYzyxS84PAzSD7WyQ=; b=Yo1cgBVFAwdLbFL0
 /eLccLPbd5qOHBkrnDJx5qDAFVoMZh3tuHP8T3FT003CbeKR1YwVB6FbancOdGKy
 wVhokxGM/hVvw0DNwjPWxejvaJAL0sF3H9lPR1TPC5on/4U2lDc0aNzvzWCciKtk
 YODb2KtJ+Ea3VpwUrGdcA7bf7wufMwU1gvsGBRtJVpxrPXx0KFJxRKNvRrhfbGg0
 pvpnwIiQvxFkgJ3ALO4WMrwxpn8kMjLQu2KDUM3RcEUDI6ja4VKyaUsLX1fqcYqQ
 Rss8dVgANkgctEX8cnUSuB7qnVeTsePKmJtwGY8aYlD5AgJBvkvUSdhwdAKlG25U
 kgdUkQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03pf9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 13:08:41 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921286add9fso12049286d6.3
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 05:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796908121; x=1797512921; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UHqdwHnaj/m015vc3V+wmTACN5TYzyxS84PAzSD7WyQ=;
 b=hM3Y1LDV1rkP6h8Tq4LWpGlAGLSkkL5tgxGUfmM39BpeaKy4tPbnpg6+7iU0o2lwce
 b/LrpUehAmXSyLxiVxQijJQHBLBlSKwZns0yw+KFArv/TnUSuasMmmKatjW7Rt4ZN0cE
 0Nv7WXxvfa8YTDhnuzqbtpWXQL0iynafh0dl+f3kOh3jqK37dXDEdSApEbt8AtIqDpak
 Th7vUQ2L9nFKayu8Q7iSQHeATzmi30UBjPKsUHzGV9/yjTmMniIYWMSag697LO78f5wY
 jMk7t/QnCTncLtiSfUkriaJ5GV4OQYNQWeFcezFDS8zliaMGiNDy1DAIa1pB8yZ4yvQQ
 5kLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908121; x=1797512921;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UHqdwHnaj/m015vc3V+wmTACN5TYzyxS84PAzSD7WyQ=;
 b=dbBtI+HbS6s51XjyZo9f4MCl8m9TxQKNlD4TPq8a1rHO9HKtwqTY6eMdXs+wMstWgl
 cbPqrpiVirKvJ41Uk4vNwNXeTVRDXv2Hcn5ZIyymfz4QrrLFNe/rji8M7WOPp+ld3D0n
 GjH7gYbjq78VSmnZA48wjK6VXotPJcklclYembq2GmxN7k+52dLta368MAm1/+V7a40s
 yphw7SeLCv4QTDMBVuvGMDN1hJAftr37xnltO97KSBTSSM3twhYwEEV3SFsEXmfiW2wG
 UAegHMEcENvX/OGTvvoPO89Dhy8xjsSAmdqGiYyAaU6rL/SMSPdPQGqljQLEHdm1lthX
 nqDA==
X-Forwarded-Encrypted: i=1;
 AL+hErEpm38+8P1dUn2cfpJmmT/TYwh4rcsUCmSATPLVcO5NIxj1nSw5zaoDF2ku/KNc188ax6BMWcMYWj+6@nongnu.org
X-Gm-Message-State: AB4q+uGMPV6uIvQkMsVSdUuTDhLEjCNVTylTJma4TPq3aBl5LfKLspAL
 +7ee2cqxInKzhzHbaVqSyVbzMBZJCuvZEml6q/iwXCSLAmwHsOJP6HfuGijWzswPJnhKKChCRzr
 ce3QUzBwI2h6jcpnaRKesIs5mFSAB1aFSb9CvBdo7fF2uVRtg0e/dqUhhqg==
X-Gm-Gg: AZFdTZepQfC0A9BO/C9v7nSzTrZDhZsrt8YAhirKLsiXkLDxXBlUk3AuMiS6aUoOvEz
 FL+ILO+aoyAZ4gLq/mWeu6drLZBiAXhazK+QkD+4ytR7r2jUy3bIZV41VT1rPT2dvfJ1zQhHkt/
 H/dssQASjrUR9Cuc+5BT9cZofosoanpUgXehSYYCdPWWcuE6VFycg9OoFJUKEDC9zvgPOcg21NN
 IyFTZm360M/p7tJkv8XzkKLgIqM0rKlzy3tEKnG246LFl1xk+H93qKWOMg3aboRZ+ikvOozEdne
 1CBEFVxSXB6rU18JM8da167ygNrLOmcHsDf+2xtmXdYuOsSe24CKHWTAP5MCJzJaVNg52F6twkp
 VlzPEz11dRqPxByNS69FFOE03VSO6tUUAu+2Rt2dQL5O7bVXu9x+K6A+u/OSHnskIFYxTLsYXw4
 rf+Tsba+uIJg==
X-Received: by 2002:ad4:5748:0:b0:921:2a7d:8bfe with SMTP id
 6a1803df08f44-923c370f258mr90022746d6.41.1796908116880; 
 Thu, 10 Dec 2026 05:08:36 -0800 (PST)
X-Received: by 2002:ad4:5748:0:b0:921:2a7d:8bfe with SMTP id
 6a1803df08f44-923c370f258mr90017166d6.41.1796908111508; 
 Thu, 10 Dec 2026 05:08:31 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c313fd54sm40896696d6.16.2026.12.10.05.08.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 05:08:30 -0800 (PST)
Message-ID: <1caee0cb-44e4-423f-ad79-0a93b998d8e0@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:08:26 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/20] target/riscv: Add packed SIMD extension state
To: Molly Chen <xiaoou@iscas.ac.cn>, palmer@dabbelt.com,
 alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu.zevorn@gmail.com,
 Chao Liu <chao.liu@processmission.com>
Cc: nutty.liu@hotmail.com, max.chou@sifive.com, qemu-riscv@nongnu.org,
 qemu-devel@nongnu.org, Yin Zhang <zhangyin2018@iscas.ac.cn>,
 Dajun Huang <djhuang_1@std.uestc.edu.cn>,
 Zhiyuan Yang <zhiyuan.plct@isrc.iscas.ac.cn>
References: <20261119074345.866125-1-xiaoou@iscas.ac.cn>
 <20261119074345.866125-2-xiaoou@iscas.ac.cn>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261119074345.866125-2-xiaoou@iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5U8VeQ8Cm53QZtf9gJxZV2OpK8wjmF8I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX3dCy4KQdnhnd
 MJ4NhJFD7tM8Te2A8DSRZ6baFc66qv5J7vaoHs582RO3aW2aa8f6cacCI1OXRF89fUSr55+Labb
 73LojGaej0lnjm9OP6ZJK0GF/ug4DPoOE9hU1qu3l84KBtwYn27a8FlJn4IhyMCiFsBU8dbZhm9
 BrmrNdXOTQVb2qAAB1rg11pjDOPBFnB64E/OcQ2Q4ehEBdjFcHnafDTtEtGXESw6D2YX4AFS3Eq
 JYzfrlBcQeL7qTIAtOzqhWMYphVxqHQvKwUkQ1306jrC0ogLkPUAlLhLRlgrvgsQeiAK9FMY4wX
 8kVkOZCj9BGCZPhmBLxe3fmo1nV7+r0DvYL+mY5vkf6KB/H4FSLXCD4aNCdKhTk0fqhWpzGFSwS
 O2e+U2OtU5qllNtpanT1jxeXYNcnYohQCz6xBku0PN3sP1VV7VquYeX2Xlx+noIqc8vpIZL9Av5
 ctL3If042k31lkgkssg==
X-Proofpoint-ORIG-GUID: 5U8VeQ8Cm53QZtf9gJxZV2OpK8wjmF8I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX+LdWLPVDYPVH
 ba6a0ByOdialh0WbwfACx38xjN3HJbUMCIeFfyI8BU8A7yec9sTa2wbWhBuBlJ9hJ/ott6+5Mdi
 Mm9F9wjGu3AQf5TAYySVgCehuL9r48o=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1aa459 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=69EAbJreAAAA:8 a=FRSEYCzRAAAA:8 a=7jgliO8v8EYaAt1IDBYA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100052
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

Hi,

I know I gave a r-b already but I think we can tweak something down there:

On 11/19/2026 4:43 AM, Molly Chen wrote:
> Model vxsat with separate Vector/Zve and P-only control paths.  When
> Zve* is present, vxsat follows mstatus.VS/vsstatus.VS; when P is
> implemented without Zve*, stateen0.VXSAT controls access instead.
> 
> Record the P-only stateen result in TB flags so cached translations
> preserve both instruction legality and the illegal-vs-virtual exception
> class.
> 
> Co-authored-by: Yin Zhang <zhangyin2018@iscas.ac.cn>
> Co-authored-by: Dajun Huang <djhuang_1@std.uestc.edu.cn>
> Co-authored-by: Zhiyuan Yang <zhiyuan.plct@isrc.iscas.ac.cn>
> 
> Signed-off-by: Molly Chen <xiaoou@iscas.ac.cn>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> Reviewed-by: Chao Liu <chao.liu@processmission.com>
> ---
>   target/riscv/cpu.c         |  5 ++--
>   target/riscv/cpu.h         |  8 +++++++
>   target/riscv/cpu_bits.h    |  2 ++
>   target/riscv/machine.c     | 19 +++++++++++++++
>   target/riscv/tcg/csr.c     | 39 +++++++++++++++++++++++++++++--
>   target/riscv/tcg/tcg-cpu.c | 48 ++++++++++++++++++++++++++++++++++++++
>   6 files changed, 117 insertions(+), 4 deletions(-)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce4..755e1dd19b 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -50,7 +50,7 @@
>   /* RISC-V CPU definitions */
>   static const char riscv_single_letter_exts[] = "IEMAFDQCBPVH";
>   const uint32_t misa_bits[] = {RVI, RVE, RVM, RVA, RVF, RVD, RVV,
> -                              RVC, RVS, RVU, RVH, RVG, RVB, 0};
> +                              RVC, RVS, RVU, RVH, RVG, RVB, RVP, 0};
>   #define RISCV_CPU_MVENDORID 0
>   #define RISCV_CPU_MIMPID 0
>   /*
> @@ -1621,7 +1621,8 @@ static const MISAExtInfo misa_ext_info_arr[] = {
>       MISA_EXT_INFO(RVH, "h", "Hypervisor"),
>       MISA_EXT_INFO(RVV, "v", "Vector operations"),
>       MISA_EXT_INFO(RVG, "g", "General purpose (IMAFD_Zicsr_Zifencei)"),
> -    MISA_EXT_INFO(RVB, "b", "Bit manipulation (Zba_Zbb_Zbs)")
> +    MISA_EXT_INFO(RVB, "b", "Bit manipulation (Zba_Zbb_Zbs)"),
> +    MISA_EXT_INFO(RVP, "x-p", "Packed-SIMD instructions")
>   };
>   
>   static void riscv_cpu_validate_misa_mxl(RISCVCPUClass *mcc)
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index 49a1186bdb..a5f42d2066 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -70,6 +70,7 @@ typedef struct CPUArchState CPURISCVState;
>   #define RVG RV('G')
>   #define RVB RV('B')
>   #define RVX RV('X')
> +#define RVP RV('P')
>   
>   extern const uint32_t misa_bits[];
>   const char *riscv_get_misa_ext_name(uint32_t bit);
> @@ -783,6 +784,13 @@ FIELD(EXT_TB_FLAGS, ALTFMT, 32, 1)
>   FIELD(EXT_TB_FLAGS, BIG_ENDIAN, 33, 1)
>   /* sdext single-step needs a TB flag to build 1-insn TBs */
>   FIELD(EXT_TB_FLAGS, SDEXT_STEP, 34, 1)
> +FIELD(EXT_TB_FLAGS, P_VXSAT_EXCP, 35, 2)
> +
> +enum {
> +    P_VXSAT_EXCP_NONE,
> +    P_VXSAT_EXCP_ILLEGAL,
> +    P_VXSAT_EXCP_VIRTUAL,
> +};
>   
>   #ifdef TARGET_RISCV32
>   #define riscv_cpu_mxl(env)  ((void)(env), MXL_RV32)
> diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
> index 3579789a1f..79b9a08f7a 100644
> --- a/target/riscv/cpu_bits.h
> +++ b/target/riscv/cpu_bits.h
> @@ -355,6 +355,8 @@
>   #define SMSTATEEN0_CS       (1ULL << 0)
>   #define SMSTATEEN0_FCSR     (1ULL << 1)
>   #define SMSTATEEN0_JVT      (1ULL << 2)
> +/* Packed-SIMD draft: enable access to vxsat when misa.V = 0. */
> +#define SMSTATEEN0_VXSAT    (1ULL << 3)
>   #define SMSTATEEN0_CTR      (1ULL << 54)
>   #define SMSTATEEN0_P1P13    (1ULL << 56)
>   #define SMSTATEEN0_HSCONTXT (1ULL << 57)
> diff --git a/target/riscv/machine.c b/target/riscv/machine.c
> index 0de06e9588..020df9b8b1 100644
> --- a/target/riscv/machine.c
> +++ b/target/riscv/machine.c
> @@ -160,6 +160,24 @@ static const VMStateDescription vmstate_vector = {
>       }
>   };
>   
> +static bool p_vxsat_needed(void *opaque)
> +{
> +    RISCVCPU *cpu = opaque;
> +
> +    return riscv_has_ext(&cpu->env, RVP) && !cpu->cfg.ext_zve32x;
> +}
> +
> +static const VMStateDescription vmstate_p_vxsat = {
> +    .name = "cpu/p-vxsat",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .needed = p_vxsat_needed,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_UINT8(env.vxsat, RISCVCPU),
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
>   static bool pointermasking_needed(void *opaque)
>   {
>       return false;
> @@ -638,6 +656,7 @@ const VMStateDescription vmstate_riscv_cpu = {
>           &vmstate_pmp,
>           &vmstate_hyper,
>           &vmstate_vector,
> +        &vmstate_p_vxsat,
>           &vmstate_pointermasking,
>           &vmstate_rv128,
>   #ifdef CONFIG_KVM
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..68c0b6112e 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -109,6 +109,24 @@ static RISCVException vs(CPURISCVState *env, int csrno)
>       return RISCV_EXCP_ILLEGAL_INST;
>   }
>   
> +/* vxsat is also architectural state when P is implemented without Zve*. */
> +static RISCVException vxsat(CPURISCVState *env, int csrno)
> +{
> +    if (riscv_cpu_cfg(env)->ext_zve32x) {
> +        return vs(env, csrno);
> +    }
> +
> +    if (riscv_has_ext(env, RVP)) {
> +#if !defined(CONFIG_USER_ONLY)
> +        return smstateen_acc_ok(env, 0, SMSTATEEN0_VXSAT);
> +#else
> +        return RISCV_EXCP_NONE;
> +#endif
> +    }
> +
> +    return RISCV_EXCP_ILLEGAL_INST;
> +}
> +
>   static RISCVException ctr(CPURISCVState *env, int csrno)
>   {
>       if ((csrno >= CSR_CYCLE && csrno <= CSR_INSTRET) ||
> @@ -1016,7 +1034,12 @@ static RISCVException write_vxsat(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
>   #if !defined(CONFIG_USER_ONLY)
> -    env->mstatus |= MSTATUS_VS;
> +    if (riscv_cpu_cfg(env)->ext_zve32x) {
> +        env->mstatus |= MSTATUS_VS;
> +        if (env->virt_enabled) {
> +            env->mstatus_hs |= MSTATUS_VS;
> +        }
> +    }
>   #endif
>       env->vxsat = val & BIT(0);
>       return RISCV_EXCP_NONE;
> @@ -3711,6 +3734,10 @@ static RISCVException write_mstateen0(CPURISCVState *env, int csrno,
>                                         target_ulong new_val, uintptr_t ra)
>   {
>       uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
> +
> +    if (riscv_has_ext(env, RVP) && !riscv_cpu_cfg(env)->ext_zve32x) {
> +        wr_mask |= SMSTATEEN0_VXSAT;
> +    }
>       if (!riscv_has_ext(env, RVF)) {
>           wr_mask |= SMSTATEEN0_FCSR;
>       }
> @@ -3834,6 +3861,10 @@ static RISCVException write_hstateen0(CPURISCVState *env, int csrno,
>   {
>       uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
>   
> +    if (riscv_has_ext(env, RVP) && !riscv_cpu_cfg(env)->ext_zve32x) {
> +        wr_mask |= SMSTATEEN0_VXSAT;
> +    }
> +
>       if (!riscv_has_ext(env, RVF)) {
>           wr_mask |= SMSTATEEN0_FCSR;
>       }
> @@ -3963,6 +3994,10 @@ static RISCVException write_sstateen0(CPURISCVState *env, int csrno,
>   {
>       uint64_t wr_mask = 0;
>   
> +    if (riscv_has_ext(env, RVP) && !riscv_cpu_cfg(env)->ext_zve32x) {
> +        wr_mask |= SMSTATEEN0_VXSAT;
> +    }
> +
>       if (!riscv_has_ext(env, RVF)) {
>           wr_mask |= SMSTATEEN0_FCSR;
>       }
> @@ -6155,7 +6190,7 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
>       [CSR_FCSR]     = { "fcsr",     fs,     read_fcsr,    write_fcsr   },
>       /* Vector CSRs */
>       [CSR_VSTART]   = { "vstart",   vs,     read_vstart,  write_vstart },
> -    [CSR_VXSAT]    = { "vxsat",    vs,     read_vxsat,   write_vxsat  },
> +    [CSR_VXSAT]    = { "vxsat",    vxsat,  read_vxsat,   write_vxsat  },
>       [CSR_VXRM]     = { "vxrm",     vs,     read_vxrm,    write_vxrm   },
>       [CSR_VCSR]     = { "vcsr",     vs,     read_vcsr,    write_vcsr   },
>       [CSR_VL]       = { "vl",       vs,     read_vl                    },
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524..3b3cb52c84 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -159,6 +159,8 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>       fs = EXT_STATUS_DIRTY;
>       vs = EXT_STATUS_DIRTY;
>   #else
> +    RISCVException p_vxsat_excp;
> +
>       flags = FIELD_DP32(flags, TB_FLAGS, PRIV, env->priv);
>   
>       flags |= riscv_env_mmu_index(env, 0);
> @@ -181,6 +183,23 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
>                ? EXT_STATUS_DIRTY : EXT_STATUS_DISABLED;
>       }
>   
> +    /*
> +     * Without Zve*, all P instructions in the OP-32 and OP-IMM-32
> +     * spaces are controlled by stateen0.VXSAT.  Preserve the exception
> +     * class in the TB flags so translated code can distinguish an illegal
> +     * instruction from a virtual-instruction exception.
> +     */
> +    p_vxsat_excp = smstateen_acc_ok(env, 0, SMSTATEEN0_VXSAT);

^ this smstateen_acc_ok() call is being executed all the time, even if we don't
have RVP.  I sugeest folding it inside the "if" below to avoid adding stuff
we might not need in get_tb_cpu_state(), which is a hot path.


You can keep my r-b after doing this change.  Thanks,
Daniel

> +    if (riscv_has_ext(env, RVP) && !riscv_cpu_cfg(env)->ext_zve32x) {
> +        if (p_vxsat_excp == RISCV_EXCP_VIRT_INSTRUCTION_FAULT) {
> +            ext_flags = FIELD_DP64(ext_flags, EXT_TB_FLAGS, P_VXSAT_EXCP,
> +                                   P_VXSAT_EXCP_VIRTUAL);
> +        } else if (p_vxsat_excp != RISCV_EXCP_NONE) {
> +            ext_flags = FIELD_DP64(ext_flags, EXT_TB_FLAGS, P_VXSAT_EXCP,
> +                                   P_VXSAT_EXCP_ILLEGAL);
> +        }
> +    }
> +
>       if ((cpu->cfg.debug || cpu->cfg.ext_sdtrig)
>           && !icount_enabled()) {
>           flags = FIELD_DP32(flags, TB_FLAGS, ITRIGGER, env->itrigger_enabled);
> @@ -559,6 +578,28 @@ static void riscv_cpu_validate_b(RISCVCPU *cpu)
>       }
>   }
>   
> +static void riscv_cpu_validate_p(RISCVCPU *cpu, Error **errp)
> +{
> +    CPURISCVState *env = &cpu->env;
> +
> +    if (!riscv_has_ext(env, RVP)) {
> +        return;
> +    }
> +
> +    if (riscv_cpu_mxl(env) != MXL_RV32 &&
> +        riscv_cpu_mxl(env) != MXL_RV64) {
> +        error_setg(errp, "P extension requires RV32 or RV64");
> +        return;
> +    }
> +
> +    if (!(cpu->cfg.ext_zmmul && cpu->cfg.ext_zba && cpu->cfg.ext_zbb &&
> +          cpu->cfg.ext_zbkb)) {
> +        error_setg(errp, "P extension requires zmmul, zba, zbb and zbkb "
> +                         "extensions");
> +        return;
> +    }
> +}
> +
>   /*
>    * Check consistency between chosen extensions while setting
>    * cpu->cfg accordingly.
> @@ -641,6 +682,12 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
>           return;
>       }
>   
> +    riscv_cpu_validate_p(cpu, &local_err);
> +    if (local_err != NULL) {
> +        error_propagate(errp, local_err);
> +        return;
> +    }
> +
>       riscv_cpu_validate_v(env, &cpu->cfg, &local_err);
>       if (local_err != NULL) {
>           error_propagate(errp, local_err);
> @@ -1455,6 +1502,7 @@ static const RISCVCPUMisaExtConfig misa_ext_cfgs[] = {
>       MISA_CFG(RVV, false),
>       MISA_CFG(RVG, false),
>       MISA_CFG(RVB, false),
> +    MISA_CFG(RVP, false),
>   };
>   
>   /*


