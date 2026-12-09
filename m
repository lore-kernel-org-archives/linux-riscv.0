Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7728B606A335
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lztNN93n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6WxB8v/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jcjHczdoFmV8UBmGfO7aBGZtc11F7geLAZcBZ9i4fZU=; b=lztNN93nlaflWvx15crPeRa/+D
	vrsreaPewMzHK7iIN6DEg/fMhPW326dFIvAg6C5ZKYOJqAXXFYkSKK3TBBH3hCp9rLAqPEdMTDLKK
	9G006225HBAn5gLEG9WShiXTSlZ9Pc7+nJXZ/Ull3W9SAbjAeefHhTT+ZnGXaUxcekx7gdOK/MDPU
	CobAuceEv56L1qJKHx6FKk58uhjP3NBP/WsJYA2atp2FRFdX8XrDukHE/nqfO/yz0SeoALJXvN4b5
	0tKz7ic5uecYsIN03Hj4hAinxKzF0KNWUTpzDuWGTHdJc2/lrBShSTvEk9DBnYMosJbSpvoE/f8YD
	L453ztIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD03-0000000BEdd-2HRj;
	Wed, 09 Dec 2026 08:26:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCyv-0000000BEJO-2t8q;
	Wed, 09 Dec 2026 08:25:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCAA662012;
	Wed,  9 Dec 2026 08:24:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870B01F0092B;
	Wed,  9 Dec 2026 08:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804696;
	bh=ZACc6A9/so22X4kcIF3QiC03qnJPTJfVf/AwNFm1RIw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=P6WxB8v/E3w5BOhTKRciduqA68XtRZC0vLOU1UL9KCv6P4Dy118ZOodgdkEhbVjaT
	 rvhSKLxpAFiOOTCFDMnA08AwDJB6hzX9j1KOCUayo2bDDy/GYaarknbb+9MzJ+lynL
	 TneP4xfLgQyk1kFmHIxsoTZyxpwkGedFh0WzrX4mavNf/mIRrpZ5Y42TlOy8kJH0+8
	 rSDYzsoeo+Gz07d3pYzJo1FeZuzZhV50pW2yQVcewQqBBL6L5t1kNDgcBP9aWKFADu
	 TwbMzcWYwpEmsSY+MC15J1zKXqb4Siu4MIThjo1tEsP5US8X9VuLqEA75zK3oYEtnm
	 tF6gKFroQ3SGA==
Date: Wed, 9 Dec 2026 01:24:53 -0700 (MST)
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
Subject: Re: [PATCH v9 20/20] tools/perf: Add RISC-V CounterIDMask event
 field
In-Reply-To: <20260807-counter_delegation-v9-20-58658104e487@meta.com>
Message-ID: <cf680484-e264-81a2-2b01-6ef73c3a574b@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-20-58658104e487@meta.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> Counter delegation lets supervisor mode choose the hpmcounter for an event,
> but the hardware may only allow a given event on a subset of counters. Add
> a RISC-V specific "CounterIDMask" json event field, handled like the other
> arch-specific entries in event_fields[], that carries the allowed-counter
> bitmask through to the driver's existing counterid_mask (config2:0-31)
> format.
> 
> The value is the bitmask directly so no counter-list to bitmask
> conversion is needed, and because the field is RISC-V specific it is a
> no-op for every other architecture's events (unlike the shared "Counter"
> field).
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Ian Rogers <irogers@google.com>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
