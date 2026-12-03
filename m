Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BEA606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 01:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OhxyH2L4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjcSSLjk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mmkqDRCcHmh1YsCfvqZAvR55ykfSPXf5iPlEgkYdsxc=; b=OhxyH2L45b/YmYFMtzpi1li3K7
	igGP+dqDFZhqxHkqAkhlF0QD1ZBbsZbuEzr9Ke9HcrfI0oiovZD2irYflUkBaYUFgeNP2HWnkjraD
	CWu5URAtIunDcbVGhG8bPj7oZ1Bjxmuynus/J+dTVmvfG2SPukBSVpJA8StvIaBOxRJmCdY4TpbEE
	CWblS/0xBogXprnXmFLplrb4hdhHQQWLQIzq7Szhg5NUVJtcinZXO0FS+w9Wf2ENccYuUB71Ja+sI
	5N/puBB8Ua2VRyCTCvexKgoO7ZVWY52DsHbiJSCNZNofSmPjwl5ksS83DXvMopk7gcwos2LUIzEp1
	nwhT/gPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYw4B-0000000DAoB-1fbG;
	Thu, 03 Dec 2026 01:56:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYw4A-0000000DAo5-2ATn
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 01:56:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D358343CDE;
	Thu,  3 Dec 2026 01:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2C51F00893;
	Thu,  3 Dec 2026 01:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263017;
	bh=67CmDDKDaHSn28PhT2q0mJzmUfhwmLDhCDmhlbEEgI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjcSSLjk7theHIeReDnKARYkftY9glGjzVmB4dSrV52c5WU0fu1JHMNBlKeKrDBHi
	 ayvZpJy3tC8GEzd/r9Ro+2dzuEX0uH0XnTfCK24V7LOVgo/Tmj8UfEV4ic95rHshMz
	 FKHhMoIN0ICd+1nQNVU1fdgJ9SS3G1aEnNYR0YDTbINrTlPpsALTpmAPx0EFjyaUv4
	 Ra5jHflta5GWAlDbb169rOX/QHFL2LXr4WQkKIOeaSG4aOXgoF9Sjk7aAsyvp8ZkNX
	 6meeiOPqi5+lhRcDmOnoUS7hLu1iBNbnn6Rd1FmjXbyFWCHXHSrukU8IXb1T3JqGSx
	 FWIb4uyigl9mw==
From: Yixun Lan <dlan@kernel.org>
To: Vlad Banea <montrealtango@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	troy.mitchell@linux.spacemit.com,
	wangruikang@iscas.ac.cn,
	guodong.xu@oss.qualcomm.com,
	jyc0019@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: give each PCIe port its own DMA window
Date: Thu,  3 Dec 2026 01:56:48 +0000
Message-ID: <179626257418.1486840.13614782804229175990.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261113023158.2872492-1-montrealtango@gmail.com>
References: <20261113023158.2872492-1-montrealtango@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 12 Nov 2026 21:31:58 -0500, Vlad Banea wrote:
> On K1 a PCIe master only sees DDR: bus addresses 0-2 GB map to CPU
> 0-2 GB and bus 2-16 GB to CPU 4-18 GB. A root port does not forward
> upstream an inbound access that falls inside its own memory window, so
> dma-ranges must skip each port's own outbound window; the other ports'
> windows reach memory.
> 
> The shared pcie-bus skips all three windows, bus 0x8000_0000-0xb7ff_ffff,
> which leaves CPU addresses 0x1_0000_0000-0x1_37ff_ffff unreachable from
> every port. Give each port its own bus that skips only its own window.
> On boards with more than 2 GB of RAM, each port can then reach another
> 512-640 MB without SWIOTLB bouncing.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/1] riscv: dts: spacemit: k1: Assign PCIe port its own DMA window
      commit: 35ecd04bc97e15cdad049cfcdee43418e68fd280

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

(With slightly ajdust the commit message)

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
