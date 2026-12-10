Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E67A606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 19:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CqOwPtrW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k80cGwmS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yg1gnQZkk5ee5UuMfTy5rcI/5tU8n9kCt4SVDp9ETyk=; b=CqOwPtrWm0MUr1S38QIJ5SIGn8
	JGsaiy0+2kvtcMSVnF/kxn7CKwQgZTefcn4RLzGes201mQrd670FIZK1SahfMzw0lGRp5afkEkrZF
	ZpegnAvMbJUKN9g1cAPRkx7m8A0TKBM0mwniK7VHReTlACeDok9e4BoIvcaATY9zo0LMMPO+08ZjX
	V9fObmTVlb/OIUZa3w0YaH1cik6TlzwMbCeGY9p7S1i1jKortxGRWrWPot4sv0/1RkABBDaPD23g9
	SK1PGkkuEDoqLPon+WPKbs6MMSWThOrV6wK7Lf5xrFzeXY05wFhJQU/iLCvBnIiV14zp+2WaixgeQ
	Zc9wyyzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk3y-0000000GRO3-1HEt;
	Thu, 10 Dec 2026 19:44:22 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk3v-0000000GRMj-0R1k
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 19:44:20 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso99233f8f.0
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 11:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931857; x=1797536657; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
        b=k80cGwmSHVsejkwHaawWFjr3cOq9cOaYSsSQPmV0hlvE9rByELiltJ0ImKeSQTJhj8
         JykjBWKDNPT8dIC5Sd5dLqfG5Ufy8o8NcRygR/5seGRbCDS336LlzhsYAJ0mngpNlhLU
         besDhoGbtIFS6PbMdzUqdsvt6n6sTsSQ9e2Ghi34k3eylzMargB+ZMHKqtFcCRphXRMp
         LB/doZoVCeMVJhqjGANIeNVlLmz6Er2ZQfnEAU/XRftrxW+TBeuwLJ/81OSlltIPXiLk
         2nwW/m5/+oKP+viYLenkeQsgGAXalUmhSwtZIS23lS6SEChr+XvHwDsZMZ1qH1K7PsPx
         +94w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931857; x=1797536657;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
        b=gAP1svV0DvWB+X9i4WqaG2Vy/9soMeI7N4Y2m/U5+tMd9tobEzJm384r3yUOfuBnpF
         3V46T7tT92UAAVQJuWqqb8cnrbG+WqlaF3CVnuqovT4JwSyfcjz0yCmv6tZUBpOMNJMO
         PpH2Qn0QYwY1NdXLUsOwKO5NsQnxEr/mP4Go0excvCrtecRd8eD2D70cKiXWoryWzNV8
         I3PHY/NEeItXrB7k6Q5+Om2U9/lmomupLRz1CeD2jB9WjFyUPhgSPUFpEGj2Ok2D+zOt
         ebVoShmu+eJGGUyQqfcyKSMC2RPJGg1Q/HO2+fGjH+/O2wimfkeekzusF6/oK4G5JIc0
         NxAw==
X-Gm-Message-State: AB4q+uE150gUMvpanUU0OBUOYDT47KHOWL928QkkT8j4eHgCawpqfza1
	pl4rSNCYuNRcFEtZk38CGdIcszMfIrdAtmJrIn5dHueasHXIRFRj3JWB
