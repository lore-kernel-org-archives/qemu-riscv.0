Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3524606A31F
	for <qemu-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 18:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EHVctVvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNHOQh6h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZuyl-0000L4-Ej; Sat, 05 Dec 2026 13:59:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xZuyc-0000Jt-FM
 for qemu-riscv@nongnu.org; Sat, 05 Dec 2026 13:59:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xZuya-0000RY-9A
 for qemu-riscv@nongnu.org; Sat, 05 Dec 2026 13:59:18 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5Gmoev2654250
 for <qemu-riscv@nongnu.org>; Sat, 5 Dec 2026 18:59:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GCAor9xeHKacsvdrVGihYFPf9rcKlMUZgjKEUofW/Nw=; b=EHVctVvGcCFWGiVQ
 6pwt5NJfPj6FBFNrOH4o/hBiFPg6roGCOOaEFHmap6jreEvtjVil/Fo7CF2ZnnC/
 SSyQXACet+h75oDmtXQtRXpNUIQTau3dltlCn58Uml4MHdfwKgf5Xdhck8CotvMv
 gL5qp+ywdABS+46oHWESFQ6Nn7tanEL6hxF7KxGEzV8Iz5KewPq9XQEkjt5Z8FJ6
 SBiLYCXqqa9J8d3cKvZ8TEbdSBR3QCqj9pO2ifOvubROSv1SWnk7W9W8xcrNIZBS
 y6CP+Bi66nppiODoynO1KtoFbwlIEyDcc3TfYGYyTWmzOetEB51hSqf+xS8KtEoO
 I/LUJw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4sv4w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Sat, 05 Dec 2026 18:59:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b574438300so2359273a91.3
 for <qemu-riscv@nongnu.org>; Sat, 05 Dec 2026 10:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796497151; x=1797101951; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GCAor9xeHKacsvdrVGihYFPf9rcKlMUZgjKEUofW/Nw=;
 b=KNHOQh6hF9YQQ8bh/Lsucx+Ii5bMWF4TogKfMWM2wvncwrN+5BcGMqjkHWax0Okkfy
 ijl1US1Qby+zKeM9slZKVuVIuXTyieys87Sa4EpHpFEKhxTochhLLBlZ/ZR+INs7wFXx
 pIpXTNgrkchqDa9OgPYxTnqb3ifv3bu7jCGVWZxwKXkXm2l+K9zInSZy/hJ/mGog6tXr
 CrnO7CsPwHpaM3KKvoASqxv2mPtGFOoCvpTH8bN7D+wJlhlFi/bja2DCBrc84qyy8A9u
 2T8Vhx2IFP1rb155KiNJmj7LDg4zbTa337w9IOx7djRHIO6gyqgqirvNHEBQ3SF6i/Y+
 RB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796497151; x=1797101951;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GCAor9xeHKacsvdrVGihYFPf9rcKlMUZgjKEUofW/Nw=;
 b=bp/5/2SYPC66ctnu2LUdA+U98vC7l6hUiOXNz+4HpjtgzED5jYo0HhMtkKwE4vYbAU
 vxW9xSYNwnlftUFKaBC0/Fty7OibMYy3RYRl5+HM8eYbeCcNVEYw8w0c0XqrkuQSegP/
 /Q/YaECiMQwePk4WdwtbL8+v48Z8b0M1n8qq9+V1/WwggjHZ4N5q9dEfk6tCZiMQNgdx
 GyzvM2XKyZ1swigianx4Re0ppEnLSfcKh5vBerXz2LFlMCjYKrfyQQLc9URwcXlm92xR
 aY4bFJZb+KhVkBLuBlnpKcJ13G7l0h47tuslEuaxZPTbU9FsnQuWWA0NVvshqtwUbCP+
 iEfg==
X-Gm-Message-State: AB4q+uGl++j7duBUCCHM9z11TG4PGkK2w5y7cLeMy6Co/81SeFN3ND5M
 HKSgzDJzTjwSc39N0hClUevr92hDmdhQ0s3sCGwYAJe+ZXfyT+c22zJkKvbt5KpKcVi4iKG8iIV
 AtY1H0Y3DbpVGi3Lbp0WbTZV8uaDQzKfrPJg0y2IZyeW2OYQkgfNdrQsGAg==
