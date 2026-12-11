Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72086606A329
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 09:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jbm8L3RO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=jS3bWHzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KR27A2f2lJ4FXwhwbyYkuRovBmU7JomrA3m8vQ+Jbi0=; b=Jbm8L3ROOvwcCSGils2vhZk6Rt
	hnH8tuYcF2EcLfnFrQUZfKgfT1mDl9jfS3TLaLvJJlG2K3NgRwBeJBTllpiMfSn/jVIFBpHwj56iB
	Ho/i088QHrsadfFh0I1+CIZgEIiH2Va1rhGC/eR7Pww7ZkaOEeHhth4nkNPsEtMc44D52shmAElWu
	2HLzdePPrs/QcgITvpp3klXvwHPzLynGb4pE9ocuEyHXKNe5CNFD74yU46sJskJyflhVa3vb7Nr8H
	dyEbfPvHjpahVEJzJRT7vWrFy7mI12+BPEls4sNwPGyC95rQKFpjYYTIr8PUsqK4TTSEVW86kZEsu
	ZEC0esfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe2-000000009SD-3Hp4;
	Fri, 11 Dec 2026 09:10:26 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe0-000000009QJ-2f6V
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 09:10:25 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c55d67e5a29so65868266b.3
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=AGXaz6QwLZfz8GbeEe8ck+OPHJud1+3xrgA6G9luqZX/x14pHt2AZJ7w8N90oUiZqL
         FvvYxG+kPXLY5Vhs8TCPsJrYj+kh+PJPJkpxU0Nt3tnDqOqadNkgQUeu2bNULNl8/Qgo
         JZ1hyA+by92SIaRBVl39jIuPpZopRpyZJc8n92F06Z+diuqlTdWR9cJYnJApz4vnzmZJ
         uf0NNUbw4ckLnU945dDs9EMLHO0hW+NaKVRClRzuhS59t4pjXPKXEUZcjHQnJt5RHCEq
         TJUY0cMFL96186+ObjCdWSSTqlDcQjwTCf/Lt6OcjsPoS9OWoWce4sHMXFq3n96DXQj4
         Jatg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=uorP2n4gkl3rjg9FBZxSJuwwc8Q0RSULEEFqKfeh9Dg=;
        b=iaeA222F0sU6kovy5pRfEzN2EkBWvagEgBXShfCH/4BzMPCsax/VWf48tQOrL2hrlF
         mATw71Bf2vxQadh1h834Rxu6PCAI+rOYQZK8d8FcK35yApIvyXB1s09uPb1cVxPoHTVQ
         XQhAIfy3QkfPua4dNzpBnZfqB8vXwVkyUIUgjx52eiTR0StUb3U+jnZa8yQ588DfqIn0
         6ksy/0ciiejauwWcLk/ooi16V5DFxH5/HH2/mplliOL3WL1YD4ZvKc3jC5Hg9TavLg4v
         Ms/UU61AeHyJVcDunElAP0pWg0+C2FnmQIy248GuQn8ct1tn3wdJlPG0siBZou5u4AEt
         cP5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=jS3bWHzs/q2/zV8+9AKGRqqu3Fp2G/LUNyasBFElu1XXQG21kyGcFZ1YbjfP+VI8kn
         AReW2caLfSNAVuRTDzn2SGJcHr3BM/xG8ORojIgnI2Ww3K4bvlxR1/y+e36YmeN1sWrn
         rkfNgm9zC9tnXjy/mfJOioB8ST+XP4QJHP/JJZATozKfC6jLqMXTQ553ftdTjLPvZCkK
         V3qV7IumPX5OL3ivsRFC+UoOIcb1UpsYQwR9O41Kf3qAAOhjpe5a3UjrPdKTuwIQQsJg
         Pyy7wwyN0vkyvV7QVZSd+F1roQ19nL7J2mMaGM5wppDKX7IPHaBk6DDkDJsmXpOibpgL
         13uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=neylx1YjhmeQGgEAOfbvOgRL2CYFEEiSX/8lR9g+9/TORZhx2IhXU2fqGyNaLe0gdS
         AC2KoFTiUoxzgyOCQcQvirZbY77wTn6e83SzkoMIgSFEG061PeQCt03pOkBBou+pbnhk
         Zv7ImXwGCzVUbYH3zGdF4NOgd45Q/rxVfVcGu1CvwYyfjKsOfH4zoYifFggA4WUMaxWe
         Zac5w/GLSopuQRrQQKjFSoksWpxBfFy5V0v6LRyydx30O18TQ6Ei4gWbaaFXAn0pssdh
         ArylTRz5t314R8TnLrLb3EvpXHfthXxLnKYOlBDH57sIaQvb3nxBS0834O9itnPzK7ZF
         CrtQ==
