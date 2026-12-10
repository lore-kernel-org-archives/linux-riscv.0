Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDF5606A325
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2gndUPH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OsfovoaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kEyqZLX5PuZU0AZu8sGwGBNDg98b3c0ymGhLT3VQExw=; b=u2gndUPH+j0AtMV6E/1l+AvRI7
	4WvCYHPju6pHsEVmAyw897n2t+PpZukILIKYV2IXqurD9OP22+BQhUuQQEkFYIGv9v589K2m1sykk
	jdeky34B5ZRZ7DkTuJcUFt/ebti5O/fP6uHVL8smBdfVPkmFOEDzRVeSQUj3gok25X6ii0y5RllzM
	1ocMQ9iviHuISTlTIdRmKKDM/pbXJZVXT62AIaczbGEazsU1U+eCR2kshhd1XFJqHTS9cTi6YVT2i
	7ht830XMPvwDhujN2w6hs0Jr78M+2gHzr97t1MqmbXPHYm3TZUTR4A4m9+1VkOlH8tzA1EnCTXcwa
	ngS5PJww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdmt-0000000F9Xe-2PlN;
	Thu, 10 Dec 2026 13:02:19 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdmq-0000000F9UL-3oEW
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 13:02:18 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 55971205C59;
	Thu, 10 Dec 2026 14:02:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+yxI3Ka7/kD3nN4XjWAABxQ/DVoXZElY/oKlJusDoM=;
	b=OsfovoaFA0HegIEOJD0RC4w4aNehyhfHgQ50nLeQ8oihkdPS+bmH3iWI0KNsuf7OW9jI0F
	p1w2+GMV8lAkcHQ5txTdMO53/O0qk076qqZrN239jHlTuQgnHfAle+1shcJ7wYxUutms7m
	CDDn0E3WrnUkR82+xfMjLeMcgCrGNm6Mghwke9nxSkWkCqkyvI8JdqzXUbMikyKfOinuax
	2qT8vZk+wxVCUCPfaANkapbAWmvVspEiJciYOpMr657ravy3ZJ1hpS8p92t4cYeLnIrThK
	o+Y1lhrqUI01TgPepJXYG4byPOmbMmTsfdjqqFmXmuuY4fzm4i3KpQm/kKx7Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+yxI3Ka7/kD3nN4XjWAABxQ/DVoXZElY/oKlJusDoM=;
	b=MA/GXK+EbcKZQIAwhc3GCu5Ql+7viylTKuNMs22s4s0cSESDu9atk+uN0yOtz3hJKjvBfl
	prMcnT5mtJCkT6eg1VBNgFuyPAiQ9jLYbFFORZPLe01kYo6YPG8MyObxNiS8lyA48bjjYb
	yCEMgOxyN3c20sBLIEMbURVyLoT8s1m2fe/9jB/N4kGRNbqbF3EITs8/tf/zrfy1QLPCAM
	Bf+ohPgoFyk7mIoDmRqIEr9I+R24znmfbmZWB/9hhOjVEEvsh11Ab9pJmPwTdVETbhlb9T
	Tkj/R1j2tR8AdEVA7KbH+W+HnaYRowcmg3ezdbugrpEbKLlxkaAQRpXBAEGmYQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796907733; a=rsa-sha256;
	cv=none;
	b=S8e+cTKhlIPlnwIn9NOUlERpy6cS8uS7HzeMhf5uLAaS9nLdkbaJZ3Oc/byEKPRjpHgwyt
	n9GRujRdnINwEOnH8KWZiVzt3Mr799A7HP4ams9J25yfPZOUk4XRw98tys9aKT9VzDl47N
	2lTtcv3prxcYmdw24syrgr/yx2GwB4Rm01Cr65UWe+C3YGFrq7xVqiDK5ItiBWHH3220Ta
	MV428U2fGzO0qK37ZXI7alTQPKKiP1OPm+egdRNdhle7yN+twKdU+xYfIiO1udO4hmPZ4l
	TRIPgr1isj9AT4QVHWS70mx355oU0MZ7oxtNWweaCLDXKdXE+DPBMf8axwyBzA==
Message-ID: <03f99ae1992a421386576c364b339a27ac5fe443.camel@pengutronix.de>
Subject: Re: [PATCH v11 2/2] scsi: ufs: spacemit: k3: Add UFS Host
 Controller driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Yixun Lan <dlan@kernel.org>, "James E.J. Bottomley"	
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>,  Alim Akhtar <alim.akhtar@samsung.com>, Avri Altman
 <avri.altman@sandisk.com>, Bart Van Assche	 <bvanassche@acm.org>, Bean Huo
 <beanhuo@micron.com>, Stanley Jhu	 <stanleyjhu@google.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Paul Walmsley	 <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, Aurelien Jarno	
 <aurelien@aurel32.net>, Jennifer Berringer <jberring@redhat.com>, Trevor
 Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, 	linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 14:02:13 +0100
In-Reply-To: <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
	 <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050217_097772_377E843D 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Do, 2026-12-10 at 11:06 +0000, Yixun Lan wrote:
> SpacemiT K3 SoC consist of UFS (Universal Flash Storage) Host Controller
> which has features compatible with JEDEC UFS 2.2, MIPI UniPro v1.61 and
> M-PHY v3.0 standard.
> 
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
>  drivers/ufs/host/Kconfig        |  13 +
>  drivers/ufs/host/Makefile       |   1 +
>  drivers/ufs/host/ufs-spacemit.c | 610 ++++++++++++++++++++++++++++++++++++++++
>  drivers/ufs/host/ufs-spacemit.h |  52 ++++
>  4 files changed, 676 insertions(+)
> 
> diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
> index ff170c0b6da0..fbc0ecaa3bb4 100644
> --- a/drivers/ufs/host/Kconfig
> +++ b/drivers/ufs/host/Kconfig
> @@ -132,6 +132,19 @@ config SCSI_UFS_VARIABLE_SG_ENTRY_SIZE
>  	bool
>  	default y if SCSI_UFS_EXYNOS && SCSI_UFS_CRYPTO
>  
> +config SCSI_UFS_SPACEMIT
> +	tristate "SpacemiT UFS controller driver"
> +	depends on SCSI_UFSHCD_PLATFORM && (ARCH_SPACEMIT || COMPILE_TEST)
> +	depends on RESET_CONTROLLER

This is not a reset controller driver, please drop the dependency.

regards
Philipp

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
