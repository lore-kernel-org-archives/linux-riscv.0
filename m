Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90AA606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 10:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4ooVyIs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdFrsKWo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=51C9cJbo+GzDH7hKTYHvMB9qsBGxtO81lwqOo1bQDOc=; b=g4ooVyIsuQjMYMhfi2cdUqCchN
	iu7O9qQG5i7fEjdYpSwYzQpIVAB5zgaizw43RIAN9vYBexXqozRnpJJrhuLIgZrLlIHH4veP8ukNg
	btGQoeRZxow8ajNER1R9u/GfO3nvbg+euN9Jz0/7JCwAUsRChCbfknItFSoycjLYXSNACu6oPhpsy
	77+n8NukXJrZrLeUjZhv81d2nnhMSYhL9ktEEWLg0VcEegmXPdYVJbFCNSRWTzrtgKKyeaTbAb+HK
	irb6pxDBwcD4cNuvBe/8JJIs/EjRfkPJYSaoAaK5VW1oNEHG+x1nWP0N/nhe+EDektrpz8cvTLE5K
	MrdSVGYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3h0-00000007BkP-1uDH;
	Mon, 14 Dec 2026 10:54:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3gs-00000007Bia-47Wl;
	Mon, 14 Dec 2026 10:53:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A0D262076;
	Mon, 14 Dec 2026 10:53:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3A81F01564;
	Mon, 14 Dec 2026 10:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245637;
	bh=KyjIY8dt3+0tyvZogJZPDQ9CtLhCt8W/pYVG/asGfzg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HdFrsKWo4vyOH8HLtXHa7Z2VU9rLPqYgrjrMvi1oECtNbEHaqTzpp/eOozdaHd7QU
	 PgitCzoQ3+nwg5NsjTMOfai5p85D7vReL4Uw5yLlnKKmPvMih4qtR9GL/2ObdcbpvN
	 GfQAX8U9qkC6/sbnKzvws+irKMhh6tVlXb8+mFV9Fjd9NO8tf05IgJqHQ+qaQKSbPq
	 rAwIu7z3RFStMZi6eGmcZSVSokK06mt7w7g/NdmGkcV4pfpv0on9AY/RaDJV6Xx62x
	 1WSs5CIKluFMIm6E6F/EnWcUtKTAoDTra3mLGDulAG7nttFiCCI2H0EZaohMUD6U6H
	 Gw2k/K3iLz4AQ==
Date: Mon, 14 Dec 2026 10:53:50 +0000
From: Lee Jones <lee@kernel.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>, Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and
 bounds bugs
Message-ID: <20261214105350.GG4353@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
 <20261214021032.2367687-1-jassisinghbrar@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214021032.2367687-1-jassisinghbrar@gmail.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026, Jassi Brar wrote:

> Applied to for-next branch, thanks.
> 
> [1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
>       commit: 9cdb12c0225d
> [2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
>       commit: 8fe25d747b31
> [3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
>       commit: d4f6c94319de
> [5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
>       commit: fa59fd7d2997
> [6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
>       commit: 88bdd31b74e7
> [7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
>       commit: 41cdea157165
> [8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
>       commit: 0621adb3ae25
> [9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
>       commit: 44e07978690b

Lovely.  Thank you Jassi.

I hope all is well with you and yours.

-- 
Lee Jones

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
