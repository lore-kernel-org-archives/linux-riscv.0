Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A61606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 14:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jktYQJMA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AETI/Bwd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Us8DBkTmt5m3XBYYcTnpNh8kENCmcK/nHm0y2NzET4E=; b=jktYQJMA/0CtCFPpD+BXD/0elE
	KPOKNCROb3WE4uoid8yywtPbgjfvtfypPEYTGCftKM8q6l0YyFQixdJ4JEDc3JhLsurCQspp1EES4
	yFXmjMtf2RMIZYuy/5M8ToIov3VsKnT5vsXXCLHu1DAn62cwbC4MtCmroj2h0WK+kyNmjNmmIwNVo
	8x73ifzCQk5alCJlIFTNpGVy/B8hrllik65ZGYQcaiMLAJxxMFfa2X+tJWOxtB96or/BYKwHYmrw0
	B0gH9awSxHCOvh7ermRgNFkUjpT5dmOgOLi9AFDydik0XJsxO2Cz7/zbsZweoCamzwHRa3BP7VNUo
	41D94WPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbInb-0000000CIkx-2yXp;
	Wed, 09 Dec 2026 14:37:39 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbInX-0000000CIka-2zsY
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 14:37:38 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso590151f8f.1
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 06:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796827054; x=1797431854; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=AETI/BwdGuXHkVLwC0D1Cj86jc6b5gvdx/+MAJO4JUI5KriHGVDOIZG8MLT5B8TPlL
         bVH8JettRxojVgOCLETCa3jb5NLNAfprGUMdvXI1ghhgRjBOnhWD3k6HgFYdZCe0Rzy9
         c/WiNalVRBLnQKg5W4uHVS8j8G149ekOc9PKCLrVK09qPNPgkXKr0/Xd74srXkdUCU9k
         BnCA9YRBO2nLkudymxtU23512dHeALTOCkwJ7AsX2byLbsZfOwzIdg/4hvLYIH+Y+bfR
         zLpOlfW360QHl9/nOEhWgB4/bAKbP+bdVFROcXYWvs5KKh9fenRYDnSF0VV05N4prxyJ
         rlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827054; x=1797431854;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTPZSdddn8M3GVs/7fTq6uCSVbaOB9kVHIod/nsRoN4=;
        b=fIxgmxf51VcM1FnCVqBr3ohJuTBDxAhyCRxZXAxN5ZmYoTzXwAZuEtrwvOsPiU3fwN
         zWMOMtfCgg9/+dTQ2vzSHHhBBLi+T5WOe101jDZLPjuu6xZZ6k+wBdnvnVElNDztF4rD
         xAK7Qgs4PVCbNa/9+mMfa77lqmcETM2mg9D/oHH3lBwzr9VUniDe+MLsOfFA6zFqqAE7
         REOZOcsYVhaaHJUU8jGvHqU6EfOG2Ew2CTlHmMiwrdoPWAx/qIKxAcNWOs9Ol6upCh/r
         0idk05yJ43ehJsToPBrk29Mis8SZ+Wn5cRFKWM+/V5Fng3+FoodbxeIfqbSA9GOHq+qY
         9t7w==
X-Forwarded-Encrypted: i=1; AL+hErFM11gJmtaxAc+ptoYxm0u9PmCZflcNUYeil7aI+CKcQ/L9I/yFuoo/vwQo33RpD3qjuXaeXFOfhmtiqw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgFrBNrFrlXGg0TR7znG1CQgZXSxQFvs+NZTrPpatKHPeMXjDU
	rgyMuY1xEX6Iw/dxRDqMxHcOhl+BXXW0G1NKwgnu7e3Cz5y14eTgd5mZTpqjCg1fs7w=
