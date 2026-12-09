Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17EC606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zsdKl4PP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlAJj97G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xwzbYCfQetVXYwrZc1ZzXrBtU4xpqNImxyM7tHrJ/mU=; b=zsdKl4PPmnJ65RqJCNiNtAy3FN
	78JfoN4YkwHkdQCgVd547by1RX7RgZc2dRp9lcxW3r5DMaW7nWKsuwqFpo+PavZQoxhJrv/u3uzrQ
	kOXnvAh1usZyM5aMmd43lrFTqh3x3KFkHorlwXn47kkuKluGWJ5J9Lz0cyDrLymXJZah+ry0rHKFA
	ibEM/u9XahjN0CZ7Rg71QGv1jrzxg6J9VacmBSJRV1uTgNCsGiDNAzmmWI+xErZBSfisHhkMdj8cz
	rN6SuSs7+/0jhOiOBqSyJD4CQmJ+oxA3dO2ZZT/mZK/BQg+7mi2AnHjs6Ap/tlK90YlIiUo6AnZDP
	f6uFsU4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCu7-0000000BCqM-1kCB;
	Wed, 09 Dec 2026 08:19:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCtU-0000000BClk-3IaT;
	Wed, 09 Dec 2026 08:19:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF11761CB2;
	Wed,  9 Dec 2026 08:19:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879491F00A04;
	Wed,  9 Dec 2026 08:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804359;
	bh=930gDToug3PbnQTBMMReB7Q2yEmRE0gS0231mDMi3Yo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YlAJj97GFXP9DTzaP+QvnIhXDoO/YhZa3CCQ3q2UVX2sbs2Y/xd1DEQtxpIqeiKqw
	 BcVBGl/MbGA6Qr1cjqtrZe5pDEo6kJzcsaSRl1ocgd+p8pyNEK9lFOcRouzUv0W9d9
	 ixRveOgXy0OyFsjufjVCphrML20nUHxXLrXL+T8U3LENsuZnhfvh1z7ZftFSHD9wfr
	 Swx5HVBmo/Prex40GCNjlMCgaDRcTUSy9HRyOmhjWk15M75BZ3MLYq3VFD/3gtxtsb
	 PGzgLpThrC4I+GA+49dbKsepUUx8JZIDwQcDl/oWCYKXpXQ0mzm3G6Ua7BWe7wHrYg
	 oIBqaXsvj06HQ==
Date: Wed, 9 Dec 2026 01:19:16 -0700 (MST)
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
Subject: Re: [PATCH v9 14/20] RISC-V: perf: Implement supervisor counter
 delegation support
In-Reply-To: <20260807-counter_delegation-v9-14-58658104e487@meta.com>
Message-ID: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-14-58658104e487@meta.com>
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
> There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) which
> allows the hpmcounter/hpmevents to be programmed directly from S-mode. The
> implementation detects the ISA extension at runtime and uses them if
> available instead of SBI PMU extension. SBI PMU extension will still be
> used for firmware counters if the user requests it.
> 
> The current linux driver relies on event encoding defined by SBI PMU
> specification for standard perf events. However, there are no standard
> event encoding available in the ISA. In the future, we may want to
> decouple the counter delegation and SBI PMU completely. In that case,
> counter delegation supported platforms must rely on the event encoding
> defined in the perf json file or in the pmu driver.
> 
> For firmware events, it will continue to use the SBI PMU encoding as
> one can not support firmware event without SBI PMU.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.  As with some of the previous patches, I had to 
make some changes in order to apply it, so I'd appreciate it if you could 
take a look at what was applied.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
