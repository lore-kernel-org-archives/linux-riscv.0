Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A0D606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 01:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAxt/m2O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrwNxUwt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=roaYdBAtfJhzzzBVZRCSe1/+A7tZj1YJyK/+QPhiEO4=; b=TAxt/m2Op5emyxJFX5r1wQ1N3z
	BxAoqJDbGm4ANv6LoT90H39KU8VxkY944b4GY7fuMTmDss6zB1utkDDtVsH/vkncogdrySh/q24KG
	19Z66YrKELU6Oc8wWuQTLVedI6BTcys3YNyhZhbKflKhLiKCmlqT/cTdvRf4MrIxgWvPlPAH96pQO
	I1qpaSMDllRcc5ChzH1Cckobp772YWMATU5UqQQthjNXrfz02Ap68Fejj23Cwj9VJdJtFislc1+fE
	ParJWOZVuLHZ8GZxqlsuBtSKO3ic2kNQyf7MGoZUvKJGZ00EMATvEq0tq+u7C4Oon0bjKy+BaGiPo
	Jd2yJSkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYw6d-0000000DB3n-3QCr;
	Thu, 03 Dec 2026 01:59:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYw6c-0000000DB3B-28Ja
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 01:59:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F9DA41664;
	Thu,  3 Dec 2026 01:59:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131F01F000C1;
	Thu,  3 Dec 2026 01:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263169;
	bh=Os/Ph165i9WvetBlj4xaxXrGtLfVouk9r8I8Z7KKRbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LrwNxUwtp1LjO+YVbTgisNT0XX6LLn1XWrcSinEHZRF0Hn5AwrjIcdgAERucm4CDr
	 1IPHcbYqdqy2hdqYy4vVzH1MS7h3DkeNg8s1UJ864GM5rjA9OFk7gG3qvfdkCSTfO5
	 zRLNrQ+4o55UTVIC0keTyRh7jpiSezkRk3oyTNIsp8POff/ksYdCygudeTfb5taomk
	 UGo42tzaPnK6OiEdp15o5+SnyW32SS8w84SyYZuL4kDjjcecikmTm0RNSAuDLXL7so
	 fPJpkgIMqwOJQeHfbY3sVkuyMjLBu//6PtmDR2yBZbVz4UIBH1xkOI3xUh1xpL+C9c
	 mls1kQO1qSB4g==
From: Yixun Lan <dlan@kernel.org>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	E Shattow <e@freeshell.de>
Cc: Yixun Lan <dlan@kernel.org>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH 0/2] SpacemiT K3 use 8gb memory size on CoM260 and Pico-ITX
Date: Thu,  3 Dec 2026 01:59:25 +0000
Message-ID: <179626306151.1491709.2726071524822410220.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261115195112.32120-1-e@freeshell.de>
References: <20261115195112.32120-1-e@freeshell.de>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 15 Nov 2026 11:50:58 -0800, E Shattow wrote:
> Adjust from 16GiB to 8GiB memory size configuration on CoM260
> and Pico-ITX for compatibility with 8GiB/16GiB/32GiB configurations.
> 
> It is expected that the bootloader will read EEPROM TLV value for
> ID of the EEPROM part and adjust the device tree node accordingly.
> In the simple case where adjustment is not performed however, then
> the previous 16GiB range may overflow a 8GiB DRAM optioned board.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] riscv: dts: spacemit: k3: use com260 8gb memory configuration
      commit: 620188e57e867ccc3da82454fadd3d2075c829cd
[2/2] riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
      commit: 2fd3e011589d0a340c31884d59d1df3403ce4526

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
