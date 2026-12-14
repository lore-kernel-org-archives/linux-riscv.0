Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA02606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 08:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HrOn3Spp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TD7nGwyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KOXRWTa1i8zFKOoFvd/31Yvwgd6OHu1shJBkPMEJog4=; b=HrOn3SppiSaB4Fj1AUkFGf0TB2
	mGetauotdTcIW0kbQCWZ15TKDSBxb2zfUDMOGObct9BlconkFsKb8rBrKtGekYLLugO3eXrYGt9AL
	gvh3JCBcwadObSOMo9/1HVpr9hIBIyRaFlPc0Fk/r6Jlx65+rjBhtIkrjREjWwkWh8IDDeWFCgtbz
	Z4SfPw9drrHvWIMChNB4Bxb1pR3NBE7oERF8+/xkv2F3kVv6U6FMO+2Voquwpm5D+vw3zgz9zVUbX
	KAZoCvWMrgoyNIn+KCLS+s7hUy61a7iqrGl0HkVo6N0T8TfYu3IWt4oyldLbTgMfhDBA+BD0lpGuf
	NjbE0EgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd12w-00000006c8Z-18Gj;
	Mon, 14 Dec 2026 08:04:34 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd12o-00000006c3W-03dM;
	Mon, 14 Dec 2026 08:04:27 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=N+DhgHfOesSmIm9/PgpP8uLXGQJhEM2ebbEppajIxq4=;
	b=TD7nGwyb67S5nyCS8zq2o7sngmJdf0AmsV7Ivith1uwL3f2McHjcxq7xTXO/0jHdDS56eTzep
	Hb/zmB9fCBbHhkeLFRSDME79NYJGDGKz0KJizDyNvP/HvOagifYRenVsPaIMxdwhNpbI4wNlDQ1
	nayBSFlIPGrsG0PyBEvoMek=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jnt2M6dN3znTVP;
	Mon, 14 Dec 2026 16:02:35 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id CD1974057A;
	Mon, 14 Dec 2026 16:04:16 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:04:14 +0800
Message-ID: <4a6433b6-b0bf-4d3a-9b97-93c4d14a3732@huawei.com>
Date: Mon, 14 Dec 2026 16:04:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 05/11] riscv: kexec_file: Load the extra segments with
 common helpers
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
 <20261127100925.3019877-6-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-6-ruanjinjie@huawei.com>
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000426_361708_872BE3F1 
X-CRM114-Status: GOOD (  18.86  )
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

