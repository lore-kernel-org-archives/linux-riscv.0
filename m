Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB2E606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 04:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dTcQ2646;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=DWeVl8s8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8bJCypeVps3OwW5/5skeHBahauYKJU0WP2QOCgxZVFQ=; b=dTcQ2646WmRF3pmvOgnbulLfqL
	nvFnurovrE+ypn2VSGv0wVJHT+w/81VRPlVWSb1+hpImZfwyHFYpxg70EISt+2ERFDrDo2+w7cpNh
	YMwvky7kDMRNyW6kFlPJqTI1hYHgMLXKRZwrDtQw1EiL1k/JQhZOup2/FeT+S90O+p3KFHh3NpiBC
	uyzDUKpKPu8DMPnCbaflO58aYSqDN3S978xv3q8tUIEhgXb8v51j8ZSIzffTPGmgfbY2mjh1n/SXB
	ET7HbGmKDqa/Cvpn8AjNwH058yaIOXZ4tksuPqypmiu9rIaWOsqKzm4XnTn+6khfV54deGXiFSaXz
	eDB69f6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt13-00000003Cgg-0NsF;
	Mon, 30 Nov 2026 04:29:25 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt0v-00000003Cfb-2bjv
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 04:29:23 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796012927; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PxFkKRx24FnNuljfj1hgS/2JqPQr7m4lvBWL/Gmd+vUHR6JNBpBaanKFH6Ez5kLjtUKEOj+Q5aUdx68RCLpd1QcvdNxk6l6EWwv+K+msQ7h0THH0Tqh+vUbmjrmkU4ZaRjRBLZbdowgrtZLxOG/3X4p/CF8A0PH3y6kWDlydPn8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796012927; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=0syj0a5RSpHdyl+ME146FkHV9e1byHmCTAKk6m8XIac=; 
	b=GOGghPk9b7WLLeaFka1hU20eaCegwVclcmZs7qqeY0Z7MoFFDBk2nNvBy8Pcb3gqgW+Qswd0uEcg89m0R91L7QFMks9iFdgcyPiePS4tov0jeJwr9hgd56ofKZDlk7lepmK5mgCephnEGe9bbfuHJQETyGfYQWGil5d3TKLec/8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=DWeVl8s8kfwGpWR7zWQxZfcaPcA+DwTf5sIvq7YeEDQ698TwaduS+++IKA3Xq4JiQzFNkBdt9tH1WLR0LGjDbsiYHewjzXVYppwPn5/OMLjWj4ZOqYNKQYmO3GVCZmaLO+8cBjCBw8WbMx5PMEa/HT6T9oEP0HtGg9hNqGlWFkQ=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=0syj0a5RSpHdyl+ME146FkHV9e1byHmCTAKk6m8XIac=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796012925006941.4854002628758;
	Sun, 29 Nov 2026 20:28:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 30 Nov 2026 12:28:28 +0800
Message-Id: <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
Cc: <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Zixian Zeng" <sycamoremoon376@gmail.com>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, "Troy
 Mitchell" <troy.mitchell@linux.spacemit.com>, "Paul Walmsley"
 <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Aurelien
 Jarno" <aurelien@aurel32.net>, "Vivian Wang" <wangruikang@iscas.ac.cn>,
 "Junhui Liu" <junhui.liu@pigmoral.tech>, "Michael Opdenacker"
 <michael.opdenacker@rootcommit.com>
