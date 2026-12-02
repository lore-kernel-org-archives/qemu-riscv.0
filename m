Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80406606A322
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 21:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dT4tnrro
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYs71-0001xE-S9; Wed, 02 Dec 2026 16:43:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYs6z-0001wL-8m
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:43:37 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYs6w-000401-DY
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 16:43:36 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so6607206b3a.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 13:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796247812; x=1796852612; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ShcPgaD6nEyu3adKU+7AMZmSm2V59pqnCZtU2jv+LBw=;
 b=dT4tnrromM5Dz/JnGFjuN9GwdFkXHYj6gP26UoOd+DM+2ChUnojFHtCYQD8WkMDTqR
 IOanb+7ItSiq2g3DHYwGbjOqy+P/TlmlrQPHXO84gEiwTvCGerVUtunebXK7oEFUoCfI
 He7/Hkge4DhVSxQMzDqiYPqeQC4J8qSurHhOOeZKVUXQDUx1JTINkH36xj9/5s+rljxV
 NxOxy2QOEz4X1MDRRGmk09zUiGKddU8t7tooxNG0cOyJMhG/r/xv5BaS5WF6/nTzzydc
 zqi7WkkdI9t9WGVj0z4nrBEVJ6FsQOfRfQ/vIsDWAxTUo/ie9K9XYbQ7jgMNa4VDpIG9
 a0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247812; x=1796852612;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ShcPgaD6nEyu3adKU+7AMZmSm2V59pqnCZtU2jv+LBw=;
 b=e5UbNuD4MbhdSquHxzsm8DH+Y7JO2U3TyjQO6HTOtZ/QdACa8h5E15PPHApanQdbS5
 AH5Lltx/co0z2PPyVjCVBgZyvMMSw4B2QGt58Rkro9zAGV3thDMisrCBPrvpp97+agbs
 OmY0pYMUPv6vFOqxLdFwOFiFZFt/bu4jdmmXUATguF5xrBru7ymIqpiYmd1Ij0htVnmj
 MDyP4f5E7BfKwDY3GHo/aqU78O2IFbILv79UybStwEUwm+CUzBbVP3xlcbQKpmo837oM
 UcYu1Hnd1DFZH0wXingdikPHsVFSsYGHjrahtOnW52O1cyscZhBOh1ZCghUjio7GvJ5a
 KlJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGFYRO/Lg7enS3waIBvLuILuD6pMXNdH0FPmM1FmLEbgiU41Hr/4eiveTd2G4FB8MNPI+qc8aUYMxao@nongnu.org
X-Gm-Message-State: APuU4Z9WfMvuGDO3ZYT7hMAPTrHt2YUlYQE2l7cGcTfv99De2859JLVr
 tZ4bell4MwEYhwx1FkfT6HWuwy9AXSXq1Ze/6n83umlAeaRwQXvoRHM1RTij5ysvcx0=
X-Gm-Gg: AZFdTZc52AaiwyIkBcriZq/DzDfV+SlNwIRhbLxdv2A03f+ZnSvKknO7vAm+kAlAkOM
 KTgo+rjZZzXNqhGOw1TAyHlX/9NQd9beaKlLOE4T4t3V8sXISJWRqmHzxJT3VS1BeQsZdmc7E1L
 E2S5tdM2KFNgrua9QONy/dQyxwT70QvhlHMU1Gra+DNe+MGR82nT6R1hdqtpq835VRspfzni3J5
 ymKjtF7IlnjOJ4Loq03bm6JWNsJb54V/HvUceZGLYQbPl8fVly3VRX53UK7XwuI7g+diVlOVSKS
 NUueURj+sanxNidDaqg1sQg+TAvxBe7Hh7sLs+td0vAoarJAwHvc8HjOp6p61WGUDplqDv49MBk
 behbJppJxJHrSh1g1YXZkwd+s7Dybi/lAKT5wJAK1YFq3GvALzEuri6GINQAYUxIWu7KRepJDtX
 EeFXUG3F2kZsqn07mQyx2Mqy1GdcuGiEjJmvSkwrez3+mHOLmpDw2IAV9UIMQ1/g70uYJ2557Pb
 sieBIIxfNIIy/uCcslD/u/Udoikq+oIM7O4kX3h055nhSBDf5tKoMSe9eoQfzkTWqGXmS3eHyiw
 3iOtot164oeqpb9EiQL2ejSAB86bSVLN8VydcuUufsL03YJsUyAbA/z5MkAh4j7wMi/UkAk=
X-Received: by 2002:a05:6a00:1707:b0:8a0:4807:456b with SMTP id
 d2e1a72fcca58-8c87ca52038mr36374209b3a.37.1796247812283; 
 Wed, 02 Dec 2026 13:43:32 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87334890csm22704124b3a.33.2026.12.02.13.43.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:43:31 -0800 (PST)
Message-ID: <17a5ac94-7311-4d11-95b9-524ebb34c0a4@linaro.org>
Date: Wed, 2 Dec 2026 13:43:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] fpu: promote force_soft_fma to force_soft_float
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-6-alex.bennee@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201113005.394788-6-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:30, Alex Bennée wrote:
> Rather than only tweaking fma allow any hardfloat test failure in init
> to force back the softfloat path. This is going to be used for
> testing.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>   include/fpu/softfloat.h |  6 ++++++
>   fpu/softfloat.c         | 18 +++++-------------
>   2 files changed, 11 insertions(+), 13 deletions(-)

Why should a libc's broken fma disable the use of hardware addition?

Nack to that.

I'm open to a function, void force_soft_float_for_testing(void), which 
sets both force_soft_fma and a new force_soft_float variable to true.


r~

