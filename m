Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144D7606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 08:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NaKGhXe2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbkXiR4c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=thjoVbTZGmPkymPoiMGR5pleYYPT7tGzgIWsH16FO+k=; b=NaKGhXe2M0BBRIiSZ7112wlRgj
	dEOcZOdmRfD2CQV0HnHGQ8r14GHGxWHzDz9Z8mH6ZBupkGUnPtWJ6APJVR2k5eq0XXQGH8ED0Ck9n
	Vruz6stw04o8S8Q98liR3Fy1hpLBKzsqUjgwDJnO0wzqfqbj6hC4G7AFrQ7R8hPfYzisLDs6rw3Ja
	53opIFR5RPzLUZ8msRc94SCV3aXgEkDkXYaWu3O0MwrbqBoxxdJLTSC1n3mchYbQi9KjpPwxw7iVa
	M7DsmxzT1iF8ircCVYx2b+v1INA+ATfDhwx82WA8GfwD9NmwGQgDWqkJV8akxNclsGudBQ1FyUCS1
	VA8G7m3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBZ3-000000073P0-2NhF;
	Thu, 31 Dec 2026 08:31:13 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBZ0-000000073OB-3C6d
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 08:31:12 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso4947664b3a.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 00:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798705870; x=1799310670; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=JbkXiR4cnPg4Hf+z5aVRuATY0cU5H9B4tDR7nzrJd9bzCJUdjqUMFYsT0GCUJdf1Cu
         fphZkun7ktA7YkMiSIcY7lTxNFI9Fn45ofKCyWTkIotmpMTwci7iCrkqIcmF5APlZVmE
         XA7cz+pct10/k3i2PQ8aCoNfEtk5f/9g4kq7u5lmZid0z1GE0R++13XJ83qzWtqkpBVH
         L1wkCnzPc94UngUtjFrXuA9vzaHEQm5uAjOg0exrCNhftz653nv/ZRC04qvb5l3S2l4u
         jO6phnWvjcTJDMpPGGOjX14gb++66i9CCW3QnVJWQ4Ry2MpKRCZoSmA2jKQQ9ACcnYO0
         07kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705870; x=1799310670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=qLocFzZ9o/FESyQotsnfbJm2OopYJB76uMh6j6up5MAL0gfHQyS6iunQeXYywVWppU
         SvKyGSeKqUg7IDuinD+VLKBaWGmZUhVsJw/z6LFXnwNGNd9a1ZjcoGFVoksIaesNpIbT
         e53HI6GTue2RTl9ZNl16P1+UXjMZnqf1AJOyyphmDXGpkDNm5QsabCZe2YdfSL8tsk9u
         jWAvU8wE0QqAjmRD9NKUtlT78ykV+n+buZ7XlOG9aCJRLcyM4t3IaC77gVWcAzYh8563
         nd/sKbv+fjLgVfn7ZyjJNtVXKPQh9Vo06Y8z1DdaMhwIKXisrkstVK8XJU/gBFAVnN6N
         yt0Q==
X-Forwarded-Encrypted: i=1; AL+hErGVoIH1Iy1VZ+8dCy+gXlnbjsoKV6n5ciwyz5SRxxafkKN132nEObXQmsvtGSTUXjAbZku51yDS9Sf/Ag==@lists.infradead.org
X-Gm-Message-State: AB4q+uFo98vJSCSJXhCGnuwOHhZAJjc/T6NqiKQi8W8if1Ok71tucfov
	edQxCdPEnsI1r3+s9XSCAZpo1M7v+wAvysx4Gh1jxAWPKlGlGrziHZHmASDsCfP6
X-Gm-Gg: AZFdTZcPSXMdl3SYstvn7qnLRU1N9ydBOPWH3tWpdZ6qQKnsUP2UXFRyywW52vVytd1
	rkazs39DgExe45M4d93gZbib4qR5exhpvIfLsjxJ+djeQLIgcVTakguDB8LIBPvoRbftoStAW1C
	t6eh9uGI+Fpw+8y8h5P0gPygVSxAjeleDvV28qvSUs5pTX+j2+zIiOm977zgN8dU2o2z8C8Qvvb
	mpG/iFGp1kAgNLEpQKF6cmjRYF6an3R7BJ1y3fx77HqPtmr5aN/lu/jsKWeF/nJPQQa31DbJcQA
	C1eoqHbA24cQfv3hkA/c/0M1gBJqyuSwJ6F7gQ5NcvDELRyLp1lUzOJSYCtN6AeIt5OSh8lFXMo
	GdCTqOR+s5GUZHWx+RY6hRQjRAnn8GzaMqF5XWnu6yfM0JlCcgV77yVM86iGvJd8ouzbVcz7S0h
	jPDix67JGw/IQpFZdK0fWSe1N6gWa+fZfFYYr2xHfIKsXcMB/dLoWboEHkFLMEh9ZHa1BK31sTx
	MCyCTrmMzNh1a8C9CJJFHOg2hbi+hG7Bh9j6IHMhFIlfsLvPfkoliPUIqje1eD31OHIea69zikv
	eDKSOSn+6g86Nabvn5h41GCmO3C0IALNax/jr2jpuxwApt3g
