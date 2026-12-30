Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB95606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 13:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XG/mGrs/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fyZLb3kv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1YJAewaL4v1AEMaWdnKCFNm5Q+F1VxNVBDMPcBuUwmg=; b=XG/mGrs/SVF7X+XUiNqXaOcld+
	BvQEaRvBWaCcpUnSzK5Mgv3nl7cT28y7Pek449/bbbf/KyPGmPooikbZylcrd2v5pcrHTHe+lakYn
	4PlXLqjgdiPECCJ4XWZOPuHt4qP2ki8pczkLUjsKl8AMnEPGFx9xC79brLlwA/8VeAt2/VrIfzzq1
	7FWvrwqkfoisy+e4HSETXcOVe/3wQ1EiyPY7RW5ule5ny4EA2fh1XHhw/WTxSHBHw7elpuqLMTOMC
	UuT7zguJ89j99FqMlneMsZihjUpCjmbHD9iygajQxJJ9CTc4U2xtRbe5xKnj5MEGYfEVieRgGiKuH
	2tdKtPTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuCz-00000005pD5-3S2O;
	Wed, 30 Dec 2026 13:59:17 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuCx-00000005pCA-1VoB
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 13:59:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798639154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
	b=fyZLb3kv1GSVTDyGJMarTwjkj23rI0+do6ATuLxnTu4L2+iNr2t62AbjDbP3Et9FKI1kbj
	P/5CSpbqOgMfmJLQmMWDNQ61ncUZve/M9pckRmQCPTYA5vvykrb6NIOKWPve2XxawrREcy
	CjYvzsiqIx0SXok4kqPWDFm/1QukHkM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-388--xNoTRJuNRm1iMbnIgrGKw-1; Wed, 30 Dec 2026 13:59:12 +0000
X-MC-Unique: -xNoTRJuNRm1iMbnIgrGKw-1
X-Mimecast-MFC-AGG-ID: -xNoTRJuNRm1iMbnIgrGKw_1798639151
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so4601714f8f.2
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 05:59:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639151; x=1799243951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwScwc4G3DLRJL5rWez+DwfEw2bXiGmQI/rxUZVeWNw=;
        b=hcLtmYTebEL3jtiyAuv9qxC5+qvjpSTPQmSo4lilodRylfvdsDzJ/usbAM/rxWBGaL
         Mc3ZSbzUN1r3wc6BcaBQ3JxSFJJV4q0cmpATWgTnoHdOiavK9eZ71nDt3MDzgVX9/M7i
         zenh9h2V38wVpX8eIeHqd55BTy63tu08Uo9F8DsT1q3HDBy8Fpy+mbbIanTOEqn4rAua
         qp9yOYOxW9q7BJKgms/dNBQAtozsIQ1FedrVd4R8E8QYQP8cjmiZwi65zbCa8D2XapP0
         mkvtn0OYjQM5AQxEbOn/ynu6RXqBJMDUjzGTc/PIOYYMMVS3OMHWu4BS9paYWBVNPkv7
         twVg==
X-Forwarded-Encrypted: i=1; AL+hErFEKZb5VASxwhC2vjXIV7pCkVoMDVd56ISO365IdpdYGT9OM0dWXuP4m1oRTNgId1dfit00FtsutFoUmA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQnpoqnS2Fxf+3Y8wudj8jkPF1wWPscx9xjCbEP5fPWQM6ntno
	/8oq1sT+PAYBZMp0h6G+WhK9raCvOVlluMyGGjTn6J0lIgw4fOs1ro19lW9n1VGvvejoEn2BJUw
	JDpOyk0rySBI22fNwsiZ9m0JCTWbVSjNmz5zTLHnZMOuKslOKS1VW0gZbroTCX+6AX2LcXg==
