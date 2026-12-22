Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9B9606A334
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 09:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pG1jxgAh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SsDjiuIz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9mebVQ4KZcrEG+Y85rg/s05L/lmCcu2dih9xL973Iw0=; b=pG1jxgAhv8KlpiE9/I17hWxrLG
	NaDxDwAaDjiEs5y9+DcbhVJxuYRBL1xHdFtB5Y9H2oBAoUIF78p++6oKGd9ycwoKMMLF3PcSvj1Gg
	KfsyuiSn1jPkMoevFKciePaDKOKOQBm9nZH2vzbq7pibeCj9nOzw2L3LCRflolHDTCgVUic/QPKuV
	j7qd6Qszo/DYLzISWY3qLUUzNU4y29qyzz/qhzfjtrVGmtpkhUN7nT8zc4EJcPKaSSRtMsetn4kIb
	e+uwAMD659a2nZTm01IKbw8tUY9dn4I3YSKXwwcwIid9tpBYg6OYYjYHZ3ZfuuhJuK30boW0zFwod
	9zs4casw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwF3-0000000AGII-0owC;
	Tue, 22 Dec 2026 09:33:09 +0000
Received: from out-216.mta1.migadu.com ([2001:41d0:203:375::d8] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwEz-0000000AGG0-00eN
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 09:33:07 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=jrjpVcqq1BMFt9YApyqRvo3G7xv4knvExD0u0knECRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931981; v=1; x=1798536781;
 b=SsDjiuIzWKloELlHZe5vXM4n5rAbJwHlAx7MJ7ABDRKSMzOs1fZIIR7e8wW3veVibF4cZgp2
 eY19WdP6Pc6+iDMx/sg6OOGpIPfDyO6M1x9KvxEbHIsL3nvosvD8tT5NQB8BYcok9nDxJ+8j5bT
 1P7mR9INmOpiNPKrK6St4Dc8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 9f4579a4c86450d1;
	Tue, 22 Dec 2026 09:33:01 +0000
X-Mizu-Trace-ID: 9f4579a4c86450d1
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Subject: [PATCH 0/7] drivers/perf: riscv: Fix various issues reported by
 sashiko in counter delegation
Date: Tue, 22 Dec 2026 01:32:56 -0800
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMhDKmsC/x3LSwqAMAwA0atI1gZs1CJeRVyUNmrAHw2KULy7x
 eVjmATKUVihLxJEvkXl2DNMWYBf3D4zSsgGqsgaMhajqL/x3C70gVeecZKHFVtyTehCVbuaIM9
 n5D/kdxjf9wNDVTZTaAAAAA==
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_013305_174540_58D1DE1A 
X-CRM114-Status: UNSURE (   6.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Address the issues reported by Sashiko's AI review [2-5] against the v10
counter delegation series [1] currently in riscv/for-next, as noted in
[6]. Most of the issues do not affect any regular functionality but are needed
for correctness and to avoid unintended side effects of misconfiguration.

This series applies on top of riscv/for-next independently of [7].
Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
bypass via config1) are left out intentionally and will be a part of
a follow up series.

The patches end up in a bit larger cleanup that I expected so I will
squash these to v10 and send a v11 in case Paul prefer that approach
as well.

Tested in QEMU with OpenSBI across SBI and counter delegation modes
(non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
RV32 changes are compile-tested only.

[1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com
[2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
[6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev
[7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com

---
Atish Patra (7):
      drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter delegation
      drivers/perf: riscv: Fix legacy user access with counter delegation
      drivers/perf: riscv: Reject raw event codes wider than hpmevent
      drivers/perf: riscv: Fix counter state inherited across kexec/kdump
      drivers/perf: riscv: Reprogram delegated counters after suspend
      drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delegation
      drivers/perf: riscv: Unify counter mask lookup and fixed-counter selection

 drivers/perf/riscv_pmu_sbi.c | 279 ++++++++++++++++++++++---------------------
 1 file changed, 144 insertions(+), 135 deletions(-)
---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32

Best regards,
-- 
Atish Patra <atishp@meta.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
