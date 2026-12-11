Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0199606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 01:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1kLOvnlM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diaOhQJF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NWgiacd9jJRGDyB8Rhzs+mDlHlXzvqn91pbuYX30I4A=; b=1kLOvnlMYAkT81Vm0kLOLKfUjp
	qTlqg1C1XvCcDRXAnd8W3ze/RU/Uwf+hTvJSZP7HTd8kJyQ85AMoHfI1tNMOQ5MB6D+vo0m6CiXFp
	YZooJb3FTIUrR5CVz5dlKgsxZwfCLH3yQyzxRZDp0x4TTfK6a6uUp2gAEg+MaHeG4a2sOJuQ8bpuB
	QOidUvTOo3DrOkHZoR2n43lw1RexOr8lVLoURvHONNaYmKa+iTN/h37a1Hvd+okqamXuvtEZECGva
	gZGqpUPZtSdq2ZtO7oic75ilI+VPqgeaC0YNo4H22e+tXblwGSrt5S3Mm/Wbvo7EoRidQHFSwQd/a
	daAfnH4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp9F-0000000Gyog-0Qgp;
	Fri, 11 Dec 2026 01:10:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp9D-0000000GyoZ-3Q9m
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 01:10:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC0FD62285;
	Fri, 11 Dec 2026 01:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6171F0092B;
	Fri, 11 Dec 2026 01:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951406;
	bh=XnBhp3Wk8zVa6UsS7OEExQEJ1ssCTx+8oJD+LhdRYts=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=diaOhQJFeWYQ3vZZCMSsWOI14d4sQf2YhXfncLrZkiW1OOwkahAhJ0hFBKmZ/+z/Z
	 zVQyfCe3iUQJg7yG3bkHVFwRdaSUVHvvoUIOJ6CF54ciGxyzrKrn6SL61RmqIIYiIQ
	 wZXLNoy9uSZQlyKIcI3e+/sjwGhjzkkjB6MyjNyPjubIMWvkpGMbGXJPHt/LZ6EtrW
	 Obxu+h/XIURy1mk+kgToPVAe4q5C1ZpvCLXuYALgVK/GhgmJQ1VfejHEsO0FH/7SBu
	 HoyQ7P+eOE8wb1lrnOTEex+pkb6yuTKWCRW1T0PYxBxwpmujjO23+j7dU9JqXgl804
	 wcf+/WKEiynag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AEE3804CB8;
	Fri, 11 Dec 2026 01:10:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2] cache: sifive_ccache: skip disabled device tree nodes
From: patchwork-bot+linux-riscv@kernel.org
Message-Id: <179695140515.3979165.3316284054689516803.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 01:10:05 +0000
References: <20261117142317.1679285-2-thnkslprpt@gmail.com>
In-Reply-To: <20261117142317.1679285-2-thnkslprpt@gmail.com>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: linux-riscv@lists.infradead.org, conor@kernel.org, jic23@kernel.org,
 pjw@kernel.org, samuel.holland@sifive.com, linux-kernel@vger.kernel.org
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

On Tue, 17 Nov 2026 16:23:17 +0200 you wrote:
> sifive_ccache_init() uses of_find_matching_node_and_match(), which may
> return a device tree node marked disabled. The driver can then map and
> access registers of a cache controller that the device tree marks
> unavailable.
> 
> Check the selected node's availability before accessing its registers.
> Return -ENODEV for a disabled node, releasing the reference through the
> existing error path.
> 
> [...]

Here is the summary with links:
  - [v2] cache: sifive_ccache: skip disabled device tree nodes
    https://git.kernel.org/riscv/c/e0d7b913e59b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
