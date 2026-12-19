Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6825A606A32D
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 02:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSZ4HpK0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQd/lpzL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eb/h3ruWVahx3nxdeozcaklcbRTHaGgXpS3mATi2b9g=; b=bSZ4HpK0BeIQNIkvE2GnlAk/Zy
	SpXPtgRJbbVEr9TSjNVI9oWSqy6btJpgEMeZUyRID2a3sUl84q/9nBJ2wiP0WQCOYLa4Qn+GBAx1+
	Mv6a9b33HejaFoYAK4TYYmeooJsQd6YjTyZv6x2ygDWTD/L+w4/rKyRP5prWA2hrGwcKf3wcuGWtR
	zcePrItCuwkTmAvmf0lOX9SiShTKEWYE10jhksr+XBwAkwZEyLduuGdTviL0BK7e5aHzy7w4kQeaL
	TOUZ82y/+1gPQIigDpy5BqOwJJI6XHlIpnf2AZ0XLfCLgdsN332ytAjwQ3gV6CC55QD7YkANZUmqe
	Lo372X8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejuV-00000003uxq-1czK;
	Sat, 19 Dec 2026 02:10:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejuT-00000003uxN-06GK
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 02:10:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E26DD60116;
	Sat, 19 Dec 2026 02:10:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F5B1F000D9;
	Sat, 19 Dec 2026 02:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797646255;
	bh=OYZeYm3IL/kayWeHyGrANsm+q44RCkPo1Z1eMwaxOCQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=BQd/lpzLuDeKLjWrCbzR1Z7cgy72bGCITGCFeYiwS+9zK426+wkjUOjW1Mt8UtFjV
	 Czgb9GrEwzZJnSDP95bTPaWjp7uzN7RV8lZSmFiosi5teOjQb2H4tDK+f3XAgQoskX
	 Vizsh8dfC+ddjewr/DvZJpcECGZw0UUZkeI58COhzl/i0kntWFd76cck5yhYQy1Rem
	 OnUrQFkUK6ZiTcZnNKSc2fvJvYV5FqUMK8jGyNpXNhX/O5GsL5QzZWmbO5V525aKmp
	 63xRbmgT7KyKQyOawdBPLWDy2vNdnDNmC9iPHyB5PsAw94MHk4v6/ji9uLeIFOE7Fn
	 iZlDfOnjRyxLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7203A3930210;
	Sat, 19 Dec 2026 02:10:55 +0000 (UTC)
Subject: Re: [GIT PULL] RISC-V updates for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
References: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
X-PR-Tracked-List-Id: <linux-riscv.lists.infradead.org>
X-PR-Tracked-Message-Id: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.4-rc8
X-PR-Tracked-Commit-Id: f6288ceeb7ead6bd9f528a9e4c7523ece423cd50
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 01501348095533e86c662735e2b45e32950f77a6
Message-Id: <179764625518.2087866.18004075470966117003.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 02:10:55 +0000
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

The pull request you sent on Fri, 18 Dec 2026 16:48:08 -0700 (MST):

> git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/01501348095533e86c662735e2b45e32950f77a6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
