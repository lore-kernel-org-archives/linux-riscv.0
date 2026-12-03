Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F098606A33A
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Drlo2aEZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EjhzK4Kl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EKx4mxCuugkp4N8kJ66UWci31V7xmAvvcJudRZ6y578=; b=Drlo2aEZjdruC//pqjXQMF62QK
	g6nBwyrNiw3Ep3qwsaLC0nivHga09uTpE2WBFR7bWE3EfLxPwMUfcF5ba5rUZIobhxj8piJD5QQAR
	h8QbahS9IT6bxVU3dXCHtSmxMQdOl/clnrCAsne/Tebz7Fc9NSYvR7CyvDk7O8HA63QoUb1TrOHDF
	h5eUvYI5n6IfRXfaMl8WhJchg4qCY3bdNe2aJY3kugt+n5cgAt9IxspU0+5NDUcJXKkJqklhBV9xl
	i92OsYT0Rwign+cdL4MSaGdKIj+6AUqZTS/qBqbvemaZbbDpxvFZqDlIlDYz2rZGlzDovU2sSZ+YZ
	R0zn2QYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yo-0000000Eb9l-1Vqu;
	Thu, 03 Dec 2026 12:32:06 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yi-0000000Eb8L-4Asw
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:04 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f037bc348dso111814355ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301117; x=1796905917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hmoOKwMWYJ4YZcbgJsSxkJeFkBLT7uTVPfP/xcqs4Ro=;
        b=EjhzK4KlSY0wQwblWIF4S3BmWOMISfMnsD9vhBVl4y1zTK1n3bt3B+eMG2tBOaqvWo
         ICvj2CPOL04QXBkbQzqQatq103UssWeoINxzB6HdX0/v4AKw1LHP4R9uQYhbx2iTazP8
         TSGUrcxYEWOr7Pp10aOCia07AcIi3MALwzbbqUMQ2kSZFUn8XxzgpDRXjUDzGzwnU0zd
         tndD8sa4xx+9BRTU/16i0IU0oMxGStWV6eE4YDCbrb/nFlob6jMLbJuzv5A3BgnvjKv/
         xvbuUYX1prMbdls099lez9p7e5ervTh93azeAAY7sGtNq4beIIzpPOtMjt1vi6s1tLd7
         LMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301117; x=1796905917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmoOKwMWYJ4YZcbgJsSxkJeFkBLT7uTVPfP/xcqs4Ro=;
        b=dr5zpxe9HGJ0te/dkKDQdGd8zviTmWTi1XnYgxMtBuAAjShx1ctrjrRBBXCI13jiNy
         goZTB05x98G7L6hteYDw53lwy6Ev65Vz2LVgMXhCN0o1TC338lKITTMdX1Byu3MPN0YD
         rRdk+2EsmCr8bmPAFjO7ei8xpv8ZPhKBujRg6wIEGbPbFlHON9WfMs4PUMUuCU/lGNO5
         cWIt/q9gnwhVXhy3QbwPKnMLLsieooTAAw1HLJueX8ubXKNDd9lf2dWCu4HbI3UCwlwJ
         NRbA/srOQc1kaQeVfDeUj+FfsnIHiiaCD/l4dOWa7j4W4f4D/o1QDAWqkIgo5GSKcJtY
         geGw==
X-Forwarded-Encrypted: i=1; AL+hErF5r7YXzMf1lfxHkHDStbCVEw2qWnl8qn82pJICjaiX352zSBZ8bBZFN/BapWP38GWUNDj/nINSa6ZPeQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8AU+OrLGAVnoQEXLeHF1Np4QM/JC1LP5G2ReQjPlJUlsRH8Llk
	8Snm3ftPHHhKiX1XWey1WcsPgU2CoJl4Tv6haPpjei6IRIYi+Jpi3qD/RlRQs6aap5hmM+4iHD7
	efBsZ
