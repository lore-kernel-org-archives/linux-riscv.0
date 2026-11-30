Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58C6606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 17:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ERest4w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQKvG8Ef
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U4ejSO40cK7ZjbNu4mpkTrpKsuor4KmmthGxUZnaIgg=; b=1ERest4w23Gj61ovEOntQMAmAe
	MhJSi/C0KATxZHFPwfLatMOZlFXug3BRkUVUhCGhUeFIzrwUUsuaRVMdzf17Bl4eJO/FsU+niVTHB
	588QPWBzVjZgBsm5wCWagWieCU7xvQ/9Ow7BESI7KLjXAW2bf7w9ZGI6yL29RjLESZkKy01MD0asw
	8LjoMC8wFDVPwTGEcvGC74Xb18MyXU8TLNOtN/Z2pxClM5s62pB/x7prL0xyDGD0uaZ0PxKTtDtVo
	VAAsVaPh/7MFmcPpxsRwS/Jn6cEIP+Wxdc3hIgZFZRbbbyUet2T6+sDzUWxYomVCPLUzCFk81sCBO
	0qK8fnHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4w5-00000005Mk5-3Iws;
	Mon, 30 Nov 2026 17:13:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4w4-00000005Mjw-0tRt
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 17:13:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E72B62266;
	Mon, 30 Nov 2026 17:13:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DF41F00896;
	Mon, 30 Nov 2026 17:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058783;
	bh=LIZiLzghnMX05X7ybNG/eEgWjIa6oec3kNW+5rmb7nk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gQKvG8EfOBSpZfNn4AJSkBm5sVr5xbcFUlokOZnkfeR8snN4RdR08phKzVaC9tnQk
	 F4mLOgp81cL6vWdu1NWK2WnMoLaRRLuVbrNZSfKDOiTaCp0AbygYr/kvqeBBPqEh86
	 TZ2RAILGxIzZaejv8GRMBwQ6jJRY57REV0tQcmA+7QGDGW7C8SCnNq4np4mjbgVHCS
	 6atjUIxM98wEFwUE2zIGnkNpuG/xf1oRKBGUjt0zFTOxE97jEhtV/ursZ30PtH5p8C
	 ueuHq0/IFMb0uU6Wk2q0v9Pc8vSTAMNO1ckgPUKm6VOYAAhB8+K3Go5gmYLoPh//NG
	 PK/ugCYASPrfA==
From: Brian Masney <masneyb@kernel.org>
To: Drew Fustini <fustini@kernel.org>, 
 Joel Stanley <jms@oss.tenstorrent.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-riscv@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261127132958.2714501-1-lee@kernel.org>
References: <20261127132958.2714501-1-lee@kernel.org>
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
Message-Id: <179605877490.299249.13471450427265030237.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:12:54 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=320; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=Bm9+HITgJ2znaIoHPOrBggWUHFh5C7UxzM7vht7NKg8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ51838cFpQ69znn+Y5cx80Ki7q1tAL+3cgLX6S5Mync
 bZPXD//6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiX+8xMszb31o4k/HLjC/6
 letk3e9uOr36wtIPtaxC55I0ZC8ydMUwMlw+YX1hWeffhZ9Xad6Zln5C9Tj/3Kn9RU8FEs/v3rk
 635cLAA==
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 13:29:36 +0000, Lee Jones wrote:
> clk: tenstorrent: Use prepare/unprepare ops for Atlantis PLL

Applied, thanks!

[1/1] clk: tenstorrent: Use prepare/unprepare ops for Atlantis PLL
      https://git.kernel.org/clk/linux/c/beab724407a8

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