X-Forwarded-Encrypted: i=1; AL+hErG4xThZsiikgW9v73Fx7FqKVXrZa+z4jwyHCHTbgfKsB3I9BRt09M4Dx4GW6o3p81QGv3w8SwREJl3tRg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGYX1uZumP0n3fnr03flOf3ImCTqY7fI6PPwcZF65tz0s2V8j4g
	7El9TJsakfy6yFoYh5YugvNRFXgD0c25Zm9jYoIJj/nH1dl4qX4W9+VSgaGhE9jptTJlGZQehSR
	p3gnRiA0wBFqF+1PyF6uQBU0P88yL+z5AwspuTabbYg==
X-Gm-Gg: AZFdTZcdswK+w5SDdS705cSW8zHnER4wRUuU1XiOGUFwBreGUIBgLTvgVTzqW8HMrSu
	hE+3A4NScKd298rUgvfVCGz5kr7xGspBfJFoo/DDu2weyR2bnwCq0Ji2Qa+2MSYsgnBCMwAFxnv
	XnPLIwwrgmL9zgVg8uWzfAyut1UOGpvhKuvYlGPultZdEIW3dH2nb7NW0i92P7j3HJ1EEviLQCA
	7HcjA7+PAj5h9H7GbkI7a+wgfbP+0I4ALFZ1jG7SuB9IQGiQUSgviADPjnsfSz5JjoIP9KG5TAs
	lR5Nsdo0Bsnza9wVbH40rpKnpgr7juQ5ZBosp4K9U3+DnmKrqpb6O0ci1fz+f/8PBWJP65w3/Ye
	f06Jg/qnS6m6M1Q3kyWAegRVGEDLD5Z0gpWMDJwpGqWb5jdY5qN5LnVZbfdQkSFe9q9NWGwuBXE
	AMPIy+N82cT1+006E=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011024_713351_88DB68B1 
