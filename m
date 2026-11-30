Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90387606A332
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 06:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b4KVPSrM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=NyyW+XVf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q6R8MjNBpFadRYtW/P5QfUIz03n/RIuvXEX+EE65PIs=; b=b4KVPSrMut5KGXd67Tld6A8DSJ
	DLoYgnbZZbVeILIk/592gvyWoGeUNVj7HBHQ+6RiYpl86sqPhtCgiItheFQEkhq3tY0IbGFmFWH8r
	APLiLNprT0Kw6mwbrwWjQEGQEQt2CPl2OvLGHLgYZeKXs8Skf5iZdQTcj5861NECMRblVKEHR/igu
	lTABdU6HGi8WVxXItVDexI3lt/8PSEAgcYLTjHM05ge649+blWHo78swL+S/jme6gzrtmhAPO6QTC
	omi9G+mUkjB990RLtpAO33aLIps667FfFcV3aS0tcvGcJsd2l1JJKQKUA9dlFJzqt92vrJ1qP8YKj
	YQ29xjfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXufv-00000003Nvh-43mO;
	Mon, 30 Nov 2026 06:15:46 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXufd-00000003NnK-3R6r;
	Mon, 30 Nov 2026 06:15:32 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=tdJKaI9pwid6nyyvYiej1vWksE3uox8ZOi/DcQWXfb4=;
	b=NyyW+XVfCL96yMfomk3tzQ9CRF10Fka6q4Z/lYNe00IScOsFT/mCJ6WzGAXqQEdTqXGVWuQW8
	fR9E7VwnSOtXyVHCUyryxZhhSYrvaRGQz9oMn51yigRjr48l8BH13LW6SyR1WltEy2PQP91GZR4
	gPoX1V+fJV4cgCopyrqxdHI=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jdDHb4R56zcZxm;
	Mon, 30 Nov 2026 14:14:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0FDEF40579;
	Mon, 30 Nov 2026 14:15:18 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 14:15:17 +0800
Message-ID: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
Date: Mon, 30 Nov 2026 14:15:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/13] resctrl: Introduce a framework for logical
 control IDs
To: Yunhui Cui <cuiyunhui@bytedance.com>, <tony.luck@intel.com>,
	<reinette.chatre@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <fenghuay@nvidia.com>,
	<shuah@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
	<linux-kselftest@vger.kernel.org>, <kunit-dev@googlegroups.com>,
	<linux-doc@vger.kernel.org>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221529_676596_445C9143 
