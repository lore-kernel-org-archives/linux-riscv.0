Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B61606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 11:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v8pW5YY8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWfzO8TX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rE+9/Yf9jTxTiZ/eQrTctwGytnM4y0TIMmRLGx7FfSQ=; b=v8pW5YY8NGBSJtUpbajLT3HmZ7
	DnSIoAsDdu24u3NyYFnIcOfXysXkbZewBIiFJn8BAu7iRlRrfaZ+BIIO4o3KVZD/RA9B8rIrhozu/
	wz87z3RxdG2VTTKG5DHSeNH3P/z4ax/LqYq5O96vP9RxOjsai8B0KpgVutwpVBT5dbGs5fZRyWgbH
	VZ9B0ifACmzY93tSHvpyyU/Lpkfr2yAQzXFaOF3gp+GAKm7urxtNYk5JQqCDOa4+Q9UD8EoyPnYkx
	bU/yiO4edt7VbAwfIPWMwmk/1S9gWF6IuxRVD+O/wnY+REPFDYMPb/c66nBALH1X9WWr+JPvYI0l5
	oeALU1dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKtR-0000000D5FE-39Ki;
	Wed, 23 Dec 2026 11:52:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKtQ-0000000D5Ep-0gSX;
	Wed, 23 Dec 2026 11:52:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F1BD600B9;
	Wed, 23 Dec 2026 11:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B2A1F000D9;
	Wed, 23 Dec 2026 11:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026747;
	bh=OtdaxQX9QSnVAkUzMs5uH2EFqepDw+nZpnct+mtvobo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AWfzO8TXKCukmppXAs2REuOHKhVBarebj/cQXNpb/k8h58N4Gvdl521AVean1kZM8
	 iT80kNVFv4wwyqGVZVkH5lSaabIXMqIXko9MjR0kNmu7FAtCM4N3qig3CSn2ibkq8N
	 xxO6S6Qn2b0R64LHD7RZFQbtCDk894s9ShNZYkfu64AketNb5MTthNI8CBqzZFhg33
	 lmtckrZTXienWy62DeN1B1ElBcyH22VV17KQD2sakT6Xk5dI5BTonKOGFe9ElB18g4
	 KjfVhrSVA+1/b1Z7RQtGXjZYTvW3zk9kQ1pkwA56csyRH1/U9pWrANstNMZrH2zRaV
	 evDZ+yFOMHc2g==
Date: Wed, 23 Dec 2026 17:22:15 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>
Subject: Re: [PATCH v8 5/5] MAINTAINERS: Add entries for the Innosilicon and
 JH7110 HDMI PHYs
Message-ID: <ayu1m6i3u7trLgmg@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095559eucas1p2b14a7a7741e5a14d56ac9262ab8a919d@eucas1p2.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-5-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-5-5e3008122cba@samsung.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMTA6NTQ6MDJBTSArMDEwMCwgTWljaGFsIFdpbGN6eW5z
a2kgd3JvdGU6CgpuaXQ6IEFkZCAnUEhZIGRyaXZlcicgYXQgdGhlIGVuZCBvZiB0aGUgc3ViamVj
dAoKPiBBZGQgYW4gZW50cnkgZm9yIHRoZSBjb21tb24gSW5ub3NpbGljb24gSERNSSBQSFkgbGli
cmFyeSwgd2hpY2ggdGhlCj4gUm9ja2NoaXAgYW5kIFN0YXJGaXZlIElubm9zaWxpY29uIEhETUkg
UEhZIGRyaXZlcnMgc2hhcmUsIHNvIHRoYXQKPiBjaGFuZ2VzIHRvIGl0IHJlYWNoIHRoZSBwZW9w
bGUgd2hvIGNhbiB0ZXN0IGl0Lgo+IAo+IEFkZCBhbiBlbnRyeSBmb3IgdGhlIFN0YXJGaXZlIEpI
NzExMCBIRE1JIFBIWSBiaW5kaW5nIGFuZCBkcml2ZXIsIG5leHQKPiB0byB0aGUgb3RoZXIgSkg3
MTEwIFBIWSBkcml2ZXJzLgo+IAo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhbCBXaWxjenluc2tpIDxt
LndpbGN6eW5za2lAc2Ftc3VuZy5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNp
dmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0g
CuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2
IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
