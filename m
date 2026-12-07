Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293BD606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=snmlyyEw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqTBmK7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hjV7NBD5K54AVVaZMAbxrPukrWCepYtQltrdWvQuOmI=; b=snmlyyEwO0M0So4wAMyweBLyvg
	4XU/eU7oyA1GKhhlLYFAxzAevGc76ekInlOLo/zYUAWdq4aEZkzfXpQClGZJDln1sMvoam/JSxfBT
	ZuAlZ/Sg2xAq08aWFntb4++zOi5gwhvv9knDj6Xbwc+MsinY9OuSh8G3TVFAqpTiQFJNfzdT4uiuY
	/UgZnPGMG4O1Q9SkoSEpTbhCDq/cIdFffEfWdDvE6CQjzAhBQQlWzthpLOT43ZrvUGagbl4ll/hX1
	J573Lkkh3RTLgCNi2cisexFHr2bSxC8eGfkDnUgPKdrYp8VMSb7wK32e+nM0ns8OJFJ0qAykk75mP
	neYXF5Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae9Q-000000071uu-0lFH;
	Mon, 07 Dec 2026 19:13:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae9P-000000071uo-3SjD
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 19:13:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D7AC60A4E;
	Mon,  7 Dec 2026 19:13:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622A71F00A06;
	Mon,  7 Dec 2026 19:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670806;
	bh=u1Emf0Oue3gnt+L0DhB0ZojZGwp/cZ5r0mi5/1Evzb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EqTBmK7ws31Srw7uotKB5mLIBkK0lEx53B/i/RFF7HlnPBvTrFw13Wt3xSg0LcwRz
	 DcG4H07llariAT4jJN3Z1fvqXRN1lEQNe0WrBLZSVgC63Y09NXD1TOLZEzn1rDqKcg
	 T+Wr6Upana4t/ztkuse+lqVGTyEtZvYEfrz9+9KiRzA5o9zNn4ulFYTLAmaQ894K8r
	 BNLR+k5WHPbSvbh56AxszfIgeqw4op8RIFosxdcVqDR3BuNSkXqN/SOsJi7JofcQL0
	 jTQ9E1XiCDaTdU3jluYXIFz/DVfiOYOdRuL36F7pW1aceA346ESg5NedoEr8ih/6JY
	 ZLOoEsPAmFsEw==
From: Conor Dooley <conor@kernel.org>
To: Jamie Gibbons <jamie.gibbons@microchip.com>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [linux][PATCH] riscv: dts: microchip: update SEV kit memory map
Date: Mon,  7 Dec 2026 19:13:20 +0000
Message-ID: <179667079345.2763670.16549048946481523170.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207160040.115319-1-jamie.gibbons@microchip.com>
References: <20261207160040.115319-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=712; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=YpAeiF1h5T/DcG7Oe6DSWO1ecHZysQWtqt8gT2gwfD4=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNnirAFi/Y/+nzlnvPTUWrPdH4wfvJlnH1V2ZG7L+cfdM 3e8jHf53FHKwiDGxSArpsiSeLuvRWr9H5cdzj1vYeawMoEMYeDiFICJdP5h+KeVqeXB55vVwrv+ lPHFkNPWxWdDsz7k/UiW0HqsMp8hdx3DPwUPt8k59o/PHT345ty2QyHvj+4SVVvozRlZcDyv7Vz cek4A
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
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

From: Conor Dooley <conor.dooley@microchip.com>

On Mon, 07 Dec 2026 16:00:40 +0000, Jamie Gibbons wrote:
> The DTS carries an outdated memory layout including a single memory node
> (ddrc_cache at 0x1000000000). Replace this with the current layout as
> described below.
> Describe the SEV kit's cached DDR as separate low and high memory
> regions, replacing the previous high-memory range.
> Remove the obsolete fabric buffer shared-DMA-pool reservations and
> reserve the 4 MiB HSS payload area at 0xbfc00000 with no-map so Linux
> does not use it as normal memory.
> 
> [...]

Applied to riscv-dt-for-next, thanks!

[1/1] riscv: dts: microchip: update SEV kit memory map
      https://git.kernel.org/conor/c/f93719510594

Thanks,
Conor.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
