Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2A7606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lu0ZzYhK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biq6mxja
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CsKwNA5J+o3sr0PpNQLpsAKW6iD4CdNIl843CXeL3Yg=; b=lu0ZzYhK8U8iBpp7Y9BdqFgwc6
	5aydGNfKTtiFcr2IAajO5ty0Nyx54/5cPWYwsaPMNZEO7TZkIsbz2T/DCc3Lc7jJGP6+Cmb4cBe6n
	Xns9w/PR0dP6auWatIixPX8i6V8Q7ALWFkS13CHuSY++6RgjJD4nNvr2cqPlFTcmo4DTavS0EOJ8A
	qJknAQFipi6NtV4iKE5UZZF7R/3IID+UYswWHSnWdrK4j7BhKcBq2zfpYCGGrhhnzUpKU7PVXgYjM
	SBUc3BWP1vFhOEv1WlUhNwKg18C0nJUV9LlmsW+I672Bac4QqTD7C/iBNBqKdARhS6xyy9BMLQj4n
	9+Y2ndaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCyj-0000000BEBN-1571;
	Wed, 09 Dec 2026 08:24:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCxN-0000000BDjS-0LFX;
	Wed, 09 Dec 2026 08:23:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D9FE618E1;
	Wed,  9 Dec 2026 08:23:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18AE81F0092B;
	Wed,  9 Dec 2026 08:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804600;
	bh=gIMkxMO3QmYGdh0Pg+Il1paCx0EFsLmCtA0xbIyNY5M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=biq6mxjaK7XAiaUrcuwUKSG8DltRx5hv1iHqH7bOpSahh8Dg54ZLm72OGM6N7Uia1
	 eTNCyoZqz7dD+kph3MMYgrPEyw9Po82GjfSq2nKEZBRxCah1isxo4lhGE5MkYnrJII
	 vEpDDfKz4LRRHR6iRJRH5Gfoya69NX5ZyLsM1hxGR0FeWRl9I6ZFsZbv2Tcc7lKWEX
	 8yLb0L2z44j1tHt4UL7u/gP4ifhrIcJLGRAC1+gynwY9PIgorHrL4gt33zYFZIprfz
	 C5TNuCzaD+OQHKPKwa2D0tNkYZr5/X4ha2PxqEF9DJ1XXy68SQnaQbQ7SXWQP9bosz
	 5p3keHmmUmHyA==
Date: Wed, 9 Dec 2026 01:23:15 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 18/20] RISC-V: perf: Add Qemu virt machine events
In-Reply-To: <20260807-counter_delegation-v9-18-58658104e487@meta.com>
Message-ID: <538e0bc4-bbc2-c419-4845-66820c05bb00@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-18-58658104e487@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> Qemu virt machine supports a very minimal set of legacy perf events.
> Add them to the vendor table so that users can use them when
> counter delegation is enabled.
> 
> Qemu is identified by its marchid. Older Qemu reports all-zero
> mvendorid/marchid/mimpid, while newer Qemu reports the marchid 0x2a (42)
> allocated to it in the RISC-V ISA manual [1]. Register the events for
> both ids so they are available across Qemu versions.
> 
> [1] https://github.com/riscv/riscv-isa-manual/blob/main/marchid.md
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
