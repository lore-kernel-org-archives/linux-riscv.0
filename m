Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED02606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 02:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2qYK9/wS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTWjlz7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YQ1+UlXwNhyB6wBWtna3SMH52c1YHQGW7zKynoEgqkg=; b=2qYK9/wSmqOAW5/tUPev7O18+k
	zsk0IqUQP1yICV6vpkU+/uDyC0B6Zt1pDcqj/3eX7QtlOkU+r9uyBWGDMUjBwTK5kmww9lJnYPpYe
	awkmgH2cuMp6DmX1fhTCDc90gSZXKbszl5b688g+ZUPICYW/rHi825DFc4SknwH4qnt+koHysv5qm
	wnhv9FFP8Ux3O4hWy1lvfgRHmNEo9g9Lp6qaSlGY7iyKFWyypTx3Gt9WW0a4uAJbXIa7UX/GhDhkI
	BKYHCC6+M1hjvsqKRUCgwQmDgeXjLDvaOMo0BqDjJQ5XzL8iWFOKCPGoMWMiJWCDBbacOPGfqnOc7
	wbi1FQeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwKp-0000000DCWq-1MJA;
	Thu, 03 Dec 2026 02:14:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwKo-0000000DCWk-3Ivv
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 02:14:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 426D843E89;
	Thu,  3 Dec 2026 02:14:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D2F1F000C1;
	Thu,  3 Dec 2026 02:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264050;
	bh=8YjokoRel06DnOA8MkzsNJGgNqabKmARInfR5ZvwXPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hTWjlz7WeTyi1vZtgSWmufyW1Zy6oWIS5bMerVx/3WYboc+fxqS5RB2p4LPQHh4Pu
	 dkejzcLxiEQ0c0orBfraCo+xH4s4nkRnSZYl+Xi63amDEmoZ0CeRBM+HeszImKOet9
	 cRYNcmgHJUXBVQ/Q+pUfucQrTsXfMh0GkgbuvPyfOmeVLBgoGzFXBlw4TsLKhsR1Vz
	 ax9bsSIT50z6+RZ7hr9mg1cR40ldJDNmG6Sj1eLSCCFxagP8wX9na8O/Hh7TrYGV5S
	 DCaj4+z73bgFVAS7a1742CZL5EunUwq0NBIB5biKPInT0fQQMVUz7HgfBQFAG4p5b1
	 Eku3TTkhnkOKw==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Yixun Lan <dlan@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] riscv: dts: spacemit: Some minor improvements to K3
Date: Thu,  3 Dec 2026 02:14:01 +0000
Message-ID: <179626398284.1501460.692683073389952154.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261125-09-k3-dt-minor-misc-v1-0-dd887a8eb326@kernel.org>
References: <20261125-09-k3-dt-minor-misc-v1-0-dd887a8eb326@kernel.org>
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

On Wed, 25 Nov 2026 07:46:13 +0000, Yixun Lan wrote:
> Some misc changes combined in this series, the first three
> patches are quite minor and obvious, the CD pin patch fix
> an issue in U-Boot side which request explicit bias settings.

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/4] riscv: dts: spacemit: k3: Rename PMIC node
      commit 7014d2653ac9309118a71fa8002acc9f8c04d0da
[2/4] riscv: dts: spacemit: k3: Use Pin Macro
      commit c3e12d0df93a3b5750b2d99b10b4100ec3fd4485
[3/4] riscv: dts: spacemit: k3: Add alias for MicroSD Card
      commit e1b2bedbc5143380458e1945b50ce5adc1996047
[4/4] riscv: dts: spacemit: k3: Set CD pin bias
      commit aecfbc28a7012c0995e8d384ba17966b08fc81d4

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