X-CRM114-Status: GOOD (  24.22  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWF4aW1lLAoKT24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgMTI6NDnigK9QTSBNYXhpbWUgQ2hl
dmFsbGllcgo8bWF4aW1lLmNoZXZhbGxpZXJAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gSGkgQWxl
eGV5LAo+Cj4gT24gMTIvMTAvMjYgMDk6NDIsIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gQ2xv
c2UgYSBydW5uaW5nIGludGVyZmFjZSBvbiBzaHV0ZG93biwgc28gdGhhdCB0aGUgRE1BIHN0b3Bz
IGJlZm9yZQo+ID4ga2V4ZWMgaGFuZHMgaXRzIG1lbW9yeSB0byB0aGUgbmV4dCBrZXJuZWwuIERv
IGl0IGluIGEgaGVscGVyIHNoYXJlZCBieQo+ID4gdGhlIHBsYXRmb3JtIGdsdWUgZHJpdmVycywg
YXMgbm9uZSBvZiB0aGVtIGJ1dCBkd21hYy1zdW44aSBoYXMgYQo+ID4gLnNodXRkb3duIGNhbGxi
YWNrIGFuZCBub3RoaW5nIGVsc2Ugb24gdGhlIHBsYXRmb3JtIGJ1cyBzdG9wcyB0aGUKPiA+IGNv
bnRyb2xsZXI6IHJlY2VpdmVkIGZyYW1lcyBvdGhlcndpc2Uga2VlcCBsYW5kaW5nIGluIGJ1ZmZl
cnMgdGhlIG9sZAo+ID4ga2VybmVsIGhhZCBwb3N0ZWQsIHVudGlsIHRoZSBuZXh0IGtlcm5lbCBw
cm9iZXMgdGhlIGRldmljZSBhbmQgcmVzZXRzCj4gPiBpdC4gTGVhdmUgdGhlIFBDSSBnbHVlIGRy
aXZlcnMgYWxvbmUsIGFzIHRoZSBQQ0kgY29yZSBjbGVhcnMgYnVzCj4gPiBtYXN0ZXJpbmcgYWhl
YWQgb2Yga2V4ZWMuCj4gPgo+ID4gRG9uJ3QgcmVseSBvbiB1c2Vyc3BhY2UgdGFraW5nIHRoZSBp
bnRlcmZhY2UgZG93biBmaXJzdCwgYXMga2V4ZWMtdG9vbHMKPiA+IGRvZXMgYnkgZGVmYXVsdCBi
dXQgbm90IHdpdGggLS1uby1pZmRvd24sIG5vciBhbiBpbml0cmFtZnMgbG9hZGVyIHRoYXQKPiA+
IGlzc3VlcyB0aGUga2V4ZWMgc3lzY2FsbHMgaXRzZWxmOiBvbiBhbiBSSzM1NzYgYm9hcmQgd2l0
aCB0aGUgbGluayB1cAo+ID4gYW5kIExBTiB0cmFmZmljIGZsb3dpbmcsIHRoZSBuZXh0IGtlcm5l
bCB0aGVuIGZhaWxzIHRvIHVucGFjayBpdHMKPiA+IGluaXRyYW1mcyAoIlpTVEQtY29tcHJlc3Nl
ZCBkYXRhIGlzIGNvcnJ1cHQiKSBvciBvb3BzZXMgbGF0ZXIsIHdpdGgKPiA+IGZyYW1lcyBzZW50
IGFmdGVyIHRoZSBoYW5kb3ZlciBmb3VuZCBpbiBpdHMgbWVtb3J5Lgo+ID4KPiA+IExlYXZlIGFu
IGludGVyZmFjZSBhcm1lZCBmb3IgV2FrZS1vbi1MQU4gYWxvbmUgb24gcG93ZXItb2ZmLCBhcyBj
bG9zaW5nCj4gPiBpdCBkZXRhY2hlcyB0aGUgUEhZIGFuZCBhc3NlcnRzIGl0cyByZXNldCwgd2hp
bGUgYSBydW5uaW5nIERNQSBpcwo+ID4gaGFybWxlc3Mgb25jZSB0aGUgcG93ZXIgaXMgY3V0Lgo+
ID4KPiA+IEhvb2sgdGhlIGhlbHBlciB1cCBpbiBldmVyeSBwbGF0Zm9ybSBnbHVlIGRyaXZlciwg
YW5kIGNhbGwgaXQgZnJvbSB0aGUKPiA+IGR3bWFjLXN1bjhpIHNodXRkb3duIGNhbGxiYWNrIGFo
ZWFkIG9mIHRoZSBQSFkgcG93ZXItZG93biB0aGVyZSwgd2hpY2gKPiA+IGxlYXZlcyB0aGUgRE1B
IHJ1bm5pbmcuCj4gPgo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiA+IEZpeGVzOiA0
N2RkN2E1NDBiOGEgKCJuZXQ6IGFkZCBzdXBwb3J0IGZvciBTVE1pY3JvZWxlY3Ryb25pY3MgRXRo
ZXJuZXQgY29udHJvbGxlcnMuIikKPiA+IFN1Z2dlc3RlZC1ieTogTWF4aW1lIENoZXZhbGxpZXIg
PG1heGltZS5jaGV2YWxsaWVyQGJvb3RsaW4uY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogQWxleGV5
IENoYXJrb3YgPGFsY2hhcmtAZmxpcHBlci5uZXQ+Cj4KPiBUaGF0J3MgYmV0dGVyLCB0aGFua3Mu
Cj4KPiBIb3dldmVyIEkgdGhpbmsgd2Ugc2hvdWxkIHNwbGl0IHRoYXQgOgo+Cj4gIC0gU2VuZCB0
byAtbmV0IHRoZSBuZXcgaGVscGVyICsgcm9ja2NoaXAgdXNpbmcgaXQsIGFzIGl0J3MgdGhlIG9u
ZQo+ICAgIHlvdSd2ZSB0ZXN0ZWQgb24uCj4KPiAgLSBBbGwgdGhlIG90aGVyIGdsdWUgY29udmVy
c2lvbnMgc2hvdWxkIGdvIHRvIG5ldC1uZXh0IGluIGEgc2VwYXJhdGUKPiAgICBwYXRjaCAob25j
ZSB0aGlzIG9uZSBpcyBtZXJnZWQgaW4gbmV0LCB0aGVuIG5ldCBtZXJnZWQgaW50byBuZXQtbmV4
dCkuCj4KPiAgICBXZSBjYW4ndCB0ZXN0IG9uIGFsbCB0aGVzZSBhbmQgaGF2aW5nIGFsbCBvZiB0
aGF0IGluIG9uZQo+ICAgIHBhdGNoIHdpbGwgbWFrZSBhIHBvdGVudGlhbCByZXZlcnQgYnJlYWsg
UksgYWdhaW4uCgpTb3VuZHMgZ29vZCwgd2lsbCBkby4gVGhlcmUgYXJlIGFsc28gc29tZSB2YWxp
ZCBzdWdnZXN0aW9ucyBmcm9tClNhc2hpa28sIHNvIEknbGwgcmVzZW5kIHYzIGZvciAtbmV0IHdp
dGggdGhvc2UgZm9sZGVkIGluLCBhbmQgdGhlbgpmb2xsb3cgdXAgd2l0aCBub24tUksgcGxhdGZv
cm1zIHNlcGFyYXRlbHkuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
