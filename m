Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAD2606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 13:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSw/Krdz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=f6d/05bB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sy7Fw6hdXIfIYfx2JF4eStLDu0zHhVuCbB06qG9cGtU=; b=oSw/KrdzCvTuw2NFdLAIQXwUZ3
	cyVsRVRmX1YSYWYeSK/lOUR2Ts7E2fD5gH5grOAIRpJvidBlbUUMHtnSE3fmlSkNdrLbYyMedBluK
	QEFA1Gq1nYewE3oh9bJPoEY2/+JuwOTX1M/eCFErhLT0HdPGSXIzbrOjLOt0DhqsUdBGy1LtSNMp6
	0mFIr8QW2Tx0msGgRCJXIiBB0GRgMgt1rFOw+Kt0qNNc7LRdnGzj8kUGJE0thjqbVfv9bzQfhnX/v
	6qjBUK3j3trg9Y6qWsEMVforzHyop4ytWGR/IrZAunN6pUvhBRRe2KC8QC8az14OH/R/F4+G2Qumr
	ZiO+RB5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitp9-00000005mnH-2TNH;
	Wed, 30 Dec 2026 13:34:39 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitp3-00000005mm5-38ai;
	Wed, 30 Dec 2026 13:34:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798637662; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=rT28FjIoLMRZV+vwIBemI+Yo7dLKWMrUcDU8OLzfBsI=;
	b=f6d/05bBLsCxaXjpquZAX/uF3V+dvIpQLgLbvwwEv6EFOoLN3BPGRRZuIHSNIvrzJAsef9HALaQ6CPmVbyCiX05wwYlxSjxnAlc4cySSeURRZfX5vQyUVa7ZRgqh9ZN+A53ohIJQ7QUdy4x/GXWvo1ah0k3fixnByfIhoAu/vWg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XJ5e.zR_1798637659;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ5e.zR_1798637659 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 21:34:21 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: muchun.song@linux.dev
Cc: akpm@linux-foundation.org,
	alex@ghiti.fr,
	anup@brainfault.org,
	aou@eecs.berkeley.edu,
	cuiyunhui@bytedance.com,
	david@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	jszhang@kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-riscv@lists.infradead.org,
	palmer@dabbelt.com,
	pjw@kernel.org,
	rppt@kernel.org
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf kernel PTEs
Date: Wed, 30 Dec 2026 21:34:16 +0800
Message-Id: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_053436_822228_22914C40 
X-CRM114-Status: UNSURE (   7.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for your feedback.

>Do you have any performance data to support this? As a distribution
>vendor, it's hard to decide whether to enable a build-time config
>tied to specific hardware behavior, since it breaks the generic nature
>of a distro kernel.
>

I don't have performance data from real hardware yet. I hope to get
access to suitable hardware in the future to evaluate the potential
performance gains from this optimization.

>If the worst case on unsupported hardware is simply no benefit (no
>regression or functional issues), why not just enable it by default?
>Otherwise, if it can hurt certain implementations, handling it dynamically
>at runtime (e.g., via an extension or errata) would be much better
>than adding a default-off Kconfig.
>

Regarding the Kconfig option, the RISC-V Privileged Architecture,
Section 11.1.3.1, Addressing and Memory Protection [1], states that:

  "For non-leaf PTEs, the global setting implies that all mappings
  in the subsequent levels of the page table are global. Note that
  failing to mark a global mapping as global merely reduces performance"

Setting the G bit in a non-leaf PTE is already defined by the
architecture and does not require an additional ISA extension.

For implementations that do not take advantage of the G bit in
non-leaf PTEs to reuse cached page table entries across ASIDs, I
would expect this change to have no functional impact or performance
penalty.

Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
this optimization unconditionally for the selected shared kernel
mappings on RV64 with an MMU.

I'd also like to hear what others think about this approach.

[1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#translation

Thanks,
Fangyu

>Thanks,
>Muchun

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
