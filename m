Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A0E606A33A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 09:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZJM1Bof;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNV8MOKd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jATJIHdde+FPFqsyg+Jfc8DYf/PJ37uyHFn6SBipClw=; b=tZJM1Bof6oDkGaouB/v4GECj7r
	BQb/vx2Z5Rkv3t+FlsAE5C241aJzyja/MREDMSyvbe4RuLu3nERDLYHXqnpy6cjUKhaaQyELpFXXa
	kB1imfI0eVHuNPN+NdpHV1Ve08wMgPV+jF1SMMyYeJJ5O/22fhrXLaro80bDcmsBXnuP2kFLEJEXM
	nIjk7moWsz6+K5Iu0cuO3Q7LlTWEaoEBwwvXHtcaRgl95jVBNyQ0dmu1IBNaazledf7ytHFXFhzLU
	XZeB1sJshscFpEsiChe51OG7ihJR+9J77RNrn3B0aV1TSbaHgz1J+esZUram88UUUMGuVQzcqL8C5
	1b7ge6ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwTy-0000000AJMV-2JIM;
	Tue, 22 Dec 2026 09:48:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwTv-0000000AJLi-3bkK;
	Tue, 22 Dec 2026 09:48:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D48760108;
	Tue, 22 Dec 2026 09:48:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE401F000D9;
	Tue, 22 Dec 2026 09:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932910;
	bh=FAxcfHReFvOzp+tx3ge8d4i+knA2I7OGOYoTCGGNtDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BNV8MOKdpdTmJAq1uZDQeScYJj0LVBfRgEWuHcpAb+87EKpO7POf9nFOeKSyTJ6ys
	 KeOhCW5HNDfoeNjTaMAu6q6c2+eALyTKWYjNdygOUtXEEK92TibnZJ9O6nEUUKwN0Z
	 QE9BflX2bE6fbWesCow7Zt+B4mPm8xB9PhodREAzKv8FVI74d6p2WLSlyU3xhE7Rxw
	 ULNTalSUc6rePOJ+0GTQMXsj1AEYG5xQ7uw47/nQmW9Iox6wL0IhGcr/4OJWRZikdN
	 S64wL717wGkWV4zm6Tv3fZ+vrNS4n1CSrtwPRJ7zCX678+z3rGyfmdMkU4PvppQHqA
	 QLkoD0JIUBmXg==
Date: Tue, 22 Dec 2026 10:48:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Willem de Bruijn <willemb@google.com>
Cc: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Vladimir Oltean <olteanv@gmail.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Wei Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Heiko Stuebner <heiko@sntech.de>, Yixun Lan <dlan@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Maxime Ripard <mripard@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Claudiu Beznea <claudiu.beznea@microchip.com>, Paul Cercueil <paul@crapouillou.net>, 
	Gerhard Engleder <gerhard@engleder-embedded.com>, Po-Yu Chuang <ratbert@faraday-tech.com>, 
	Shawn Guo <shawnguo@kernel.org>, NXP Linux Team <linux-imx@nxp.com>, 
	Marcin Wojtas <marcin.s.wojtas@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	David Wu <david.wu@rock-chips.com>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Alexey Charkov <alchark@flipper.net>, Michal Gorlas <michal.gorlas@9elements.com>, 
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-amlogic@lists.infradead.org, imx@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-mediatek@lists.infradead.org, 
	Joseph Telaak <joseph@telaak.dev>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
Message-ID: <20261222-enigmatic-blond-vole-19f7cb@quoll>
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
 <willemb.17d233ba165a1@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <willemb.17d233ba165a1@google.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 07:15:47PM -0500, Willem de Bruijn wrote:
> Joseph Telaak via B4 Relay wrote:
> > From: Joseph Telaak <joseph@telaak.dev>
> > 
> > ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> > single mac-address cell, and every Ethernet binding includes it. A
> > device with a cell of its own, such as the factory calibration of the
> > RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> > common schema rejects any other name, and loosening it would let every
> > binding that does not narrow the properties accept any cell.
> > 
> > Define the properties in each binding that uses them, and drop them
> > from the common schema. Those are the 16 bindings with nodes that take
> > their MAC address from nvmem, in net-next or queued in linux-next,
> > ethernet-switch-port.yaml for the switch ports that do, and four
> > bindings that listed the properties as "true", leaving the constraint
> > to the common schema. Each allows the single mac-address cell, as
> > before. The users were found by running dtbs_check on both trees, on
> > arm, arm64, mips and riscv, the only architectures whose device trees
> > use nvmem cells, without the properties in the common schema.
> > 
> > A binding that does not list the properties no longer allows them, so a
> > board can take its MAC address from nvmem only where its controller's
> > binding does.
> > 
> > Suggested-by: Rob Herring <robh@kernel.org>
> > Link: https://lore.kernel.org/r/20261208160129.GA411475-robh@kernel.org
> > Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> 
> This needs a device tree binding maintainer ACK.
> 
> I see the Suggested-by, but that is not quite the same.

With a bit of delay, I provided now one. I guess it will wait for end of
merge window anyway.


Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
