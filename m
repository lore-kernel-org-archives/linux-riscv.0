Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F52606A330
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 08:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tjqOyAum;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bGeZJrf1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2OPtdciWLsne3icbPPhrEIWfu8BkHxnDD+1dI4jEt7A=; b=tjqOyAumytA4xQlas9KPlT+Brt
	0Rw+OU2b2PV313DIkC4lwkbzJnqXnP08BQNVwyYBJu1FTmq9af4aWPjmEwCHeAAGZbbKR0LVg/2e7
	kCCF9Rs99mcSdBxtJvQmdN1QReTJAA83i5m3POLhctp5oETbZdPtQYORuKu5h5R2yNBwblbJp3FOB
	7TGPgTbd8yTKy+RnmBTefCzZD0ZHOw/8Kqoyb/jcydFa6OPI6To/7HfApBUZRD7bhPhlVImeFSUVk
	b0xta9lZgpSYqo+tCE2GV6/8Hi2qBc0zhljQtxPSULsGdMk5/27x/W18qX1jU6FPqWoVQM82pRAWK
	kIA0hFbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwJU-000000006Tf-3wsb;
	Fri, 11 Dec 2026 08:49:12 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwJO-000000006RP-3rxL;
	Fri, 11 Dec 2026 08:49:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 74DD94E41953;
	Fri, 11 Dec 2026 08:49:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3982D60223;
	Fri, 11 Dec 2026 08:49:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5C83E11ED126D;
	Fri, 11 Dec 2026 09:48:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796978937; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Gj1bJd+b4siXFBWpSDg+iYYgPnqGIWZB61Hu7XfL7xk=;
	b=bGeZJrf1r1xOlrpQxsfmcOX6nTX8f+ieih6pY+g2A5fqyUt8xJoN6uCEoy8CVLQe4kj8sQ
	uj4zGVtBrPRgsl4MckDOWturVFdfelcNZaZ2nzu3DI3a3+8TF+UYvGjy5YVj3GXkn8KV9+
	TrINXgSnMV3CK3Bo8g6vuEmMx7zklRgh2St/m7ysUdrAw8bZ4Uqv4sVZW1mdWLkbo8uOq8
	vUSvG5ebEQpXTvmzmzhI2aR7gef9xwMKeIJmZFOkFKFGWFGKWGnqNmqYkBF2u7oTJWuWv0
	GKdWsbysCiqbauFenK1rxBe4z64R7Coegw3o0Q0txhii9b6ybRXi9eNpK4OtIw==
Message-ID: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
Date: Fri, 11 Dec 2026 09:48:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform
 devices
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com,
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>,
 Yixun Lan <dlan@kernel.org>, Troy Mitchell
 <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>,
 Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Drew Fustini <fustini@kernel.org>,
 Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>,
 Jia Wang <wangjia@ultrarisc.com>,
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Giuseppe Cavallaro <peppe.cavallaro@st.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 imx@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, sophgo@lists.linux.dev,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 stable@vger.kernel.org
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_004907_101116_B24DCA4B 
X-CRM114-Status: GOOD (  17.17  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/10/26 09:42, Alexey Charkov wrote:
> Close a running interface on shutdown, so that the DMA stops before
> kexec hands its memory to the next kernel. Do it in a helper shared by
> the platform glue drivers, as none of them but dwmac-sun8i has a
> .shutdown callback and nothing else on the platform bus stops the
> controller: received frames otherwise keep landing in buffers the old
> kernel had posted, until the next kernel probes the device and resets
> it. Leave the PCI glue drivers alone, as the PCI core clears bus
> mastering ahead of kexec.
> 
> Don't rely on userspace taking the interface down first, as kexec-tools
> does by default but not with --no-ifdown, nor an initramfs loader that
> issues the kexec syscalls itself: on an RK3576 board with the link up
> and LAN traffic flowing, the next kernel then fails to unpack its
> initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> frames sent after the handover found in its memory.
> 
> Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> it detaches the PHY and asserts its reset, while a running DMA is
> harmless once the power is cut.
> 
> Hook the helper up in every platform glue driver, and call it from the
> dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> leaves the DMA running.
> 
> Cc: stable@vger.kernel.org
> Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet controllers.")
> Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

That's better, thanks.

However I think we should split that :

 - Send to -net the new helper + rockchip using it, as it's the one
   you've tested on.

 - All the other glue conversions should go to net-next in a separate
   patch (once this one is merged in net, then net merged into net-next).

   We can't test on all these and having all of that in one
   patch will make a potential revert break RK again.

Maxime


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
