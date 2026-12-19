Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDFE606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 19:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e7NNtdkN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3USxk8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X3l0c9UJhtPPNVNieJQGC/ygjrr5amf9X01M2s2KRvg=; b=e7NNtdkN8LuevdPDI+Djfo+kfh
	B4N0W27qu1WS6osLUkVpD7Oqth0YISak0Ck2nqtS0FtjJDQqoCa3RXapKxuO3N4QLj8Ogdbs5KruO
	WdiYmBP4WZZJkLckcfgpNCe5WGIbZypcm0ambg976sGtUrBnwoWZdx0J2xxhUkhSL4mA4om3BP1Ik
	TP/eJfWGdHh+I3ZahMdl6ZUXPIH5Ls0CPMJvljck1sYIn1n7kIh6Qhk8LacmmO/Ck6InHtpHnUFpd
	iBHr3a9UlNF5IeLZtOfEt35PAWo4GDuttQyrZ6CTO5PqtDSbSHEqBKPN79wFWvhGte4LZXKQRyMMD
	TM4a0+Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf0YX-00000005I5h-2hhe;
	Sat, 19 Dec 2026 19:57:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf0YV-00000005I5b-38Iy
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 19:57:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E6ADA60171;
	Sat, 19 Dec 2026 19:57:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67981F000D9;
	Sat, 19 Dec 2026 19:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710242;
	bh=32rKBP/iZM1p8L4U+bihtM1Zrx7z21mcdDsrnL9nCm0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m3USxk8Fvj4LGNDcFULcIBWUOojGJhlbn9pFSqyM4/ZyPn8XAMwcMqPpsiusImAtY
	 qo5qsMXbhz8y3ASl8FPprEFEPjdfmGyPtiqP4u6w1ZD9zIRgA0D1WdtxFCQvRqeUoc
	 pEtcdQcIc41ADudypc9+x3KJBHFsV8PwkV8RZKtDPLUXQ9g6VJZV5yy0vfexn1crZl
	 q6olTA3x0Ss958mCmQOBdQAN4jQL5vLNtdF2H6QJ/jt/x/uPeffp5/cGLmPBlgEAiw
	 cTRNaYaIOLj4Az8smt5WrSCB94uv5RoiITogVGSMgUgn5K9nEPSub7CULDYGdqToSK
	 UYTgPWeGr1Qzw==
Date: Sat, 19 Dec 2026 11:57:20 -0800
From: Drew Fustini <fustini@kernel.org>
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Zeng Heng <zengheng@picoheart.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
	Tony Luck <tony.luck@intel.com>,
	Adrien Ricciardi <aricciardi@baylibre.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Gong Shuai <gsh517@gmail.com>, Weiwei Li <liwei1518@gmail.com>,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Samuel Holland <samuel.holland@sifive.com>, guo.wenjia23@zte.com.cn,
	liu.qingtao2@zte.com.cn, Dave Martin <Dave.Martin@arm.com>,
	Babu Moger <babu.moger@amd.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Peter Newman <peternewman@google.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ACPI: RISC-V: Enumerate CBQRI controllers from the
 RQSC table
Message-ID: <aybhoC6MfQpqwMP0@x1>
References: <20261117-acpi-rqsc-v1-0-381ce645751e@kernel.org>
 <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org>
 <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMTE6NTE6MTJBTSArMDgwMCwgeXVuaHVpIGN1aSB3cm90
