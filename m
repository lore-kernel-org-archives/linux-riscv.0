Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52085606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 23:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=knkH/rgj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl+9zyZp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PKwD22wsxsN1HO387wammWduYORjvue19fjTXiFuss8=; b=knkH/rgjB8IOEVOkQ2/bjGeRk4
	87/VKlF8IW8MFT4hBjcksDHwi81NKcC+5xW/YJVF3UT4IYx3QJ6ofxG27KNpR1tLLjTAtZPT3w7XH
	pkFpg4v8RrlpdxdhPtJ7n79gaYyZTboYxDoS7GvOHthXbUarGitfk76T43WXd7KLiJ0UVWMhxvcJF
	PAeCPwPMRzTZre2R1r28q4DixpJ+0iLqUxqg62vYi7Kf3CKgHvyw5RCBbmMfIXC8P1G9RhadaoP0p
	A+iyeER3BGSEPoPVDOWGSbBHUCAJmKtbAmIs8Hjv6//tJNtS43ah+OOU6xtmp+iPrMuY6tMR7jvaa
	Mf2fz00g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnw4-0000000GtYn-2wKB;
	Thu, 10 Dec 2026 23:52:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnw3-0000000GtYg-3Fyl
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 23:52:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72DC1417A9;
	Thu, 10 Dec 2026 23:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD831F0092B;
	Thu, 10 Dec 2026 23:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946747;
	bh=2cWDgIjLvHAAjqR6Vs65Bfu2XZGIyX+NA2gq2zchtdg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Fl+9zyZpXnt0Fzq9qlrsZP8iB0eBnJFC1HON9Hn73DblSAj8bdDNdSCqUD2G83rTc
	 Poldv+n+z5XkVxsE85Jrm0tughtOONDBXM8ShpE3oE29gKd7AlOW4duS6sI0xMCSq2
	 KuNmLZRbNm088Y3r2GTJ06iElF+hzsocJOv8BgU7W6vE0hPhdzPUCMBBCq0DT5LER7
	 tJs5DAVJK5LvcoPe04/yJ/h69yTxG6xcDKS2n9zBSaXSL8F6dlyKREWPpUDI9f9GsE
	 akXRamYwcMykNfOROWfkdk7SDXeGc9ZBRgMq2RsFq2jZHBSO/QTBIgtjjvoQsjG/mM
	 JlywvUyCyYuOQ==
Date: Thu, 10 Dec 2026 16:52:21 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Andy Chiu <tchiu@tenstorrent.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    linux-riscv@lists.infradead.org, mpe@oss.tenstorrent.com, 
    andybnac@gmail.com, Anton Blanchard <antonb@tenstorrent.com>, 
    Nicholas Piggin <npiggin@oss.tenstorrent.com>, 
    dfustini@oss.tenstorrent.com, greentime.hu@sifive.com
Subject: Re: [PATCH v1] riscv: irqflags: Conditionally enable interrupts in
 arch_local_irq_restore()
In-Reply-To: <20261110225040.1146439-1-tchiu@tenstorrent.com>
Message-ID: <9b28cc8a-f022-ef5a-9c58-4c3afe5f5647@kernel.org>
References: <20261110225040.1146439-1-tchiu@tenstorrent.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 10 Nov 2026, Andy Chiu wrote:

> From: Anton Blanchard <antonb@tenstorrent.com>
> 
> The Tenstorrent Ascalon core has an optimization that reduces pipeline
> synchronisation for immediate writes of SIE. This optimization does not
> work with register-based CSR writes, which occur when restoring flags in
> arch_local_irq_restore().
> 
> Refactor arch_local_irq_restore() to conditionally call
> arch_local_irq_enable() only when saved flags indicate interrupts were
> enabled.
> 
> On a simple nginx benchmark serving a small static HTML file this patch
> improves performance by 4%.
> 
> Signed-off-by: Anton Blanchard <antonb@tenstorrent.com>
> Co-developed-by: Nicholas Piggin <npiggin@oss.tenstorrent.com>
> Signed-off-by: Nicholas Piggin <npiggin@oss.tenstorrent.com>
> Signed-off-by: Andy Chiu <tchiu@tenstorrent.com>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
