Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E48B606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GuWV5tEG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctz0jk0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=70aTrUvqGWoEpcnM6yxqGus5NtwMxauLo4bk9zaoIHE=; b=GuWV5tEG+0f+VafHGlFtn92t+q
	+X2b5uPm7t1AnBMeP8dgKm1ccxi6Vw5+QHXaURd4PsZzgfGE1ejAFFrs6G3hcZ8y4uk0MplzaHB9V
	nQPVcIMqjb9shURKApuwAfXVZ08XSw6/WcHZbxs1AO52GTibf6ffFLFRr8t+sUeFub7vbnr6/5DNk
	a6gqahZ0axWblv4Lk/50aeRErEkwgSOQM8oHWzElJlzwd2cbavPZxx2vPX8l7dcZxfgzFvf92sYJv
	00I4+nEAE7YHXSZvLp1vXh8Vsnqt0KvT9XN/4EiqODbKEo8XmxNoD5d7ToqBulUzZLJiHESFcwHwY
	jvG4+tMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLIT-00000007R7A-10mS;
	Tue, 01 Dec 2026 10:41:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLIS-00000007R6L-0ZJG;
	Tue, 01 Dec 2026 10:41:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83FB142A1A;
	Tue,  1 Dec 2026 10:41:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0971F00893;
	Tue,  1 Dec 2026 10:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121675;
	bh=TMls2m4mDQnGj4UbhrZ8Mr2W79PlZFYdhqdPZmSw8gg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ctz0jk0TRoxPXX3wW2I60S1/PmXNKte7fTEzfxKEuZ3BTJtrV2++Dw29suwc4Hile
	 iPnCHC8I7iz6PrqSshhh/calQWYHoEHpeZb7npMdxXVY6Hmb2DyocRlajoRnBcLy1W
	 HoApnDcR07rmLLbOYeFZrOIcgCfDwd/MPDaEe3tDgADljrXd3mXSxTJRKoplasszks
	 U7xARdOr0uD54busmwepNxUmQiW6RCKYOEMfufQK+UVdCFDKMr6X5N6m2fbRZuCG5b
	 50j86ZKorxEQzue69laA+mJkkBcHd8WAsV4cIwZY/BMNSFpYPOl1NlS49+G76Tx0u2
	 apE9JTB5eT5xA==
Date: Tue, 1 Dec 2026 10:41:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Eric Curtin <eric.curtin@docker.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Greg Marsden <greg.marsden@oracle.com>, 
	Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Brugger <mbrugger@suse.com>, Miroslav Benes <mbenes@suse.cz>, Will Deacon <will@kernel.org>, 
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Guo Ren <guoren@kernel.org>, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/43] Boot-time page size selection for arm64
 (core)
Message-ID: <aw6dC1gQL9qK9LDK@gremlin>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Please always refresh emails, David for instance has not been at redhat
for a while now, updated that one at least :)

On Tue, Dec 01, 2026 at 01:51:32AM +0000, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
>
> This is a continuation of Ryan Roberts's boot-time page size selection
> series [1]. I have rebased it onto v7.4-rc5, folded in the feedback from
> the v1 thread and Ryan's v2 work-in-progress branches [2], and split it
> up as Ryan proposed. This posting is the core: the PAGE_SIZE_MIN/MAX
> infrastructure, the mm and kernel changes it needs and the arm64
> implementation. The conversions of individual subsystems and drivers
> (fs, net, sound, drm, block, ...) follow as separate series to the
> relevant maintainers; they only depend on patch 1. Ryan, I hope you are
> happy for me to carry this forward; shout if you would rather post it
> yourself.

Thanks.

Speaking generally, in mm we expect people to gradually build their way
towards larger changes before we'd consider more invasive changes.

I therefore wouldn't recommend taking a previously sent RFC and re-sending
it yourself :) This is obviously even moreso the case given that LLM
tooling now makes this kind of task fairly trivial.

This work previously got stalled, as I gather (Ryan can correct me :),
because drivers also need updating to reflect the change.

So it moving forward would require a concerted community-wide effort, which
given on-list volume in mm and more generally I can't imagine is likely to
happen any time soon.

Finally, mm is in 'firefighting mode' [0] so we're not taking major changes
currently.

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
