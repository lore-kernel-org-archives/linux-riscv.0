Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3880F606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0xa/W1xi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0l0GmhKb;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6h6KGHfm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FLxxgmwr4zeHCe3/DOhNkkpgooKHAfFsChLH5yC1fLI=; b=0xa/W1xiDgyBn51e9BCPvqBqxR
	pCbr52FLcJ0s7xSacz5tjNnuO1o5OnkL3Gj4oHQim1knFZnf4ufaaCLAgZqjt2oYgmB2MUZvxVW+k
	4NBE/4kZsCHIFGB2XxczY4XlJEDJ14PXqrufR1Nnh5TbUkq/j2/twUWjM8KYxfLni6GofmebND7Sp
	GfxfpIh5OyFiNf9UpEY8sQsd3+lkOsKCB1xu0Pf2jOz+a4nzp6aVb7dnalEUVQxwIXxLIwaspnkUY
	cW2tw0pz7J9dmi+jA7r8LSct5tFihUOYogYDlk40hT9MY23o/9UmOn/xd/cnew3rKH1tWvNInaCeZ
	0wOf4VUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjH-00000004mLY-40z8;
	Tue, 29 Dec 2026 23:35:43 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVWz-00000005B45-0epm;
	Mon, 07 Dec 2026 10:01:14 +0000
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=0l0GmhKbzBMbvGMBl+eROkLjElcQj7raerPMl4sx+yaO5hE1Tv7KDUxitfFnX824KMdHH5
	eAtHLxtzlxs3coHfloLw7stiC4lhlLyBoC6rjUw06Gk8ZYOU+sztktbxpTTpMNXv+TM4et
	mbi8yo/T8EImjDTwzCxQyHvhs9SOvVURwxFTioyalWnzamIlXjHsl+hyekP9TuGwjxerDI
	r0Ci/YiWQ9vAtNBPzkuFlRx0ywpsu1IhnqvKAQ025KupRMu3xrxItRaNia0gnAS5Tgwap8
	GhrY65EkMrC5v7ptyKpia9b2PlDUNJryEJCcohr6WXk1UD0FeitoEw0Z/AIo2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=6h6KGHfmcPgQv4ZdSAxEXE6L7LDOVmZwh8DAGJtLQh0c1YBUktxQFOPxmh2OseryiT5AkX
	MqoE4TFNFPUKPwCw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
Date: Mon,  7 Dec 2026 11:00:58 +0100
Message-ID: <cover.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020113_347041_3E5F3F58 
X-CRM114-Status: UNSURE (   5.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series is motivated by multiple rejected attempts in the past to
add the page fault tracepoints for arm64, on the ground that each
architectures should not have to call multiple different tracers (perf
sw event, tracepoint) consistently with each other:

https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.1745999587.git.namcao@linutronix.de/
https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/

A common helper was suggested which would call all the tracers. That
common helper already exists: mm_account_fault().

This series move the perf pagefault sw event and pagefault tracepoint
into that. This simplifies things, and also make the tracepoint
available for arm64 and other architectures.

Nam Cao (2):
  mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
  mm: Generalize page fault trace points

 arch/alpha/mm/fault.c      |  2 --
 arch/arc/mm/fault.c        |  2 --
 arch/arm/mm/fault.c        |  3 ---
 arch/arm64/mm/fault.c      |  3 ---
 arch/csky/mm/fault.c       |  3 ---
 arch/hexagon/mm/vm_fault.c |  2 --
 arch/loongarch/mm/fault.c  |  3 ---
 arch/m68k/mm/fault.c       |  2 --
 arch/microblaze/mm/fault.c |  3 ---
 arch/mips/mm/fault.c       |  2 -
 arch/nios2/mm/fault.c      |  3 ---
 arch/openrisc/mm/fault.c   |  3 ---
 arch/parisc/mm/fault.c     |  2 --
 arch/powerpc/mm/fault.c    |  3 ---
 arch/riscv/mm/fault.c      | 11 -----------
 arch/s390/mm/fault.c       |  2 --
 arch/sh/mm/fault.c         |  3 ---
 arch/sparc/mm/fault_32.c   |  3 ---
 arch/sparc/mm/fault_64.c   |  3 ---
 arch/x86/mm/fault.c        | 18 ------------------
 arch/xtensa/mm/fault.c     |  3 ---
 mm/memory.c                | 14 ++++++++++++--
 22 files changed, 12 insertions(+), 81 deletions(-)

-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