ZToKPiBIaSBEcmV3LAo+IAo+IE9uIFdlZCwgTm92IDE4LCAyMDI2IGF0IDY6MTHigK9BTSBEcmV3
IEZ1c3RpbmkgKFRlbnN0b3JyZW50KQo+IDxmdXN0aW5pQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4K
PiA+IFdhbGsgdGhlIFJRU0MgdGFibGUgYXQgQUNQSSBpbml0IGFuZCBjcmVhdGUgYSBwbGF0Zm9y
bSBkZXZpY2UgZm9yIGVhY2gKPiA+IENCUVJJIGNvbnRyb2xsZXIsIHNvIG9uZSBwbGF0Zm9ybSBk
cml2ZXIgY2FuIHNlcnZlIGRldmljZSB0cmVlIGFuZCBBQ1BJCj4gPiBzeXN0ZW1zLiBOb3RoaW5n
IHNlbGVjdHMgQUNQSV9SUVNDIHVudGlsIHRoZSBDQlFSSSBkcml2ZXIgY2FuIGJpbmQgdG8KPiA+
IHRoZXNlIGRldmljZXMuClsuLl0KPiA+ICtzdGF0aWMgc3RydWN0IHBsYXRmb3JtX2RldmljZSAq
IF9faW5pdAo+ID4gK3Jxc2NfYWRkX2RldmljZSh1bnNpZ25lZCBpbnQgaWR4LCBjb25zdCBzdHJ1
Y3QgYWNwaV9ycXNjX2NvbnRyb2xsZXIgKmN0cmwsCj4gPiArICAgICAgICAgICAgICAgY29uc3Qg
c3RydWN0IGFjcGlfcnFzY19yZXNvdXJjZSAqcmVzKQo+ID4gK3sKPiA+ICsgICAgICAgYm9vbCBp
c19jYyA9IGN0cmwtPnR5cGUgPT0gQUNQSV9SUVNDX0NPTlRST0xMRVJfVFlQRV9DQVBBQ0lUWTsK
PiA+ICsgICAgICAgc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldiBfX2ZyZWUocGxhdGZvcm1f
ZGV2aWNlX3B1dCkgPQo+ID4gKyAgICAgICAgICAgICAgIHBsYXRmb3JtX2RldmljZV9hbGxvYyhp
c19jYyA/ICJjYnFyaS1jYXBhY2l0eSIgOiAiY2JxcmktYmFuZHdpZHRoIiwKPiA+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaWR4KTsKPiA+ICsgICAgICAgcGh5c19hZGRy
X3QgYWRkciA9IGN0cmwtPmFkZHJlc3MuYWRkcmVzczsKPiA+ICsgICAgICAgLyogVGhlIEdBUyBj
YXJyaWVzIG5vIGxlbmd0aCwgc28gY2xhaW0gdXAgdG8gdGhlIGVuZCBvZiB0aGUgcGFnZS4gKi8K
PiA+ICsgICAgICAgc3RydWN0IHJlc291cmNlIG1lbSA9IERFRklORV9SRVNfTUVNKGFkZHIsIFBB
R0VfU0laRSAtIG9mZnNldF9pbl9wYWdlKGFkZHIpKTsKPiAKPiBJbiB0aGUgUUVNVSB0ZXN0IHNo
b3duIGluIHRoZSBjb3ZlciBsZXR0ZXIsIHRoZSBjb250cm9sbGVyIGJhc2UKPiBhZGRyZXNzZXMg
YXJlIHBhZ2UtYWxpZ25lZCBhbmQgbGllIGluIHNlcGFyYXRlIHBhZ2VzLCBzbyB0aGUgcmVzb3Vy
Y2VzCj4gZG8gbm90IG92ZXJsYXAuIEhvd2V2ZXIsIGlmIHR3byBub24tb3ZlcmxhcHBpbmcgNDgt
Ynl0ZSByZWdpc3RlciBibG9ja3MKPiBhcmUgbG9jYXRlZCBhdCAweDQ4MjAwMDAgYW5kIDB4NDgy
MDA0MCwgdGhlaXIgcmVzb3VyY2VzIHdvdWxkIGJvdGggZXh0ZW5kCj4gdG8gMHg0ODIwZmZmLCBj
YXVzaW5nIG9uZSBjb250cm9sbGVyJ3MgcHJvYmUgdG8gZmFpbCB3aXRoIC1FQlVTWSB3aGVuCj4g
cmVxdWVzdGluZyB0aGUgTU1JTyByZWdpb24uCgpUaGFua3MgZm9yIHJldmlld2luZyBhbmQgc29y
cnkgZm9yIHRoZSBkZWxheSBpbiBteSByZXBseS4gWW91IG1ha2UgYQpnb29kIHBvaW50IHRoYXQg
aXQgaXMgd3JvbmcgdG8gY2xhaW0gdGhlIHJlbWFpbmRlciBvZiB0aGUgcGFnZS4KCj4gU2luY2Ug
UlFTQyBwcm92aWRlcyB0aGUgYmFzZSBhZGRyZXNzIGJ1dCBkb2VzIG5vdCBkZWZpbmUgdGhlIE1N
SU8gc2l6ZSwKPiBjb3VsZCB3ZSBmaXJzdCByZXF1ZXN0IGFuZCBtYXAgdGhlIGZpeGVkIDgtYnl0
ZSBjY19jYXBhYmlsaXRpZXMgcmVnaXN0ZXIKPiB0byByZWFkIE5DQkxLUywgdGhlbiByZWxlYXNl
IHRoZSB0ZW1wb3JhcnkgbWFwcGluZyBhbmQgcmVzZXJ2YXRpb24sCj4gdXBkYXRlIHRoZSBwbGF0
Zm9ybSByZXNvdXJjZSwgYW5kIHJlcXVlc3QvbWFwIHRoZSBjYWxjdWxhdGVkIHJlZ2lzdGVyCj4g
c3Bhbj8KPiAKPiBGb3IgYSBjYXBhY2l0eSBjb250cm9sbGVyLCBjY19ibG9ja19tYXNrIHN0YXJ0
cyBhdCBvZmZzZXQgMHgyMCBhbmQgaXRzCj4gc2l6ZSBpcyByb3VuZHVwKE5DQkxLUywgNjQpIC8g
OCBieXRlcy4gV2l0aCBjY19jdW5pdHMgZm9sbG93aW5nIGl0LCB0aGUKPiBzcGFuIGNhbiBiZSBj
YWxjdWxhdGVkIGFzOgo+IAo+IHNwYW4gPSAweDIwICsgcm91bmR1cChOQ0JMS1MsIDY0KSAvIDgg
KyA4Owo+IAo+IFRoaXMgd291bGQgbWFrZSB0aGUgTU1JTyByZXNvdXJjZSBmb2xsb3cgdGhlIENC
UVJJIHJlZ2lzdGVyIGxheW91dAo+IHdpdGhvdXQgZGVwZW5kaW5nIG9uIHRoZSBrZXJuZWwgcGFn
ZSBib3VuZGFyeS4KCllvdXIgY2FsY3VsYXRpb24gbG9va3MgY29ycmVjdCBidXQgSSB0aGluayBh
IGZpeGVkIHNpemUgaXMgZW5vdWdoIGZvcgpub3cuCgpjYnFyaV9wcm9iZV9jYygpIHJlamVjdHMg
YSBjYXBhY2l0eSBjb250cm9sbGVyIHdpdGggTkNCTEtTID4gMzIgYmVjYXVzZQpyZXNjdHJsIHVz
ZXMgYSB1MzIgZm9yIHRoZSBjYWNoZSBiaXRtYXNrLiBJIHRoaW5rIGNoYW5naW5nIHRoYXQgd291
bGQKbmVlZCBhIHNlcGFyYXRlIGVmZm9ydCBhbmQgcHJvYmFibHkgcmVhbCBzaWxpY29uIHRvIGp1
c3RpZnkgdGhlIGNoYW5nZXMuCgpXaXRoIE5DQkxLUyA8PSAzMiwgY2NfYmxvY2tfbWFzayBpcyA4
IGJ5dGVzLCBhbmQgeW91ciBmb3JtdWxhIGdpdmVzIDQ4LgpJIHdpbGwgY2hhbmdlIHJxc2NfYWRk
X2RldmljZSgpIHRvIHNpemUgdGhlIHJlc291cmNlIHRvIDQ4IGJ5dGVzIGZvciBhCmNhcGFjaXR5
IGNvbnRyb2xsZXIgYW5kIDQwIGJ5dGVzIGZvciBhIGJhbmR3aWR0aCBjb250cm9sbGVyLgoKVGhh
bmtzLApEcmV3CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2
Cg==