X-Gm-Gg: AZFdTZdfxsPCi2ko61gwOBKzuvzrl9PvxaTzHzawMAK1V1Z98eW+zsMtTosojL5jjWR
	SSbnU2RKPL3cPSE6+7J77PrfFwKKkDBLp0qqxUVS99OUmB4ZQG1ovjy5cTJZLXdXHT/Y2HoGi1j
	Mn4ZTXZB3+xGB5GHOLAFFPRKNnFnqTTC/p3JFRR6pfyWFYBMG8pkLaLjkudhHUhlg1yg6McvagR
	cd4PkmZxPUQlOEgZxJ4/1vJIInvh10pxfWdvrbicEWTrlOijgW/ehYhNbVkHwzHeNzrEI8NfCmj
	qmHWRxFfS4xfMBdxCsKQ2JHdfpdx7rVuPw0tQrk9m3QONznxb3UG/dEimuO1oPANizur52QMjhn
	olD/tMIq+HWLLWePj5asXQUNZ+VYB8SXRu/JaOtaHQ3j5xNVpjOifN2i1unxgvW3Bt/CbNl0KYh
	smAKZDZvaECFqKPv17o/Y2ftTfS5gnWKj60bHyQhBf7B2KI9k21S8FegR4ymSiR+eQJD4YnLOL8
	qT8vasapFEV2NrlmqSfcR0s6iJB8jkC7WKnuYSOa4OyhSoj/xTTruY7e2LD1szTNpTNmbn6kgBF
	uwUX/aUQ1iOUYcZv93Jf8d3ipB1uA4r+gzMVwXKJJEB1SxJBxXAdfHUFHwgcxXss1H+3FFdsjBu
	YsLIrXKiy5ZKjcLmr+ibT7JSp3/dXORmbWg2fWSzWtMW0UZiSSuA4ISH8bT1ZR2On2jyz3xeWfe
	fmHYGQt26gL+1EeKl9eSp6FylPShbuLzPObTZRLf7wi23i9XI/m6iSzLjGsbzScDbfZD56J1NVm
	XVnAg07Elu07iu33DNOYn57B7bmUuETuQKkwSXcU3KX0eVAR8lr2BnLJCYC1nhZag==
X-Received: by 2002:a05:6000:22c2:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4e33abe66f7mr498079f8f.4.1796931856990;
        Thu, 10 Dec 2026 11:44:16 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm457227f8f.55.2026.12.10.11.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:44:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Subject: Re: [PATCH v2 10/17] clk: sunxi-ng: add support for the Allwinner V861 PRCM
 CCU
