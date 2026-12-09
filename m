Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED156606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 05:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eLllJJGp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKHLjfVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PZYUXrNIQ3VyQAuUHVLQYu8B/Gxo0xbZJ+Drcd/2Zsw=; b=eLllJJGpP4BzIsBJqEI8VdhtrH
	cp4LwQPcx5T35Hoh33/IAg4mCEE3wGtkjGP7TBs0MoTtzhetnXWdkrlj5Y1IGteBxc5PXrak1x/CD
	K6UvqplLXLqU2xOFkkUhF/yQ05PqzlyCHYami1O/pFWCWoVMaG8xm4rR8ZbHbu5NQlkP07/gdMCCz
	IDIzY8bJgiq2atOfnr1YW+GrYffrzyEyM5JAHwb28DSfomc0dlncutXntabK/yNtMumALLl1HPJt4
	3njT187U1EmDzm/p5gTcJGolnBbBNV6ZS0hWlgush9GmFElfm15cUZC4gOrq2Cww74oUJgsleqYyb
	pR2K1Kzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9rJ-0000000ArHt-09ND;
	Wed, 09 Dec 2026 05:04:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9rH-0000000ArHn-2jIG
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 05:04:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B58E5609D1;
	Wed,  9 Dec 2026 05:04:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480991F0092B;
	Wed,  9 Dec 2026 05:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792690;
	bh=cQU0tqMa7QSKdQqu5lXSNVbETwRcIkH6A7H0tpqyGjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKHLjfVrhTx95+AfBBUr2Vn4XmdJPX+uijbbA6De4moClqSKuby7WZnYqAFmg/LQX
	 u6dmuOTL15jafEfRGYtyyj9JaDTJWYcqLWfQespAGnA3elCkA4iEV0RH/Vua4tfmSS
	 IHA2fDSeV7GdPQocpomjtPGamwU+agQu3sxQ8PAQH3zkPdr6HRCe78IHX5nAENkqHl
	 ix/kCQXgMdWr5u6zQU3Ci9PsT5ov+eTTcY8UKCxHAcuR5CWA/lyP5k+O/wsCgJGeP5
	 NnBqIWgBUDsLJw7DJ2y4bCyPGHvfPwPypISuTKv1fqTYHlsnF1YmurNk1dwY3qfHD8
	 gy+RC+qrySobA==
From: Yixun Lan <dlan@kernel.org>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Yixun Lan <dlan@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] riscv: dts: spacemit: correct regulator for BPI-F3
Date: Wed,  9 Dec 2026 05:04:41 +0000
Message-ID: <179679263695.3039519.10291877322177306853.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
References: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Wed, 02 Dec 2026 18:00:00 +0800, Chukun Pan wrote:
> Correct the regulators name based on the schematic. Remove
> regulators that do not have driver/device dependencies.

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] riscv: dts: spacemit: correct regulator for BPI-F3
      commit e3786694dbae7b13b1521c94ec6d7d9147c46863
[2/2] riscv: dts: spacemit: sort nodes on BPI-F3
      commit 88a521f887abdac4c7a1ec447f69b9da41647bf5

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