SGkgUGF1bCwgR3VvIFJlbiwKCkRvIHlvdSBhZ3JlZSB3aXRoIHRoaXMgcmV3b3JrPyBBcyBNaWtl
IHBvaW50ZWQgb3V0LCB5b3VyIGFja2VkLWJ5IGFuZApyZXZpZXdlZC1ieSBhcmUgdmVyeSBtdWNo
IG5lZWRlZC4KClRoYW5rcywKSmluamllCgrlnKggMjAyNi8xMS8yNyAxODowOSwgSmluamllIFJ1
YW4g5YaZ6YGTOgo+IFVzZSB0aGUgY29tbW9uIHNlZ21lbnQgaGVscGVycyB0byBsb2FkIHRoZSBl
bGYgY29yZSBoZWFkZXIsIHRoZSBpbml0cmQKPiBhbmQgdGhlIERUQiBpbnN0ZWFkIG9mIG9wZW4g
Y29kaW5nIHRoZW0uICBUaGUgaW5pdHJkIGFuZCB0aGUgY29tbWFuZCBsaW5lCj4gY29tZSBmcm9t
IHRoZSBpbWFnZS4KPiAKPiBDYzogUGFsbWVyIERhYmJlbHQgPHBhbG1lckByaXZvc2luYy5jb20+
Cj4gQ2M6IEFsZXhhbmRyZSBHaGl0aSA8YWxleGdoaXRpQHJpdm9zaW5jLmNvbT4KPiBDYzogQW5k
cmV3IE1vcnRvbiA8YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZz4KPiBDYzogQmFvcXVhbiBIZSA8
YmFvcXVhbi5oZUBsaW51eC5kZXY+Cj4gQ2M6IE1pa2UgUmFwb3BvcnQgPHJwcHRAa2VybmVsLm9y
Zz4KPiBTaWduZWQtb2ZmLWJ5OiBKaW5qaWUgUnVhbiA8cnVhbmppbmppZUBodWF3ZWkuY29tPgo+
IC0tLQo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2tleGVjLmggICAgICAgICB8ICA0ICstCj4g
IGFyY2gvcmlzY3Yva2VybmVsL2tleGVjX2VsZi5jICAgICAgICAgIHwgIDMgKy0KPiAgYXJjaC9y
aXNjdi9rZXJuZWwva2V4ZWNfaW1hZ2UuYyAgICAgICAgfCAgMyArLQo+ICBhcmNoL3Jpc2N2L2tl
cm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyB8IDc5ICsrKysrKystLS0tLS0tLS0tLS0tLS0tLS0t
Cj4gIDQgZmlsZXMgY2hhbmdlZCwgMjQgaW5zZXJ0aW9ucygrKSwgNjUgZGVsZXRpb25zKC0pCj4g
Cj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20va2V4ZWMuaCBiL2FyY2gvcmlz
Y3YvaW5jbHVkZS9hc20va2V4ZWMuaAo+IGluZGV4IGUyMTg4MzVlYjEwYy4uMzRkYTRkMGUyY2Rj
IDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20va2V4ZWMuaAo+ICsrKyBiL2Fy
Y2gvcmlzY3YvaW5jbHVkZS9hc20va2V4ZWMuaAo+IEBAIC03MCw5ICs3MCw3IEBAIGludCBhcmNo
X2tpbWFnZV9maWxlX3Bvc3RfbG9hZF9jbGVhbnVwKHN0cnVjdCBraW1hZ2UgKmltYWdlKTsKPiAg
I2RlZmluZSBhcmNoX2tpbWFnZV9maWxlX3Bvc3RfbG9hZF9jbGVhbnVwIGFyY2hfa2ltYWdlX2Zp
bGVfcG9zdF9sb2FkX2NsZWFudXAKPiAgCj4gIGludCBsb2FkX2V4dHJhX3NlZ21lbnRzKHN0cnVj
dCBraW1hZ2UgKmltYWdlLCB1bnNpZ25lZCBsb25nIGtlcm5lbF9zdGFydCwKPiAtCQkJdW5zaWdu
ZWQgbG9uZyBrZXJuZWxfbGVuLCBjaGFyICppbml0cmQsCj4gLQkJCXVuc2lnbmVkIGxvbmcgaW5p
dHJkX2xlbiwgY2hhciAqY21kbGluZSwKPiAtCQkJdW5zaWduZWQgbG9uZyBjbWRsaW5lX2xlbik7
Cj4gKwkJCXVuc2lnbmVkIGxvbmcga2VybmVsX2xlbik7Cj4gICNlbmRpZgo+ICAKPiAgI2lmZGVm
IENPTkZJR19DUkFTSF9IT1RQTFVHCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva2VybmVsL2tl
eGVjX2VsZi5jIGIvYXJjaC9yaXNjdi9rZXJuZWwva2V4ZWNfZWxmLmMKPiBpbmRleCBjYTVhYmJh
ZDU5ZTUuLjIwNzFhMjJiODQ2YyAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2tlcm5lbC9rZXhl
Y19lbGYuYwo+ICsrKyBiL2FyY2gvcmlzY3Yva2VybmVsL2tleGVjX2VsZi5jCj4gQEAgLTEyNiw4
ICsxMjYsNyBAQCBzdGF0aWMgdm9pZCAqZWxmX2tleGVjX2xvYWQoc3RydWN0IGtpbWFnZSAqaW1h
Z2UsIGNoYXIgKmtlcm5lbF9idWYsCj4gIAlpZiAocmV0KQo+ICAJCWdvdG8gb3V0Owo+ICAKPiAt
CXJldCA9IGxvYWRfZXh0cmFfc2VnbWVudHMoaW1hZ2UsIGltYWdlLT5zdGFydCwga2VybmVsX2xl
biwKPiAtCQkJCSAgaW5pdHJkLCBpbml0cmRfbGVuLCBjbWRsaW5lLCBjbWRsaW5lX2xlbik7Cj4g
KwlyZXQgPSBsb2FkX2V4dHJhX3NlZ21lbnRzKGltYWdlLCBpbWFnZS0+c3RhcnQsIGtlcm5lbF9s
ZW4pOwo+ICBvdXQ6Cj4gIAlrZXhlY19mcmVlX2VsZl9pbmZvKCZlbGZfaW5mbyk7Cj4gIAlyZXR1
cm4gcmV0ID8gRVJSX1BUUihyZXQpIDogTlVMTDsKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9r
ZXJuZWwva2V4ZWNfaW1hZ2UuYyBiL2FyY2gvcmlzY3Yva2VybmVsL2tleGVjX2ltYWdlLmMKPiBp
bmRleCA5NjNhMjVmNWI1NWIuLjAxMGE4NDA4NWNmOCAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2
L2tlcm5lbC9rZXhlY19pbWFnZS5jCj4gKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwva2V4ZWNfaW1h
Z2UuYwo+IEBAIC04Myw4ICs4Myw3IEBAIHN0YXRpYyB2b2lkICppbWFnZV9sb2FkKHN0cnVjdCBr
aW1hZ2UgKmltYWdlLAo+ICAJcHJfaW5mbygiTG9hZGVkIGtlcm5lbCBhdCAweCVseCBidWZzej0w
eCVseCBtZW1zej0weCVseFxuIiwKPiAgCQlrYnVmLm1lbSwga2J1Zi5idWZzeiwga2J1Zi5tZW1z
eik7Cj4gIAo+IC0JcmV0ID0gbG9hZF9leHRyYV9zZWdtZW50cyhpbWFnZSwga2J1Zi5tZW0sIGti
dWYubWVtc3osCj4gLQkJCQkgIGluaXRyZCwgaW5pdHJkX2xlbiwgY21kbGluZSwgY21kbGluZV9s
ZW4pOwo+ICsJcmV0ID0gbG9hZF9leHRyYV9zZWdtZW50cyhpbWFnZSwga2J1Zi5tZW0sIGtidWYu
bWVtc3opOwo+ICAKPiAgb3V0Ogo+ICAJcmV0dXJuIHJldCA/IEVSUl9QVFIocmV0KSA6IE5VTEw7
Cj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jIGIv
YXJjaC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPiBpbmRleCAxZDY3ZmI0MjYx
N2EuLmE4YjY3NjdjYmY2YSAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5l
X2tleGVjX2ZpbGUuYwo+ICsrKyBiL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmls
ZS5jCj4gQEAgLTIzNiw1MyArMjM2LDM3IEBAIGludCBhcmNoX2tleGVjX2FwcGx5X3JlbG9jYXRp
b25zX2FkZChzdHJ1Y3QgcHVyZ2F0b3J5X2luZm8gKnBpLAo+ICAKPiAgCj4gIGludCBsb2FkX2V4
dHJhX3NlZ21lbnRzKHN0cnVjdCBraW1hZ2UgKmltYWdlLCB1bnNpZ25lZCBsb25nIGtlcm5lbF9z
dGFydCwKPiAtCQkJICAgIHVuc2lnbmVkIGxvbmcga2VybmVsX2xlbiwgY2hhciAqaW5pdHJkLAo+
IC0JCQkgICAgdW5zaWduZWQgbG9uZyBpbml0cmRfbGVuLCBjaGFyICpjbWRsaW5lLAo+IC0JCQkg
ICAgdW5zaWduZWQgbG9uZyBjbWRsaW5lX2xlbikKPiArCQkJdW5zaWduZWQgbG9uZyBrZXJuZWxf
bGVuKQo+ICB7Cj4gLQlpbnQgcmV0Owo+IC0Jdm9pZCAqZmR0Owo+ICsJc3RydWN0IGtleGVjX2J1
ZiBrYnVmID0gewo+ICsJCS5pbWFnZSA9IGltYWdlLAo+ICsJCS5idWZfbWluID0ga2VybmVsX3N0
YXJ0ICsga2VybmVsX2xlbiwKPiArCQkuYnVmX21heCA9IFBGTl9QSFlTKG1heF9sb3dfcGZuKSwK
PiArCX07Cj4gKwljaGFyICpjbWRsaW5lID0gaW1hZ2UtPmNtZGxpbmVfYnVmOwo+ICAJdW5zaWdu
ZWQgbG9uZyBpbml0cmRfcGJhc2UgPSAwVUw7Cj4gLQlzdHJ1Y3Qga2V4ZWNfYnVmIGtidWYgPSB7
fTsKPiAgCWNoYXIgKm1vZGlmaWVkX2NtZGxpbmUgPSBOVUxMOwo+IC0KPiAtCWtidWYuaW1hZ2Ug
PSBpbWFnZTsKPiAtCWtidWYuYnVmX21pbiA9IGtlcm5lbF9zdGFydCArIGtlcm5lbF9sZW47Cj4g
LQlrYnVmLmJ1Zl9tYXggPSBQRk5fUEhZUyhtYXhfbG93X3Bmbik7Cj4gKwl2b2lkICpmZHQgPSBO
VUxMOwo+ICsJaW50IHJldCA9IDA7Cj4gIAo+ICAjaWZkZWYgQ09ORklHX0NSQVNIX0RVTVAKPiAg
CS8qIEFkZCBlbGZjb3JlaGRyICovCj4gIAlpZiAoaW1hZ2UtPnR5cGUgPT0gS0VYRUNfVFlQRV9D
UkFTSCkgewo+IC0JCXZvaWQgKmhlYWRlcnM7Cj4gLQkJdW5zaWduZWQgbG9uZyBoZWFkZXJzX3N6
Owo+IC0JCXJldCA9IGNyYXNoX3ByZXBhcmVfaGVhZGVycyh0cnVlLCAmaGVhZGVycywgJmhlYWRl
cnNfc3osIE5VTEwpOwo+IC0JCWlmIChyZXQpIHsKPiAtCQkJcHJfZXJyKCJQcmVwYXJpbmcgZWxm
IGNvcmUgaGVhZGVyIGZhaWxlZFxuIik7Cj4gKwkJcmV0ID0ga2V4ZWNfcHJlcGFyZV9lbGZfY29y
ZV9oZWFkZXIoaW1hZ2UsIHRydWUsIE5VTEwpOwo+ICsJCWlmIChyZXQpCj4gIAkJCWdvdG8gb3V0
Owo+IC0JCX0KPiAgCj4gLQkJa2J1Zi5idWZmZXIgPSBoZWFkZXJzOwo+IC0JCWtidWYuYnVmc3og
PSBoZWFkZXJzX3N6Owo+IC0JCWtidWYubWVtID0gS0VYRUNfQlVGX01FTV9VTktOT1dOOwo+IC0J
CWtidWYubWVtc3ogPSBoZWFkZXJzX3N6Owo+ICAJCWtidWYuYnVmX2FsaWduID0gRUxGX0NPUkVf
SEVBREVSX0FMSUdOOwo+ICAJCWtidWYudG9wX2Rvd24gPSB0cnVlOwo+ICsJCWtidWYubWVtc3og
PSBpbWFnZS0+ZWxmX2hlYWRlcnNfc3o7Cj4gIAo+IC0JCXJldCA9IGtleGVjX2FkZF9idWZmZXIo
JmtidWYpOwo+IC0JCWlmIChyZXQpIHsKPiAtCQkJdmZyZWUoaGVhZGVycyk7Cj4gKwkJcmV0ID0g
a2V4ZWNfYWRkX2VsZl9jb3JlX2hlYWRlcihpbWFnZSwgJmtidWYpOwo+ICsJCWlmIChyZXQpCj4g
IAkJCWdvdG8gb3V0Owo+IC0JCX0KPiAtCQlpbWFnZS0+ZWxmX2hlYWRlcnMgPSBoZWFkZXJzOwo+
IC0JCWltYWdlLT5lbGZfbG9hZF9hZGRyID0ga2J1Zi5tZW07Cj4gLQkJaW1hZ2UtPmVsZl9oZWFk
ZXJzX3N6ID0gaGVhZGVyc19zejsKPiAtCj4gLQkJa2V4ZWNfZHByaW50aygiTG9hZGVkIGVsZiBj
b3JlIGhlYWRlciBhdCAweCVseCBidWZzej0weCVseCBtZW1zej0weCVseFxuIiwKPiAtCQkJICAg
ICAgaW1hZ2UtPmVsZl9sb2FkX2FkZHIsIGtidWYuYnVmc3osIGtidWYubWVtc3opOwo+ICAKPiAg
CQkvKiBTZXR1cCBjbWRsaW5lIGZvciBrZHVtcCBrZXJuZWwgY2FzZSAqLwo+ICAJCW1vZGlmaWVk
X2NtZGxpbmUgPSBzZXR1cF9rZHVtcF9jbWRsaW5lKGltYWdlLCBjbWRsaW5lLAo+IC0JCQkJCQkg
ICAgICAgY21kbGluZV9sZW4pOwo+ICsJCQkJCQkgICAgICAgaW1hZ2UtPmNtZGxpbmVfYnVmX2xl
bik7Cj4gIAkJaWYgKCFtb2RpZmllZF9jbWRsaW5lKSB7Cj4gIAkJCXByX2VycigiU2V0dGluZyB1
cCBjbWRsaW5lIGZvciBrZHVtcCBrZXJuZWwgZmFpbGVkXG4iKTsKPiAgCQkJcmV0ID0gLUVJTlZB
TDsKPiBAQCAtMzExLDQ2ICsyOTUsMjUgQEAgaW50IGxvYWRfZXh0cmFfc2VnbWVudHMoc3RydWN0
IGtpbWFnZSAqaW1hZ2UsIHVuc2lnbmVkIGxvbmcga2VybmVsX3N0YXJ0LAo+ICAjZW5kaWYgLyog
Q09ORklHX0FSQ0hfU1VQUE9SVFNfS0VYRUNfUFVSR0FUT1JZICovCj4gIAo+ICAJLyogQWRkIHRo
ZSBpbml0cmQgdG8gdGhlIGltYWdlICovCj4gLQlpZiAoaW5pdHJkICE9IE5VTEwpIHsKPiAtCQlr
YnVmLmJ1ZmZlciA9IGluaXRyZDsKPiAtCQlrYnVmLmJ1ZnN6ID0ga2J1Zi5tZW1zeiA9IGluaXRy
ZF9sZW47Cj4gKwlpZiAoaW1hZ2UtPmluaXRyZF9idWYpIHsKPiAgCQlrYnVmLmJ1Zl9hbGlnbiA9
IFBBR0VfU0laRTsKPiAgCQlrYnVmLnRvcF9kb3duID0gdHJ1ZTsKPiAtCQlrYnVmLm1lbSA9IEtF
WEVDX0JVRl9NRU1fVU5LTk9XTjsKPiAtCQlyZXQgPSBrZXhlY19hZGRfYnVmZmVyKCZrYnVmKTsK
PiArCQlyZXQgPSBrZXhlY19hZGRfaW5pdHJkKGltYWdlLCAma2J1Zik7Cj4gIAkJaWYgKHJldCkK
PiAgCQkJZ290byBvdXQ7Cj4gIAkJaW5pdHJkX3BiYXNlID0ga2J1Zi5tZW07Cj4gLQkJa2V4ZWNf
ZHByaW50aygiTG9hZGVkIGluaXRyZCBhdCAweCVseFxuIiwgaW5pdHJkX3BiYXNlKTsKPiAgCX0K
PiAgCj4gIAkvKiBBZGQgdGhlIERUQiB0byB0aGUgaW1hZ2UgKi8KPiAtCWZkdCA9IG9mX2tleGVj
X2FsbG9jX2FuZF9zZXR1cF9mZHQoaW1hZ2UsIGluaXRyZF9wYmFzZSwKPiAtCQkJCQkgICBpbml0
cmRfbGVuLCBjbWRsaW5lLCAwKTsKPiAtCWlmICghZmR0KSB7Cj4gLQkJcHJfZXJyKCJFcnJvciBz
ZXR0aW5nIHVwIHRoZSBuZXcgZGV2aWNlIHRyZWUuXG4iKTsKPiAtCQlyZXQgPSAtRUlOVkFMOwo+
IC0JCWdvdG8gb3V0Owo+IC0JfQo+IC0KPiAtCWZkdF9wYWNrKGZkdCk7Cj4gLQlrYnVmLmJ1ZmZl
ciA9IGZkdDsKPiAtCWtidWYuYnVmc3ogPSBrYnVmLm1lbXN6ID0gZmR0X3RvdGFsc2l6ZShmZHQp
Owo+ICAJa2J1Zi5idWZfYWxpZ24gPSBQQUdFX1NJWkU7Cj4gLQlrYnVmLm1lbSA9IEtFWEVDX0JV
Rl9NRU1fVU5LTk9XTjsKPiAgCWtidWYudG9wX2Rvd24gPSB0cnVlOwo+IC0JcmV0ID0ga2V4ZWNf
YWRkX2J1ZmZlcigma2J1Zik7Cj4gLQlpZiAocmV0KSB7Cj4gLQkJcHJfZXJyKCJFcnJvciBhZGQg
RFRCIGtidWYgcmV0PSVkXG4iLCByZXQpOwo+IC0JCWdvdG8gb3V0X2ZyZWVfZmR0Owo+IC0JfQo+
ICsJcmV0ID0gb2Zfa2V4ZWNfYWRkX2ZkdChpbWFnZSwgJmtidWYsIGluaXRyZF9wYmFzZSwgY21k
bGluZSwgJmZkdCk7Cj4gKwlpZiAocmV0KQo+ICsJCWdvdG8gb3V0Owo+ICsKPiAgCS8qIENhY2hl
IHRoZSBmZHQgYnVmZmVyIGFkZHJlc3MgZm9yIG1lbW9yeSBjbGVhbnVwICovCj4gIAlpbWFnZS0+
YXJjaC5mZHQgPSBmZHQ7Cj4gLQlrZXhlY19kcHJpbnRrKCJMb2FkZWQgZGV2aWNlIHRyZWUgYXQg
MHglbHhcbiIsIGtidWYubWVtKTsKPiAtCWdvdG8gb3V0Owo+ICAKPiAtb3V0X2ZyZWVfZmR0Ogo+
IC0Ja3ZmcmVlKGZkdCk7Cj4gIG91dDoKPiAgCWtmcmVlKG1vZGlmaWVkX2NtZGxpbmUpOwo+ICAJ
cmV0dXJuIHJldDsKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
