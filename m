Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB4D606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wgvT4QGC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=beOtS1Fht6hzp+aJN5C1dVX1l5KCpIe+09g4JyT+dM0=; b=wgvT4QGChrnU05T0uMc+5hC+wS
	Pr86rtCRdnGOyte58L37mpPCQQeCwJF+YYYoMILSGsI+vfr2dXYE9Bj75sn/1NoBeQDQHVyxJaw9P
	uohBTVB1rHyeHatye/bgWN57SDWSvziyRo9FCyfpp9WR92E8WVZxW2j8UhB9AnBo8avStg8BRjKIW
	9QTIJQklhvQ065tWki1xpcoomnpfd9of0tHWT4zjmX1nLK+hOr1r8d07zlvZo2y+cvGNv1p4ui8y7
	lhkLYY4yJjcsPYkxQoyANbA/lv9lvY9Q6ltWWdrFQ9qAXtGbOiYldPY/38gikqo9TArkWZNprxLbZ
	ccyAVPxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdchF-0000000BuvC-0LRM;
	Wed, 16 Dec 2026 00:16:41 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdchB-0000000ButG-2myI
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 00:16:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-210-ST-QoZutMSeticx6jVIglg-1; Wed, 16 Dec 2026 00:16:32 +0000
X-MC-Unique: ST-QoZutMSeticx6jVIglg-1
X-Mimecast-MFC-AGG-ID: ST-QoZutMSeticx6jVIglg_1797380192
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2340451eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 16:16:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380191; x=1797984991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=UvMm3Gnfy3UeQzFJcApRK/DJ173v4qMl0aHb6PbvLT27ef4CEmXkWY56iDtJWcgqxM
         z0/uMkMrsQUMamFY10gX5gPpz0VMKCy2499jI4AABcvqLLdaw7XPqLD/BaFwgWazlvCE
         EoQj5RN11MfkTEcFemY3SgNjBDWW7iA7PEKKeEtOTVnfngW9nAKCzn/QhPuI7XePxeio
         zfIjMyBTcyUrq/U7tBL4OSDakr0aCq9uLDLVXUAYM0AUTFe6LNE6N7GptwKZ26/CTG6I
         JdX5JZ0NrGig+YZbK2gvo43AtuUxixeJu97PNo+aqVjO109CDCZgB9KndOmgOKDJtZAh
         BcIg==
X-Forwarded-Encrypted: i=1; AL+hErHu8Xftta0k4Ut8puXPE+HtxXnkwdhP4zdPtcw54skTy+fAS/XlQvk54ndIRLBTvPNMZrd0dbpPmKLA1A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGnxKbmsPbP4+OHWPKJjl+bZa/v61MbSE7Cp/l0BLtXqFcY/dQ3
	xkTYNMP+Ibn96H+tNhM14GWp2T0ToM/RCAQyqbNYYnsmF8J29hpHYgKphTBmLX5UHtLP2uIVsAi
	bmpgdXaPcgfA/dva/uyQbNNfPeGGN+EZBWnqMtAr4navne5c+waKunib3mt7qiDRjtLXEng==
X-Gm-Gg: AZFdTZfyNjJI6kiITBKOpIPhpcFxq3XEg9xlXSNm1BO/26cj2Hxn6T3xtflZ54k5DPa
	9yn88oyIPhHFTXp+AyPSjA95PpcIvnpKylFmIi+x73+CZGqhQhBHNFDImEaxBRUfqVrne3Jqzk+
	iPYjPBqn/58sdIfdnnOr2MAqeAV6lqDmUTOLBACHGQBvNuE0pohE4pj21zpl0qCGf8f1CST6FjE
	PL2aN8fVefwFPUmT9o1IbqtGHJYunOgMfQqFVhMXSR8NsNOpyhLUmAqdn6jJUqHDLVvyz6XEbo2
	Ce6tmftVlsEy+EWKj4YYgccL5FgmzIQD/ST9LnH5KEU3sJh6mzZpLmRNVXaf7qM7AdVDnK/x/PF
	6EfJLaIakwcayo9XShIgPVv+22gQCANo+hI0sE85gVr21a6MyEylpCLes+15ZWADYV5rhzgYRID
	nTn1fQoEnCs4BsEQt4y9XzccGtrJk=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323419eec.10.1797380191429;
        Tue, 15 Dec 2026 16:16:31 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323387eec.10.1797380190879;
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v2 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Date: Tue, 15 Dec 2026 19:15:56 -0500
Message-Id: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nKBhX3sOwgHYKY0IxHSQSw
 t0tGFcuX/L++wsIRSaBa7ZApImFh5DAHDKwXR1aUuwSg9GmQNRn5fqaQsuBlLwamUWhsyUWmGu
 PJ0izZyTP7z15r76czAfZcetsRscyDnHePyfcvF+++M9PqLQqL5rIucbn5G+RXFePRzv0UK3r+
 gHYOZrRwwAAAA==
X-Change-ID: 20261105-dmaengine-subsys-1dc716130f14
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=vWC1hF9/D8PQuS0lvw4agVr53R92crZh0ACLAT7qYsI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb/iG/sudOjV51aGcPSVrPdc53O2MkjKX+b5irev1p
 J3cEg/6O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiI8h9GhhOavSzh3xTbFz6w
 rvXfEuImyhRbs/CEhFnvnvWNbtO8exj+1+r+n5flZDt3Ssx+m8bFvSb3HrctPvS/lashXWDGFaO
 FfAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NjPDpWzeUMm_cVKK68BhC4xLn_hNVuSovMuubaNaDQM_1797380192
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_161637_788949_8B76C402 
X-CRM114-Status: UNSURE (   6.49  )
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
X-Spam-Status: No, score=-23.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce boilerplate code in these drivers and convert them over to use
the macros subsys_platform_driver() and subsys_platform_driver_probe().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Changes in v2:
- Rebased onto next-20261215
- Link to v1: https://patch.msgid.link/20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com

---
Brian Masney (3):
      dmaengine: convert to subsys_platform_driver()
      dmaengine: convert to subsys_platform_driver_probe()
      dmaengine: fsldma: convert to subsys_platform_driver()

 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/fsldma.c            | 14 +-------------
 drivers/dma/imx-dma.c           |  6 +-----
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ste_dma40.c         |  6 +-----
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 14 files changed, 14 insertions(+), 152 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261105-dmaengine-subsys-1dc716130f14

Best regards,
--  
Brian Masney <bmasney@redhat.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
