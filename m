Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649AB606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r9hBspf6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YZ8vjyoA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nGxYyAI+vkCP1hx5tCoRXl6oDWp4KUgLKEDaWSEn1Uo=; b=r9hBspf6laHMSgVEn/jEicNquH
	g96boPyPJcazjBOoOhpm9DZYSgCkhlLDx0e8X0IVoHr432dQPdYasig6kBs5JzwEijA0tbpijUJsm
	0223RWyWWssNmIdAOnbw2yri3skyZkKLEnh8e1KodOqLG+LFdjQzEUErmOsEDiCHC+lr+2ZgJvT/L
	xOG3+cRfpMK9AAnehkzYL2j9YsangUILD8/lSWwzkMJcVQ54ktD/Svx8G4++HJxEAuchgLxO2kDgk
	aiqnNNDPVIV41fsoOXzckGA0uYHQwCwqDDSC4rvtp3oV9xe1pRL+4KfGuz8sSXXjKoqttkH5gZ+sf
	SmdWSm7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5t6-0000000EaBK-1Dt9;
	Thu, 03 Dec 2026 12:26:12 +0000
Received: from out-22.mta1.migadu.com ([2001:41d0:203:375::16] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5sq-0000000Ea7e-0Yec
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:26:03 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=fkxPei9A7NPrylLzX5O3L2N6/e3f1U+QzeMmNnR33c0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796300752; v=1; x=1796905552;
 b=YZ8vjyoApLjQjpGYaU+Noljk+ITCjJHuPPlUurh5FZPDbnUN0BDDsQVD7KUsBvBGG2KziEzl
 hUsCVeMDIT4S+LklvtvV4vkClr6eC0fT378x7NWw0IMFsdyi5hUXNiNVQ6bHEaAvQQG4zZ6vT0p
 /vbdP7+Z0iEo0Ix6MU2dLFug=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a57da26596af38d8;
	Thu, 03 Dec 2026 12:25:51 +0000
X-Mizu-Trace-ID: a57da26596af38d8
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in
 set_satp_mode()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261119050049.174124-1-evers_chen@163.com>
Date: Thu, 3 Dec 2026 20:25:33 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Xionggui Chen <chenxionggui@lanxincomputing.com>,
 Paul Walmsley <pjw@kernel.org>,
 Albert Ou <aou@eecs.berkeley.edu>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jisheng Zhang <jszhang@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Vivian Wang <wangruikang@iscas.ac.cn>,
 "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.dev>,
 Nam Cao <namcao@linutronix.de>,
 linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
Message-Id: <A60524D7-BBFE-4E14-8EA4-A53B974135B3@linux.dev>
References: <20261119050049.174124-1-evers_chen@163.com>
To: Xionggui Chen <evers_chen@163.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042556_610270_5B9E50D3 
X-CRM114-Status: GOOD (  10.29  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Nov 19, 2026, at 13:00, Xionggui Chen <evers_chen@163.com> wrote:
> 
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
> 
> When CONFIG_GCOV_PROFILE_ALL is enabled, GCC instruments
> set_satp_mode() with GCOV counter updates.
> 
> The function temporarily enables an identity mapping to probe
> supported SATP modes. GCOV instrumentation may access counters
> outside this temporary mapping while SATP is enabled, causing
> a Store/AMO page fault during early boot.
> 
> On QEMU virt with Linux 7.4.0-rc1, the fault occurs immediately
> after writing satp. The faulting instruction is an amoadd.d
> updating a GCOV counter in set_satp_mode().
> 
> Mark set_satp_mode() with __no_profile to prevent GCOV counter
> accesses during SATP probing, while preserving GCOV coverage
> for the other functions in init.c.
> 
> Without this change, QEMU fails during early boot. With this
> change, the kernel reaches root filesystem mounting.
> 
> The fix was also verified on RISC-V hardware with Linux 7.2.0.
> 
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
