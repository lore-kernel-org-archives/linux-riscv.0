Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BF0606A683
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 08:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RI/XqzmZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqCOETol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n6PePruRTlQOKnrOseNRn5yQP79ZOZWkX6BC4GC7bSQ=; b=RI/XqzmZHWEz+VyJQnrN3dlKfJ
	45LO2NvNsrS61SefTFVAwWEHjbbJPjKqLYbjMW8RLb/Xc3JEpLGbvRVaVDcL/BESuFk8JujRzhDLb
	PhUiWwB8YLHj/a4FOns32QCVCNejcSF25YfjuODxLntldFs8qqpGeuY/ZaSyZZiPLl1Qre0zb2TK4
	+pgLWf6izeHncMrmkrrnbPUwKfWsOco5LORHfpEmR+raielj3gbJ1uTIqho6yW+yLYrFBnPejKgqC
	/dOZRq11h0yH6kZzgKuox2v6YdGYhlI9N9/d5iC7YNeyp1g1zPTkHm7aIirkZYHygUIcqbieLLiH6
	p6BJHQvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Cw-0000000G86p-0ESH;
	Thu, 17 Dec 2026 08:51:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Cv-0000000G86K-00vO
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 08:51:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 732D4621AA
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 08:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF361F0156F
	for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 08:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497484;
	bh=5SFQMGZzYN7D2xeeiilBamcDGxgnaf09cnMXs+0apy0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=jqCOETol1Ow5n+mWY/xrE+GOksUtsK1Y3VHYjslpmrEAGR/H3gZ3VrwCckhxQdfuz
	 tsNKyWCAq/4XOCIEUUBmtPbE2ekcS1Q+Nx0Jum3H3JMEeCcbPnSAwAn2RYpK94j5Ob
	 TgutprxaONeNis8KZRLtJw01KQV1xj/GYZdALdcUNwGvxfOabc51aP0RFZVWAIcpm7
	 ELTlozyoMJPSM90aCDNA1xYmEhqBPTcY+G1VbxEJSyXENh7GEuTW04j7t0+fQ2mG1u
	 wh2m1YZV66LJ4l85A5xAMQi5QveMKNZZJjU9m0z/6tEouHvEW0qdsHRtN0pICRxSVj
	 jL1GlW76WwRXA==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03abeb440so3913981fa.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 00:51:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/R3AekUKDmuJqqs5WGxZLZnvqwJp73gYchCRqy1wFP5pRX171Wq+izwjam8eATofYCnNdTOvRKmdqcg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFD0h3tMRhTYaMtMtGHtnu0Vc50wP15rfiqPC7feDo1E08u/Vlw
	Nymp3GQ4oAPOw8gTmATcbg2ror2gv5Zc4CbsjDXJUHU7hfHKANknaOtFwVme295Eiqpif98MDFM
	Ao58PtXvRkJVp5bgQZQyE1AKU2HycEiI=
X-Received: by 2002:a2e:bd12:0:b0:3ab:4f5e:3edc with SMTP id
 38308e7fff4ca-3bba59e1707mr2892551fa.15.1797497482547; Thu, 17 Dec 2026
 00:51:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 16:51:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
