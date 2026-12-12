Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB7C606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 19:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdVlrzKh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmrf4Vmg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vyC2exvYe4920/ssKv3WXG6alxSIqXTlZS2ZreVsqGw=; b=jdVlrzKhXug0Om5TMGWq21j402
	C1Idl+6hoZ4UQBuo6pLbp/+DtKeYd5aDIJ6n3wWRQKG6MOmrtFCZqTz7IUPvEHjwySopDQvfJzDlK
	2us0rMwP3GSi/M3PqcKOBQXX495crRcwTJgOakTczBIml9CCdo89p0kPAKJyZJbk1ylw9/l9vIgSd
	I0XWFbSJgHP4muNiZDjlKeznCZ9Mw8FgMP1M/JjvrxlHhFVwsRqBjAQEfblMRf0jyOiYus1+xc47G
	rEeuTDcal6orjf1NGC6KhgR6kNqAf4eo7q83ySW6xHKOI0mrSDQosNBVaeobVcAcgHH2Vy40R/TF4
	myc6WAhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSx0-00000003XO0-0c84;
	Sat, 12 Dec 2026 19:40:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSwz-00000003XNu-0jTU
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 19:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A16360093;
	Sat, 12 Dec 2026 19:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF89B1F00936;
	Sat, 12 Dec 2026 19:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104407;
	bh=6WQr6Md4iaZ2ZEBa/l60B1WCwPueqRt84nUsOTQQFW8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Fmrf4VmgUCSKzU8Tw5xjHrnJArpynoiP6aT8u9jjFK5mmFUQRgIM3mhU8XMMCNrvp
	 iPcNTvC3UJBpxJ9+z5kuPjk4f7obO8GvcmQkvVga+Qzt+MpthCrk1wJvkxn2lhDLPs
	 ke9x4iYrYncS/s1mM0JpOJjwnALkEJOXXW1NI7/UEgMYx6Y42qLuoMYyj8fNH/VE3D
	 Fnui5ebVAZ0w2itBq4Siv+ZS0Nx5bqjCKrsPzIylnwyPR265HGiExzh7a5Lu+5JHSC
	 paBgeJ2bKxkAiNts4YUUieatEUMPs7yeKvGMOkDHgjdpM141VbtqwcrSohRjGnnIiS
	 +ysxF39GHasLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C313808236;
	Sat, 12 Dec 2026 19:40:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] riscv: Always inline on_thread_stack()
From: patchwork-bot+linux-riscv@kernel.org
Message-Id: <179710440665.1458355.5741554797182192162.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 19:40:06 +0000
References: <20261012204211.3351-1-kmehltretter@gmail.com>
In-Reply-To: <20261012204211.3351-1-kmehltretter@gmail.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: linux-riscv@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, guoren@kernel.org,
 andreyknvl@gmail.com, glider@google.com, dvyukov@google.com,
 kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to riscv/linux.git (for-next)
by Paul Walmsley <pjw@kernel.org>:

On Mon, 12 Oct 2026 22:42:11 +0200 you wrote:
> With CONFIG_IRQ_STACKS=y, GCC may outline on_thread_stack().
> CONFIG_KCOV_INSTRUMENT_ALL instruments it, and do_irq() calls it before
> irq_enter_rcu() increments the hardirq count.
> 
> Normal KCOV records this interrupt coverage in the task's buffer, making
> results timing-dependent.
> 
> [...]

Here is the summary with links:
  - riscv: Always inline on_thread_stack()
    https://git.kernel.org/riscv/c/19ffc5c0e4ea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