X-Gm-Gg: AZFdTZcJhCn5+oGBx2dkVgh5Y7w0Uo3ESOrG/fsN2nBH8qCgbOCqwUzN5jh3qI005UO
	c9ON8kYAG+DqhR8hHnUPQ37WYKscYeVMFHE4WiPoxGH92QYO2XTQOi+usfdhcFD6F8vtgERNel6
	ucP5y9jE74RtKsaiXyfL2bsjLokmlp/7Ry+kmlyW3wLMg837U+VznvdkauqLcnrq6mW1O6qiEkh
	Bwq3nSsUH7B/rR9kPxRAJwnfBiDq1iEkwOycdmQIskUXHNqifbwro3V1ypxKeuUSF2cRnCYMXED
	RekxvvDw2NmJ5v2JG7Flqd/aqotsldUWjP/RU2EOf+weEXvWf7FpFwyrELx1bhEQf+bdS1WiYDi
	Qeap07ufdZkpWlFE/nUJULI1zMdjWSopRnJaMuRxy/4cHBHWw9xpAclUgus1TG9DMGSUDkG9vJO
	yGH7oPbGPF6MjP1gkeGy+0Wmut1Vu/b0Y11AZqXv7jMlevWlwJ14RnnF2Uz4JQAC5V36MRrE5lZ
	RweYO9CY4DVB42/uDqzV94zV8Jp71X+IQ31JSgTwYcloUKyYChp7qeBlVjoNDsGIA==
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35507595f8f.42.1798639151215;
        Wed, 30 Dec 2026 05:59:11 -0800 (PST)
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr35507563f8f.42.1798639150828;
        Wed, 30 Dec 2026 05:59:10 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm39076457f8f.5.2026.12.30.05.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:59:10 -0800 (PST)