X-Gm-Gg: AZFdTZdt31KoyrmlEb+9/xWD/5RdEPirroeL0vBh6cJiBjQTwYYMGrx4SC8Ma0dJOqG
	HbDqhSGLUcNByrjgRvWm9YwCtt5U9N5/mZoX0CsaTaFmnjy6yQJfmj8EVe4g2Ou4SdSE2ZZyn8f
	whiAGgyqkJ8QCJpKEsT5b6WxDaFtjSoMMQiQFiwuD2KQnisndBJRp2BMUkycgdRPcAm7Btq0hvq
	ljbEO4wnfQggmRarj6aCDOke6vs85pUsDlz0m57J2C8c8iR+Rt8WT2tLc4INGm1xPMJ5rnDPQZp
	RlXvwGu6ZyEcDKOAxTlp3KMnO2kJr4qRpoLFUj2JBwTaAVEjoC8S6pRv++7xt0pVm9aHetpeP9R
	1z6qsamZO4dDryhXtAgRYY1+LL0ihsFiOpgE3iDW5oIy6fYt/V6hybYyH2IIT7RbfuV9Md8+Bx9
	d8XTJtcqp5zgvz4S1gk3XqLVyV86CRwN/WFrQAN2gozEm0YzMn5l3aix7wcb02ytG2tMWEABimz
	C97/ZGpp1oPtfrnNRSK74Y0pRzPXnpF4cjrUaGWwbdh6VhIr6SExyrxd9JYqjC9kps5E1blJAZ8
	rBvQkgDsO3gaOzPpatYaGNHKpOqGURK0eXK5Y906odbaIXdc
X-Received: by 2002:a5d:5c84:0:b0:4a7:b8ab:df86 with SMTP id ffacd0b85a97d-4e04c9b4bcfmr5061938f8f.38.1796827053694;
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm7080997f8f.58.2026.12.09.06.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:37:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v6 0/7] Clk improvements
From: Jerome Brunet <jbrunet@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
Date: Wed, 09 Dec 2026 15:37:32 +0100
Message-Id: <179682705202.3916230.191731446262150517.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=/uK84nH/wBunmLFWMTCL296BRpwQ3gLPJS0xc3Hg39I=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS6WsmMVx+orbztPjOpA3B1+81HzLZlLZr9ocmxlV6J
 3R/iwjd6ihlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzk9lZNgkelbwU1TX5IO2
 szabzIzxmLll6QG7iYZZX/fOD5+5WX8BI8NhyYhd1b85hE/NDuJvOLP8rcUtl4C1GxVu5v6apur
 T95UZAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063735_774137_9E3D16E1 
X-CRM114-Status: GOOD (  18.88  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 17:15 +0100, Danilo Krummrich wrote:
> On Tue Oct 13, 2026 at 7:07 PM CEST, Daniel Almeida wrote:
> > This series contains a few improvements that simplify clock handling for
> > drivers.
> >
> > Patch 1 converts clk.rs to the kernel-vertical style for imports.
> >
> > Patch 2 replaces OptionalClk with Clk::get_optional(). There is no struct
> > optional_clk in C, and Clk already allows a NULL pointer.
> >
> > Patch 3 implements the same typestate pattern that has been used
> > successfully for Regulators. This is needed because otherwise drivers
> > will be responsible for unpreparing and disabling clocks themselves and
> > ultimately handling the reference counts on their own. This is
> > undesirable. The patch automatically encodes this information using the
> > type system so that no misuse can occur.
> >
> > Patch 4 adds guards that prepare and/or enable a clock for the lifetime
> > of the guard without consuming the Clk, so that a driver can keep a
> > long-lived Clk<Prepared> and enable it for scoped sections.
> >
> > Patch 5 makes things more convenient by offering devres-managed APIs. This
> > lets drivers set clock parameters once and forget about lifetime
> > management.
> >
> > Patch 6 adds ExclusiveClk<T>, which holds rate exclusivity over a Clk<T>
> > in any state until it is dropped.
> >
> > Patch 7 uses it in pwm-th1520 to lock the clock rate for the lifetime of
> > the driver data.
> 
> Except for the devres one,
> 
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> 
> Constraining the driver facing types with the Device<Bound> lifetime is fine for
> me to address in a follow up series.
> 

Daniel, would you mind resending without devres and pwm change please ?
I'd prefer to apply the series as whole, with its cover letter.
Thanks

-- 
Jerome


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
