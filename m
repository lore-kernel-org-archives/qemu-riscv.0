Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ADC606A31A
	for <qemu-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ugf7SGq6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfK5V-0006F6-4D; Sun, 20 Dec 2026 11:48:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <163wangjack@gmail.com>)
 id 1xfK5J-0006BE-1g
 for qemu-riscv@nongnu.org; Sun, 20 Dec 2026 11:48:33 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <163wangjack@gmail.com>)
 id 1xfK5F-0000AI-Ls
 for qemu-riscv@nongnu.org; Sun, 20 Dec 2026 11:48:32 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ce420ef6a49so431811a12.0
 for <qemu-riscv@nongnu.org>; Sun, 20 Dec 2026 08:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785308; x=1798390108; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ghafb29RpOXo959GW+RVCax2mPPoIwwwEDsKTKvwG4k=;
 b=Ugf7SGq65vZCkhU9i26NcmsQGtPoHxGEYFfBv+fxeDnUw5cP4UEp04+fGSESDpGy6e
 oNnyDfqqhoG8YV6s8St58Uv4Q5oMV+zzjuvBGtVfd/nGj7Awm9kpYYhZ/tEyAkshf6D0
 5+PGqx5dC1n7LB6bs8n3kM4qT/SAXSt4B2ri8cnLq/nynpmwswfjWNB6bU03k5CYY5Cx
 6OqxXOImeyXTlE4TULCfmoYdjv3EuuQE6riDzSxqBDU/u4ihnDdAphRjHQJ0p4xaYg5i
 ZJoT7J18fapwWPuRtUtodrkQ6t6t6J4JPVHwzdcwx6MN94bvh58KUeJTu6RVKKHKjX1F
 2n2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785308; x=1798390108;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ghafb29RpOXo959GW+RVCax2mPPoIwwwEDsKTKvwG4k=;
 b=amZoPSzZKhDDmkuwIL6t6V6iD8QP67K4ENvh7A0WwsS+XyEs5xd2oAmFdV0MisM2Lz
 eLEK/F1VZEq8cN1LGjSmOepjeD2h0pbH5SC5zOjCRqp+4b1xOMr/y1JlEZyuTG27w/Cv
 4NSxICSOZR0i/eOsmtucekeFLPEt8Ct1yjLz0XMn4nNsnf/Adj54EHJT95LTAj3rqguQ
 YzWmLHfklxDc/XJJX8/L/Rd1Ay7F033gfOJyGpdNV3ED2oA2VI0z9HviXoOPWynhL4Wj
 iHE/YnlBSs4T5uPjo6NtiBV7CNCuVnV9RorFMB1/Br3KRHCansOhbiWhQSZ7O4DhyPaj
 UcQA==
X-Gm-Message-State: AB4q+uH22O1cosZhjQtkRd3gA38w75SoJnPmVUcfcjcaU1t3zUxeo9Q1
 Lxrv89Fzq065PG0TQWsx40XZ4UWjM66cbG+7fpnwV8+Uq5Ko7+928OCS
X-Gm-Gg: AZFdTZcueuY9dr9eupZ6j7OrSEICu+1sgKlNg39xrqYbiCpjN1gFOspPZKKTtTA4oA+
 AN5lEVm4bbxnftcSq46NM3MB3kN7P9BmIJJAqR6qrJc+Hi34W8Mmmvg0LC2oOxCaVARlYVN/l9k
 zjryNei9SJLa2wjN0IL7w0Orub7rCdWC04IZgSrMKtoKSuamYijiXnVIH0/RBV6JFQ2p86rJG+t
 LrX/qh6v/oMGSzXaryfelLB5lfkkGnxVy5zdtpo1aXvdVlI2s8VpvtxADSO2dUwFvVpfLRERPKc
 DaNoe++ep/eEBojYrGo07ZI0cdO3D8le0yEfK/VUsnpCyFP0KaF9hgBT8ek8OkeVMn+WGbP0mrF
 Bay/ziozIUgpL3F5SaIvmnugBlMyWkURa4qJY0uv1wZ8Y4pUPc5bPQve6/q3pkJX4UL2F2t1qus
 CVwdgJ/upa08YB4Vrdwz5EfCGCzKZTaGhlTzk8Y0u29CuclxLckltiAvcAPqODdNMAMO5srESGu
 aXQvbr3QTavRSekKCEMJwVGM7N8qCSDh6uvHxJauBqZOQ/Vi1WTsAFpuNMQYE46teRKyYcbrZBC
 c8YhXembt8+IJCTD66bjII+kpqxMadR6mVxpvItfg3z7aLMt72TO/5Jwrf2QsjJwlpj+9A0mkg2
 mTjUo8sLxgRIX+ijVZgoR4MRi
