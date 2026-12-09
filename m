Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504D8606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VeHIKJL+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqwsubIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VQ/jXRld7r3F/HRPzJ3W9axTy37IEYOd6vokprp8AK0=; b=VeHIKJL+fmnAm9oAMaQWhwcfex
	KT0jhvBoFHWfaR3JNVmBK5l31s/NnEHz/LqzxSZutTzadPBNQRxCZBCdSsN/kfD1uklNZ4iyZp9x9
	OZ9+RGIDMK58dnjBFvYvRUVgxUk5GwKoCXbemIyTcG7fjCKQs0vDCiFH6hn0gIBkCkjku5DZ04oZe
	2ZfxtmZTt2z+thFA2eAB+qPE/8V+hv7FTA1TlPXLKXyxOR++PL+JAcy+GhcD9S5eX9rb1ADYUhFTZ
	PuKYa5qxfK7/aZDr+NHtXNjjr6sTnsFMru7mRkNG9QrK8lZn8FubN7L7cjK2KMj788LEA+UGxjxeL
	Lq9fPV8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCuE-0000000BCvL-2uJ0;
	Wed, 09 Dec 2026 08:20:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCuA-0000000BCsc-1J7K;
	Wed, 09 Dec 2026 08:20:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC64561F8B;
	Wed,  9 Dec 2026 08:20:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CCD01F0092B;
	Wed,  9 Dec 2026 08:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804401;
	bh=ZPhgTM4+61U3z+q0vk7/ZvFIk5F+hVfBOKfLHuyFaO8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=hqwsubItefKlibADmgH5VZREtNnm0xLd3J/OQxYogClGMRAtyNQAIViHBHNRjBpuW
	 Gk2/ziqXR0XPr/V4T9jYL9SRv5AmZZMIGiJTvAsWjClHpFEJTsCpB6r1Y3+KSYu0cs
	 dO2XPQB+v0WpmNBELgeikjZ1930vAbMvhHZJlNOJeWEx82qR65Bg4Gfhl4xHasTGMC
	 EysHebMDzTIEi9O70KLUdJjIf9vlrWGL7lcigoloH7Uyc/jHbs4SUEzSo6qLych70U
	 Zr8Jutt21XZ4IVdwawbjT+xiACviUxHdWVEt5AzBSmso+8U1lsh4x80XtitP9g/nel
	 Ix01Eq/B9sihQ==
Date: Wed, 9 Dec 2026 01:19:58 -0700 (MST)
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
Subject: Re: [PATCH v9 15/20] RISC-V: perf: Skip PMU SBI extension when not
 implemented
In-Reply-To: <20260807-counter_delegation-v9-15-58658104e487@meta.com>
Message-ID: <465f760d-9e03-dae3-a8b3-c50bf2bce5c4@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-15-58658104e487@meta.com>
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

> From: Charlie Jenkins <charlie@rivosinc.com>
> 
> When the PMU SBI extension is not implemented, sbi_v2_available should
> not be set to true. The SBI implementation for counter config matching
> and firmware counter read  should also be skipped when the SBI extension
> is not implemented.
> 
> Signed-off-by: Atish Patra <atishp@meta.com>
> Signed-off-by: Charlie Jenkins <charlie@rivosinc.com>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