X-Gm-Features: Aa3M54oLKLEgHS53DWAUx12JB4bbFrErJcM6eJ_uaCjz-QK9Zn8b4dRfVftoahg
Message-ID: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgNDo0MOKAr1BNIEFuZ2VsbyBDb21wYWdudWNjaQo8YW5n
ZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgVUFSVHMgb2YgdGhlIEFs
bHdpbm5lciBEMSwgRDFzLCBUMTEzIGFuZCBSNTI4IGRvIG5vdCBpbXBsZW1lbnQgdGhlCj4gQ1BS
IHJlZ2lzdGVyOiBpdCByZWFkcyAwLiBUaGUgcG9ydCB0eXBlIGlzIHRoZW4gbm90IGZpeGVkLCBz
bwo+IGF1dG9jb25maWcoKSBydW5zIGFuZCBkZXRlY3RzIGEgMTY1NTBBIHdpdGggYSAxNiBieXRl
IEZJRk8uCj4KPiBHaXZlIGEgZml4ZWQgQ1BSIHZhbHVlIGZvciB0aGVzZSBVQVJUcy4gRnJvbSB0
aGUgVDExMy1TMyBtYW51YWwgYW5kCj4gZnJvbSByZWdpc3RlciByZWFkcyBvbiBhIFQxMTMtUzM6
Cj4KPiAtIFVBUlQwIGhhcyBhIDY0IGJ5dGUgRklGTywgVUFSVDEgdG8gVUFSVDUgaGF2ZSAyNTYg
Ynl0ZXMuIE9uZSB2YWx1ZQo+ICAgY292ZXJzIGFsbCBvZiB0aGVtLCBzbyB1c2UgNjQuCgpXb24n
dCB0aGlzIGFmZmVjdCBGSUZPIHRyaWdnZXIgdGhyZXNob2xkIGNhbGN1bGF0aW9uPwoKSSB0aGlu
ayB0aGlzIGlzIG9uZSBjYXNlIHdoZXJlIHdlIGRvIHdhbnQgdGhlICJmaWZvLXNpemUiIHByb3Bl
cnR5CmluIHRoZSBEVC4KCj4gLSBUaGUgQUZDRSBhbmQgU0lSRSBiaXRzIG9mIE1DUiBhbmQgdGhl
IFBUSU1FIGJpdCBvZiBJRVIgYXJlIHdyaXRhYmxlLgo+IC0gVVNSLCBURkwgYW5kIFJGTCBhcmUg
dGhlcmUuCj4gLSBUaGVyZSBhcmUgbm8gc2hhZG93IHJlZ2lzdGVycy4KPgo+IFRoZSBGSUZPIHNp
emVzIHdlcmUgcmVhZCBmcm9tIFRGTCwgd2l0aCB0aGUgVFggRklGTyBmaWxsZWQgaW4gbG9vcGJh
Y2sKPiBtb2RlIGF0IGEgbG93IGJhdWQgcmF0ZSwgb24gYWxsIFVBUlRzIGJ1dCBVQVJUMy4KPgo+
IE9ubHkgVUFSVDEsIFVBUlQyIGFuZCBVQVJUMyBoYXZlIFJUUy9DVFMgcGlucyBhbmQgYXV0byBm
bG93IGNvbnRyb2wuCj4gVGhlIG90aGVyIFVBUlRzIGhhdmUgbm8gZmxvdyBjb250cm9sIHBpbnMs
IHNvIHRoZSBBRkNFIGJpdCBpcyB1bnVzZWQKPiB0aGVyZS4KPgo+IFRoZSBwb3J0IGlzIG5vdyBh
IDE2NTUwQSB3aXRoIGEgNjQgYnl0ZSBGSUZPLCBhdXRvIGZsb3cgY29udHJvbCBhbmQKPiBJckRB
IFNJUiwgYW5kIGF1dG9jb25maWcoKSBubyBsb25nZXIgcnVucyBmb3IgaXQgYXQgYm9vdC4gU28g
dGhlIHBvcnQKPiBhbHNvIGtlZXBzIFVBUlRfQ0FQX05PVEVNVCwgd2hpY2ggYXV0b2NvbmZpZygp
IHVzZWQgdG8gY2xlYXI6IFJTNDg1Cj4gd2l0aCBhIEdQSU8gREUgbGluZSBub3cgZHJvcHMgREUg
YXQgdGhlIGVuZCBvZiBhIGZyYW1lLiBUaGUgZ2VuZXJpYwo+IGZpeCBmb3IgdGhhdCBpcyBpbiBb
MV0uCj4KPiBXaXRoIHRoZSBGSUZPIHNpemUga25vd24gYXQgcHJvYmUsIHRoZSBkcml2ZXIgYWxz
byBzZXRzIHVwIERNQSBmb3IKPiB0aGVzZSBVQVJUcywgYXMgdGhlaXIgbm9kZXMgaGF2ZSB0aGUg
ZG1hcyBwcm9wZXJ0eS4gVGhlIGJ1cnN0IGlzIDE2Lgo+IFRoZSBjb25zb2xlIHN0aWxsIGRvZXNu
J3QgdXNlIERNQS4KPgo+IE1lYXN1cmVkIGFuZCB0ZXN0ZWQgb24gYSBUMTEzLVMzIGJvYXJkIG9u
bHkuCj4KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjE2MjAwOTI3LjM2
MDM0ODktMS1hbmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29tIFsxXQo+IFNpZ25lZC1vZmYtYnk6
IEFuZ2VsbyBDb21wYWdudWNjaSA8YW5nZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4KPiAtLS0K
PiAgZHJpdmVycy90dHkvc2VyaWFsLzgyNTAvODI1MF9kdy5jIHwgMTcgKysrKysrKysrKysrKysr
KysKPiAgMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL3R0eS9zZXJpYWwvODI1MC84MjUwX2R3LmMgYi9kcml2ZXJzL3R0eS9zZXJpYWwvODI1
MC84MjUwX2R3LmMKPiBpbmRleCAzODEzMDUyMTUzNGZiLi41Nzk1ZmYwY2ZhZjliIDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvdHR5L3NlcmlhbC84MjUwLzgyNTBfZHcuYwo+ICsrKyBiL2RyaXZlcnMv
dHR5L3NlcmlhbC84MjUwLzgyNTBfZHcuYwo+IEBAIC04OTQsNiArODk0LDIyIEBAIHN0YXRpYyBj
b25zdCBzdHJ1Y3QgZHc4MjUwX3BsYXRmb3JtX2RhdGEgZHc4MjUwX29jdGVvbl8zODYwX2RhdGEg
PSB7Cj4gICAgICAgICAucXVpcmtzID0gRFdfVUFSVF9RVUlSS19PQ1RFT04sCj4gIH07Cj4KPiAr
LyoKPiArICogQ1BSIGlzIG5vdCBpbXBsZW1lbnRlZC4gVUFSVDAgaGFzIGEgNjQgYnl0ZSBGSUZP
LCB0aGUgb3RoZXIgVUFSVHMKPiArICogMjU2IGJ5dGVzOiB1c2UgNjQgZm9yIGFsbCBvZiB0aGVt
Lgo+ICsgKi8KPiArc3RhdGljIGNvbnN0IHN0cnVjdCBkdzgyNTBfcGxhdGZvcm1fZGF0YSBkdzgy
NTBfYWxsd2lubmVyX2QxX2RhdGEgPSB7Cj4gKyAgICAgICAudXNyX3JlZyA9IERXX1VBUlRfVVNS
LAo+ICsgICAgICAgLmNwcl92YWx1ZSA9IEZJRUxEX1BSRVBfQ09OU1QoRFdfVUFSVF9DUFJfQUJQ
X0RBVEFfV0lEVEgsIDIpIHwKPiArICAgICAgICAgICAgICAgICAgICBEV19VQVJUX0NQUl9BRkNF
X01PREUgfAo+ICsgICAgICAgICAgICAgICAgICAgIERXX1VBUlRfQ1BSX1RIUkVfTU9ERSB8Cj4g
KyAgICAgICAgICAgICAgICAgICAgRFdfVUFSVF9DUFJfU0lSX01PREUgfAo+ICsgICAgICAgICAg
ICAgICAgICAgIERXX1VBUlRfQ1BSX0FERElUSU9OQUxfRkVBVFVSRVMgfAo+ICsgICAgICAgICAg
ICAgICAgICAgIERXX1VBUlRfQ1BSX0ZJRk9fU1RBVCB8Cj4gKyAgICAgICAgICAgICAgICAgICAg
RFdfVUFSVF9DUFJfRklGT19NT0RFX0ZST01fU0laRSg2NCksCj4gKyAgICAgICAucXVpcmtzID0g
RFdfVUFSVF9RVUlSS19DUFJfVkFMVUUsCj4gK307Cj4gKwo+ICBzdGF0aWMgY29uc3Qgc3RydWN0
IGR3ODI1MF9wbGF0Zm9ybV9kYXRhIGR3ODI1MF9hcm1hZGFfMzh4X2RhdGEgPSB7Cj4gICAgICAg
ICAudXNyX3JlZyA9IERXX1VBUlRfVVNSLAo+ICAgICAgICAgLnF1aXJrcyA9IERXX1VBUlRfUVVJ
UktfQVJNQURBXzM4WCwKPiBAQCAtOTUxLDYgKzk2Nyw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qg
ZHc4MjUwX3BsYXRmb3JtX2RhdGEgZHc4MjUwX3RkYTU0ID0gewo+Cj4gIHN0YXRpYyBjb25zdCBz
dHJ1Y3Qgb2ZfZGV2aWNlX2lkIGR3ODI1MF9vZl9tYXRjaFtdID0gewo+ICAgICAgICAgeyAuY29t
cGF0aWJsZSA9ICJzbnBzLGR3LWFwYi11YXJ0IiwgLmRhdGEgPSAmZHc4MjUwX2R3X2FwYiB9LAo+
ICsgICAgICAgeyAuY29tcGF0aWJsZSA9ICJhbGx3aW5uZXIsc3VuMjBpLWQxLXVhcnQiLCAuZGF0
YSA9ICZkdzgyNTBfYWxsd2lubmVyX2QxX2RhdGEgfSwKPiAgICAgICAgIHsgLmNvbXBhdGlibGUg
PSAiYW1iYXJlbGxhLGN2NzUtdWFydCIsIC5kYXRhID0gJmR3ODI1MF9hbWJhcmVsbGFfY3Y3NV9k
YXRhIH0sCj4gICAgICAgICB7IC5jb21wYXRpYmxlID0gImNhdml1bSxvY3Rlb24tMzg2MC11YXJ0
IiwgLmRhdGEgPSAmZHc4MjUwX29jdGVvbl8zODYwX2RhdGEgfSwKPiAgICAgICAgIHsgLmNvbXBh
dGlibGUgPSAibWFydmVsbCxhcm1hZGEtMzh4LXVhcnQiLCAuZGF0YSA9ICZkdzgyNTBfYXJtYWRh
XzM4eF9kYXRhIH0sCj4gLS0KPiAyLjUzLjAKPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
