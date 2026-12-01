Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13BE606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 09:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Z43QRq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYKBn-0006OJ-N8; Tue, 01 Dec 2026 04:30:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xYKBk-0006Nl-Sy
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 04:30:17 -0500
Received: from mail-pi2-x08.google.com ([2607:f8b0:4864:3a::8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xYKBi-0000Pp-2T
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 04:30:16 -0500
Received: by mail-pi2-x08.google.com with SMTP id
 41be03b00d2f7-cddb56fa486so2290592a12.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 01:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796117409; x=1796722209; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9c+tFZ+a3vci6WdKaavWITUTZW1o+ojrVJc0M4WgAoc=;
 b=S0Z43QRquRtikOAC7zkWjTA4xRAL2vyEqlE7XOmC4qvysonSVk79iCGR5ctCwsebEU
 8gRQXJV0mVVkhH5tepRmKf/J85qt1NRtIyADWgkRHYzc/QJLLb5m5VX1YhTpdmqxdZZB
 S2F9BfE/QLNT7JJ2Ga9c5/iLOX+KTabVMIC6Pdk2PM5sfL50pYMlJ3GCiqHJjDPyYB8I
 Ss+t9Yrxg9Z4KuPYFikfQxuMw6r+k5iZRyWXgFdxy8X9NDNnuFqrWxlLJYFg3rZDHyrL
 o96zE7aj6ap2c71PukOnjJVHKGjVyCHV99js4HgVrwF+eVPfanEeq98NWvgJMNVjfBlx
 sMbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117409; x=1796722209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9c+tFZ+a3vci6WdKaavWITUTZW1o+ojrVJc0M4WgAoc=;
 b=AboHfoZobHYNHLR3CT6vLvqv7m/FHF2CFj/kJzR5q1ECknHoon5n4/au+8ddnijjty
 0u8TmDajWW9g3A0LyZ/24yp6LlaCQZlkGFlaVAXGdRlxBrIsSFpdjMig9izlCX7bvM0z
 je3a2e8lhUbzVJhY8iiTSkxmcdyS/lqcJfS9M56UGKvDenaAW8fwlDC/zfcEdt7JUQAG
 FKqS8qRt80d8LVkDQHzaKuYuRIhQ0vYgVmBnw1Iznxl5eusw61DnfJscS1Lb4bh8qkVB
 QF98Mfvw99gG3OB7wU8JqXmflHuPMT6Uw6AXZB7utb7n40PlZtueXWrRgabVWTlYng71
 lB/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGZNQsnXBYj22G1XfZ89XrncqUliWJ2ulvpKW8HYjHBhA9JSyQLrOO7ypBn5akIETq1c0JB+uwKqDxS@nongnu.org
X-Gm-Message-State: APuU4Z8oOfAcLnXHBFSNxIsJewxXKIJsrARNMRRHBYZDuHQGdGx/QHIl
 YoT9E5FpXa2DPuSGgs4G6Z9rggoBVZnE8ONaBaAY1tqf0NZVqFJsc8S2
X-Gm-Gg: AZFdTZfp9ZPB9J3miLL2jfGm3Z+1CrJbxieDg/cHWvyCl3//jswI9O6AIOud59Cnc/z
 jCIZEII6906zg97L4kP9/OBlZtDGFNJJ9bDxV1Fc2AjFVEE6Dh4zj4vRnFcZJeF0XjBoR3LqNu4
 f9G8VtlzI8UhHmBLF0aXN9qpAibdwiFELQdEJE4hJLMeU23gpsR+HFYSsPkVM+0e3cAJqEZab87
 ks0se23GEU5loCHEU4Zg2bboedwLM093JNv0rk2TD+CG7SHPBKryARkjmmaz10ZTAawKxQEIhuB
 pfHAUbEgHWLqIpvky745U64bXZNdhCobhbRh7KRHMusWOc2/ySSRE3zHnkyGEelCknrk1OG9RM9
 Rn/vfaQ4k5z+L4wT7KekrwYglmKa/QnpRi8ff+bvRcp3PpDDBpmhbJHtXW6ghmukHUPf8CPf58F
 F4VrAsK+jQUExTua10FXumTH+hgiEF/BWNFHDx1oufe5IV9C1bnZJ3ajtampL6Ko73+eJ8KlBWP
 MSKovasLg1y0olAs5rL/Os8sQy8nqLC6XC9+Q/4A4CmPXMfEE4G0Pm3xi8yALNBU8LlASZIvkFH
 o5Xj8Lq+H43OJvKrUnudjuS/vg==
X-Received: by 2002:a05:6a00:1ac8:b0:89f:3f60:cd81 with SMTP id
 d2e1a72fcca58-8c87d32c485mr36595871b3a.51.1796117409116; 
 Tue, 01 Dec 2026 01:30:09 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm19581902b3a.27.2026.12.01.01.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:30:08 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Jeuk Kim <jeuk20.kim@samsung.com>
Subject: Re: [PATCH v2 2/9] hw/ufs: Add Spacemit K3 UFS controller
Date: Tue,  1 Dec 2026 09:30:01 +0000
Message-ID: <20261201093001.806356-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:3a::8;
 envelope-from=w1355457260@gmail.com; helo=mail-pi2-x08.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

To expand on Jeuk's comment: ufs_sysbus_realize() registers its MMIO
region only after ufs_realize() succeeds (hw/ufs/ufs-sysbus.c), and
ufs_realize() can fail on the nutrs / nutmrs / mcq-maxq / wb-* property
constraints. Continuing after a failed sysbus_realize() would call
sysbus_mmio_get_region(ufs_sbd, 0) with num_mmio == 0 and trip the
assert, e.g.:

  if (!sysbus_realize(ufs_sbd, errp)) {
      return;
  }

The K3 machine currently realizes this device with &error_fatal, so the
child's error_setg() exits before reaching that point; the problem is
latent for this machine today, but the device type is public. I also
checked the rest of v2: this is the only unchecked realize call.

Thanks,
Zixin