X-CRM114-Status: GOOD (  20.02  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMS8zMCAxMDoyOSwgWXVuaHVpIEN1aSDlhpnpgZM6Cj4gU29tZSByZXNvdXJj
ZSBjb250cm9sbGVycyBjYW4gYWNjZXB0IGEgd2lkZXIgcmVxdWVzdC1JRCBuYW1lc3BhY2UgdGhh
bgo+IHRoZSBudW1iZXIgb2YgY29uZmlndXJhdGlvbiBlbnRyaWVzIHRoZXkgcHJvdmlkZS4gQXJt
IE1QQU0gUEFSVElECj4gbmFycm93aW5nIGlzIG9uZSBleGFtcGxlOiByZXF1ZXN0cyBjYXJyeSBh
IFBBUlRJRCwgd2hpbGUgYW4gTVNDIG1hcHMgaXQKPiB0byBhIHNtYWxsZXIgaW50ZXJuYWwgUEFS
VElEIHRhYmxlLiBBIGZ1dHVyZSBSSVNDLVYgQ0JRUkkgYmFja2VuZCBpcwoKV2UgaGF2ZSBiZWVu
IHdvcmtpbmcgb24gbmFycm93IHBhcnRpZCAgZm9yIGEgbG9uZyB0aW1lLiBDb3VsZCB5b3UgcGxl
YXNlCmRyb3AgdGhlIHBhdGNoZXMgcmVsYXRlZCB0byBNUEFNIG5hcnJvdyBwYXJ0aWQ/CgpMaW5r
OgpodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEwMjAxMzQyMzkuMzkyMTM3Ny0xLXJ1
YW5qaW5qaWVAaHVhd2VpLmNvbS8KCgo+IGV4cGVjdGVkIHRvIG5lZWQgYSBzaW1pbGFyIG1hcHBp
bmcgZnJvbSByZXF1ZXN0IFJDSURzIHRvIGNvbnRyb2xsZXItbG9jYWwKPiBlbnRyaWVzLiBSZXNj
dHJsIGN1cnJlbnRseSB1c2VzIG9uZSBJRCBib3RoIHRvIGlkZW50aWZ5IGEgY29udHJvbCBncm91
cAo+IGFuZCB0byBzZWxlY3QgaXRzIGhhcmR3YXJlIGVudHJ5LCBzbyB0aGUgc21hbGxlc3QgdGFi
bGUgbGltaXRzIHRoZSBudW1iZXIKPiBvZiBncm91cHMgZXhwb3NlZCB0byB1c2VyIHNwYWNlLgo+
IAo+IFRoZSBmcmFtZXdvcmsgdXNlcyBhIGxvZ2ljYWwgY29udHJvbCBJRCBpbiBnZW5lcmljIHJl
c2N0cmwgd2hpbGUgZWFjaAo+IGFyY2hpdGVjdHVyZSBzZWxlY3RzIGEgaGFyZHdhcmUgZW50cnkg
YWNjb3JkaW5nIHRvIGl0cyBvd24gbW9kZWw6Cj4gCj4gICAgICAgICAgICAgICAgICAgICAgICAg
IGdlbmVyaWMgcmVzY3RybAo+ICAgICAgICAgICAgICAgICAgICAgICAgIGxvZ2ljYWwgY29udHJv
bCBJRAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfAo+ICAgICAgICAgICAgICAr
LS0tLS0tLS0tLS0tLS0tLS0tKy0tLS0tLS0tLS0tLS0tLS0tLSsKPiAgICAgICAgICAgICAgfCAg
ICAgICAgICAgICAgICAgIHwgICAgICAgICAgICAgICAgICB8Cj4gICAgICAgICAgICAgeDg2ICAg
ICAgICAgICAgIGFybTY0IE1QQU0gICAgICAgUklTQy1WIENCUVJJCj4gICAgICAgICBkaXJlY3Qg
aW5kZXggICAgICAgIE1TQyBtYXBwaW5nICAgICBtYXBwaW5nIChwcm9wb3NlZCkKPiAgICAgICAg
ICAgICAgfCAgICAgICAgICAgICAgICAgIHwgICAgICAgICAgICAgICAgICB8Cj4gICAgICAgIGhh
cmR3YXJlIGVudHJ5ICAgICBpbnRlcm5hbCBQQVJUSUQgICAgY29udHJvbGxlciBlbnRyeQo+IAo+
IFdpdGhvdXQgY29udHJvbGxlci1sb2NhbCByZXF1ZXN0LUlEIG1hcHBpbmcsIHRoZSBzYW1lIHJl
cXVlc3QgSUQgZGlyZWN0bHkKPiBpbmRleGVzIGV2ZXJ5IGNvbnRyb2xsZXIuIElmIGcxIGNvbmZp
Z3VyZXMgb25seSBBIGFuZCBnMiBvbmx5IEIsIGcxCj4gY2Fubm90IHNlbGVjdCBpdHMgcHJpdmF0
ZSBlbnRyeSBpbiBBIGFuZCBCJ3Mgcm9vdCBlbnRyeSB3aGlsZSBnMiBtYWtlcwo+IHRoZSBvcHBv
c2l0ZSBzZWxlY3Rpb24uIEVhY2ggZ3JvdXAgdGhlcmVmb3JlIGNvbnN1bWVzIGFuIGVudHJ5IGlu
IGJvdGgKPiBjb250cm9sbGVycy4gQ29udHJvbGxlci1sb2NhbCBtYXBwaW5nIG1ha2VzIHRoZXNl
IHNlbGVjdGlvbnMgaW5kZXBlbmRlbnQsCj4gc28gQSBuZWVkcyBlbnRyaWVzIG9ubHkgZm9yIHRo
ZSByb290IGdyb3VwIGFuZCBnMSB3aGlsZSBCIG5lZWRzIG9ubHkgdGhlCj4gcm9vdCBncm91cCBh
bmQgZzIuCj4gCj4gVGhpcyBzZXJpZXMgZ2l2ZXMgY29udHJvbCBncm91cHMgbG9naWNhbCBJRHMu
IEEgbmV3IGdyb3VwIGluaXRpYWxseQo+IHNlbGVjdHMgdGhlIHJvb3QgcG9saWN5IGFuZCBjb25z
dW1lcyBubyBwcml2YXRlIGVudHJ5IG9uIGEgbmFycm93aW5nCj4gY29udHJvbGxlci4gSXRzIGZp
cnN0IGV4cGxpY2l0IHBvbGljeSB3cml0ZSBhbGxvY2F0ZXMgYW5kIHByb2dyYW1zIGFuCj4gZW50
cnkgb25seSBvbiB0aGUgYWZmZWN0ZWQgY29udHJvbGxlcnMsIHRoZW4gcHVibGlzaGVzIHRoZQo+
IHJlcXVlc3QtdG8taW50ZXJuYWwgSUQgbWFwcGluZy4gQ29udHJvbGxlcnMgdGhhdCBoYXZlIG5v
dCBiZWVuIGNvbmZpZ3VyZWQKPiBjb250aW51ZSB0byBmb2xsb3cgdGhlIHJvb3QgcG9saWN5LiBB
IHNhbWUtdmFsdWUgd3JpdGUgc3RpbGwgY3JlYXRlcyBhCj4gcHJpdmF0ZSBwb2xpY3ksIHNvIGEg
bGF0ZXIgcm9vdCB1cGRhdGUgZG9lcyBub3QgY2hhbmdlIGl0Lgo+IAo+IEVudHJ5IHJlc2VydmF0
aW9uIGlzIGNvbXBsZXRlZCBiZWZvcmUgYSBtdWx0aS1jb250cm9sbGVyIHBvbGljeSB1cGRhdGUK
PiBhbmQgbWFwcGluZyBjaGFuZ2VzIGFyZSBwdWJsaXNoZWQgb25seSBhZnRlciB0aGUgZW50cmll
cyBhcmUgcHJvZ3JhbW1lZC4KPiBHcm91cCByZW1vdmFsIG1hcHMgcmVxdWVzdHMgYmFjayB0byB0
aGUgcm9vdCBlbnRyeSBiZWZvcmUgYW4gaW50ZXJuYWwKPiBlbnRyeSBvciBsb2dpY2FsIElEIGNh
biBiZSByZXVzZWQuIENEUCBrZWVwcyBzZXBhcmF0ZSBkYXRhIGFuZCBjb2RlIHJvb3QKPiBlbnRy
aWVzIHNvIHRoZSBkZWZhdWx0IHBvbGljaWVzIHJlbWFpbiBkaXN0aW5jdC4KPiAKPiBJZGVudGl0
eS1tYXBwZWQgYXJjaGl0ZWN0dXJlcyByZXRhaW4gdGhlaXIgY3VycmVudCBiZWhhdmlvciwgYW5k
IEkvTwo+IGFsbG9jYXRpb24gY29udGludWVzIHRvIGFkZHJlc3MgYSBoYXJkd2FyZSBlbnRyeSBk
aXJlY3RseS4gVGhlIGdlbmVyaWMKPiBmcmFtZXdvcmsgc3VwcG9ydHMgYm90aCBkaXJlY3QtaW5k
ZXggYW5kIG1hcHBlZCBjb250cm9sbGVycy4gVGhlIFJJU0MtVgo+IGJhY2tlbmQgaXRzZWxmIGlz
IG91dHNpZGUgdGhpcyBzZXJpZXMuCj4gCj4gQmFzZTogbmV4dC0yMDI2MTEyNwo+IAo+IFl1bmh1
aSBDdWkgKDEzKToKPiAgIHJlc2N0cmw6IEludHJvZHVjZSBpbnRlcmZhY2VzIGZvciBsb2dpY2Fs
IGNvbnRyb2wgSURzCj4gICByZXNjdHJsOiBBZGQgcHJlcGFyZSwgY29tbWl0IGFuZCBhYm9ydCBo
b29rcyBmb3IgY29udHJvbCB1cGRhdGVzCj4gICByZXNjdHJsOiBBZGQgYSByZWxlYXNlIGhvb2sg
YmVmb3JlIGxvZ2ljYWwgY29udHJvbCBJRCByZXVzZQo+ICAgYXJtX21wYW06IFJlY29yZCBQQVJU
SUQgbmFycm93aW5nIGNhcGFjaXR5IHBlciBNU0MKPiAgIGFybV9tcGFtOiBTZWxlY3QgUEFSVElE
IG5hcnJvd2luZyBwZXIgY29tcG9uZW50Cj4gICBhcm1fbXBhbTogQWRkIGFuIGludGVybmFsIFBB
UlRJRCBhbGxvY2F0b3IKPiAgIGFybV9tcGFtOiBBZGQgcmVxdWVzdC10by1pbnRlcm5hbCBQQVJU
SUQgbWFwcGluZwo+ICAgYXJtX21wYW06IEFwcGx5IFBBUlRJRCBuYXJyb3dpbmcgdG8gcmVzY3Ry
bCBjb250cm9sIGdyb3Vwcwo+ICAgYXJtX21wYW06IFNlcGFyYXRlIHJlcXVlc3QgYW5kIGludGVy
bmFsIFBBUlRJRCBsaW1pdHMKPiAgIGFybV9tcGFtOiBNYXAgQ0RQIGRhdGEgYW5kIGNvZGUgZGVm
YXVsdHMgc2VwYXJhdGVseQo+ICAgYXJtX21wYW06IEFkZCBrdW5pdCB0ZXN0cyBmb3IgUEFSVElE
IG5hcnJvd2luZwo+ICAgc2VsZnRlc3RzL3Jlc2N0cmw6IEFkZCBhIHRlc3QgZm9yIGNvbnRyb2wg
SUQgYWxsb2NhdGlvbiBhbmQgcmV1c2UKPiAgIGRvY3MvcmVzY3RybDogRG9jdW1lbnQgbG9naWNh
bCBjb250cm9sIElEcyBhbmQgaGFyZHdhcmUgZW50cmllcwo+IAo+ICBEb2N1bWVudGF0aW9uL2Zp
bGVzeXN0ZW1zL3Jlc2N0cmwucnN0ICAgICAgICAgfCAgODggKysKPiAgYXJjaC94ODYva2VybmVs
L2NwdS9yZXNjdHJsL2N0cmxtb25kYXRhLmMgICAgIHwgIDM4ICstCj4gIGRyaXZlcnMvcmVzY3Ry
bC9tcGFtX2RldmljZXMuYyAgICAgICAgICAgICAgICB8IDg1NyArKysrKysrKysrKysrKysrKy0K
PiAgZHJpdmVycy9yZXNjdHJsL21wYW1faW50ZXJuYWwuaCAgICAgICAgICAgICAgIHwgIDI1ICst
Cj4gIGRyaXZlcnMvcmVzY3RybC9tcGFtX3Jlc2N0cmwuYyAgICAgICAgICAgICAgICB8IDI4OCAr
KysrKy0KPiAgZHJpdmVycy9yZXNjdHJsL3Rlc3RfbXBhbV9kZXZpY2VzLmMgICAgICAgICAgIHwg
NjE5ICsrKysrKysrKysrKy0KPiAgZHJpdmVycy9yZXNjdHJsL3Rlc3RfbXBhbV9yZXNjdHJsLmMg
ICAgICAgICAgIHwgMTcyICsrKysKPiAgZnMvcmVzY3RybC9jdHJsbW9uZGF0YS5jICAgICAgICAg
ICAgICAgICAgICAgIHwgIDI4ICstCj4gIGZzL3Jlc2N0cmwvcmR0Z3JvdXAuYyAgICAgICAgICAg
ICAgICAgICAgICAgICB8ICAxOCArLQo+ICBpbmNsdWRlL2xpbnV4L3Jlc2N0cmwuaCAgICAgICAg
ICAgICAgICAgICAgICAgfCAgMTcgKy0KPiAgLi4uL3Rlc3Rpbmcvc2VsZnRlc3RzL3Jlc2N0cmwv
Y3RybF9pZF90ZXN0LmMgIHwgMzgwICsrKysrKysrCj4gIHRvb2xzL3Rlc3Rpbmcvc2VsZnRlc3Rz
L3Jlc2N0cmwvcmVzY3RybC5oICAgICB8ICAgMSArCj4gIC4uLi90ZXN0aW5nL3NlbGZ0ZXN0cy9y
ZXNjdHJsL3Jlc2N0cmxfdGVzdHMuYyB8ICAgMSArCj4gIDEzIGZpbGVzIGNoYW5nZWQsIDI0NzAg
aW5zZXJ0aW9ucygrKSwgNjIgZGVsZXRpb25zKC0pCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCB0b29s
cy90ZXN0aW5nL3NlbGZ0ZXN0cy9yZXNjdHJsL2N0cmxfaWRfdGVzdC5jCj4gCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
