Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12AB606A33E
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 08:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hlFk7Pol;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAzFEXPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FOVA+97c7s2oWmnpoNgRk9QTcDeMUnvayX6WqK0cU/c=; b=hlFk7PolqMbtZ/qrwmGdUO6MkF
	0jE+96sbcHSq/nDLBdk1UQqFJQOU+qyo8z3wooGU8PIr+kX1VrGtFsGpySVIywvUG/ZaSCPH9WnxO
	8UQHLhk84pjYrWRvtvLpR47I2MHW79QR4FtfMrocpjaMORfd/wlMIqiSB/dGQtQGLpN4NGWtCMFhG
	bM/4V2vgaJPrqRY0MmR7cNCOoCjshExMr472jfY34zWh45khhuKzHIZY7v+tFUneFfyuwvlgN2+GT
	9qIniynWC2aBUewpf3trPR/3JxnrupdcQKQh6F0t8TWaBRvgDMiXhpPYY8i27keLfpATWTm+9qTT1
	3tozc/7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCxE-0000000BDev-3Dal;
	Wed, 09 Dec 2026 08:23:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCwC-0000000BDGl-302J;
	Wed, 09 Dec 2026 08:22:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 355C1403C2;
	Wed,  9 Dec 2026 08:22:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C7A1F0092B;
	Wed,  9 Dec 2026 08:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804528;
	bh=FInGvUw9SKastPdx2te7OzxCfOLMUafBpciNYAuCwpg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=BAzFEXPg2A5v3nkr+CuwoxpkcF2kBdthOMemu7COfUXtPaIB1k/hvwCSFnTiRnXrP
	 XfhYSJEKNlONrYQ8/uzjY+M9chYgJSBAGyVYFQYQGxqarfkzWgIFA+YD0UmX5jPGrb
	 lhdveRYLWJaNyQ3xyLAUfcmATzQVbBPGJLv0UxxRhz9PewsyFzIwwWoYUXYq26K4h1
	 Roy82ZuIoSVFIeOU0x7yF70gCEFIZEBZD+eq1/tEdlMLlUbOXjIByKAU/QDnNSQN5i
	 Yk7vIErqfmyeaHiHBkuEAEil/Ez53QGoKaqhHq0HTX4MAHigrGySw+hzhFr4heCxwk
	 UryyQm5c96MqQ==
Date: Wed, 9 Dec 2026 01:22:05 -0700 (MST)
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
Subject: Re: [PATCH v9 17/20] RISC-V: perf: Add legacy event encodings via
 sysfs
In-Reply-To: <20260807-counter_delegation-v9-17-58658104e487@meta.com>
Message-ID: <d895c1f4-712d-b700-5e86-814c39c69f39@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-17-58658104e487@meta.com>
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
> Define sysfs details for the legacy events so that any tool can
> parse these to understand the minimum set of legacy events
> supported by the platform. The sysfs entry will describe both event
> encoding and corresponding counter map so that an perf event can be
> programmed accordingly.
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