X-Mailer: aerc 0.22.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com>
In-Reply-To: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_202918_081123_6A87E7A5 
X-CRM114-Status: GOOD (  23.09  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWml4aWFuLAoKT24gTW9uIE5vdiAyMywgMjAyNiBhdCAxMjo0MSBQTSBDU1QsIFppeGlhbiBa
ZW5nIHdyb3RlOgo+IFRoZSBiYW5hbmFwaS1mMyBjYXJyaWVzIGFuIEFUMjRDMDIgY29tcGF0aWJs
ZSBFRVBST00gR1QyNEMwMkIgWzFdOgo+IDI1NiBieXRlcyB3aXRoIGFuIDgtYnl0ZSB3cml0ZSBw
YWdlLCB3aGljaCBjYW4gYmUgZm91bmQgaW4gc2NoZW1hdGljWzJdLgo+IFRoZSBkZXZpY2UgdHJl
ZSBkZWNsYXJlcyBwYWdlc2l6ZSA9IDwxNj4sIHdoaWNoIGRvZXMgbm90IG1hdGNoIHRoZQo+IGVl
cHJvbSBjaGlwIGRhdGFzaGVldCB3aGljaCBkZWNsYXJlcyBwYWdlc2l6ZSA4IGJ5dGVzLgo+IEVF
UFJPTSBwYWdlc2l6ZSBvZiBrMS1iYW5hbmFwaS1jbTYtaW9bM10gYW5kIGsxLW9yYW5nZXBpLXJ2
Mls0XSBjaGFuZ2VkCj4gdG9nZXRoZXIsIGJhc2VkIG9uIHRoZSBjaGlwIG1vZGVsIHNob3duIGlu
IHRoZSBzY2hlbWF0aWMgZGlhZ3JhbS4KPgo+IFRoZSBUTFYgRUVQUk9NIG9uIHRoaXMgYm9hcmQg
aG9sZHMgdGhlIGJhc2UgTUFDIGFkZHJlc3MgYW5kIHRoZSBNQUMgY291bnQsCj4gc28gYSBjb3Jy
dXB0ZWQgd3JpdGUgbGVhdmVzIGJvdGggRXRoZXJuZXQgcG9ydHMgd2l0aG91dCBhIE1BQyBhZGRy
ZXNzLAo+IHdoaWNoIGlzIGhvdyB0aGlzIHdhcyBmb3VuZC4KPgo+IExpbms6IGh0dHBzOi8vd3d3
LmdpYW50ZWMtc2VtaS5jb20vdXBsb2Fkcy8yMDIzMDQxNC9HVDI0QzAyQi5wZGYgWzFdCj4gTGlu
azogaHR0cHM6Ly9kcml2ZS5nb29nbGUuY29tL2ZpbGUvZC8xOWlMSjV4bkNCX29LOFZlUWprUEdq
ekFuMzlXWXl5bHYvdmlldz91c3A9c2hhcmluZyBbMl0KPiBMaW5rOiBodHRwczovL3Bhbi5iYWlk
dS5jb20vcy8xM1VUWV9xTTRnR3VWeHNaOVU3X1hwdz9wd2Q9ODg4OCBbM10KPiBMaW5rOiBodHRw
czovL2RyaXZlLmdvb2dsZS5jb20vZHJpdmUvZm9sZGVycy8xcGNJX1UwQzNWSktUQ2c4QTF6ajA4
Q3dOYm9obk9OU1I/dXNwPXNoYXJpbmcgWzRdCj4gRml4ZXM6IGJmY2U3NWUyMzQ1ZiAoInJpc2N2
OiBkdHM6IHNwYWNlbWl0OiBhZGQgMjRjMDIgZWVwcm9tIG9uIEJQSS1GMyIpCj4gRml4ZXM6IDQ2
YThjMDE3MDBhYyAoInJpc2N2OiBkdHM6IHNwYWNlbWl0OiBrMTogQWRkIEJhbmFuYSBQaSBCUEkt
Q002IElPIGJvYXJkIikKPiBGaXhlczogYWM0MzZlNjg3OWY1ICgicmlzY3Y6IGR0czogc3BhY2Vt
aXQ6IGVuYWJsZSBvbmJvYXJkIGVlcHJvbSBmb3IgT3JhbmdlUGkiKQo+IFNpZ25lZC1vZmYtYnk6
IFppeGlhbiBaZW5nIDxzeWNhbW9yZW1vb24zNzZAZ21haWwuY29tPgo+IC0tLQo+IEEgVExWIHdy
aXRlIHRocm91Z2ggdS1ib290J3MgaTJjX2VlcHJvbSBkcml2ZXIgc2NyYW1ibGVkIHRoZSBFRVBS
T00KPiBjb250ZW50cyBhbmQgbGVmdCBib3RoIHBvcnRzIHdpdGhvdXQgYSBNQUMgYWRkcmVzcyBv
biBiYW5hbmFwaS1mMy4KPiBJIGNoZWNrZWQgYm9hcmRzIHNjaGVtYXRpYyBhbmQgZWVwcm9tIGNo
aXAgZGF0YXNoZWV0IG9mIGJhbmFuYXBpLWYzLAo+IHdob3NlIGxpbmtzIGNhbiBiZSBmb3VuZCBp
biBjb21taXQgbWVzc2FnZS4gQWZ0ZXIgY2hhbmdpbmcgcGFnZXNpemUKPiB0byA4LCBUTFYgd3Jp
dGUgYW5kIHJlYWQgd29ya3MgYXMgZXhwZWN0ZWQuCj4KPiBPdGhlciBrMSBib2FyZHMgd2hpY2gg
aW5jbHVkZXMgazEtYmFuYW5hcGktY202LWlvIGFuZCBrMS1vcmFuZ2VwaS1ydjIKPiBjaGFuZ2Vk
IHRvZ2V0aGVyLiBIb3dldmVyLCBJIGRvbuKAmXQgaGF2ZSB0aGVzZSB0d28gYm9hcmQuIEJlIGdy
YXRlZnVsCj4gaWYgc29tZW9uZSBjb3VsZCB0ZXN0IGl0LiBTY2hlbWF0aWMgb2YgazEtb3Jhbmdl
cGktcjJzIG5vdCBmb3VuZCwKPiBzbyBrZWVwIGl0IGFzIGl0IGlzLCBidXQgdHJ1ZSBrbm93bGVk
Z2UgY29tZXMgZnJvbSBwcmFjdGljZS4KPiAtLS0KPiAgYXJjaC9yaXNjdi9ib290L2R0cy9zcGFj
ZW1pdC9rMS1iYW5hbmFwaS1jbTYtaW8uZHRzIHwgMiArLQo+ICBhcmNoL3Jpc2N2L2Jvb3QvZHRz
L3NwYWNlbWl0L2sxLWJhbmFuYXBpLWYzLmR0cyAgICAgfCAyICstCj4gIGFyY2gvcmlzY3YvYm9v
dC9kdHMvc3BhY2VtaXQvazEtb3JhbmdlcGktcnYyLmR0cyAgICB8IDIgKy0KPiAgMyBmaWxlcyBj
aGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
YXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS1iYW5hbmFwaS1jbTYtaW8uZHRzIGIvYXJj
aC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS1iYW5hbmFwaS1jbTYtaW8uZHRzCj4gaW5kZXgg
MmMyZDc4YWVlOThhLi4yM2ExMzIzZGYzMGQgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9ib290
L2R0cy9zcGFjZW1pdC9rMS1iYW5hbmFwaS1jbTYtaW8uZHRzCj4gKysrIGIvYXJjaC9yaXNjdi9i
b290L2R0cy9zcGFjZW1pdC9rMS1iYW5hbmFwaS1jbTYtaW8uZHRzCj4gQEAgLTEwMSw3ICsxMDEs
NyBAQCBlZXByb21ANTQgewo+ICAJCWNvbXBhdGlibGUgPSAiYXRtZWwsMjRjMDgiOwo+ICAJCXJl
ZyA9IDwweDU0PjsKPiAgCQl2Y2Mtc3VwcGx5ID0gPCZidWNrM18xdjg+Owo+IC0JCXBhZ2VzaXpl
ID0gPDE2PjsKPiArCQlwYWdlc2l6ZSA9IDw4PjsKPiAgCQlzaXplID0gPDEwMjQ+Owo+ICAJfTsK
PiAgfTsKClRoZSBCYW5hbmEgUGkgQ002IGhhcyB0d28gRUVQUk9NczogZWVwcm9tQDUwIG9uIHRo
ZSBjb3JlIGJvYXJkIGFuZAplZXByb21ANTQgb24gdGhlIElPIGJvYXJkLiBJIGNoZWNrZWQgdGhl
IHNjaGVtYXRpYywgdGhlIEVFUFJPTSBvbiB0aGUKY29yZSBib2FyZCBzaG91bGQgaGF2ZSBwYWdl
c2l6ZSA9IDw4Piwgd2hpbGUgdGhlIEVFUFJPTSBvbiB0aGUgSU8gYm9hcmQKc2hvdWxkIGhhdmUg
cGFnZXNpemUgPSA8MTY+LiBNeSBhY3R1YWwgd3JpdGUvcmVhZCB0ZXN0cyBhbHNvIGNvbmZpcm1l
ZAp0aGlzLgoKVGhlcmVmb3JlLCB0aGUgQ002IGNoYW5nZSBzaG91bGQgYmVsb25nIHRvIGsxLWJh
bmFuYXBpLWNtNi5kdHNpLCBub3QKazEtYmFuYW5hcGktY202LWlvLmR0cy4KCkJlc3QgcmVnYXJk
cywKSnVuaHVpIExpdQoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1p
dC9rMS1iYW5hbmFwaS1mMy5kdHMgYi9hcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0L2sxLWJh
bmFuYXBpLWYzLmR0cwo+IGluZGV4IDU4MDM1ZDg4NmJmNi4uMWRiODk2NTM2MjU2IDEwMDY0NAo+
IC0tLSBhL2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEtYmFuYW5hcGktZjMuZHRzCj4g
KysrIGIvYXJjaC9yaXNjdi9ib290L2R0cy9zcGFjZW1pdC9rMS1iYW5hbmFwaS1mMy5kdHMKPiBA
QCAtMTk1LDcgKzE5NSw3IEBAIGVlcHJvbUA1MCB7Cj4gIAkJY29tcGF0aWJsZSA9ICJhdG1lbCwy
NGMwMiI7Cj4gIAkJcmVnID0gPDB4NTA+Owo+ICAJCXZjYy1zdXBwbHkgPSA8JmJ1Y2szXzF2OD47
IC8qIEVFUFJPTV9WQ0MxVjggKi8KPiAtCQlwYWdlc2l6ZSA9IDwxNj47Cj4gKwkJcGFnZXNpemUg
PSA8OD47Cj4gIAkJcmVhZC1vbmx5Owo+ICAJCXNpemUgPSA8MjU2PjsKPiAgCj4gZGlmZiAtLWdp
dCBhL2FyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEtb3JhbmdlcGktcnYyLmR0cyBiL2Fy
Y2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazEtb3JhbmdlcGktcnYyLmR0cwo+IGluZGV4IDc5
MDIzNGYzNTUwYS4uOGZkOTVjOGY5ZGIyIDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3YvYm9vdC9k
dHMvc3BhY2VtaXQvazEtb3JhbmdlcGktcnYyLmR0cwo+ICsrKyBiL2FyY2gvcmlzY3YvYm9vdC9k
dHMvc3BhY2VtaXQvazEtb3JhbmdlcGktcnYyLmR0cwo+IEBAIC0xODUsNyArMTg1LDcgQEAgJmky
YzIgewo+ICAJZWVwcm9tQDUwIHsKPiAgCQljb21wYXRpYmxlID0gImF0bWVsLDI0YzAyIjsKPiAg
CQlyZWcgPSA8MHg1MD47Cj4gLQkJcGFnZXNpemUgPSA8MTY+Owo+ICsJCXBhZ2VzaXplID0gPDg+
Owo+ICAJCXNpemUgPSA8MjU2PjsKPiAgCQlyZWFkLW9ubHk7Cj4gIAkJdmNjLXN1cHBseSA9IDwm
YnVjazNfMXY4PjsKPgo+IC0tLQo+IGJhc2UtY29tbWl0OiA0ODQzZjY4NzNmN2M0ODM1ZTYyZjJj
NzNiYTBmZDUzOGU1N2EyZjIyCj4gY2hhbmdlLWlkOiAyMDI2MTEyMi1maXgtYnBmMy1lZXByb20t
NTFiYTZlMGYxMTBhCj4KPiBCZXN0IHJlZ2FyZHMsCj4gLS0gIAo+IFppeGlhbiBaZW5nIDxzeWNh
bW9yZW1vb24zNzZAZ21haWwuY29tPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcmlzY3YK
