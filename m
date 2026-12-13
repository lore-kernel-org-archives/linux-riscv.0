Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526AF606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 01:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iRqJ1jV5;
	dkim=temperror header.d=cetola.net header.i=@cetola.net header.a=rsa-sha256 header.s=default header.b=bJjRIfMX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Subject:To:From:
	Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Mn7Dam4Zca4egGnZIsh6DsChX9pN8PANYKUebZpAmc=; b=iRqJ1jV5vdpbnSDbHIUpC0Jf/x
	eMdC4VF1j8MYEFkMIcx7meFmNuFM0AnRwBXEw72dlOwv5c85T4LkVaLGDrLv6r0D+M4clPt0CU6JT
	LfrnYiH6TeM15zsucm3UdntTACQr5dGQMO2epNkmGYhgmxcYu69jDw7HZLe1cDqzxQ+/VXYTcvi89
	LQDLdaZiqEggYjlEFci8p6KcqXL+UUjixB0IPjqkt5JewnSQUvA4047FQYRoXgtuOV7Os6Hm8mUxo
	Z+Ytl3cqRpwS4/yrdUu45DVEU3Kxoxj61GyNdJIQHNX9oGkZIaAXJkSWOwbgqueWrNkyEAYtPpxrR
	EdPfhr9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYFC-00000003pNn-06Hy;
	Sun, 13 Dec 2026 01:19:18 +0000
Received: from omta036.useast.a.cloudfilter.net ([44.202.169.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYF8-00000003pN9-10ki
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 01:19:15 +0000
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id cXINxfg0c4vCDcYEvxrOu4; Sun, 13 Dec 2026 01:19:01 +0000
Received: from box2192.bluehost.com ([50.87.253.143])
	by cmsmtp with ESMTPS
	id cYEuxuYyUDPUgcYEvxGjjv; Sun, 13 Dec 2026 01:19:01 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1df285
 a=j14/dPpTP3/5aO8YB4ELDw==:117 a=j14/dPpTP3/5aO8YB4ELDw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=jNmq5YGq058A:10 a=wTo936TsAAAA:8
 a=wSxkZPFN328fUzPZB_4A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zZCYzV9kfG8A:10 a=J3I8QpufI4RFOXkfet32:22 a=dWMlSAZEh1Dptg_Be0X5:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cetola.net;
	s=default; h=In-Reply-To:References:Subject:Cc:To:From:Message-Id:Date:
	Content-Type:Content-Transfer-Encoding:Mime-Version:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DCqB6Aol65UsllUb4x2pxD16IbEYzKn51iSZrlv8iSM=; b=bJjRIfMXxCRKIMq++GJ+NQBYCK
	tabTna1j1ocRV2HfhUu+y1BfmOHW+Afpzxd5tWMz3KTA/Ghrb6ngcA0Y7i6BTXJxX1l5IQ3Gbugi1
	3I+dC0nXQn5NR2jsKaPWKh/jrlYQjlVjuVJd07BLxwpiKSJvpS0htel2ewtP2QuO/NYU=;
Received: from [71.238.14.13] (port=56550 helo=localhost)
	by box2192.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <stephano@cetola.net>)
	id 1xcYEs-00000004BRN-238f;
	Sat, 12 Dec 2026 18:18:58 -0700
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sat, 12 Dec 2026 17:18:53 -0800
Message-Id: <DNJ7JSZ35XPD.1GI4BEOO41C7Q@cetola.net>
From: "Stephano Cetola" <stephano@cetola.net>
To: "Yixun Lan" <dlan@kernel.org>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "Ulf Hansson" <ulfh@kernel.org>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - box2192.bluehost.com
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - cetola.net
X-BWhitelist: no
X-Source-IP: 71.238.14.13
X-Source-L: No
X-Exim-ID: 1xcYEs-00000004BRN-238f
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: (localhost) [71.238.14.13]:56550
X-Source-Auth: stephano@cetola.net
X-Email-Count: 2
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: Y2V0b2xhbmU7Y2V0b2xhbmU7Ym94MjE5Mi5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHP66HU8hU32hvxHruK0N9UilodePfQRu/mgx/R9SN3p85yG6Kf3fA1DyGRCtDvR3qaXxVBVBCEhVbFfnj8mJHgscF65dOw+c5mLebUb39cO4zRodinV
 TfGJYisckK+Ufn6GUN7P6k6bmzT/cP8WVzoF1b3C1qZ5EofnbXtFtzQuA5rlvtlr6uArojb5eq6k+DoiRsLy2+LyVCDqceoRVqo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_171914_358682_F05230BB 
X-CRM114-Status: UNSURE (  -0.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.7 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

Tested this series on a BPI-CM6 (K1) with a v7.4-rc6 kernel and a device tree
node added for the onboard Realtek RTL8852BS on sdhci1.

Without the series the kernel panics at boot with a load access fault in
spacemit_sdhci_set_uhs_signaling(). With it, the card enumerates as UHS-I
SDR104, and the SD card keeps working.

Tested-by: Stephano Cetola <stephano@cetola.net>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