X-Gm-Gg: AZFdTZdr617U+Md34TE1qUwcp38tydr2S9bsT+DWRLftRiKaT2Gquln0QQ5fLJ453uV
	2zy3BY1zMc8wZ9LtJ77HCNxMg4iHgIAikeUYHFR1nbawqHLCVNs0aGjqUAqAw07u5s3VFAmCFT1
	IsNyU7Al5zYI0/1wzbqPkFJtaU6jUmoLtr1QLaWX65pb8YiiqxuQK2mEgAjzWsBX63yMizN6yX6
	O/Q0CC2xG/KCM1iKCXiU0NEsqi1ZfsDpD0uTwGpA/HgJKXAwhWsQK8fsHfJE1ZgNRGO8/cRpvFp
	K99J7wY0LFCHTmcn2R4EXId54NX0uAX2Fcq4rM5xX/JcatYn6n8reCqgoYy8OtVjiTaxthTOXox
	0kOTCzLdV/XWgQ2tKG3yF4kisiL8+IPi2k1NULcsXP1F2ae9SWLY5THhQGpuxbBt/OTPW3EEiXR
	fpD0bwnf7AKmIQ2IJVnGVQoQmvdLBx71TiLK9hCOd9hqyWZNEwNl0Yc5yeRpI34exlMg0UDmEiT
	wRGRXmN9k/BdN+nn9ugUYNTFo0vGKoTNxrFqkrcT99u6T0Y0+qJv1a5TtZl5mytCHd7s89aqtpo
	0ZzsIWrI1AObjztoGGm2O/5bKkBN0gaBfgADf5LpYLGpjFbJjYe24lzztei6lYCeQYpHX55LQCJ
	vsjxR1g==
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr369885355ad.31.1796301117061;
        Thu, 03 Dec 2026 04:31:57 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.31.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:31:56 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 0/5] irqchip/riscv-imsic: Fix vector lifetime during IRQ migration
Date: Thu,  3 Dec 2026 20:31:42 +0800
Message-ID: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_043201_045647_3622EA84 
X-CRM114-Status: GOOD (  10.86  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An IRQ move in the RISC-V IMSIC leaves a source vector on the old CPU
and a destination on the new CPU. The old CPU finishes the move from
its local sync path, which can run after the affinity change returns.

The host panicked on Linux 6.18 while a guest was running fio against
a VFIO passthrough device:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000010
  irq_can_move_in_process_context+0x10/0x38
  __imsic_local_sync+0x170/0x298
  imsic_local_sync_all+0x7a/0xc8
  imsic_handle_irq+0x2a/0x118

At the fault, a0 (the irq_data argument) was NULL. Commit 896f8e436f99
("irqchip/riscv-imsic: Special handling for non-atomic device MSI update")
introduced the failing lookup in v6.15. One teardown sequence
consistent with this trace is:

1. An IRQ moves from CPU A to CPU B. CPU A still has the move pending.
2. IRQ teardown returns CPU B's destination ID to the vector matrix
   and the IRQ core releases the descriptor.
3. CPU A runs local sync and follows the old move link. The IRQ data
   lookup can return NULL, and pending MSI forwarding can target an
   ID that is already available for reuse.

CPU offlining has a separate path to a stale move. Forced completion
can return the source ID without clearing its forward link or dirty
bit. The outgoing CPU later runs local sync with the source IRQ
number already cleared.

There is also a window between reading the Linux IRQ number in the
IMSIC chained handler and looking up its descriptor. IRQ teardown
must wait for that reader before the core can reuse the IRQ number.

This series cancels the move during teardown and finishes pending
moves during CPU offlining. It then fixes completion tracking,
drains IMSIC dispatch before IRQ reuse, and uses the temporary MSI
ID recorded at affinity change to handle pending MSIs.

Changes since v1:
- Split the teardown, CPU offline, move tracking, dispatch lifetime
  and temporary MSI changes into reviewable steps.
- Skip cleared IRQ mappings from the first teardown change and keep a
  disabled ID reserved while another live move uses it temporarily.
- Describe the failure paths and why each change is needed.

v1: https://lore.kernel.org/r/20261202114905.1357-2-zhangzhanpeng.jasper@bytedance.com

Zhanpeng Zhang (5):
  irqchip/riscv-imsic: Cancel pending vector moves on IRQ teardown
  irqchip/riscv-imsic: Complete pending vector moves on the outgoing CPU
  irqchip/riscv-imsic: Wait for the matching vector move
  irqchip/riscv-imsic: Finish vector retirement before IRQ reuse
  irqchip/riscv-imsic: Use the recorded temporary MSI ID at completion

 drivers/irqchip/irq-riscv-imsic-early.c    |   5 +-
 drivers/irqchip/irq-riscv-imsic-platform.c |   5 +-
 drivers/irqchip/irq-riscv-imsic-state.c    | 224 ++++++++++++++++++++++++-----
 drivers/irqchip/irq-riscv-imsic-state.h    |   6 +-
 4 files changed, 204 insertions(+), 36 deletions(-)


base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
