Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D67F606A334
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 19:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zoVgx5Mw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky6XUTQH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Gbthqeg/8eBGwSlUdx/zx8FTYI3wbMnGc5BmuTmNmY=; b=zoVgx5MwYQtPdx0c+Vaxkb8fUL
	sKQSs26GeaS7Vyk18b+V0aRWuPpoD5RXk9/nnULIziJ+qRbQCe+r421bIUPcxzLZ0GzcjpRLUa8Va
	tgYPn5ZPLRaPOnWJIu30kVecTjhJxyUIBQnIadANagkMZsIuotLP68Qt5P6ia+4bJwFQbPQPDTG92
	1XT7CTnelo+jtnu6c+3s/zWGNNyQsS42j8xySbWcMB3r2YvRYMjteh62vd9nkM51d+uD3oOIIAr+5
	2/oHTQzVWsywXfSG4GCYqrRB98o1RG7vbAUOxXxHYxvYNVWN+QrAWJmIBNjqVAEx+BdKDpyNHOcFp
	xdpd2spg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Fu-0000000BKxL-0neu;
	Tue, 22 Dec 2026 19:10:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Fs-0000000BKxC-2f7A
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 19:10:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4E6460DFD;
	Tue, 22 Dec 2026 19:10:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6511F000D9;
	Tue, 22 Dec 2026 19:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966635;
	bh=vEVc1wdTRl+XCMKLQYSYjY7+DCaeIbuHfh63ayLOBw0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ky6XUTQHr1waav1i4nmqYJRt1K+U/LnB3wawt50Iok911Pa5ocWwjwZfWXDR3ewEg
	 plp/GCZ2qT5OEO4maiS/eySehRgBoeDLX46Joj5kEOQhjMmwy0s0rrvCsek6jtH9fM
	 esvv/W6JmPrzABgCk7ct/euHiINhCK+J96fCSIKk8/5Ng7ze022vXf8S1n2+1isTvB
	 DsWK2euppdFocBvEfV/yTVQ9ZInVNkZcuEZDZbTCvAOIcLi6xG8pnaiJLx7S0FTmKq
	 JDs8FZfMUFywk9t42iUMnGCBwZ3wVJl8VQyBc6+SuW7ePXLu1qZzO7qqG7Ao5r3bII
	 8L3EtdEFiQh9g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FDCE3808236;
	Tue, 22 Dec 2026 19:10:35 +0000 (UTC)
Subject: Re: [GIT PULL] RISC-V updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
References: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
X-PR-Tracked-List-Id: <linux-riscv.lists.infradead.org>
X-PR-Tracked-Message-Id: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.5-mw1
X-PR-Tracked-Commit-Id: 5789f030ad976beaa78f5231fca6a6c0409853ea
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ee89c1c96ab9e4ade25f92f28ea4ae87c3730d38
Message-Id: <179796663414.1112317.17229742416981260329.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:10:34 +0000
To: Paul Walmsley <pjw@kernel.org>
Cc: torvalds@linux-foundation.org, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pull request you sent on Tue, 22 Dec 2026 10:12:45 -0700 (MST):

> git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.5-mw1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ee89c1c96ab9e4ade25f92f28ea4ae87c3730d38

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