X-Received: by 2002:a05:6a00:21d3:b0:8f2:2d39:683b with SMTP id d2e1a72fcca58-8f274dfc872mr16251254b3a.22.1798705869483;
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm26086899b3a.19.2026.12.31.00.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Date: Thu, 31 Dec 2026 16:30:31 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azYSgIUtRkaLxS-K@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
 <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_003110_992162_C7C47506 
X-CRM114-Status: GOOD (  22.56  )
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMzAsIDIwMjYgYXQgMDI6NTk6MDhQTSArMDEwMCwgSWtlciBQZWRyb3NhIHdy
b3RlOgo+IE9uIDMwLzEyLzI2IDEzOjAyLCBJbm9jaGkgQW1hb3RvIHdyb3RlOgo+ID4gT24gV2Vk
LCBEZWMgMzAsIDIwMjYgYXQgMTE6MjY6MjRBTSArMDEwMCwgSWtlciBQZWRyb3NhIHdyb3RlOgo+
ID4+IE9uIDI4LzEyLzI2IDIzOjE3LCBJbm9jaGkgQW1hb3RvIHdyb3RlOgo+ID4+IFRoZSBwaHlf
b3BzIHRoZW1zZWx2ZXMgY2Fubm90IGJlIHJldXNlZCBkaXJlY3RseSwgdGhvdWdoLiBUaGUgY29t
bW9uIG9wcwo+ID4+IG9wZXJhdGUgb24gYSBsYW5lIGdyb3VwIChvbmUgbWFwcGVkIGJhc2Ugd2l0
aCBsYW5lIG9mZnNldHMgaW5zaWRlIHRoZSBzYW1lCj4gPj4gcmVnaW9uKSwgd2hlcmVhcyBQb3J0
IEEgaGFzIHR3byBpbmRlcGVuZGVudCByZWdpc3RlciByZWdpb25zICh0d28gcmVnCj4gPj4gZW50
cmllcyAweDEwMDAwIGFwYXJ0LCAweDIwMCBsb25nIGVhY2gpLiAKPiA+IAo+ID4gSUlSQywgSSBo
YXZlIGxlZnQgdGhlIHJvb20gZm9yIGluaXRpbmcgdGhlIHR5cGUtQyBwaHkgYnkgcmVnaXN0ZXJp
bmcKPiA+IHR3byBncm91cHMuIElzIHRoYXQgcG9zc2libGUgZm9yIHlvdT8KPiAKPiBObywgdGhh
dCBzdGlsbCBkb2VzIG5vdCBmaXQgdGhlIGN1cnJlbnQgbW9kZWwuIExhbmUgZ3JvdXBzIGhhbmcg
b2ZmIG9uZQo+IG1hcHBlZCBiYXNlIHBsdXMgaW50cmEtcmVnaW9uIG9mZnNldHMsIHdoaWNoIHdv
cmtzIGZvciB0aGUgY29tYm8gbWF0cml4Cj4gYmVjYXVzZSBpdHMgcmVnIGNvdmVycyB0aGUgZW50
aXJlIGJsb2NrLCB3aGVyZWFzIFBvcnQgQSdzIGNvcGllcyBhcmUgdHdvCj4gaW5kZXBlbmRlbnQg
cmVnIHJlZ2lvbnMgd2l0aCB1bnJlbGF0ZWQgYWRkcmVzcyBzcGFjZSBpbiBiZXR3ZWVuLCBzbyBo
ZXJlCj4gaXMgbm8gc2luZ2xlIGJhc2UgdG8gaGFuZyBvZmZzZXRzIGZyb20uIE9uIHRvcCBvZiB0
aGF0LCByZWdpc3RlcmluZyB0d28KPiBsYW5lIGdyb3VwcyBleHBvc2VzIHR3byBzZXBhcmF0ZSBQ
SFlzLCB3aGlsZSBkd2MzIGV4cGVjdHMgYSBzaW5nbGUKPiBzdHJ1Y3QgcGh5IGhhbmRsZSB0aGF0
IGluaXRpYWxpemVzIGFuZCBwb3dlcnMgYm90aCBvcmllbnRhdGlvbiBjb3BpZXMKPiB0b2dldGhl
ci4KPiAKPiA+PiBBZGRpdGlvbmFsbHksIHRoZSBjb21tb24gb3BzIG9ubHkKPiA+PiBpbXBsZW1l
bnQgLmluaXQsIHdoaWxlIFBvcnQgQSBhbHNvIG5lZWRzIC5leGl0IGFuZCAucG93ZXJfb24vLnBv
d2VyX29mZgo+ID4+IHRvIG1hbmFnZSB0aGUgcG93ZXItZG93biBvdmVycmlkZSBhbmQgdGhlIExG
UFMgUlggZmlsdGVyIHZpYSByZWdpc3RlcnMKPiA+PiB0aGUgY29tYm8gZHJpdmVyIG5ldmVyIHRv
dWNoZXMuCj4gPj4KPiA+PiBCZWNhdXNlIG9mIHRoYXQsIHRoZSBkcml2ZXIga2VlcHMgaXRzIG93
biBvcHMgd3JhcHBpbmcgdGhlIHNoYXJlZCBpbml0Cj4gPj4gc2VxdWVuY2UuCj4gPj4KPiA+IAo+
ID4gR29vZCwgdGhpcyBpcyBmaW5lIGZvciBtZS4gQWNjb3JkaW5nIHRvIG15IGtub3dsZWRnZSwg
dGhlIGNvbWJvIHBoeSBhbmQKPiA+IHRoZSB0eXBlLUMgcGh5IHNoYXJlIHRoZSBiYXNlIHRoaW5n
cywgbWF5YmUgeW91IGNvZGUgY2FuIGdvIGRpcmVjdGx5IHRvCj4gPiB0aGUgY29tbW9uIG9wcz8g
U28gdGhlIGNvbW1vbiB0aGluZyBjYW4gYWxzbyBoYXZlIHRoaXMgZmVhdHVyZSBjb250cm9sLgo+
IAo+IEknZCByYXRoZXIgbm90IGFkZCAuZXhpdC8ucG93ZXJfb24vLnBvd2VyX29mZiB0byB0aGUg
Y29tbW9uIG9wcy4gVGhvc2UKPiBvcHMgYWxzbyBiYWNrIHRoZSBjb21ibyBkcml2ZXIncyBVU0Iz
IGxhbmVzLCBzbyBhZGRpbmcgdGhlbSB0aGVyZSB3b3VsZAo+IGNhdXNlIGR3YzMncyBwb3dlci1v
ZmYgcGF0aCB0byB0b3VjaCB0aGUgcG93ZXItZG93biBvdmVycmlkZSAoMHgxOCkgYW5kCj4gTEZQ
UyBSWCBmaWx0ZXIgb24gY29tYm8gbWF0cml4IGxhbmVzIHRoYXQgaGF2ZSBuZXZlciBiZWVuIHBy
b2dyYW1tZWQgb3IKPiB0ZXN0ZWQgdGhhdCB3YXkuCj4gCj4gU3VwcG9ydGluZyBQb3J0IEEgY2xl
YW5seSBpbiBwaHktazMtY29tbW9uIHdvdWxkIHJlcXVpcmUgZXh0ZW5kaW5nIHRoZQo+IGdyb3Vw
IG1vZGVsIHRvIGhhbmRsZSBtdWx0aXBsZSBpbmRlcGVuZGVudCBNTUlPIHJlZ2lvbnMgYW5kIG9w
dGluZyBsYW5lcwo+IGludG8gdGhlIHBvd2VyL2V4aXQgcmVnaXN0ZXIgd3JpdGVzLCB3aGljaCBh
ZGRzIHVubmVjZXNzYXJ5IHJpc2sgdG8gdGhlCj4gZXhpc3RpbmcgY29tYm8gZHJpdmVyLiBLZWVw
aW5nIHRoZSBvcHMgbG9jYWwgdG8gcGh5LWszLXVzYjMuYyB3aGlsZQo+IHNoYXJpbmcgazNfdXNi
M3BoeV9pbml0X3BvcnQoKSBhdm9pZHMgZGlzdHVyYmluZyBQb3J0cyBC4oCTRC4KPiAKPiAtLSAK
PiBCZXN0IHJlZ2FyZHMsCj4gSWtlciBQZWRyb3NhCgpHb29kLiBTbyBsZXQncyBrZWVwIHRoaXMg
dGhpbmcgaW4gdHlwZSBDIFBIWSBvbmx5LgoKUmVnYXJkcywKSW5vY2hpCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
