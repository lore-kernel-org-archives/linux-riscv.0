Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E99606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 08:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vJAbYKBK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhwmN7Ja
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fJ6pzmGCusm8xW19T+eFPYQ40zsXrOQXJeFcIWOF8IQ=; b=vJAbYKBKE3nyNgkdLgfLM1rwvD
	OpsgetCprTWqLQcb02//vAi4+fgz0+jpwlWvQdI21SDYY+xZ/YjNC9PyDibBMZJSfT+NfBBxhpxR7
	Xt/RSu0dOFf4GDm2D8554VLeT68mY1ggnjlPCb/qVpnLTs3z+FlnwJPKiP01iA13bzouJ4XjL/kXd
	qNNieeuWAGcyNN4OlXmcANvIUp8cn7jrf2nuFc3f6O5j7By8N/mG7GjKyelJ6PI/76K91ygLHegaC
	xz37g9rhPSfEliVo5TA5MFkfMkwqueMB+Fxq3QVzMljO3uiYT2dAjLj/TM3/nN7xzAxLwwEry9YyM
	IU0DiSrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHPP-0000000Cm3d-00Be;
	Wed, 23 Dec 2026 08:09:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHPN-0000000Cm3V-2klZ
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 08:09:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C395160D4F;
	Wed, 23 Dec 2026 08:09:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5471F000D9;
	Wed, 23 Dec 2026 08:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013352;
	bh=y8EZeR0/Xi87MLHjcb4MPvOJK4hxLkUM9ojvVnxL1HA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fhwmN7JaKeRB3adXpCTNNpDRO+Hyk4UgRX+RwoSSiasxsuVlUsMUbW3P40d+ol0KP
	 6cLCVTuDI/fShNLzKMccpsK1nMSBFPp1CrArvTVzXxmV/0kXXVQ+rtSeh/ZqxP4B6D
	 ZHrE7fPUBfMykmM8Z4fb4MPB8Bsd1eGD2QS6WRVs4eo7jA70mZ7NkcIvTcodXspQcN
	 n8029q5DNyIGSOOSbq0OzOKszUTbaJC4tIfE4MKACxaS7OZYVfJz7iRF8NXfgvdsfa
	 wfZuwKtkUMNPPD55pBhSs8BFHqYnSmHeUVln/OtDeazmlgPnlF1tBmhKQQEmOa+cwN
	 opifjGLJIfoFA==
Message-ID: <a27220a4-3f80-4fa7-a3da-cbdbaec62390@kernel.org>
Date: Wed, 23 Dec 2026 09:09:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT supervisor
 timer compare registers
To: Icenowy Zheng <uwu@icenowy.me>, Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>,
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@outlook.com>,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, Yao Zi <me@ziyao.cc>,
 Han Gao <rabenda.cn@gmail.com>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
 <20261222-rational-cassowary-of-influence-f0dd19@quoll>
 <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjIvMTIvMjAyNiAxMToxNywgSWNlbm93eSBaaGVuZyB3cm90ZToKPiDlnKggMjAyNi0xMi0y
MuS6jOeahCAxMTowOCArMDEwMO+8jEtyenlzenRvZiBLb3psb3dza2nlhpnpgZPvvJoKPj4gT24g
TW9uLCBEZWMgMTQsIDIwMjYgYXQgMDU6NTg6NTlQTSArMDgwMCwgSGFuIEdhbyB3cm90ZToKPj4+
ICsgIHJlZzoKPj4+ICsgICAgaXRlbXM6Cj4+PiArICAgICAgLSBkZXNjcmlwdGlvbjogU3VwZXJ2
aXNvciB0aW1lciBjb21wYXJlIHJlZ2lzdGVycywgb25lIDY0LWJpdAo+Pj4gKyAgICAgICAgICBy
ZWdpc3RlciBmb3IgZWFjaCBoYXJ0Cj4+PiArCj4+PiArICBpbnRlcnJ1cHRzLWV4dGVuZGVkOgo+
Pgo+PiBpbnRlcnJ1cHRzIGluc3RlYWQKPj4KPj4+ICsgICAgZGVzY3JpcHRpb246Cj4+PiArICAg
ICAgRW50cnkgTiBpcyB0aGUgc3VwZXJ2aXNvciB0aW1lciBpbnRlcnJ1cHQgb2YgdGhlIGhhcnQg
d2hvc2UgY29tcGFyZQo+Pj4gKyAgICAgIHJlZ2lzdGVyIGlzIGF0IG9mZnNldCBOICogOC4KPj4+
ICsgICAgbWluSXRlbXM6IDEKPj4+ICsgICAgbWF4SXRlbXM6IDQwOTUKPj4KPj4gV2h5IGlzIHRo
aXMgZmxleGlibGU/Cj4gCj4gQW5zd2VyIHRvIGJvdGggcXVlc3Rpb25zOgo+IAo+IFRoaXMgaW50
ZXJydXB0cy1leHRlbmRlZCBhcnJheSBwb2ludHMgdG8gbXVsdGlwbGUgaGFydHMgKHJvdWdobHkg
ZXF1YWxzIHRvCj4gIkNQVSB0aHJlYWRzIikuCj4gCj4gU28gdGhlIGVudHJ5IG51bWJlciBkZXBl
bmRzIG9uIGhvdyBtYW55IGhhcnRzIGFyZSByZWFsbHkgY29uZmlndXJlZCwgYW5kCj4gYmVjYXVz
ZSBlYWNoIGhhcnQgaGFzIGEgaW50ZWdyYXRlZCBDU1ItYmFzZWQgaW50ZXJydXB0IGRpc3BhdGNo
ZXIgKG1vZGVsbGVkCj4gaW4gaW50ZXJydXB0LWNvbnRyb2xsZXIvcmlzY3YsY3B1LWludGMueWFt
bCksIGVhY2ggZW50cnkgd291bGQgcG9pbnQgdG8gYQo+IGRpZmZlcmVudCBjb250cm9sbGVyICh1
bmxlc3MgaWYgdGhpcyBpcyByZWFsbHkgYSBzaW5nbGUgaGFydAo+IGNvbmZpZ3VyYXRpb24pLgoK
U28gd2hlcmUgaW4gdGhlIHNjaGVtYSBkaWQgeW91IGVuY29kZSBkaWZmZXJlbnQgaW50ZXJydXB0
IGNvbnRyb2xsZXI/Cgo+IAo+IFRoaXMgYmluZGluZyBpcyBuZWFybHkgZXF1YWwgdG8gdGltZXIv
dGhlYWQsYzkwMC1hY2xpbnQtbXRpbWVyLnlhbWwgLAo+IGV4Y2VwdCB0aGF0IGl0J3MgZm9yIGFu
b3RoZXIgcHJpdmlsZWdlIGxldmVsICh0aHVzIGRpc3BhdGNoaW5nIHRvIGRpZmZlcmVudAo+IENQ
VSBJTlRDIElEcykuCldlbGwsIHlvdXIgRFRTIGhhcyB0aGUgc2FtZSBudW1iZXIgb2YgaXRlbXMg
Zm9yIGV2ZXJ5IGRldmljZSwgSSB0aGluaywKc28gSSBkbyBub3QgdW5kZXJzdGFuZCB0aGF0IGV4
cGxhbmF0aW9uIG9mIHZhcmlhYmxlIG51bWJlciBvZiBoYXJ0cwpjb25maWd1cmVkLgoKQmVzdCBy
ZWdhcmRzLApLcnp5c3p0b2YKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