X-Gm-Gg: AZFdTZc3MtW2XiJPUAbMSrpdUifZARD0PcjBbYg7t0mNHiK1U4rh+Cw/FHcxeDHT6ej
 rv7NfQAAFV3x+xDPeZHw0kyEQ42PD3dT0NIf74n/Alo4qUY1NHNRaMUvSYTcu4RHCnXMVny5r+o
 U9dOpGWF+Lkgxh3sHU/1uebHC0xJ7yfItcl9Fw20fj4n0Yz0Eoj5yiOgyKcWH+x9BTZaSFj9PFf
 HWoPbC/mTHwAeZhjyr/sp1nDNHSezwPZ6Yd+nKp0XrJ2A5P8OVnXIMgx/6yb4cMsoq9acUgFUdP
 yoDiPvnJH+CcZp7L0o8rgJO5sFZWWbb+c0RC2CTBgpBCv5Y1NC1ZNy2JAWVq30pexJK+LezugGb
 t84nCwZTfvxbAJtqvM121uJgSxgpfw/Y5LxHsR/cxZC4UuDOCYsZVDvGGELbYYYU5q3bWTO/ddm
 SotNnDJtbVki5GUbhv6M9EE7QcUYCv
X-Received: by 2002:a17:90b:5887:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b5e06a6a40mr5181194a91.65.1796497150972; 
 Sat, 05 Dec 2026 10:59:10 -0800 (PST)
X-Received: by 2002:a17:90b:5887:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b5e06a6a40mr5181178a91.65.1796497150361; 
 Sat, 05 Dec 2026 10:59:10 -0800 (PST)
Received: from [192.168.1.169] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8df5518198fsm1727667b3a.28.2026.12.05.10.59.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 10:59:09 -0800 (PST)
Message-ID: <cd334e28-89c3-418b-ac0e-b2981325edd7@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 11:59:09 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: tests/tcg/riscv local failures
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 QEMU <qemu-devel@nongnu.org>
Cc: "open list:RISC-V TCG target" <qemu-riscv@nongnu.org>,
 Alistair Francis <alistair.francis@wdc.com>
References: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
 <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ttI7vjdj6cVjLFttQSL6TDCDKVV2dJii
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX4aOfcpHxMPDE
 HvMqZ2b+TaNdN9Sjk7OsMQE5c+neAhPwNMWCcQ6OcG4Wp5Yay3jEc2R+kzu23QvtnlDVL14tmAu
 A1808eEqw1nIK2n3WWtWN7QCSNLfPUE=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b145eff cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=iiiD6eqJcb2vL5-PrWgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: ttI7vjdj6cVjLFttQSL6TDCDKVV2dJii
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX2VnAzEu0urTe
 wkmokcffCNLcJhN2o7Srjn98w46YeRVLEvhKB6EeMylnQL/UMURkP0V1OgxFhzzWSMXKriCO/MQ
 NVhQy5ClzOnuruU8WiMA7PryVno4xlJNEAKCLWg9lqypOYxVcTPk941AmLgJPyxMYaND//heCCf
 +PiPX3WZOwD5xzGAF3j2rrZxDlk7JGkR88vkQjEgKFOd0hFE5JijRbsVbLtue+A6sGVgX8Ftpkq
 KHhDudJK0svvRb0knvdFwCNf6b4R27egBOUSpyDitLSHMMKH6rbQou4kcKAz0ti78z4ZBOV8BF9
 lkazgl8W/X5FMawSGyGDm7K+8iruqejJzV7DLl9gN/1KC0RgV3LoOAcNVpMSDs0R6Sp6mrLvYSP
 wGd7m8akmPAl5B6+nEsldqnG6zckgg2eUYotHqWKmSIEJtKSNw9smpnvlhzzuvgVXmIF7rW566v
 OeUoDfBDRjk8CiLMrbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 3:29 AM, Daniel Henrique Barboza wrote:
