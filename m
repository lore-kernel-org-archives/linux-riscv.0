Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90222606A31D
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 12:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXCBHThf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkJVhtl0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MiiRAR6adSHn3+edRyi93qaFRIk0MuvaJF9FW9/FQF0=; b=lXCBHThfMP6wuxQGEtb0p4LbIu
	C/dBotUCxtdZAD8eDNj6THKu2IG8Tggyp7XeHS4jFn7nPj44FmBU6Gexe4n/XFsUuqRNueUVuLCgM
	p7T/eCoi+Aqgy/ozMn/pZW5e0axT16SO1Gg70T18Mw6pBgAsgF3aRXkTj1PPAmmFUH2UgxPhnPcLr
	qjFJ48EBsvApp4XgQGMtPwhnkMqxOb8oCA9ExQoWMR0wViNrms1jto4+KXyK++r2jv4UElpkpN+HM
	NQYrkv7FoVK1VoUaP9so78fBMx9Pf/G8aiQg3LzXpCqkukIkClPLveuEeM1sDfO5OG+HC8skR2Z59
	Y+GaYJHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcM7v-000000031Vj-3ftG;
	Sat, 12 Dec 2026 12:22:59 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcM7s-000000031Ug-1rWN
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 12:22:58 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso961472b3a.3
        for <linux-riscv@lists.infradead.org>; Sat, 12 Dec 2026 04:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078175; x=1797682975; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=TkJVhtl0f2rupiKYgVo0sZoG9lJpXnCV9m7jmErYqh51trYc4rAgg/t/z19qxqYNZt
         NACLc42mcGZVqfbDceVDEPvJu2VOuLjdweYAUu0bPxdDhA4ZSchppyRWJkjnvIIv/FaB
         IDFOXcndbe9GBatqZagVPLa8WFgkSED+ofe8BzjbpuKrkdiiWSctxlAXfe5zYZat1/u7
         3fM0XL0DpWZzFh8Ht/ooEsO8R2dda0OKhfm2qcu/fVmS8OrdNZTY/AYZFBqbbn3KoBiv
         FntNjYQkHTVfglJye7t8qwkk6ghDzpu5zSmvBqRJBEn8E/wfTufPju770MMBUNg4HOf2
         ShIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078175; x=1797682975;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=yfEtCPcVEC7FwP6KDf5iaXyITLDXOaibeXciUrRBPGykJQhakOK63daEfKcnlcSQMw
         KzxV2A5l0AsJVdNzF0fl0g2uo2Nmy7yiZ7tAQuvCqxtrK0A4s6XgEALn1lHS0xN9XazB
         HqtK840gWyiC3nSQ22PYTrHXGpYU51Yf+0BR+xiSh6yHvFHSMFglBNf+bcKh73lr/ymp
         2aVoRjJ/k2tSIQi4FciL+495t2G/hLy1MOCXs5jczrYFBQGCIz3xWypxe0iaGYj8D+p9
         ZS/njJtzRosne0zuZpXxG4mImXua6oaPq38HJ9oYvwf2a5dOFqRMr0Nf4Rq9mwbrYiZs
         vEFw==
X-Forwarded-Encrypted: i=1; AL+hErFmHATEfDiir8cCIQlc9fegqBWx7/frwIMDpRiPUtfPYuWEe3Nu2YH7vbDbhjKBvUWUYqfQNfWP0EIl+A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFwwqsBh8hEfQ1SYpMn9rsqL/ZgWeEUYGpNy5AyZ3wd5ZhwqTuN
	P6FnisKn+AvQ18c4dvMR3KEl0Nv7uLE2o7orSXunEjkyX3Vo96ReWbc5
X-Gm-Gg: AZFdTZfgqar+fwnLX+rklpXq1r7UdIafDak9jmle/uc5FbMMAb7pLq3INAV7dGg+QcU
	wa5GlKvT89qEc+9i1VdSXaTNGvNskGcQ7ECFuqrcB2ICvOGtc74hbm3xh52fWmIMrcXiJKDv32N
	UdDr6ommAQYHtMt4RDg//wghRhw0Eeg0+hdsuUnOegemJFp2JqFdaP7QowQHRmSxICoA/IM4741
	1+jYusageszl0QiCYyhUv1Zd8LqDGatO5gGDKET9U75LSUGr4fxHSpb5nMht5AXXjohjIaFyRW/
	fDrp+sABz/yt1e8Co9BK6ou0bOzUq64C1HgOhfjSTmAxXcOuuCqdeWCMI59VXS9/jQ96CSzyWKy
	nAbuKS63HHoXlMx3E5vPM3TzgUd51Tew8fd386Q6FsR9v2tPcFVgRtzyf0JyhRWV6A/5LZrCLQ4
	ghXu+AsdEzhQodWjN0RkBRsiedZIYnlswF70/33h1JbZmJrqh+qDevzJDMcurVEYeXLWAguOHmS
	1yJjkkl1xTHJ7TmY0tYbGidIZLqlcjokstxz6GKjyCtfC2j+6DuQCWc9lVxd21x5wEV5vbBdXpQ
	Q9tiDhdJMHWoxDywGl2hAZDukNR4fccyQjKWjOBbRcjFfmjL
X-Received: by 2002:a17:90b:4483:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b8e071d6fdmr1322075a91.53.1797078175319;
        Sat, 12 Dec 2026 04:22:55 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm8414395a91.6.2026.12.12.04.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:22:54 -0800 (PST)
Date: Sat, 12 Dec 2026 20:22:38 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
Message-ID: <ax08bI874Ay4LxMT@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <179683476550.82809.2664220943021474413.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179683476550.82809.2664220943021474413.b4-reply@b4>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_042256_529877_6B225587 
X-CRM114-Status: GOOD (  14.27  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:16:05PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > Designware PCIe IP with extra control and external MSI controller
> > (IMSIC).
> > 
> > Add binding and driver support for PCIe RC controller support on K3.
> > 
> > Since v5, multiple vendor fix are included in this series, you can find
> > in [1]. And this version required [2] for phy bulk data support.
> > 
> > [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> > 
> 
> Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
> Since Bjorn doesn't do immutable branch often, it would be better to get PHY
> changes merged first and then we can apply PCI series for the next release.
> 
> - Mani
> 
> 

Thanks for confirm, Let's wait for the PHY patches.

Regards,
Inochi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
