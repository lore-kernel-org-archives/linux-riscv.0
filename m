Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC032606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 21:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xuH11QtH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZX41Ajo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KMfrsPgmMpY8bcRgn8JMq3OUVNI0OHieh3jie6fFKkE=; b=xuH11QtHtTZeYV0GS8htrttvAH
	f49hR/hMqof2v7dqF/Ap7Gq3bT+KF+nJEmIwSe6uCcWvdt4krZcXotd94ggtTAisRrz4NFn3GKTnd
	2gsfAkDcdeAoXikQh3ChG84nmkR1YWaOYLNFpczA+Efa5NrKfbfup2A3VE4GOUfjRvTk7T6TgCN9B
	D/Xj5toxACEYrcSF63Pdqc2vph/2uqn1rtHClMPEt7BpXAp5jlZchjmFYJemgAk5sw6/E9WfHir8Q
	sYD+qCXmOOhQ/ixISd0TK/tKmKpMy19jVfIsfNgpgGf0lR3m9ZKWQ9zfKiJy/qaMreIi5iULDXzN9
	TKHqdJCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm9y-0000000Gkyw-0dlx;
	Thu, 10 Dec 2026 21:58:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm9w-0000000Gkyk-0FOV
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 21:58:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2856960107;
	Thu, 10 Dec 2026 21:58:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BB21F0092B;
	Thu, 10 Dec 2026 21:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939918;
	bh=tZCbNZFdnStMQ3CwjT5bHCWrhGaA1k+QQj/6r/Z0e4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oZX41Ajol6vmX0Toi7XCqL31NMH3TQFc1bP/Rm7HitkOPUpGQLLmUowCVyHF1T8mB
	 2tlr7vFyG8zJDEN0eG5Dz1N8pwjnBxpZm0BY02QvJjDWk5ujw0qLeec/7QnucCFtIU
	 d62vVOBL/+JX1xKLJis8IpuyZSANZj8WMtQBBoLcU/YVpiNdXkcFDUqzO3gwn2nVwG
	 qPcNw/lrcH5ztGCnF0y+YruK2Y+IF42AATAwXenQL5RMcRcCkugJbCf5PtImGaELzW
	 1FBaVNSkN4JYTTOzkLErr5juQACO/omBIsF8oxCjWiQvEhU3MxuuRTZlDFKxSZuKNm
	 eqnv690GKtlcA==
Date: Thu, 10 Dec 2026 21:58:36 +0000
From: Yixun Lan <dlan@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 2/2] scsi: ufs: spacemit: k3: Add UFS Host Controller
 driver
Message-ID: <20261210215836-GKF94693@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
 <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
 <03f99ae1992a421386576c364b339a27ac5fe443.camel@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <03f99ae1992a421386576c364b339a27ac5fe443.camel@pengutronix.de>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philipp,

On 14:02 Thu 10 Dec     , Philipp Zabel wrote:
> On Do, 2026-12-10 at 11:06 +0000, Yixun Lan wrote:
> > SpacemiT K3 SoC consist of UFS (Universal Flash Storage) Host Controller
> > which has features compatible with JEDEC UFS 2.2, MIPI UniPro v1.61 and
> > M-PHY v3.0 standard.
> > 
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Tested-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> > ---
> >  drivers/ufs/host/Kconfig        |  13 +
> >  drivers/ufs/host/Makefile       |   1 +
> >  drivers/ufs/host/ufs-spacemit.c | 610 ++++++++++++++++++++++++++++++++++++++++
> >  drivers/ufs/host/ufs-spacemit.h |  52 ++++
> >  4 files changed, 676 insertions(+)
> > 
> > diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
> > index ff170c0b6da0..fbc0ecaa3bb4 100644
> > --- a/drivers/ufs/host/Kconfig
> > +++ b/drivers/ufs/host/Kconfig
> > @@ -132,6 +132,19 @@ config SCSI_UFS_VARIABLE_SG_ENTRY_SIZE
> >  	bool
> >  	default y if SCSI_UFS_EXYNOS && SCSI_UFS_CRYPTO
> >  
> > +config SCSI_UFS_SPACEMIT
> > +	tristate "SpacemiT UFS controller driver"
> > +	depends on SCSI_UFSHCD_PLATFORM && (ARCH_SPACEMIT || COMPILE_TEST)
> > +	depends on RESET_CONTROLLER
> 
> This is not a reset controller driver, please drop the dependency.
> 
Right, indeed it's not a reset controller, I got a false report from sashiko.

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
