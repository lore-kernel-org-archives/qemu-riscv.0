Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E816606A32F
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSHc/jp+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRU-0002ER-UE; Thu, 03 Dec 2026 00:33:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRT-0002Dq-QE
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:15 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRR-0001qd-Rs
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:15 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cded697ba49so2930612a12.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275992; x=1796880792; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mCUU9aKz6Z+sWswsRUHtBINF/GIIn2DEu16cfbjSVX0=;
 b=jSHc/jp+CC76HBCmQuP+9NvfNOYvPhFqBguMRYJU31BW3I5eEenW13F4vLtegInmii
 54MichH5Yr9cpWpK3Hf/wocTPWFmghGiSVstkt58uFOI0PByNd84wocZMXd9gMHcN/lD
 A2mnf9nqw0LILIiaoxN9Ck6QN5BXwRE2YOpWU+Tm9L9DJPh2KNh5eMQpWznPlaznjjEN
 cFuvy+u3zBobu83jYaixNfyxpVo+9gFUgNPG9gmoiZs/OSs6uhAqA/PgorO3hI5o2tbq
 EQgnS6DfmkQiVpK8fqPEr9qdf5TEKiTAKO5T/ke/RzUZhFwQTlx0lxfErtQ3raQ9smNY
 XHbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275992; x=1796880792;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mCUU9aKz6Z+sWswsRUHtBINF/GIIn2DEu16cfbjSVX0=;
 b=jlS6T4Sr6vHaGvRCb9AwqALQoZaC2pQJzAoRaRt7FVhM2IWk+mPj2FaWowG4s8gZ5B
 a70G5Cd7r7rjMo7ZnAgDQ6YLhBTbM1Bne8kFZykM6mpHt0uiFfZjTkm9vAN1v9hUZyxm
 NBainueQLqs9MHcrwvMwh4rtPE1EOYBtUrRHX7O0mRltRdJ+n0I7sL59QrQMaCNGSOkM
 ezfaYNfl+9cjVDgiwTiYc6vhREfbhFQ6wZnddhGfWxbu33WwfVCDZIGQglEZvW4qCI/0
 MJkCORa29nbzXMfYyfpAzTrpjoXZ/I1fB+nicKeBlY3MTl9dKpkad59SYD1Heqz5Y4BL
 4Nig==
X-Forwarded-Encrypted: i=1;
 AL+hErEMRQcjJHQJy/JaeN9C9lLiFUs7BlOtSCqgY75OGWDIFI/lrPV9tn9Gm6KnknNSndz/T7XsWNHLo3Lm@nongnu.org
X-Gm-Message-State: APuU4Z/JdxRIdvgjxL8dcGw2LTIrDQfaI1nARO8PvWWPz5bR3HEuiryi
 /sBpMNfuuQ+5bA44+xYpI0QzQ2M6qxtuIdXRCl0Ik7mHq3n0u/4aYtKB
X-Gm-Gg: AZFdTZfysjcwkN6Y8dKFICM1OvXOK5i9Q4mi716G6eJNqrCsaHxL3EI7/ABr3dwfqHV
 ywnnm4S+KbJNixfNstRg6iaxIGiZFnbMplZqVsYDaWIHfnSrqQJF46bpTI03sh1LQT8Ov4IOlMj
 thidMPQN5WGXd0V+qhbP5AqUoAm6jhXi6F1JI0OGEy0AARCejLX34cMSQUV99jmAHzxlMCX0g+F
 RB25XekeEl2Jrbxp2pvtVuz8KA4PbuyKiELu6SkLvSrrXAZa4aiE3HG6G3ByO30JGQvBuZVi+Ew
 /mx7Yow0CICoG5WGCmSEVpWlvCsOcgFoFt0YGLuWPR7fUI/u+X0uH1WH9wpW6spWebPH4mF0TKJ
 +HuJk/TVQleh7JA/FmZG7HVhu0tJ/rOT9kgruqpOM5YianuzBcQkcXxCCk0nLRm2XWZGdPVDzvP
 rt/PsDxxorv18xt8pFlPqYtFHXxvDmvlqj7lTtx0qjaJp4PKXkvpl6Ikd+RcfCv+UGsV5PMJHeu
 sPmgeG5bR7AAyPrQnEwGJ1YAXqTBY4IQ7wNGxDvkLuX4MYJmUWjDyiZugwJwa6Pq6jQjov8J4bJ
 3VZoKnghi373pUlgm+wvONdinkRcvA4+IzSvwhgE12V8jDowjSzAsOncQHTE9xXm620RQGAzUwt
 8ji6L0m3bNn5WlKIl+hswXtwTKylVJ0k=
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id
 98e67ed59e1d1-3b41c96180amr40260372a91.60.1796275991703; 
 Wed, 02 Dec 2026 21:33:11 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:11 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/intc: Migrate s390x, RISC-V, SPARC, and M68k intc
 to Resettable
Date: Thu, 03 Dec 2026 05:33:06 +0000
Message-Id: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MjLSiVxEXbfrXRnCUZBSh9
 O6Odvkt3lvIYQqnU7OQ4a2uj1wRdw3J3OcrWMdqSiF1MYU9GxyFNRfhu7pwbzLzsZXDGFLbxQF
 U06dh0s9/e75s9tdwg5Tfi9b1CwzZ4Zd4AAAA
X-Change-ID: 20261203-reset-intc-misc-arch-95c7d02561be
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Jason Herne <jjherne@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series migrates the s390x, RISC-V, SPARC, and M68k interrupt
controller devices from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the
hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/intc/s390_flic: Migrate from legacy_reset to Resettable
      hw/intc/s390_flic_kvm: Migrate from legacy_reset to Resettable
      hw/intc/sifive_plic: Migrate from legacy_reset to Resettable
      hw/intc/grlib_irqmp: Migrate from legacy_reset to Resettable
      hw/intc/slavio_intctl: Migrate from legacy_reset to Resettable
      hw/intc/goldfish_pic: Migrate from legacy_reset to Resettable
      hw/intc/m68k_irqc: Migrate from legacy_reset to Resettable

 hw/intc/goldfish_pic.c  | 7 ++++---
 hw/intc/grlib_irqmp.c   | 7 ++++---
 hw/intc/m68k_irqc.c     | 7 ++++---
 hw/intc/s390_flic.c     | 7 ++++---
 hw/intc/s390_flic_kvm.c | 7 ++++---
 hw/intc/sifive_plic.c   | 7 ++++---
 hw/intc/slavio_intctl.c | 7 ++++---
 7 files changed, 28 insertions(+), 21 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-misc-arch-95c7d02561be

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


