Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B793606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 08:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFgMRHTr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YPI6vfpA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1A0PrKCylHmK5Xw0M62Oi++BRdrZqdfsFskhCQ34vAc=; b=UFgMRHTr8NYl0o45rIU2WkjIbt
	7nDuvkZ5QS3KD4enSCk+ZN/RqmMFNr8LSX6figFR7JRO6q3IIrk5NTULHp3L9yrBFs8D3IEBjNknU
	Yhnl37UjyUUSaLXxIXNypr8FNW9jFf68n64udU8cM/cSDnSnk1P4qe948gObFgjksZvPV2iUBVmFo
	GzY2WrYRsrsRgSmY2dsL+TjmWO1iublaft8K7uBqgoynPCxM+xfxvW58p3Y9bDbwN2z0Nql1FPcOK
	xhf9kI1WOUxrYNdV0W44HfPT3RuJy+YIDjIjR0/7Jnfef0lomD3yASHg2HeoO7/OK2P6FhfS01GtP
	rl2KJozw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd165-00000006ccv-3f0T;
	Mon, 14 Dec 2026 08:07:49 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd162-00000006cbx-02HK;
	Mon, 14 Dec 2026 08:07:47 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=b9sXD0S/dYTqlCKlf44fx+beh6jbC8RRMEvL7+GmQWk=;
	b=YPI6vfpAcW9BC4E97yL7UxcsK/0N8X+ZoiZfc5DS9tYWKHbKgU1GEm0i5BO/kkU1aF/4O8RNC
	aRqbrlS/CU7HKhLwt5dtpMYLEX8Ayuh0v0CDmrylE3H+uJeND3rtymBp8nwaPUtENxvQ3tkwoio
	CSWXqLsbCYmOcxco8ivCliI=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jnt6C3xBjzpSvl;
	Mon, 14 Dec 2026 16:05:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 9EF1F4057F;
	Mon, 14 Dec 2026 16:07:31 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:07:29 +0800
