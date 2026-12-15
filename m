Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A940606A339
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUIlg00R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjmwVl3y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Um5prHh7+JnVrXpfygSCuw4FhdZc2MBuEOKBFFNMwQ=; b=oUIlg00RbfO4V1VaSi/g1UE19A
	nFA+T6QrMiWrCcz2BbX80u4jeaCnZw9NfKKZ/M71/IV4Wjx2Me4Fu77Rdy4B2CkVmF6CkYMUoduhX
	7eDecd9dWO6ubxXU6Cz6t/bau5BHs5fnXCkK2TDGOG/nd+rdwQaOVozHurn+dbFzdkRf55TyIA8JN
	PxI6PmHdDZGr2B7ioJKCDEU8k1bXtnNE1igV5eMbjXxRxvwhTNyBF1zGWd0wASOzY0M2vnya3hevV
	LG3F3Leqtoz4Hye+n7F2m2j/sq4dp3QtThJ1DP3bUZdbO/lh1eKoRZ/artG/dy2nHGEcJcNBSNs8m
	0Nsin/lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnF-0000000AWCi-3zep;
	Tue, 15 Dec 2026 12:38:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnD-0000000AWCA-3UPq;
	Tue, 15 Dec 2026 12:38:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCCE56140F;
	Tue, 15 Dec 2026 12:38:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F5D1F01565;
	Tue, 15 Dec 2026 12:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338286;
	bh=rnDYjkTbf22P2T+bwnqwzWWGr7VcqJEncnSw23Rh9As=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mjmwVl3y6E0LUfvHDcKejLXv3sh298XK6N3bWeunY+F2F11Bi9YMUuAJ10o+HAoWV
	 Y5/dlrgrM4UIC+Aj9E1znTJ9HPSA1sIkral8RiYniieG+ZA+IHRSsoRTLGr3qk/sgz
	 u6SArDWrvjXhuwKJzxL1GEaXhhox0fldO32Fl9EHRWxhHnbZCUEPehZ+UMEjQ/hvZO
	 lvHbw88au09zggC/1hGPs1l2EQQFwhM+693TSdNgP9mpUjbvEmARSxaEEydmMpWOiN
	 o3wBx25jdrZwplocxfnCU5/DjazcBDbM/JBMoRt7zn4Ib7ICB5Ebr6zQ78Vi4qm0wv
	 NgheSFQX4eiGw==
From: Vinod Koul <vkoul@kernel.org>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Frank Li <Frank.Li@kernel.org>, Paul Cercueil <paul@crapouillou.net>, 
 Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, 
 "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-riscv@lists.infradead.org
In-Reply-To: <20261104113302.1634102-1-peng.fan@oss.nxp.com>
References: <20261104113302.1634102-1-peng.fan@oss.nxp.com>
Subject: Re: [PATCH] dmaengine: Convert to subsys_platform_driver()
Message-Id: <179733828188.276377.10301679191704348061.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:01 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 04 Nov 2026 19:33:02 +0800, Peng Fan (OSS) wrote:
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.
> 
> 

Applied, thanks!

[1/1] dmaengine: Convert to subsys_platform_driver()
      commit: 921c0c7b4f0d46d8e51975c1163310703abe5379

Best regards,
-- 
~Vinod



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