X-Received: by 2002:a05:6a20:258a:b0:3e0:df21:9df2 with SMTP id
 adf61e73a8af0-42cb61b1ab4mr3408467637.10.1797785308164; 
 Sun, 20 Dec 2026 08:48:28 -0800 (PST)
Received: from localhost.localdomain ([223.160.192.192])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d363218sm3754739a12.29.2026.12.20.08.48.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 20 Dec 2026 08:48:27 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Junze Cao <caojunze424@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v3 0/2] hw/riscv/k230: add Kendryte K230 Reset Management Unit
Date: Mon, 21 Dec 2026 00:48:15 +0800
Message-ID: <20261220164817.24633-1-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=163wangjack@gmail.com; helo=mail-pg1-x529.google.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_STARTS_WITH_NUMS=0.738, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a basic model for the Kendryte K230 Reset Management Unit
(RMU) and wires it into the K230 machine.

Testing: Built with `--target-list=riscv64-softmmu --disable-rust --disable-docs`
on top of current master and verified with:

  - `meson test qtest-riscv64/k230-rmu-test qtest-riscv64/k230-wdt-test`
    (all 10 RMU qtest cases pass: TRM reset values, timing register storage,
    reserved-bit masking, CPU0 write-enable, CPU1 two-step assert/deassert,
    HW_DONE/W1C, repeated resets, flush auto-clear, SW_DONE low/high fields,
    and active-low reset propagation to WDT0)
  - `./scripts/checkpatch.pl` reports 0 errors and 0 warnings on both patches

Overview
========
- Patch 1 adds the K230 RMU device model (hw/misc/k230_rmu.c) cross-checked
  against the K230 TRM V0.3.1 and Linux drivers/reset/reset-k230.c. Reset 
  latency is collapsed to zero while preserving guest-visible ordering.
- Patch 2 wires the RMU into the K230 SoC (replacing the unimplemented stub),
  connects the two watchdogs, updates docs/MAINTAINERS, and adds the qtest.

Changes since v2
================
- Resent with qemu-riscv@nongnu.org properly CC'd (v2 missed the RISC-V list).
- Rebased onto latest master (adapted to recent K230 device additions).
- Fixed PERI0 WDT0/WDT1 reset polarity to active-low (0 = assert, 1 = deassert)
  per TRM SOC_CTL_RST_CTL, and updated the propagation qtest accordingly.

Changes since v1
================
- Switched from legacy reset to ResettableClass::phases.hold (Daniel).
- Moved k230-rmu-test to Patch 2 so each patch is bisectable (Daniel, Junze).
- Removed private Closes tag from Patch 2 (Daniel).
- Added real reset propagation to WDT0/WDT1 via QOM links (Junze).
- Initialized registers to TRM per-bit reset values, enforced reserved-bit
  masks, split CPU1 into non-self-clearing assert/deassert, modelled
  *_RST_TIM reset values/storage, updated MAINTAINERS, and expanded qtest
  coverage (Junze).

Jack Wang (2):
  hw/misc/k230_rmu: add Kendryte K230 Reset Management Unit model
  hw/riscv/k230: wire up the RMU device

 MAINTAINERS                 |   3 +
 docs/system/riscv/k230.rst  |   1 +
 hw/misc/Kconfig             |   3 +
 hw/misc/k230_rmu.c          | 329 ++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build         |   1 +
 hw/misc/trace-events        |   7 +
 hw/riscv/Kconfig            |   1 +
 hw/riscv/k230.c             |  14 +-
 include/hw/misc/k230_rmu.h  |  91 ++++++++++
 include/hw/riscv/k230.h     |   2 +
 tests/qtest/k230-rmu-test.c | 186 ++++++++++++++++++++
 tests/qtest/meson.build     |   3 +-
 12 files changed, 637 insertions(+), 4 deletions(-)
 create mode 100644 hw/misc/k230_rmu.c
 create mode 100644 include/hw/misc/k230_rmu.h
 create mode 100644 tests/qtest/k230-rmu-test.c

-- 
2.53.0


