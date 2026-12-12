Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F83606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 03:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ECa+rG81;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noxgUE3g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6TZ/wWZrP1gRtD8A5ys43IEiyc5Lf7baW26H/7Bp7qk=; b=ECa+rG81N9oanlbPfn8hkBeYQ9
	9GJO7gnpwb7fjG0H+Eys7HeuDn/9Wtp9NzvQM3SPtdSpCXOL7msMzVEQ2G9Nmn4mCJzNoEkka67rU
	BjS5AiWjFntmF08BdKyv29Y9Phbprfuu4BmM4bCHI2us/bAUDFmESzGN8GKTHR1ezC5qvi0eAy6RC
	OcoN+TUIr2681iBRUHL8irXzGhC/LYU1cHHNihHtH7FK14+VF8HYHIcE4Zwadt0v7IqWd73gEpGhd
	9aeVCV4+QjuVpSvIe4Qec0o+ysyzZXisisBGKjZzCcfrzYC1QJSBTfxXQy+eWlousqCtyesiLze2T
	zbMmLxEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDyV-00000002Q1c-0wdX;
	Sat, 12 Dec 2026 03:40:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDyP-00000002Q0E-2Hm7;
	Sat, 12 Dec 2026 03:40:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0891D60103;
	Sat, 12 Dec 2026 03:40:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94BA61F00936;
	Sat, 12 Dec 2026 03:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046835;
	bh=PRl/skgzD4nj7L584Xlk14yXuwe9wa5XCZ7nRICclzA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=noxgUE3gxv3XcTvWCMwTkoEdGY/8SA/9Qtvq5+hl4tYGnIwbNBH/1QNpid28YhDkc
	 KW/Cuf8h75EeBJTrhPNB5c1KoKL2cmGo+q7sOIDXZgnHXDlAgmE9bz/KPK1v7XVnPU
	 +h2u3YAtZL7wvifdhwymT0ObgHknHNKcGycG+ZbT77yebIioi9XlY90pHbmKkzDBfA
	 2Gcv7ym6SSbIgihZU/i44Cpk5sw+m8Ooo+JYVZmSoPBXEGXmj/IijHph++Fl4h/tmt
	 AdGMyes/ebhQXzcwPDJiHmw17J+tvM1YamgA9b/dV+8BnlU0Pc+dnScLr4Co0jQnvu
	 vGaYs42Cnv5BQ==
Date: Fri, 11 Dec 2026 20:40:29 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: patchwork-bot+linux-riscv@kernel.org, pjw@kernel.org, 
    linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
    anup@brainfault.org, irogers@google.com, robh@kernel.org, 
    mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
    james.clark@linaro.org, namhyung@kernel.org, 
    linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
    linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
    devicetree@vger.kernel.org
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
In-Reply-To: <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
Message-ID: <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org> <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atish,

On Fri, 11 Dec 2026, Atish Patra wrote:

> Hi Paul,
> I have sent a v10 based on riscv/for-next that you can apply directly after
> dropping the existing patches.
> If it is too much hassle, please let me know. I can send the fix commits for
> appropriate original commits that
> you can squash as well. Please let me know whatever you prefer.
> 
> Thanks for rebase and queuing the patches!

Thank you for updating the series so quickly.  I went ahead and replaced 
the rebased v9 with your v10 in riscv/for-next.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
