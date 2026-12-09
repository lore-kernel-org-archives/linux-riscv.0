Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA627606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 21:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YPtc9DTY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kGBZ3uBx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=14LDr1NNeq7x7TOhmyNHQkil2el6XDKBTIpNSqSCSJI=; b=YPtc9DTYfddD25b5Id2Hr8MhQT
	zzL8QLM6SLZwZo8XYNZoZTw0NIBQyyyqMlKv9BFiGT1gHo/4MZ5m22oI54tHI5H0/6Eipe9IECDkn
	rmhLMuiaG6OWBmJuccM7kSFGLRHY1q5srahCp8M036n6mG2zQkzYJhxJDCBaCv5FpZ57dcn8Q2P+3
	zhfr3tzd1blNj2778ASq2qxVQN8GHzmq16FcK41HVNeGdQV3Ff7u9SuhctSSZUJ4wWg9grouJpDxT
	1cd0TGAR1CF1c1z5Nj3A/7RIbI2AmdOMxVRtDp9FqlBmaLbqehfL5lBEesTdrM3KplVI8TnuKnid3
	qizbpAYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPGB-0000000DL4q-1kSO;
	Wed, 09 Dec 2026 21:31:35 +0000
Received: from mout-p-103.mailbox.org ([80.241.56.161])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPG8-0000000DL4A-36e9
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 21:31:34 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jl8Cz0gMBzKmk7;
	Wed, 09 Dec 2026 22:31:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796851887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BqSYRs2f5VRXMpg2qRxJlvbydcpasncl2tpAsLuInbA=;
	b=kGBZ3uBxMRjlluvlUIG7KgGQ1P/B277mMA/L/c6iw9WX7csiiQShkcHNg+JwY4Q9pHQhcr
	0cAem4ybIcVxFn5DDloHJVOufUI+yPq7+hItdwgL1qRzQz3N/hIDKzU/gfyhjjlSaca5RZ
	/Jg6Ypkz6S7EVgbAvpAz8Ld6QjAesn51TSTqxWcdQ1vsYfEEaqos52Y87Ip0lQJkeidyJK
	MV4M911ojE+Rs8gB6pd1SDoDQ9G1uckfm6iBMiPPZ/rvs6ujDc19aS7/utqTZpVsXDCrMY
	H09SP4jUU3SKPrQmpftB/Zg4DIUMogl0wEWM5hibGWf9mDBxqhEzpPtFb5Xqzw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 09 Dec 2026 22:31:21 +0100
Message-Id: <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
Cc: <linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-riscv@lists.infradead.org>,
 <linux-pwm@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "Boris Brezillon"
 <boris.brezillon@collabora.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Maurice Hieronymus" <mhi@mailbox.org>
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: "Maurice Hieronymus" <mhi@mailbox.org>
To: "Daniel Almeida" <daniel.almeida@collabora.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Viresh Kumar" <viresh.kumar@linaro.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Michal
 Wilczynski" <m.wilczynski@samsung.com>, "Drew Fustini"
 <fustini@kernel.org>, "Guo Ren" <guoren@kernel.org>, "Fu Wei"
 <wefu@redhat.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
In-Reply-To: <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
X-MBO-RS-ID: 7e2778fc09fc7b3429c
X-MBO-RS-META: 4hbewites4sgoqop1kckpp4rxz4zfqop
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_133133_108213_80F749F0 
X-CRM114-Status: UNSURE (   4.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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

On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> Based on a patch by Maurice Hieronymus.

Sorry, your question on v6 got lost in my inbox. I'm happy with the
Co-developed-by, so feel free to restore it:

Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>

If it goes in as is, the "Based on a patch by" line is fine with me too.
Thanks for carrying this forward.

Best,
Maurice

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
