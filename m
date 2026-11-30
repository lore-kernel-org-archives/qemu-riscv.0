Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDC7606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 22:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ygIqApx7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY9rB-00088Q-VM; Mon, 30 Nov 2026 17:28:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY9qm-0007yT-VU
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 17:27:58 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY9qh-0003Bw-H6
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 17:27:56 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso58602445e9.0
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 14:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796077660; x=1796682460; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=prJwV31hygH3KPvd78WtWZeJx1PwtgE6pDV1VRTxWGE=;
 b=ygIqApx7O401YDAzvOUY1DppNrU20yD6vA406zXkOrWQTDoX1bthkNQ60Hux42VvJt
 lpirdaNZEyjMz1UagHkFOSyndQZkfCGvQqccJ0pKVaxH5Hn9MuzU4lNMGHnswKW9mBjg
 +tsNT4K13xuN5zue4H7d4rz8HCZz/hhZKmLXvQtkievlLWKsqZEMRWIwplSm6pa/PfUC
 bhSZrLVPtmkY2D+O79BZpzmmf+tLfYILL0ezaz1jcN0ypU94PrNdeRSwMrMNshNOfRoA
 ephDh8m77MsQ5JplGEU41MsGujcr5Pn/mLnk1qfXBpDhQv+c3UkJDQlQ3TraOBQriNku
 UyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796077660; x=1796682460;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=prJwV31hygH3KPvd78WtWZeJx1PwtgE6pDV1VRTxWGE=;
 b=J7lLrxQwdYPQtigzgIUtHzTe5Zw06tVlS0bUjOjTZzVzXZD1FqKFhATk6beaJkpJg0
 W9+FVp5KuB8WPjE1ciSU3B0GaU2JkzAN1SjrjGJmcBgkCPlE6tpEwk272UGRDxdfxpsM
 s2Xzpbbm/6oOP8zysZtxc6wdWf9N03200cY8Q7r898CMtoRmP3oaojlG6mY3zR5D6AUe
 Ei5Xna7jl6+mfCqwUvC3e3OB4Orc/yoRSMv953Tjrh3TrYOV+8BiRyl927DPScoBi0vF
 dYAOGoYo0ETBGiYJfrXH0mOm10MlBZ5wB0YoCP35FYcz53nrINzmF9ezex0FkNXIOyoC
 HpKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGqTgbEB3Vece8/aHL7UMA9VypmQHybL5jVx4dA4apVtFu8+cKre/QxVfNecy4065TcYFmQauXuxOXk@nongnu.org
X-Gm-Message-State: APuU4Z8EV4DNrdQTx/NDqkenL9DbNBn3EaQNf2tg4VVQyD10Cf2ZF1ia
 wdcKQAJiWk2DlHNhFN72EFcHtqhWDIF6RilcYqr5MX4dkusrTx4Bt5XmtFwhOnQ/Pec=
X-Gm-Gg: AZFdTZcwrqyfNjGXdzlxxczre5CsG3gqateFZLtCT4BJVd44VMtRKOxw7W3WuJ+C7y/
 cBHHjFFGn7E2wHxRNmuksaotyqzUhbeSup2WlOXB9nVVPRCgPm/q9/alrOlWlIrrf71GIs+sNId
 oZ4wVyey5hEp9X3cKndGo+tBXJ/+QhujT8S87JMcc463Y3iiROs6kR4kQrmJL5j9Us4cjF7o8py
 qi23X9Yud3Ny0fkGomzEHmA/i5/nVXEFYMNMjbnmfprLCd+prL/LF/tV3daQMaR+CJWnHyOu4ni
 l4ndCwYG5Hfi7m37BQxgYfe7scQJnUu0cIeJ7Tdvuy3uh+/Rh+/PFV+OqILOiH2a4wmYKImBbzE
 EswAW9GRBBjUNADlsyHQya9Sscb+tX7z1qUxdtjw7OTsSmX5nnvtHWElfQDBd2zhbXynKnKF/4D
 ZCs0Hzv7flaldo2w5DOi0gpYbd1fIoYrEAoONrRHusVRWLO7FKmaYfngoXNTGDn+0+PJFjSM8Of
 IvHeoYY6d/i4h4U96ON3GDpuRjiA5Eb9Mhc3uQyFR4PyvufSvDGLxhKa3j/R2dMbjZ3LvDO+uI7
 VHoL8CPMTZOCBqMIDcMUMgU9GpHi7EZ84dJQfKVcO79f0qalRA==
X-Received: by 2002:a05:600c:8486:b0:4ac:aae6:6401 with SMTP id
 5b1f17b1804b1-4bb8880606fmr705874115e9.12.1796077660616; 
 Mon, 30 Nov 2026 14:27:40 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8849e598sm971520735e9.8.2026.11.30.14.27.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:27:38 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9EA555F8CE;
 Mon, 30 Nov 2026 22:27:36 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,  Daniel P. =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,  Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  qemu-s390x@nongnu.org,  Aleksandar Rikalo
 <arikalo@gmail.com>,  David Hildenbrand <david@kernel.org>,  Laurent
 Vivier <laurent@vivier.eu>,  Song Gao <17746591750@163.com>,  Jiaxun Yang
 <jiaxun.yang@flygoat.com>,  =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@redhat.com>,  Peter Maydell <peter.maydell@linaro.org>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li
 <lixianglai@loongson.cn>,  qemu-riscv@nongnu.org,  qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org,  Brian Cain <brian.cain@oss.qualcomm.com>,  Nicholas
 Piggin <npiggin@gmail.com>,  Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,  Helge Deller
 <deller@gmx.de>,  Weiwei Li <liwei1518@gmail.com>,  Richard Henderson
 <richard.henderson@linaro.org>,  Aurelien Jarno <aurelien@aurel32.net>,
 Chao Liu <chao.liu@processmission.com>,  Palmer Dabbelt
 <palmer@dabbelt.com>,  Stafford Horne <shorne@gmail.com>,  Glenn Miles
 <milesg@linux.ibm.com>,  Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 Bibo Mao <maobibo@loongson.cn>
Subject: Re: [PATCH 0/4] [soft|hard]float: tests and bug fix for #5203
In-Reply-To: <14ce24e1-28f4-4869-ba69-a28e58ceda08@oss.qualcomm.com> (Pierrick
 Bouvier's message of "Mon, 30 Nov 2026 12:36:02 -0800")
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <14ce24e1-28f4-4869-ba69-a28e58ceda08@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 22:27:36 +0000
Message-ID: <871p823qg7.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32b.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:

> Hi Alex,
>
> On 11/30/2026 12:16 PM, Alex Benn=C3=A9e wrote:
>> We had a bug reported that fma fails on some platforms. I can't test
>> the fix but I took the opportunity to extend the TCG test cases to
>> cover a few more of the fma corner cases along with what is hopefully
>> the fix.
>>=20
>
> would that be a 11.2 candidate?

Possibly - it depends if the reporter thinks 4/4 has fixed things. The
tests are OK to wait until the next release. In fact to properly
exercise things we'd want a system mode version (as Windows can't run
*-user) and I realise now the test case will never exercise hardfloat as
the flags are reset for each calculation.

>
> Regards,
> Pierrick

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

