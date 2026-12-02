Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC0F606A682
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LAkcVx2F;
	dkim=permerror header.d=pm.me header.i=@pm.me header.a=rsa-sha1 header.s=protonmail3 header.b=i9oaPjnn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:From:To
	:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IVZfTNjeTWUwaHNViSRrjgWOTs6sOcb/gur4IjuHeJI=; b=LAkcVx2FCJl+6ec5zO9RF6YYLy
	ae4D/vwB0fx5XoQuFrBZPiQeIlPZJhQvfv50XcZUja1HDz7bJLMOA9jrqA2pA9ghZ7MSxNPccwBMn
	WXIMzrET0fCxA/WI6lakGDzUQTpsSe101VQXze7IEmOKbp9NOPNHfNOWLWgBe5Q1LXZHn8+uXk+Ep
	36j7dDN8OrftukigfXZRNlnGF7yDbh0gBzkELQMgBB6D+UUu+kBRw8FzVYXdCwgz6NKaQPBVdyCOs
	NoTfKoZJ+Xf3lkCe/oJEjWNSz0fHskvKFbuAs0b2nN7ipI+JhcVL2Q8MzYiTKr6RIrwga3khd6+tj
	GrqkB3pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjH-00000004mLQ-3K2F;
	Tue, 29 Dec 2026 23:35:43 +0000
Received: from mail-10631.protonmail.ch ([79.135.106.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpd5-0000000CbHy-0Hjv
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 19:04:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796238266; x=1796497466;
	bh=5fejnh0+B06aLR8cBh/ruXoBoa92CUaKTZBCyrOA6lg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=i9oaPjnnWeJfEfXSEsh2jjAV6hrpzYXJt6EmFEakufTTHZLegSJ6x62qH5uYtsXOt
	 XVRMf20Z/Lw6/Mq+nxbxq5QYpWoRxwzDw/VaZhO2NRjqvwvqZZDsvqtSl9CH7vQ7NV
	 q4dfHN8wUBaJSZSQdr/0yPu8H4tOPaFbIRIVRGMpU16p1Z+WohLbHiy1W1LUXnOPJH
	 BWGT7rNc1KDUOMPaINZXBAuI8HH9LLOfCL/0c/xCXV96SK5hNrfi8d98qN/EF2IUT2
	 AwgS0FwULHoYP9+mjljDPMdOCVbH+R/PxZR1gfYASOcGAfMbZ8NPpf7DBI0t24tBZr
	 uLAZF5xKxNsAA==
Date: Wed, 02 Dec 2026 19:04:19 +0000
To: "dlan@kernel.org" <dlan@kernel.org>
From: Ioannis Karazournias <i.karazournias@pm.me>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
Message-ID: <-z5xd_HsUdN3D5AoSe6L2ChKIVbJGceyyEPhqCXDcEcQ9-rsH93JkHzH75EZ1H0Q_6w-B8c6OuaFx8YaVYTt5Cp7-7lKK9Ogb7eiiUrtEAs=@pm.me>
Feedback-ID: 157843342:user:proton
X-Pm-Message-ID: f4be033c8ff86c1dcec812850bb806bf6ac98aee
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_110435_326536_A7393928 
X-CRM114-Status: UNSURE (   2.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: "tgamblin@baylibre.com" <tgamblin@baylibre.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "alan.tseng.cs@gmail.com" <alan.tseng.cs@gmail.com>, "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, "adrian.hunter@intel.com" <adrian.hunter@intel.com>, "ulfh@kernel.org" <ulfh@kernel.org>, "legoll@online.fr" <legoll@online.fr>, "long.wan@linux.spacemit.com" <long.wan@linux.spacemit.com>, "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, "ikerpedrosam@gmail.com" <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on the Orange Pi RV2 (SpacemiT K1) with its onboard AP6256
(BCM43456) SDIO WiFi on sdhci1 (fixed 1.8 V vqmmc, "default" pinctrl
state only), on v6.18 under OpenWrt.

I hit the same two crashes while bringing up the WiFi: the 32-bit
access to SDHCI_HOST_CONTROL2 faulting in probe (fixed by 3/8), and the
NULL pinctrl state in the voltage switch path (fixed by 1/8).

With this series applied the card enumerates as UHS-I SDR104 at
204.8 MHz, brcmfmac loads its firmware, and AP mode on 5 GHz VHT80 runs
at ~220/260 Mbit/s down/up over about two hours of testing. The SD card
on sdhci0 keeps working at SDR104.

One hang was seen with an earlier build that capped the SDIO clock at
50 MHz (34 MHz actual); it has not happened again since the cap was
removed.

Tested-by: Ioannis Karazournias <i.karazournias@pm.me>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
