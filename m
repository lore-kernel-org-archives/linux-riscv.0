Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226ED606A32F
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 06:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igaFV7LR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtBb9xfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O0Ga+USqSaDPeb7F7iMlgf1SpGkE7hxPHy8Ae/F1RWM=; b=igaFV7LRZdqDAF9Qe0QbL/NBzA
	VPaR025Ybo0Z4UOIMRF1ZlK0F+uwyX4yDRQ1P0ic2YgcQ5MkBAUkArkYBgG01wfbi+2iiFej9nOp4
	FjhBfbWFbq8eCoRIpPOmc+/fISogtdhvujD54VDTiGS6bZ37XernhoyTz0XXEUwupERDPJN7VE7X7
	4aA39UNk12fq59IUrvSZhXEyoD23yg0WnmZT23s49ab5Lasub7DMQqO3rAcNxudolbh0MXkyRKumn
	PZV2Jonk75MAS8fvvBc0qmnxLT8tbElw9XAoERs7dDpmBFzkxPtvTGY3zL+Sr4Ys2ny2huXsbcfzW
	IA/Ikn8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHTh-00000006ocp-2iR5;
	Tue, 01 Dec 2026 06:36:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHTg-00000006ocQ-1hc7
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 06:36:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7955161F01;
	Tue,  1 Dec 2026 06:36:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CA31F00893;
	Tue,  1 Dec 2026 06:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106995;
	bh=mQnPiBNIOywt6OBaKRFUzPeXc+/nfxbgwM9wj/KhgdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JtBb9xfkKRjPPKE6iV7AVEV7okfVbwCESA1e0bFv6f1zAsbW1rBw9LHpATjfm7Br4
	 jw454LjbQyPnDNXW5uxuILH/1u0UshtrSTjt1hwxVLt940b+ih7+03hhsNE7CD7ZEn
	 ZRcXImtcbOThXdh1xhcf2XZGJRVoyXdoxyXME4YdYal0kKz++rReXldcBW20bAziY7
	 42PhfWEl6vxo6YERBYZy77X1foir4uxRvhbfgma+Oujz2NgnAt5nE8wCkN5BmBXg0B
	 IB/o692XySGXAmBVYnztwWnPmcemhdIY5UwjaLMb4hzLA3hLhhALBX/aNUFpqS/FPJ
	 urBeP6dCoEa0w==
Date: Tue, 1 Dec 2026 06:36:32 +0000
From: Yixun Lan <dlan@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Long Wan <long.wan@linux.spacemit.com>,
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 0/7] mmc: spacemit: improve clock and tuning logic
Message-ID: <20261201063632-GKF27669@kernel.org>
References: <20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd@kernel.org>
 <3973e934-df9f-457e-bba5-7dea5f782931@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3973e934-df9f-457e-bba5-7dea5f782931@intel.com>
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

Hi Adrian,

On 11:40 Wed 09 Sep     , Adrian Hunter wrote:
> On 02/09/2026 11:04, Yixun Lan wrote:
> > This series includes some bug fixes and improvement to
> > SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> > clock, tuning logic. Most of them are quite independent,
> > but put them together here for people to easy review.
> 
> Please cc the authors and testers of the fixed commits.
Ok

> Also have a look at Sashiko comments:
> 
> 	https://sashiko.dev/#/patchset/20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd%40kernel.org
As I've not seen any reply from sashiko to the mailing list or even myself, but
only got above URL link, so I will just send out an new v2 with fixes, then address
issues if there still complaints.

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
