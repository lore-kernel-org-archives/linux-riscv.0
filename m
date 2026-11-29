Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A8A606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 05:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EzBYqP5r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgy8iBZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/CV2hiaSDkSMg9ALFaqostO4sLnkDGvvhP8Ny/CILQI=; b=EzBYqP5r8xFaF37VjHbrHv/lpJ
	hiavy9XEEWTpQNiCQmAHixzO/ssKJLHzy3o9usVuy7rCtLFPf4D8k8+XFd6g3Ufkeq/m2T/4H5i1N
	YgGfE11LFcP32hR1gEEVLr/uqU78wO70Exv9cJd/XP8z8JjNgave6YvqeT6PCjj7cni2VjPTJFDaN
	ICgBoPlqr7R9sDcfruM/hZP1F1F7KMl8cLVCNiH63Vw1vE5xyOG0dq0Z703EKCul81QZG+2rtRBec
	j4V81p/L8njPQRDjf/5Rr/rAjvUpR7zb+46OlY0i3mEz5jZ4zSYXQQX8nYeAD3kxs5WZfir8mhPL0
	rf2QiWoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXqE-00000001blt-2Ywq;
	Sun, 29 Nov 2026 05:52:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXqC-00000001blm-3OMF
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 05:52:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D31524472C;
	Sun, 29 Nov 2026 05:52:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91CD21F00897;
	Sun, 29 Nov 2026 05:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795931566;
	bh=ZhAb32dMYg6GyOOP52jJ/+c+mJX6a5ydMbxZX/G1HvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mgy8iBZDUQ2MghO+Sw1SdZDg2SlTOttnwTGZcJOH0cFUFVUYaH69Liakn/xzSkLdV
	 mMZcFfbVbBLg3ibpk9/eI03oC2/L6gCOSZd3XLirX8Q3lhq/WsaFoIIaaZ8KmYrcOF
	 I5yrEl3o1BlBagGZQMSOBN6iJB27P2Oz8deA0/8CFLHLntKrJT8ZbSpa5V51tsK0kS
	 PyCMEPXYRiJGICczn5LiHr6c68ujfvWueeelYyw3rQlCp0/+uFfTW5DjbaefjIuK4K
	 ldzwi/gCVT2FN50SiZgGy7q1oW8SIAkmzs5iwgVWcj5QSb5csqJgtfhrk9BRwGLUoS
	 aLObLLwLIn29g==
Date: Sat, 28 Nov 2026 21:52:45 -0800
From: Drew Fustini <fustini@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Joel Stanley <jms@oss.tenstorrent.com>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
Message-ID: <awu9rfdD9BpYDGVX@thelio>
References: <20261127132958.2714501-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127132958.2714501-1-lee@kernel.org>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:29:36PM +0000, Lee Jones wrote:
> The Common Clock Framework invokes .enable callbacks in atomic context
> with interrupts disabled and enable_lock held.  In atlantis_clk_pll_ops,
> atlantis_clk_pll_enable() is registered as the .enable callback yet
> waits for PLL lock using regmap_read_poll_timeout() with a 500 us sleep
> interval, triggering a sleep-in-atomic bug via usleep_range().
> 
> Convert atlantis_clk_pll_ops to use .prepare, .unprepare, and
> .is_prepared instead of .enable, .disable, and .is_enabled so that the
> PLL lock wait executes under the sleeping prepare_lock rather than
> atomic enable_lock.
> 
> Fixes: 23c8ebc95284 ("clk: tenstorrent: Add Atlantis clock controller driver")
> Closes: https://sashiko.dev/#/bug/linux-980395a6-f282-478a-bf18-b5695a725735
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> v1 => v2:
>  - Switch from .enable/.disable/.is_enabled to .prepare/.unprepare/.is_prepared so PLL lock polling runs under the sleeping prepare_lock instead of enable_lock, per Brian Masney's review.
>  - Keep regmap_read_poll_timeout() rather than switching to the atomic variant.
>  - Drop Anirudh Srinivasan's v1 Reviewed-by tag due to the implementation change.
>  - Drop the other patches from v1 that were already applied or superseded.

Reviewed-by: Drew Fustini <fustini@kernel.org>

Brian - should I take this through tenstorrent-clk-for-next, or are you
planning to apply it?

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