Date: Thu, 10 Dec 2026 20:44:14 +0100
Message-ID: <LDlagQycS_uzTCwPiIXOYw@gmail.com>
In-Reply-To: <20261208-v861-v2-10-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-10-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_114419_194756_A3AD04EA 
X-CRM114-Status: GOOD (  24.96  )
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
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RG5lIHBvbmVkZWxqZWssIDcuIGRlY2VtYmVyIDIwMjYgb2IgMTc6MDk6NDkgU3JlZG5qZWV2cm9w
c2tpIHN0YW5kYXJkbmkgxI1hcyBqZSBIYW4gR2FvIHZpYSBCNCBSZWxheSBuYXBpc2FsKGEpOgo+
IEZyb206IEhhbiBHYW8gPGdhb2hhbkBpc2Nhcy5hYy5jbj4KPiAKPiBBZGQgdGhlIFBSQ00gQ0NV
IGRyaXZlciBmb3IgdGhlIFY4NjEuIEl0IHByb3ZpZGVzIHRoZSBSLUFIQiBhbmQgUi1BUEIwCj4g
YnVzIGNsb2NrcyBhbmQgdGhlIFBQVSBhbmQgUlRDIGdhdGVzIGFuZCByZXNldHMuCj4gCj4gU2ln
bmVkLW9mZi1ieTogSGFuIEdhbyA8Z2FvaGFuQGlzY2FzLmFjLmNuPgo+IC0tLQo+ICBkcml2ZXJz
L2Nsay9zdW54aS1uZy9LY29uZmlnICAgICAgICAgICAgICB8ICAxMCArKysKPiAgZHJpdmVycy9j
bGsvc3VueGktbmcvTWFrZWZpbGUgICAgICAgICAgICAgfCAgIDIgKwo+ICBkcml2ZXJzL2Nsay9z
dW54aS1uZy9jY3Utc3VuMjUyaS12ODYxLXIuYyB8IDExMCArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysKPiAgMyBmaWxlcyBjaGFuZ2VkLCAxMjIgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL2Nsay9zdW54aS1uZy9LY29uZmlnIGIvZHJpdmVycy9jbGsvc3VueGkt
bmcvS2NvbmZpZwo+IGluZGV4IDg5MGEwY2JiNDViNi4uMGM1OTFiMjRmMDg1IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvY2xrL3N1bnhpLW5nL0tjb25maWcKPiArKysgYi9kcml2ZXJzL2Nsay9zdW54
aS1uZy9LY29uZmlnCj4gQEAgLTMyLDYgKzMyLDE2IEBAIGNvbmZpZyBTVU4yNTJJX1Y4NjFfQ0NV
Cj4gIAkgIHJlc2V0IGxpbmVzIG9mIG1vc3QgcGVyaXBoZXJhbHMsIHNvIGl0IGlzIHJlcXVpcmVk
IG9uIGJvYXJkcwo+ICAJICBiYXNlZCBvbiB0aGlzIFNvQy4KPiAgCj4gK2NvbmZpZyBTVU4yNTJJ
X1Y4NjFfUl9DQ1UKPiArCXRyaXN0YXRlICJTdXBwb3J0IGZvciB0aGUgQWxsd2lubmVyIFY4NjEg
UFJDTSBDQ1UiCj4gKwlkZWZhdWx0IEFSQ0hfU1VOWEkKPiArCWRlcGVuZHMgb24gUklTQ1YgfHwg
Q09NUElMRV9URVNUCj4gKwloZWxwCj4gKwkgIFN1cHBvcnQgZm9yIHRoZSBQUkNNIGNsb2NrIGNv
bnRyb2wgdW5pdCBvZiB0aGUgQWxsd2lubmVyIFY4NjEKPiArCSAgU29DLiBJdCBwcm92aWRlcyB0
aGUgYnVzIGNsb2NrcyBhbmQgcmVzZXQgbGluZXMgb2YgdGhlIGFsd2F5cy1vbgo+ICsJICBibG9j
a3MsIHN1Y2ggYXMgdGhlIFJUQyBhbmQgdGhlIHBvd2VyIG1hbmFnZW1lbnQgdW5pdCwgc28gaXQg
aXMKPiArCSAgcmVxdWlyZWQgb24gYm9hcmRzIGJhc2VkIG9uIHRoaXMgU29DLgo+ICsKPiAgY29u
ZmlnIFNVTjUwSV9BNjRfQ0NVCj4gIAl0cmlzdGF0ZSAiU3VwcG9ydCBmb3IgdGhlIEFsbHdpbm5l
ciBBNjQgQ0NVIgo+ICAJZGVmYXVsdCBBUkNIX1NVTlhJCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
Y2xrL3N1bnhpLW5nL01ha2VmaWxlIGIvZHJpdmVycy9jbGsvc3VueGktbmcvTWFrZWZpbGUKPiBp
bmRleCAwMTg2OTMzMGRjNGUuLjg1MWM1YWU2ZGMyMSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Ns
ay9zdW54aS1uZy9NYWtlZmlsZQo+ICsrKyBiL2RyaXZlcnMvY2xrL3N1bnhpLW5nL01ha2VmaWxl
Cj4gQEAgLTI4LDYgKzI4LDcgQEAgb2JqLSQoQ09ORklHX1NVTklWX0YxQzEwMFNfQ0NVKQkrPSBz
dW5pdi1mMWMxMDBzLWNjdS5vCj4gIG9iai0kKENPTkZJR19TVU4yMElfRDFfQ0NVKQkrPSBzdW4y
MGktZDEtY2N1Lm8KPiAgb2JqLSQoQ09ORklHX1NVTjIwSV9EMV9SX0NDVSkJKz0gc3VuMjBpLWQx
LXItY2N1Lm8KPiAgb2JqLSQoQ09ORklHX1NVTjI1MklfVjg2MV9DQ1UpCSs9IHN1bjI1Mmktdjg2
MS1jY3Uubwo+ICtvYmotJChDT05GSUdfU1VOMjUySV9WODYxX1JfQ0NVKQkrPSBzdW4yNTJpLXY4
NjEtci1jY3Uubwo+ICBvYmotJChDT05GSUdfU1VONTBJX0E2NF9DQ1UpCSs9IHN1bjUwaS1hNjQt
Y2N1Lm8KPiAgb2JqLSQoQ09ORklHX1NVTjUwSV9BMTAwX0NDVSkJKz0gc3VuNTBpLWExMDAtY2N1
Lm8KPiAgb2JqLSQoQ09ORklHX1NVTjUwSV9BMTAwX1JfQ0NVKQkrPSBzdW41MGktYTEwMC1yLWNj
dS5vCj4gQEAgLTU3LDYgKzU4LDcgQEAgc3VuaXYtZjFjMTAwcy1jY3UteQkJKz0gY2N1LXN1bml2
LWYxYzEwMHMubwo+ICBzdW4yMGktZDEtY2N1LXkJCQkrPSBjY3Utc3VuMjBpLWQxLm8KPiAgc3Vu
MjBpLWQxLXItY2N1LXkJCSs9IGNjdS1zdW4yMGktZDEtci5vCj4gIHN1bjI1Mmktdjg2MS1jY3Ut
eQkJKz0gY2N1LXN1bjI1Mmktdjg2MS5vCj4gK3N1bjI1Mmktdjg2MS1yLWNjdS15CQkrPSBjY3Ut
c3VuMjUyaS12ODYxLXIubwo+ICBzdW41MGktYTY0LWNjdS15CQkrPSBjY3Utc3VuNTBpLWE2NC5v
Cj4gIHN1bjUwaS1hMTAwLWNjdS15CQkrPSBjY3Utc3VuNTBpLWExMDAubwo+ICBzdW41MGktYTEw
MC1yLWNjdS15CQkrPSBjY3Utc3VuNTBpLWExMDAtci5vCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
Y2xrL3N1bnhpLW5nL2NjdS1zdW4yNTJpLXY4NjEtci5jIGIvZHJpdmVycy9jbGsvc3VueGktbmcv
Y2N1LXN1bjI1Mmktdjg2MS1yLmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAw
MDAwMDAwMC4uOWM4ZGU5NjQzNzIyCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2RyaXZlcnMvY2xr
L3N1bnhpLW5nL2NjdS1zdW4yNTJpLXY4NjEtci5jCj4gQEAgLTAsMCArMSwxMTAgQEAKPiArLy8g
U1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb25seQo+ICsvKgo+ICsgKiBDb3B5cmln
aHQgKGMpIDIwMjYgSGFuIEdhbyA8Z2FvaGFuQGlzY2FzLmFjLmNuPgo+ICsgKgo+ICsgKiBCYXNl
ZCBvbiB0aGUgQTUyMyBQUkNNIENDVSBkcml2ZXI6Cj4gKyAqICAgQ29weXJpZ2h0IChDKSAyMDI0
IEFybSBMdGQuCgpUaGF0J3Mgbm90IHJlYWxseSBuZWVkZWQsIGFzIGFsbCB0aGVzZSBkcml2ZXJz
IGFyZSBzaW1pbGFyLiBCdXQgYW55d2F5OgoKQWNrZWQtYnk6IEplcm5laiBTa3JhYmVjIDxqZXJu
ZWouc2tyYWJlY0BnbWFpbC5jb20+CgpCZXN0IHJlZ2FyZHMsCkplcm5lagoKPiArICovCj4gKwo+
ICsjaW5jbHVkZSA8bGludXgvY2xrLXByb3ZpZGVyLmg+Cj4gKyNpbmNsdWRlIDxsaW51eC9tb2R1
bGUuaD4KPiArI2luY2x1ZGUgPGxpbnV4L3BsYXRmb3JtX2RldmljZS5oPgo+ICsKPiArI2luY2x1
ZGUgPGR0LWJpbmRpbmdzL2Nsb2NrL3N1bjI1Mmktdjg2MS1yLWNjdS5oPgo+ICsjaW5jbHVkZSA8
ZHQtYmluZGluZ3MvcmVzZXQvc3VuMjUyaS12ODYxLXItY2N1Lmg+Cj4gKwo+ICsjaW5jbHVkZSAi
Y2N1X2NvbW1vbi5oIgo+ICsjaW5jbHVkZSAiY2N1X3Jlc2V0LmgiCj4gKwo+ICsjaW5jbHVkZSAi
Y2N1X2dhdGUuaCIKPiArI2luY2x1ZGUgImNjdV9tcC5oIgo+ICsKPiArc3RhdGljIGNvbnN0IHN0
cnVjdCBjbGtfcGFyZW50X2RhdGEgcl9haGJfYXBiX3BhcmVudHNbXSA9IHsKPiArCXsgLmZ3X25h
bWUgPSAiaG9zYyIgfSwKPiArCXsgLmZ3X25hbWUgPSAibG9zYyIgfSwKPiArCXsgLmZ3X25hbWUg
PSAiaW9zYyIgfSwKPiArCXsgLmZ3X25hbWUgPSAicGxsLXBlcmlwaCIgfSwKPiArfTsKPiArCj4g
K3N0YXRpYyBTVU5YSV9DQ1VfTVBfREFUQV9XSVRIX01VWChyX2FoYl9jbGssICJyLWFoYiIsIHJf
YWhiX2FwYl9wYXJlbnRzLCAweDAwMCwKPiArCQkJCSAgMCwgNSwJCS8qIE0gKi8KPiArCQkJCSAg
OCwgMiwJCS8qIFAgKi8KPiArCQkJCSAgMjQsIDMsCS8qIG11eCAqLwo+ICsJCQkJICAwKTsKPiAr
c3RhdGljIGNvbnN0IHN0cnVjdCBjbGtfaHcgKnJfYWhiX2h3c1tdID0geyAmcl9haGJfY2xrLmNv
bW1vbi5odyB9Owo+ICsKPiArc3RhdGljIFNVTlhJX0NDVV9NUF9EQVRBX1dJVEhfTVVYKHJfYXBi
MF9jbGssICJyLWFwYjAiLCByX2FoYl9hcGJfcGFyZW50cywKPiArCQkJCSAgMHgwMGMsCj4gKwkJ
CQkgIDAsIDUsCQkvKiBNICovCj4gKwkJCQkgIDgsIDIsCQkvKiBQICovCj4gKwkJCQkgIDI0LCAz
LAkvKiBtdXggKi8KPiArCQkJCSAgMCk7Cj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgY2xrX2h3ICpy
X2FwYjBfaHdzW10gPSB7ICZyX2FwYjBfY2xrLmNvbW1vbi5odyB9Owo+ICsKPiArc3RhdGljIFNV
TlhJX0NDVV9HQVRFX0hXUyhidXNfcl9wcHVfY2xrLCAiYnVzLXItcHB1Iiwgcl9hcGIwX2h3cywg
MHgxYWMsCj4gKwkJCSAgQklUKDApLCAwKTsKPiArc3RhdGljIFNVTlhJX0NDVV9HQVRFX0hXUyhi
dXNfcl9ydGNfY2xrLCAiYnVzLXItcnRjIiwgcl9haGJfaHdzLCAweDIwYywKPiArCQkJICBCSVQo
MCksIDApOwo+ICsKPiArc3RhdGljIHN0cnVjdCBjY3VfY29tbW9uICpzdW4yNTJpX3Y4NjFfcl9j
Y3VfY2xrc1tdID0gewo+ICsJJnJfYWhiX2Nsay5jb21tb24sCj4gKwkmcl9hcGIwX2Nsay5jb21t
b24sCj4gKwkmYnVzX3JfcHB1X2Nsay5jb21tb24sCj4gKwkmYnVzX3JfcnRjX2Nsay5jb21tb24s
Cj4gK307Cj4gKwo+ICtzdGF0aWMgc3RydWN0IGNsa19od19vbmVjZWxsX2RhdGEgc3VuMjUyaV92
ODYxX3JfaHdfY2xrcyA9IHsKPiArCS5udW0JPSBDTEtfQlVTX1JfUlRDICsgMSwKPiArCS5od3MJ
PSB7Cj4gKwkJW0NMS19SX0FIQl0JCT0gJnJfYWhiX2Nsay5jb21tb24uaHcsCj4gKwkJW0NMS19S
X0FQQjBdCQk9ICZyX2FwYjBfY2xrLmNvbW1vbi5odywKPiArCQlbQ0xLX0JVU19SX1BQVV0JCT0g
JmJ1c19yX3BwdV9jbGsuY29tbW9uLmh3LAo+ICsJCVtDTEtfQlVTX1JfUlRDXQkJPSAmYnVzX3Jf
cnRjX2Nsay5jb21tb24uaHcsCj4gKwl9LAo+ICt9Owo+ICsKPiArc3RhdGljIGNvbnN0IHN0cnVj
dCBjY3VfcmVzZXRfbWFwIHN1bjI1Mmlfdjg2MV9yX2NjdV9yZXNldHNbXSA9IHsKPiArCVtSU1Rf
QlVTX1JfUFBVXQkJPSB7IDB4MWFjLCBCSVQoMTYpIH0sCj4gKwlbUlNUX0JVU19SX1JUQ10JCT0g
eyAweDIwYywgQklUKDE2KSB9LAo+ICt9Owo+ICsKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBzdW54
aV9jY3VfZGVzYyBzdW4yNTJpX3Y4NjFfcl9jY3VfZGVzYyA9IHsKPiArCS5jY3VfY2xrcwk9IHN1
bjI1Mmlfdjg2MV9yX2NjdV9jbGtzLAo+ICsJLm51bV9jY3VfY2xrcwk9IEFSUkFZX1NJWkUoc3Vu
MjUyaV92ODYxX3JfY2N1X2Nsa3MpLAo+ICsKPiArCS5od19jbGtzCT0gJnN1bjI1Mmlfdjg2MV9y
X2h3X2Nsa3MsCj4gKwo+ICsJLnJlc2V0cwkJPSBzdW4yNTJpX3Y4NjFfcl9jY3VfcmVzZXRzLAo+
ICsJLm51bV9yZXNldHMJPSBBUlJBWV9TSVpFKHN1bjI1Mmlfdjg2MV9yX2NjdV9yZXNldHMpLAo+
ICt9Owo+ICsKPiArc3RhdGljIGludCBzdW4yNTJpX3Y4NjFfcl9jY3VfcHJvYmUoc3RydWN0IHBs
YXRmb3JtX2RldmljZSAqcGRldikKPiArewo+ICsJdm9pZCBfX2lvbWVtICpyZWc7Cj4gKwo+ICsJ
cmVnID0gZGV2bV9wbGF0Zm9ybV9pb3JlbWFwX3Jlc291cmNlKHBkZXYsIDApOwo+ICsJaWYgKElT
X0VSUihyZWcpKQo+ICsJCXJldHVybiBQVFJfRVJSKHJlZyk7Cj4gKwo+ICsJcmV0dXJuIGRldm1f
c3VueGlfY2N1X3Byb2JlKCZwZGV2LT5kZXYsIHJlZywgJnN1bjI1Mmlfdjg2MV9yX2NjdV9kZXNj
KTsKPiArfQo+ICsKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgc3VuMjUyaV92
ODYxX3JfY2N1X2lkc1tdID0gewo+ICsJeyAuY29tcGF0aWJsZSA9ICJhbGx3aW5uZXIsc3VuMjUy
aS12ODYxLXItY2N1IiB9LAo+ICsJeyB9Cj4gK307Cj4gK01PRFVMRV9ERVZJQ0VfVEFCTEUob2Ys
IHN1bjI1Mmlfdjg2MV9yX2NjdV9pZHMpOwo+ICsKPiArc3RhdGljIHN0cnVjdCBwbGF0Zm9ybV9k
cml2ZXIgc3VuMjUyaV92ODYxX3JfY2N1X2RyaXZlciA9IHsKPiArCS5wcm9iZQk9IHN1bjI1Mmlf
djg2MV9yX2NjdV9wcm9iZSwKPiArCS5kcml2ZXIJPSB7Cj4gKwkJLm5hbWUJCQk9ICJzdW4yNTJp
LXY4NjEtci1jY3UiLAo+ICsJCS5zdXBwcmVzc19iaW5kX2F0dHJzCT0gdHJ1ZSwKPiArCQkub2Zf
bWF0Y2hfdGFibGUJCT0gc3VuMjUyaV92ODYxX3JfY2N1X2lkcywKPiArCX0sCj4gK307Cj4gK21v
ZHVsZV9wbGF0Zm9ybV9kcml2ZXIoc3VuMjUyaV92ODYxX3JfY2N1X2RyaXZlcik7Cj4gKwo+ICtN
T0RVTEVfSU1QT1JUX05TKCJTVU5YSV9DQ1UiKTsKPiArTU9EVUxFX0RFU0NSSVBUSU9OKCJTdXBw
b3J0IGZvciB0aGUgQWxsd2lubmVyIFY4NjEgUFJDTSBDQ1UiKTsKPiArTU9EVUxFX0xJQ0VOU0Uo
IkdQTCIpOwo+IAo+IAoKCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