> Hi Richard!
> 
> On 12/4/2026 10:16 PM, Richard Henderson wrote:
>> These are
>>
>> https://gitlab.com/qemu-project/qemu/-/work_items/4473
>> https://gitlab.com/qemu-project/qemu/-/work_items/4474
>>
>> which have not been failing in CI but do fail locally using the host cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)
>>
>>> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-aes                                               FAIL             0.27s   killed by signal 4 SIGILL
>>> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-fcvtmod                                           FAIL             0.25s   killed by signal 4 SIGILL
> 
> I don't see them happening in my env.  Both work with the following cross-gcc:
>

Reproduced by updating our cross container to ubuntu 26.04 (debian 
testing works also), which has the same version than Richard:

--- a/tests/docker/dockerfiles/debian-all-test-cross.docker
+++ b/tests/docker/dockerfiles/debian-all-test-cross.docker
@@ -4,7 +4,7 @@
  #
  # https://gitlab.com/libvirt/libvirt-ci

-FROM docker.io/amd64/debian:13-slim
+FROM docker.io/amd64/ubuntu:26.04

  RUN export DEBIAN_FRONTEND=noninteractive && \
      apt-get update && \
@@ -81,20 +81,6 @@ RUN apt update && \
    libc6-dev-armhf-cross \
    gcc-alpha-linux-gnu \
    libc6.1-dev-alpha-cross \
-  gcc-mips-linux-gnu \
-  libc6-dev-mips-cross \
-  gcc-mips64-linux-gnuabi64 \
-  libc6-dev-mips64-cross \
-  gcc-mips64el-linux-gnuabi64 \
-  libc6-dev-mips64el-cross \
-  gcc-mipsel-linux-gnu \
-  libc6-dev-mipsel-cross \
-  gcc-mipsisa32r6el-linux-gnu \
-  libc6-dev-mipsr6el-cross \
-  gcc-mipsisa64r6-linux-gnuabi64 \
-  libc6-dev-mips64r6-cross \
-  gcc-mipsisa64r6el-linux-gnuabi64 \
-  libc6-dev-mips64r6el-cross \
    gcc-powerpc64le-linux-gnu \
    libc6-dev-ppc64el-cross \
    gcc-riscv64-linux-gnu \

mips toolchains are gone from debian, thus the extra noise. We'll use 
older debian dedicated container when updating the debian-all-test 
container.

> $ riscv64-linux-gnu-gcc --version
> riscv64-linux-gnu-gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
> 
> I checked the files and nothing jumps out as wrong (i.e. opcode changes) that might
> justify the SIGILL.
> 
> My hypothesis here is that the version difference might explain the behavior.  In a
> quick internet search I read that glibc is now targeting RVA23 and the linker might
> be enabling stuff by default (e.g. RVV).  If the binary ends up including vector
> instructions and the test CPU does not include RVV that explains the SIGILL.  RVV
> here is just an example - can be any other RVA23 extension that -cpu rv64 doesn't
> have.
>

That's correct, using -cpu rva23u64 fixes the problem. The issue is 
within the libc, not the test itself.

--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']

  tests += {
    'noexec.c': {},
-  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
+  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
    'test-div.c': {},
    'test-fcvtmod.c': {
      'cflags': ['-march=rv64imafdc'],
-    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
+    'qemu_args': ['-cpu', 'rva23u64'],
    },
    'test-noc.S': {
      'cflags': ['-nostdlib'],

> Can you try changing the tests cpus to 'max' and see if it solves the problem?  If
> that fixes it then if you could change that to '-cpu max' in upstream that would be
> great - it's a matter of time until other host CCs will start failing this way.
> 
> If that doesn't fix the tests then I'm wrong :) and at that point I suggest disabling
> the tests for now.
>

Ideally, we should avoid that. There is always a compile flag that will 
do the trick, or a sign we should update the cpu we use. It's great that 
we can catch and reproduce failures with new toolchains from containers, 
so let's use this to our advantage.

> 
> Cheers,
> Daniel
> 
> 
>>
>> Any chance we can fix or disable these before release?
>>
>>
>> r~
> 
> 

Regards,
Pierrick

