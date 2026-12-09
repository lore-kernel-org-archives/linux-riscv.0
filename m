Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4988606A32E
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 22:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y6TW/KBZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaoYG6Vy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C2RbaydUBf7EZXzGvNiuNsu7RfYHbiNA1I/rug9LejM=; b=Y6TW/KBZ0uDGy5vWpWGsqzPFBN
	JPiZdB6rEq/Zt4/yoxSg12Teqfa8qPRBimP6DNLWyLkg8agWQXyZBm8kZfOLFw0d545wvJirmF8gh
	KedwSPm9zVruewYfQE4+W2vz7vSrMDBWBpzgdMG5oZMMgC2HGlJIH4LKwJ3hZV8q+oP0Me3ttq7Gh
	dykM9UY0N6wyCg2bZ34xBZCAo/9NBJSOPDqdbXi2lHkLiZlA94lfCTRAeH8oVGjHwEUOcq6s3wEwp
	09a5A50uWmEi0+CTdu+zaqf8mNbRCxiV7HelXzY6Gl6lD3bOHdagOIN9TFRK+qKkxTYgprUDW/3rT
	YcCPzbFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQ1T-0000000DNkI-3z4N;
	Wed, 09 Dec 2026 22:20:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQ1S-0000000DNjm-12IK
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 22:20:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8E8F40489;
	Wed,  9 Dec 2026 22:20:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BDDF1F0092B;
	Wed,  9 Dec 2026 22:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854825;
	bh=r+1fqgDt4+ME5MAlYqmeXG2CMfOwwhb+EOHepF2DssY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gaoYG6Vy7pEBQQtokgy5DZtnWrgRCK+OQz8dLoSftl6GskrQwGGsXWo3J659HUEMe
	 5UojdUa5DVBma1WGDs0/EMbnOJ2GYgTZIFR6Qb+9lS2Vw6kLD+M4ZQwru3aRglJSBv
	 hEg9bNLb+h5bxMsYZJh7E7TBiB/xNQMPM3u5cL5FeSrcqhnH79WK2ocmkmvCaKChZ8
	 hsqsFbCY8riJ60c8mHZh+MdrWoHbf6NMAfYN7j7RmsTwhjua3FJ4ct/Qwgegasg9B2
	 P6MXxHfOP2AWtbakkVFQ1VSCpNx6gioiy8z9XAgHQHVYfdkFiaP1MT5UUWOql17/8R
	 6IqcfldISGCJg==
From: Brian Masney <masneyb@kernel.org>
To: Yifeng Huang <huangyifeng@eswincomputing.com>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>
Cc: Brian Masney <bmasney@redhat.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Min Lin <linmin@eswincomputing.com>, 
 Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>, 
 Pritesh Patel <pritesh.patel@einfochips.com>, 
 Han Gao <rabenda.cn@gmail.com>, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261110-eic7700-tcu-aclk-v1-1-72db82bf59c1@iscas.ac.cn>
References: <20261110-eic7700-tcu-aclk-v1-1-72db82bf59c1@iscas.ac.cn>
Subject: Re: [PATCH] clk: eswin: Keep the TCU AXI clock enabled
Message-Id: <179685475442.356087.13193380496049097393.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:19:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=282; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=kcp2/iTG8DQJ5A010V1h1M/hA5C9RPzXPZsLrFO5vyg=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlrygKnFF15dh0/vXsRSbdcedm1KzniLxrudqv4l/kv
 SC7xnSejlIWBjEuBlkxRZYluUYFEamrbO/d0WSBmcPKBDKEgYtTACbyvoPhn3rsLsbCCO9ju15N
 Ltt1KOi3l51K641c3UajzvzinR1bJzMyHPZhD9ox02zime8rzk9+qS9Q0nac07ZhBpNCZMPaBSv
 m8wMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 10 Nov 2026 21:32:05 +0800, Han Gao wrote:
> clk: eswin: Keep the TCU AXI clock enabled

Applied, thanks!

[1/1] clk: eswin: Keep the TCU AXI clock enabled
      https://git.kernel.org/clk/linux/c/0b5599f825e5

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
