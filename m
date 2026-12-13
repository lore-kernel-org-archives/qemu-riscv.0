Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98FA606A31D
	for <qemu-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 14:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T332VXG6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xckud-0007Ft-EC; Sun, 13 Dec 2026 09:50:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcemX-000496-27
 for qemu-riscv@nongnu.org; Sun, 13 Dec 2026 03:18:09 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcemU-00028Y-CQ
 for qemu-riscv@nongnu.org; Sun, 13 Dec 2026 03:18:08 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so2926531c88.0
 for <qemu-riscv@nongnu.org>; Sun, 13 Dec 2026 00:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797149884; x=1797754684; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Bm/yoYOr22uRO2YLjw8361eMDw7V8vJ+RTRRH54SGHs=;
 b=T332VXG6kQSNiM8wPxgdfLptJPEyNJBw/3VStqB20KDLtzoXHWvMX+/QPzwpEz+WMn
 gYZDEAjHfBIq6j5In1tI6vqKTqj8ymz/v0eruscvJmkR3D6AK0KX+mzNbZzL4V7Gi0Rn
 PMzYF0Mq665x4zl2+u8TLvQm3DbW1g7bhayBTdOqv+BKEnMeW3d+iEQUZugWLPsMe7dd
 TPa3M46TYQ0gQJv15zm7oB4TKKN31Hz9AJCPcc+D8xQHY12sPjyVWEih5Pt0QpULNf3r
 EsB3LcycNxxwM6kCSBN+hiF/DFb7q6Y4oAyD3Gi2YoBCMMCfO15LpV5R3X75Rmukb09K
 GIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797149884; x=1797754684;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Bm/yoYOr22uRO2YLjw8361eMDw7V8vJ+RTRRH54SGHs=;
 b=Azpte3nSuMXbgASszpxOsW9HSIXnxePFwj7grO97wMdmweqomI1ILYb8lQf+Kp0V7W
 ReTAtUGnr5a3MAM2djS3PJBCteBSw1NUrnbfOcVG8eknblZKgfCqYO1T96YBZqTn0keg
 zGylR5nOAAG3PfvqvTacSTkMC9bL71PYR65zfIdEl0q7JNBVFoEbAA7U8dNV7fwNg0wc
 rZTK7SZ/s5J/tJ/3oJ12qXDHadKsewU7+zphACaLq2DS5ftJIhzwmqSuVz5TBrDPDguN
 OU2Gkr7tSX8wZyk7Rt1/RZpXI2yJnG1N8YRCRbZiAJlAM+UdhgOAaQA3u79iq8A4ryBj
 vDXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/XymnzATO+9Z+XlchqR7OAIqBr4d7y0EHc0tPJ1e+dSPNkjsL7K5VfD6fIIbbPd61tIUa5Vf77+gV@nongnu.org
X-Gm-Message-State: APuU4Z/WIc4C65ezB56hOIAQYu7jB4d9xN43/YeJIoQL6H2ycZCyVmOx
 sRQX+gRFTbv0XIwitIdOOt5iJU7ZQx6bZyjLh7FyInV72hzT0I6Cg/uJ
X-Gm-Gg: AZFdTZdqt5YQmjkl3RFclm3rVE/5RasrRKGT8b+jutOxJQfYVcHtj9/Mxp4mVv95jmA
 ee1GWv1HAtuSZF05ULpGQLWoj7pjunBxpBttJ1VX62KTIGD2HKYXkjDIsTc4wjui7XR7OpyOa+y
 LK8bMWKWA0IIqd8ZKywE0NGwrIaTm0x/86PNKrBBswnhML7TDCO/RiuN6rsdQ/hrEWpZ80Xvkwo
 HDCUBUNCyTrQTx2ao725iRtjGV2z2VJRoBr5+Gt02aNUqv1qzsREgtVGoDaX2osgUvRggvWRg5m
 4ryf+Lw0SJZzzIJ+LgP2rp4uMWg9xEQEA0Br0wuS4h3zCVwIOEVPGO/3aqwlZaUCfee7mnArVzv
 a8pDIxaJLwQDHOrXtomiw+HiU8jrVqIwQEs9WjRsSjiU/qmJFTmH1dM2NLEz2RyTUz5c+U8gIEX
 ykiMhimfi6jwB02WQaMJf9kfTiASOZKFNYge61R0srqAYPOu1ebSNTr4nRixgtt6znrSWmSfPhE
 DN5bct1rzA7QK+umPn7RO7LKdv/F45wq51dQngpPyZ35UpUN/hjBqSb0QnY0X9AdcK0Rn+KxhVm
 XzyzTyvcQJLR3OxkJvNiZwKQx2M+gQ==
X-Received: by 2002:a05:7022:294:20b0:1b6:2172:da7b with SMTP id
 a92af1059eb24-1b621ba29f8mr2558796c88.36.1797149884202; 
 Sun, 13 Dec 2026 00:18:04 -0800 (PST)
Received: from laptop ([2804:18:588c:aa8a:c53e:3a9c:d4b5:58ed])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62f33632fsm3857362c88.4.2026.12.13.00.18.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 00:18:03 -0800 (PST)
From: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>
To: qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, palmer@dabbelt.com, qemu-riscv@nongnu.org,
 =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?= <daviolimen2007@gmail.com>
Subject: [PATCH 0/2] hw/intc/sifive_plic: Ignore completion when interrupt
 source is disabled
Date: Sun, 13 Dec 2026 05:17:52 -0300
Message-ID: <20261213081755.306813-1-daviolimen2007@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=daviolimen2007@gmail.com; helo=mail-dl1-x122b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:50:49 -0500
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SiFive PLIC model currently accepts interrupt completion writes
even when the corresponding interrupt source is disabled for the target
context. This contradicts the RISC-V PLIC specification, which states on
Chapter 9 (Interrupt Completion):

"If the completion ID does not match an interrupt source that is
currently enabled for the target, the completion is silently ignored"

The goal of this series is to solve this with a simple check before
the completion write and a test to avoid this from happening again
in the future.

Davi de Oliveira Mendonça (2):
  hw/intc/sifive_plic: Ignore completion when interrupt source is
    disabled
  tests/qtest/sifive-plic-test: Test for PLIC completion write
    consistency

 MAINTAINERS                    |   1 +
 hw/intc/sifive_plic.c          |   9 ++-
 tests/qtest/meson.build        |   4 +-
 tests/qtest/sifive-plic-test.c | 113 +++++++++++++++++++++++++++++++++
 4 files changed, 125 insertions(+), 2 deletions(-)
 create mode 100644 tests/qtest/sifive-plic-test.c

-- 
2.56.1


