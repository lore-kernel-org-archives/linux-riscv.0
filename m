Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFD5606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 09:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKL4LvNS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghAfdjnH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5eV6hZwxrwsZoon65AHb8ZnPKKHRDj6GQ/FiK0nR2M=; b=rKL4LvNSvfOQlyhAjpHOf7rgz7
	hyqAiCAVM2baDXzCRwUOXm0wZjIPzrX8vJ+F+sF2957LjrPbB1mVDOnXPWJXps1zNfCuUatPCraXB
	8uWwokl/TBgzSTu2BV8TqRdykwQt66jRBWhe4niAY1JZDnsIcPDxa8DklMNBoLI7btE9NF9z2mqFN
	GEYbEdDjNfkWw6hvL1gH3Ya2dKsWpNb5OmxZ7/cI1V7MspIOJzvDFEO9gxQipj7wwoRtmuLSjI8VO
	05sL8l2rKX92CIGlBxcebbv21QI/ZLCudiwuRpkmRumGYxXH19mCSt+Ds/xhTNX0jFAYOtuvnSvUc
	JwEViWAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlfV-0000000DCoZ-3PVC;
	Wed, 16 Dec 2026 09:51:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlfU-0000000DCoQ-08Fv
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 09:51:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 502A562373;
	Wed, 16 Dec 2026 09:51:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766F71F00936;
	Wed, 16 Dec 2026 09:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414687;
	bh=cl53hIxzmR758GQ6C8GeqPHktEpkQulxb9UvfnwG5jw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ghAfdjnHcXyHBfKzp5pPLvpN89x98ROYhfylM0pBcoftm1w6UY42RAxRd7Aokibo8
	 IUQshRb1JvZH96vCSyERu8w4yhvT03iV3sxRhpjwXIptkLEVMrvMEwhe7WrrOq/k/7
	 vup0k/2VXCTaW3oR+I4SZsTuITKmpWncSmom/7r8hsaqOta6erjlwBl73RijD0qtjv
	 tRMihuCVZ8dgTRTOjCxumlTSxJQyTXD9GLBWpWEOhgkzBukLigGd8WmWmMxMaYvu1B
	 XC8fLIpTE3bSBYxqQ//OnCSFa5fgQIkiCumONMiTcEhvjQconn7DCf5d0ZRykjRbNc
	 teC18+hQpJPQQ==
Date: Wed, 16 Dec 2026 09:51:24 +0000
From: Yixun Lan <dlan@kernel.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <20261216095124-GKE253862@kernel.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shuiwei,

On 12:08 Wed 16 Dec     , Shuwei Wu wrote:
> Hi Yixun,
> 
> Thanks for the feedback.
> 
> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> > Hi Shuwei,
> >
> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> >> Add a sync_initial_opp flag for platforms where multiple policies
> >
> > I'm just wondering if introducing the flag is really necessary?
> 
> As Viresh suggested earlier [1], I use the flag simply limited the
> change to K1, the only platform where multiple policies share
> a regulator.
> 
> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t
> 
> > If possible to do the sync on condition of a) multiple policies +
> > b) with shared regulator (probably doesn't hurt? even is false)
> 
> Syncing the initials OPPs on all platforms might be harmless, but it's
> unnecessary on other platforms and could have unintend side effects.
> 
..
> Dropping the flag is also an option.
> For example, we could add an OPP API to check whether two policies
> share a regulator, and use dev_pm_opp_sync to register their initial
> voltage constraints.
> 

I personally prefer to avoid introducing platform data if possible,
because that means new code neeed to be added if another platform
share same feature, but let's see if maintainer like this way or not..

I think you probably don't need to add another API to check, just
fold the logic into dev_pm_opp_sync(), adjust function name if necessary

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
