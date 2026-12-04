Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBAE606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 16:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0iTa/Lak;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKWO9J0o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oT6UFIS4DmOLnB5XKHgdxYAddk8djH6HrrGrHSPR0iI=; b=0iTa/LaktTZlHN46Raxz7w2VCN
	Cft9EMsfUKECaV27FcC9Nwi8ITh8Af76xFYxgsVt2wRWSszKw2sejne4Rm237uQqDbh1ZFyw4wDOP
	D1C/WdUEfcMOkA1TSTN/9BSLbbkmv+yNqkya1bTJNXYYQLiNuSgNckWHnZG5Gzr6+ufQo9T5QUBBR
	ay92DsNjfWXMmY3T6lb/P8jNp85c5Uagaf/uj4K/t+FIpxPDegFpv8ppd1zRakAvzEOdsbNyp3qsu
	LFBiS2eKbcdyQO59rfVC/NgT1Ty1TZWzfzI1/B3A1Ijnj5IR6U+IJtgISjIDhBLxeNH00tJpcT9Ba
	SGxux+VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVri-00000000t8S-30oA;
	Fri, 04 Dec 2026 16:10:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVrL-00000000t46-3tKP
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 16:10:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50B94436A3;
	Fri,  4 Dec 2026 16:10:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D121F000C2;
	Fri,  4 Dec 2026 16:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400607;
	bh=VMTgAhQPwaY3yvj+33LlJmV+C9tWheuVDpecqNQvVQg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TKWO9J0odsNvgkBJqu97mxdruIvaxDxN7LeBV+sUEic7R01ys5YYe5m7O9O7q0jeM
	 y66a+CW7xyKuYzH/iQ0Wtkx2CEZVTFDBFeQQS5kJvxHpnvIlB2VWe+CCHbxdHsa3tj
	 iEEwvvn0vcQl58YvW2B69DauoUEMcQaxvMSW0n9gqNqKj+6CP2/PPf8ltQEOPCssoy
	 LxIDWguSMIPRGX5EWPgexGtfGRwmzKfUcRKsx+Bsup52p4PKovvKOpKHYXfgfWmJ0M
	 eN/zRkT2isF21+aWdJKSkZipa8HWUol5RZmd2Z1Mog8FT8SELu/Td4GMQArfuugIDi
	 JmkGico6EP+gw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB3B3808236;
	Fri,  4 Dec 2026 16:10:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
From: patchwork-bot+bluetooth@kernel.org
Message-Id: <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 16:10:05 +0000
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
In-Reply-To: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
To: Thomas Gerner <thomas.gerner@muenchen-mail.de>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, fustini@kernel.org,
 guoren@kernel.org, wefu@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> and bluetooth. Wifi is already enabled for this board. The bluetooth
> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> interface is currently not used because of missing I2S drivers for the
> SOC and may be added with a later patch.
> 
> This patch set enables bluetooth.
> 
> [...]

Here is the summary with links:
  - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
    https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
  - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
    https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