Message-ID: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
Date: Wed, 30 Dec 2026 14:59:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azTyEARkeDs4jrC9@inochi.infowork>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wD9u2Xr-3tWgEavMvtZxDzDAHWHyQKhVS8N_J3HozEQ_1798639151
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_055915_466687_A5AA73AE 
X-CRM114-Status: GOOD (  14.39  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMzAvMTIvMjYgMTM6MDIsIElub2NoaSBBbWFvdG8gd3JvdGU6Cj4gT24gV2VkLCBEZWMgMzAs
IDIwMjYgYXQgMTE6MjY6MjRBTSArMDEwMCwgSWtlciBQZWRyb3NhIHdyb3RlOgo+PiBPbiAyOC8x
Mi8yNiAyMzoxNywgSW5vY2hpIEFtYW90byB3cm90ZToKPj4gVGhlIHBoeV9vcHMgdGhlbXNlbHZl
cyBjYW5ub3QgYmUgcmV1c2VkIGRpcmVjdGx5LCB0aG91Z2guIFRoZSBjb21tb24gb3BzCj4+IG9w
ZXJhdGUgb24gYSBsYW5lIGdyb3VwIChvbmUgbWFwcGVkIGJhc2Ugd2l0aCBsYW5lIG9mZnNldHMg
aW5zaWRlIHRoZSBzYW1lCj4+IHJlZ2lvbiksIHdoZXJlYXMgUG9ydCBBIGhhcyB0d28gaW5kZXBl
bmRlbnQgcmVnaXN0ZXIgcmVnaW9ucyAodHdvIHJlZwo+PiBlbnRyaWVzIDB4MTAwMDAgYXBhcnQs
IDB4MjAwIGxvbmcgZWFjaCkuIAo+IAo+IElJUkMsIEkgaGF2ZSBsZWZ0IHRoZSByb29tIGZvciBp
bml0aW5nIHRoZSB0eXBlLUMgcGh5IGJ5IHJlZ2lzdGVyaW5nCj4gdHdvIGdyb3Vwcy4gSXMgdGhh
dCBwb3NzaWJsZSBmb3IgeW91PwoKTm8sIHRoYXQgc3RpbGwgZG9lcyBub3QgZml0IHRoZSBjdXJy
ZW50IG1vZGVsLiBMYW5lIGdyb3VwcyBoYW5nIG9mZiBvbmUKbWFwcGVkIGJhc2UgcGx1cyBpbnRy
YS1yZWdpb24gb2Zmc2V0cywgd2hpY2ggd29ya3MgZm9yIHRoZSBjb21ibyBtYXRyaXgKYmVjYXVz
ZSBpdHMgcmVnIGNvdmVycyB0aGUgZW50aXJlIGJsb2NrLCB3aGVyZWFzIFBvcnQgQSdzIGNvcGll
cyBhcmUgdHdvCmluZGVwZW5kZW50IHJlZyByZWdpb25zIHdpdGggdW5yZWxhdGVkIGFkZHJlc3Mg
c3BhY2UgaW4gYmV0d2Vlbiwgc28gaGVyZQppcyBubyBzaW5nbGUgYmFzZSB0byBoYW5nIG9mZnNl
dHMgZnJvbS4gT24gdG9wIG9mIHRoYXQsIHJlZ2lzdGVyaW5nIHR3bwpsYW5lIGdyb3VwcyBleHBv
c2VzIHR3byBzZXBhcmF0ZSBQSFlzLCB3aGlsZSBkd2MzIGV4cGVjdHMgYSBzaW5nbGUKc3RydWN0
IHBoeSBoYW5kbGUgdGhhdCBpbml0aWFsaXplcyBhbmQgcG93ZXJzIGJvdGggb3JpZW50YXRpb24g
Y29waWVzCnRvZ2V0aGVyLgoKPj4gQWRkaXRpb25hbGx5LCB0aGUgY29tbW9uIG9wcyBvbmx5Cj4+
IGltcGxlbWVudCAuaW5pdCwgd2hpbGUgUG9ydCBBIGFsc28gbmVlZHMgLmV4aXQgYW5kIC5wb3dl
cl9vbi8ucG93ZXJfb2ZmCj4+IHRvIG1hbmFnZSB0aGUgcG93ZXItZG93biBvdmVycmlkZSBhbmQg
dGhlIExGUFMgUlggZmlsdGVyIHZpYSByZWdpc3RlcnMKPj4gdGhlIGNvbWJvIGRyaXZlciBuZXZl
ciB0b3VjaGVzLgo+Pgo+PiBCZWNhdXNlIG9mIHRoYXQsIHRoZSBkcml2ZXIga2VlcHMgaXRzIG93
biBvcHMgd3JhcHBpbmcgdGhlIHNoYXJlZCBpbml0Cj4+IHNlcXVlbmNlLgo+Pgo+IAo+IEdvb2Qs
IHRoaXMgaXMgZmluZSBmb3IgbWUuIEFjY29yZGluZyB0byBteSBrbm93bGVkZ2UsIHRoZSBjb21i
byBwaHkgYW5kCj4gdGhlIHR5cGUtQyBwaHkgc2hhcmUgdGhlIGJhc2UgdGhpbmdzLCBtYXliZSB5
b3UgY29kZSBjYW4gZ28gZGlyZWN0bHkgdG8KPiB0aGUgY29tbW9uIG9wcz8gU28gdGhlIGNvbW1v
biB0aGluZyBjYW4gYWxzbyBoYXZlIHRoaXMgZmVhdHVyZSBjb250cm9sLgoKSSdkIHJhdGhlciBu
b3QgYWRkIC5leGl0Ly5wb3dlcl9vbi8ucG93ZXJfb2ZmIHRvIHRoZSBjb21tb24gb3BzLiBUaG9z
ZQpvcHMgYWxzbyBiYWNrIHRoZSBjb21ibyBkcml2ZXIncyBVU0IzIGxhbmVzLCBzbyBhZGRpbmcg
dGhlbSB0aGVyZSB3b3VsZApjYXVzZSBkd2MzJ3MgcG93ZXItb2ZmIHBhdGggdG8gdG91Y2ggdGhl
IHBvd2VyLWRvd24gb3ZlcnJpZGUgKDB4MTgpIGFuZApMRlBTIFJYIGZpbHRlciBvbiBjb21ibyBt
YXRyaXggbGFuZXMgdGhhdCBoYXZlIG5ldmVyIGJlZW4gcHJvZ3JhbW1lZCBvcgp0ZXN0ZWQgdGhh
dCB3YXkuCgpTdXBwb3J0aW5nIFBvcnQgQSBjbGVhbmx5IGluIHBoeS1rMy1jb21tb24gd291bGQg
cmVxdWlyZSBleHRlbmRpbmcgdGhlCmdyb3VwIG1vZGVsIHRvIGhhbmRsZSBtdWx0aXBsZSBpbmRl
cGVuZGVudCBNTUlPIHJlZ2lvbnMgYW5kIG9wdGluZyBsYW5lcwppbnRvIHRoZSBwb3dlci9leGl0
IHJlZ2lzdGVyIHdyaXRlcywgd2hpY2ggYWRkcyB1bm5lY2Vzc2FyeSByaXNrIHRvIHRoZQpleGlz
dGluZyBjb21ibyBkcml2ZXIuIEtlZXBpbmcgdGhlIG9wcyBsb2NhbCB0byBwaHktazMtdXNiMy5j
IHdoaWxlCnNoYXJpbmcgazNfdXNiM3BoeV9pbml0X3BvcnQoKSBhdm9pZHMgZGlzdHVyYmluZyBQ
b3J0cyBC4oCTRC4KCi0tIApCZXN0IHJlZ2FyZHMsCklrZXIgUGVkcm9zYQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBs
aXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