Message-ID: <e46a1558-b0e0-4002-8186-cdb7f1d27d19@huawei.com>
Date: Mon, 14 Dec 2026 16:07:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 06/11] x86: kexec_file: Use the common segment helpers
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<ben@cressey.dev>, <leitao@debian.org>, <mpilaniy@redhat.com>,
	<yeoreum.yun@arm.com>, <coiby.xu@gmail.com>, <Yeking@Red54.com>,
	<prudo@redhat.com>, <bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>,
	<blum@kernel.org>, <hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-7-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-7-ruanjinjie@huawei.com>
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000746_370958_BC501C06 
X-CRM114-Status: GOOD (  19.03  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQm9yaXNsYXYsIEluZ28sCgpEbyB5b3UgYWdyZWUgd2l0aCB0aGlzIHJld29yaz8gQXMgTWlr
ZSBwb2ludGVkIG91dCwgeW91ciBhY2tlZC1ieSBhbmQKcmV2aWV3ZWQtYnkgYXJlIHZlcnkgbXVj
aCBuZWVkZWQuCgpUaGFua3MsCkppbmppZQoK5ZyoIDIwMjYvMTEvMjcgMTg6MDksIEppbmppZSBS
dWFuIOWGmemBkzoKPiBjcmFzaF9sb2FkX3NlZ21lbnRzKCkgb3BlbiBjb2RlcyB0aGUgZWxmIGNv
cmUgaGVhZGVyIGxvYWRpbmc6IGl0IGJ1aWxkcwo+IHRoZSBoZWFkZXIsIGFjY291bnRzIGZvciBj
cmFzaCBob3RwbHVnIGFuZCBwbGFjZXMgdGhlIHNlZ21lbnQuCj4gCj4gVXNlIGtleGVjX3ByZXBh
cmVfZWxmX2NvcmVfaGVhZGVyKCkgYW5kIGtleGVjX2FkZF9lbGZfY29yZV9oZWFkZXIoKQo+IGlu
c3RlYWQuICBUaGUgY3Jhc2ggaG90cGx1ZyByZXNlcnZlZCBzaXplIGlzIHN0aWxsIGNvbXB1dGVk
IGFuZCByZWNvcmRlZAo+IGhlcmUsIGFzIHRoZSBWTUNPUkVJTkZPLCBrZXJuZWwgbWFwLCBDUFUg
YW5kIG1lbW9yeSByYW5nZSBhY2NvdW50aW5nIGlzCj4geDg2IHNwZWNpZmljLgo+IAo+IGJ6SW1h
Z2U2NF9sb2FkKCkgYWxzbyBsb2FkcyB0aGUgaW5pdHJkIGJ5IGhhbmQsIHVzZSBrZXhlY19hZGRf
aW5pdHJkKCkKPiBmb3IgaXQuCj4gCj4gQ2M6IFRob21hcyBHbGVpeG5lciA8dGdseEBsaW51dHJv
bml4LmRlPgo+IENjOiBJbmdvIE1vbG5hciA8bWluZ29AcmVkaGF0LmNvbT4KPiBDYzogQm9yaXNs
YXYgUGV0a292IDxicEBhbGllbjguZGU+Cj4gQ2M6IERhdmUgSGFuc2VuIDxkYXZlLmhhbnNlbkBs
aW51eC5pbnRlbC5jb20+Cj4gQ2M6IEguIFBldGVyIEFudmluIDxocGFAenl0b3IuY29tPgo+IENj
OiBBbmRyZXcgTW9ydG9uIDxha3BtQGxpbnV4LWZvdW5kYXRpb24ub3JnPgo+IENjOiBCYW9xdWFu
IEhlIDxiYW9xdWFuLmhlQGxpbnV4LmRldj4KPiBDYzogTWlrZSBSYXBvcG9ydCA8cnBwdEBrZXJu
ZWwub3JnPgo+IFNpZ25lZC1vZmYtYnk6IEppbmppZSBSdWFuIDxydWFuamluamllQGh1YXdlaS5j
b20+Cj4gLS0tCj4gIGFyY2gveDg2L2tlcm5lbC9jcmFzaC5jICAgICAgICAgICB8IDM0ICsrKysr
KysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0KPiAgYXJjaC94ODYva2VybmVsL2tleGVjLWJ6aW1h
Z2U2NC5jIHwgIDggKy0tLS0tLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCsp
LCAyNiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYXJjaC94ODYva2VybmVsL2NyYXNo
LmMgYi9hcmNoL3g4Ni9rZXJuZWwvY3Jhc2guYwo+IGluZGV4IGU2ZjIzOTMzYTZkZi4uOTRjMGRk
ZTYwNzBhIDEwMDY0NAo+IC0tLSBhL2FyY2gveDg2L2tlcm5lbC9jcmFzaC5jCj4gKysrIGIvYXJj
aC94ODYva2VybmVsL2NyYXNoLmMKPiBAQCAtMzQ4LDIwICszNDgsMjAgQEAgaW50IGNyYXNoX3Nl
dHVwX21lbW1hcF9lbnRyaWVzKHN0cnVjdCBraW1hZ2UgKmltYWdlLCBzdHJ1Y3QgYm9vdF9wYXJh
bXMgKnBhcmFtcykKPiAgCj4gIGludCBjcmFzaF9sb2FkX3NlZ21lbnRzKHN0cnVjdCBraW1hZ2Ug
KmltYWdlKQo+ICB7Cj4gLQlpbnQgcmV0Owo+IC0JdW5zaWduZWQgbG9uZyBwbnVtID0gMDsKPiAg
CXN0cnVjdCBrZXhlY19idWYga2J1ZiA9IHsgLmltYWdlID0gaW1hZ2UsIC5idWZfbWluID0gMCwK
PiAgCQkJCSAgLmJ1Zl9tYXggPSBVTE9OR19NQVgsIC50b3BfZG93biA9IGZhbHNlIH07Cj4gKwl1
bnNpZ25lZCBsb25nIGhvdHBsdWdfc3o7Cj4gKwl1bnNpZ25lZCBsb25nIHBudW0gPSAwOwo+ICsJ
aW50IHJldDsKPiAgCj4gIAkvKiBQcmVwYXJlIGVsZiBoZWFkZXJzIGFuZCBhZGQgYSBzZWdtZW50
ICovCj4gLQlyZXQgPSBjcmFzaF9wcmVwYXJlX2hlYWRlcnMoSVNfRU5BQkxFRChDT05GSUdfWDg2
XzY0KSwgJmtidWYuYnVmZmVyLAo+IC0JCQkJICAgICZrYnVmLmJ1ZnN6LCAmcG51bSk7Cj4gKwly
ZXQgPSBrZXhlY19wcmVwYXJlX2VsZl9jb3JlX2hlYWRlcihpbWFnZSwgSVNfRU5BQkxFRChDT05G
SUdfWDg2XzY0KSwKPiArCQkJCQkgICAgJnBudW0pOwo+ICAJaWYgKHJldCkKPiAgCQlyZXR1cm4g
cmV0Owo+ICAKPiAtCWltYWdlLT5lbGZfaGVhZGVycwk9IGtidWYuYnVmZmVyOwo+IC0JaW1hZ2Ut
PmVsZl9oZWFkZXJzX3N6CT0ga2J1Zi5idWZzejsKPiAtCWtidWYubWVtc3oJCT0ga2J1Zi5idWZz
ejsKPiArCWhvdHBsdWdfc3ogPSBpbWFnZS0+ZWxmX2hlYWRlcnNfc3o7Cj4gKwlrYnVmLm1lbXN6
ID0gaG90cGx1Z19zejsKPiAgCj4gICNpZmRlZiBDT05GSUdfQ1JBU0hfSE9UUExVRwo+ICAJLyoK
PiBAQCAtMzc0LDI4ICszNzQsMjQgQEAgaW50IGNyYXNoX2xvYWRfc2VnbWVudHMoc3RydWN0IGtp
bWFnZSAqaW1hZ2UpCj4gIAkJcG51bSArPSAyICsgQ09ORklHX05SX0NQVVM7Cj4gIAo+ICAJaWYg
KHBudW0gPCAodW5zaWduZWQgbG9uZylQTl9YTlVNKSB7Cj4gLQkJa2J1Zi5tZW1zeiA9IHBudW0g
KiBzaXplb2YoRWxmNjRfUGhkcik7Cj4gLQkJa2J1Zi5tZW1zeiArPSBzaXplb2YoRWxmNjRfRWhk
cik7Cj4gLQo+ICsJCWhvdHBsdWdfc3ogPSBwbnVtICogc2l6ZW9mKEVsZjY0X1BoZHIpICsgc2l6
ZW9mKEVsZjY0X0VoZHIpOwo+ICsJCWtidWYubWVtc3ogPSBob3RwbHVnX3N6Owo+ICAJCWltYWdl
LT5lbGZjb3JlaGRyX2luZGV4ID0gaW1hZ2UtPm5yX3NlZ21lbnRzOwo+IC0KPiAtCQkvKiBNYXJr
IGFzIHVzYWJsZSB0byBjcmFzaCBrZXJuZWwsIGVsc2UgY3Jhc2gga2VybmVsIGZhaWxzIG9uIGJv
b3QgKi8KPiAtCQlpbWFnZS0+ZWxmX2hlYWRlcnNfc3ogPSBrYnVmLm1lbXN6Owo+ICAJfSBlbHNl
IHsKPiAgCQlwcl9lcnIoIm51bWJlciBvZiBQaGRycyAlbHUgZXhjZWVkcyBtYXhcbiIsIHBudW0p
Owo+ICAJfQo+ICAjZW5kaWYKPiAgCj4gIAlrYnVmLmJ1Zl9hbGlnbiA9IEVMRl9DT1JFX0hFQURF
Ul9BTElHTjsKPiAtCWtidWYubWVtID0gS0VYRUNfQlVGX01FTV9VTktOT1dOOwo+IC0JcmV0ID0g
a2V4ZWNfYWRkX2J1ZmZlcigma2J1Zik7Cj4gKwo+ICsJcmV0ID0ga2V4ZWNfYWRkX2VsZl9jb3Jl
X2hlYWRlcihpbWFnZSwgJmtidWYpOwo+ICAJaWYgKHJldCkKPiAgCQlyZXR1cm4gcmV0Owo+IC0J
aW1hZ2UtPmVsZl9sb2FkX2FkZHIgPSBrYnVmLm1lbTsKPiAtCWtleGVjX2RwcmludGsoIkxvYWRl
ZCBFTEYgaGVhZGVycyBhdCAweCVseCBidWZzej0weCVseCBtZW1zej0weCVseFxuIiwKPiAtCQkg
ICAgICBpbWFnZS0+ZWxmX2xvYWRfYWRkciwga2J1Zi5idWZzeiwga2J1Zi5tZW1zeik7Cj4gIAo+
IC0JcmV0dXJuIHJldDsKPiArCS8qIE1hcmsgYXMgdXNhYmxlIHRvIGNyYXNoIGtlcm5lbCwgZWxz
ZSBjcmFzaCBrZXJuZWwgZmFpbHMgb24gYm9vdC4gKi8KPiArCWltYWdlLT5lbGZfaGVhZGVyc19z
eiA9IGhvdHBsdWdfc3o7Cj4gKwo+ICsJcmV0dXJuIDA7Cj4gIH0KPiAgI2VuZGlmIC8qIENPTkZJ
R19LRVhFQ19GSUxFICovCj4gIAo+IGRpZmYgLS1naXQgYS9hcmNoL3g4Ni9rZXJuZWwva2V4ZWMt
YnppbWFnZTY0LmMgYi9hcmNoL3g4Ni9rZXJuZWwva2V4ZWMtYnppbWFnZTY0LmMKPiBpbmRleCAz
YWE3NzAwNmFkYWIuLmM4ZTI4NWM5YTRjNiAxMDA2NDQKPiAtLS0gYS9hcmNoL3g4Ni9rZXJuZWwv
a2V4ZWMtYnppbWFnZTY0LmMKPiArKysgYi9hcmNoL3g4Ni9rZXJuZWwva2V4ZWMtYnppbWFnZTY0
LmMKPiBAQCAtNjI2LDE5ICs2MjYsMTMgQEAgc3RhdGljIHZvaWQgKmJ6SW1hZ2U2NF9sb2FkKHN0
cnVjdCBraW1hZ2UgKmltYWdlLCBjaGFyICprZXJuZWwsCj4gIAo+ICAJLyogTG9hZCBpbml0cmQg
aGlnaCAqLwo+ICAJaWYgKGluaXRyZCkgewo+IC0JCWtidWYuYnVmZmVyID0gaW5pdHJkOwo+IC0J
CWtidWYuYnVmc3ogPSBrYnVmLm1lbXN6ID0gaW5pdHJkX2xlbjsKPiAgCQlrYnVmLmJ1Zl9hbGln
biA9IFBBR0VfU0laRTsKPiAgCQlrYnVmLmJ1Zl9taW4gPSBNSU5fSU5JVFJEX0xPQURfQUREUjsK
PiAtCQlrYnVmLm1lbSA9IEtFWEVDX0JVRl9NRU1fVU5LTk9XTjsKPiAtCQlyZXQgPSBrZXhlY19h
ZGRfYnVmZmVyKCZrYnVmKTsKPiArCQlyZXQgPSBrZXhlY19hZGRfaW5pdHJkKGltYWdlLCAma2J1
Zik7Cj4gIAkJaWYgKHJldCkKPiAgCQkJZ290byBvdXRfZnJlZV9wYXJhbXM7Cj4gIAkJaW5pdHJk
X2xvYWRfYWRkciA9IGtidWYubWVtOwo+ICAKPiAtCQlrZXhlY19kcHJpbnRrKCJMb2FkZWQgaW5p
dHJkIGF0IDB4JWx4IGJ1ZnN6PTB4JWx4IG1lbXN6PTB4JWx4XG4iLAo+IC0JCQkgICAgICBpbml0
cmRfbG9hZF9hZGRyLCBpbml0cmRfbGVuLCBpbml0cmRfbGVuKTsKPiAtCj4gIAkJc2V0dXBfaW5p
dHJkKHBhcmFtcywgaW5pdHJkX2xvYWRfYWRkciwgaW5pdHJkX2xlbik7Cj4gIAl9Cj4gIAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2
IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
