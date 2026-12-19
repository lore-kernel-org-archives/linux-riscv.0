Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04D4606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 19:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gM9Pz7uj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxXOgLr3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=usujpq2K0+RR5RZnq5D2+5zW75IL+NBAG5ZFS7fAUe0=; b=gM9Pz7ujWtMiskc/eSyZscecX2
	VTX7D68aSVglPAMDm/toOSgySs8dI77h6+znKBt/KWkdLGdB4o7XrQG74893k/veuzYb019bxs8pF
	T3+35DVmVYeUhkXlkTidgyG+fYIa+GGfLrFlBg4WuJ/d0RnaWGqh7/HnnVZVx3VcRYVXsvbSPzI5j
	imTzzvR1WNowQL8jF2O/9mAuYbeZ40ozIo74Iq4IeTlXOSv/4GQn06V8ESzdMjB1zZ5ItJBzyIvQz
	w9nK4BOWKZMurO39fFjjXg9OmzxEjYt0H/ZIq8ahqbLhYcTn3zS5ZJ1Sn6S40dF6s7F9DNUUOLgwC
	Ys+BFugw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezux-00000005GYR-3HVx;
	Sat, 19 Dec 2026 19:16:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezuw-00000005GYK-2LiI
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 19:16:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CFD840F7B;
	Sat, 19 Dec 2026 19:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2FD1F000D9;
	Sat, 19 Dec 2026 19:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707789;
	bh=m97PxQZF6cPiFiTL8KPsW91T4JNZWUpj8IgaST5kOFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HxXOgLr3L853McOxj123GI4mLJLMlXYySvrVHnfIQQw+ZOQNs3tBfg7w0GtKym4vM
	 jO62sQ2s9qlZ3lB+OZfJNs3yOIVdEnxqQrhbe544kz7j6VBWsxGhQUiEItvXhJEXOE
	 0y4ncwEx2r6Z+dpml2huA9f6Lsvvohw4tZJSyXlyltIdrUuUxiten6/yxuJ3abueTg
	 Hu8f7BdLqLG6Jd7xyzU7mbp1qbHokMOUSqvLwjBBE2VG07JhyhgSwWKtp8+C7RSzvv
	 pj3ckLzHIp6gNGxFP6wuOIDSuDueGOp/YnAzT7xE4lH3DxkzvNTPcrg5knSkCdb13B
	 R8GfCTFu8cMag==
Date: Sat, 19 Dec 2026 11:16:28 -0800
From: Drew Fustini <fustini@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	patchwork-bot+bluetooth@kernel.org,
	Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	guoren@kernel.org, wefu@redhat.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <aybYDE5KBLtiWQbb@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
 <f05587b1-7906-441b-9f15-c7394dc9bf3e@kernel.org>
 <ayBwOFS94cq/0Px/@x1>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayBwOFS94cq/0Px/@x1>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:39:52PM -0800, Drew Fustini wrote:
> On Wed, Dec 09, 2026 at 07:35:08AM +0100, Krzysztof Kozlowski wrote:
> > On 04/12/2026 17:10, patchwork-bot+bluetooth@kernel.org wrote:
> > > Hello:
> > > 
> > > This series was applied to bluetooth/bluetooth-next.git (master)
> > > by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
> > > 
> > > On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> > >> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> > >> and bluetooth. Wifi is already enabled for this board. The bluetooth
> > >> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> > >> interface is currently not used because of missing I2S drivers for the
> > >> SOC and may be added with a later patch.
> > >>
> > >> This patch set enables bluetooth.
> > >>
> > >> [...]
> > > 
> > > Here is the summary with links:
> > >   - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
> > >     https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
> > >   - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
> > >     https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e
> > > 
> > 
> > Please do not take DTS patches. This probably should not have been
> > reviewed by Drew, but nevertheless, DTS is different subsystem and MUST
> > stay independent of driver code.
> 
> Hi Luiz,
> 
> Sorry that my Rb mave have caused confusion. Please drop the dts patch:
> 
> [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
> https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e
> 
> Otherwise there will be a conflict during the merge window.

Luiz - sorry about the noise. I missed that the dts patch was already
dropped from bluetooth-next when I sent this. Thanks for taking care of
that!

Thomas - I will apply patch 2/2 to thead-dt-for-next after v7.5-rc1.

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
