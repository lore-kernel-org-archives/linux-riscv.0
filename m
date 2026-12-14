Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FE5606A327
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 08:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLmw7ll0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=M8s1TdFg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tCS8WEJo5jHKn6JqNPyJz2ZHIau2ON5nHb7Ei2v0+QY=; b=iLmw7ll03pRBEuA2NaDR4srMNi
	aW2JImdHjanqwWTOXP3jwOlqpQfMITgdy3gWLXTBDEcmoJcweKrUPRXxpPBp/NfBvjPrCWBp9gRdd
	n2pyxGul/WaDfNy0AcDXucvEUttmcojuFpsOy78Zv/opdO5OwZJly91Xq6/2xr5Kb3jiKpJesy62N
	9uG2SSHc20KM+iBUAd/xH7y1vX64uZ6Pn57nB5iIbrKeRcX4BFuv2lTp6Xkq3+uI4EacwGiTveAOH
	BuUGu7A2u5CKYWMmHkf5wD02uecEDHTCw/mS50NsOXOh1lpjC7Ftk7M36d9veTWTSPUVIbIUHj6nF
	VgXWfieg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd17g-00000006cuy-1NCN;
	Mon, 14 Dec 2026 08:09:28 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd17b-00000006cts-3Uz4;
	Mon, 14 Dec 2026 08:09:26 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cEycWJHGM5h1+AbEq9jnEsx/Wm9pOr6ABBTpRp9KK6c=;
	b=M8s1TdFggjMZc193ORUDplgcN656YRk3/tPUc7eBELdf5sk9QNdr20SgXQ+fWf7aDxcDRH/cG
	r76QEYvB6bkBadD4g0+mtRXC+FTfMOwdApFDPgIvpvE1LgvskzoJvRl84kjvyauR9giOx9UKOSO
	ld2o9PXcyRvHdG/tLfzIyXw=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnt8D1KNMzcb1P;
	Mon, 14 Dec 2026 16:07:40 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 88EC840561;
	Mon, 14 Dec 2026 16:09:20 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:09:18 +0800
Message-ID: <64e70439-d79b-4105-8bb2-2d1d909c302c@huawei.com>
Date: Mon, 14 Dec 2026 16:09:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 07/11] powerpc: kexec_file: Use the common segment
 helpers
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
 <20261127100925.3019877-8-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-8-ruanjinjie@huawei.com>
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000924_553650_442D663F 
X-CRM114-Status: GOOD (  16.88  )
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

SGkgTWFkaGF2YW4sIE1pY2hhZWwsIFNvdXJhYmgsCgpEbyB5b3UgYWdyZWUgd2l0aCB0aGlzIHJl
d29yaz8gQXMgTWlrZSBwb2ludGVkIG91dCwgeW91ciBhY2tlZC1ieSBhbmQKcmV2aWV3ZWQtYnkg
YXJlIHZlcnkgbXVjaCBuZWVkZWQuCgpUaGFua3MsCkppbmppZQoK5ZyoIDIwMjYvMTEvMjcgMTg6
MDksIEppbmppZSBSdWFuIOWGmemBkzoKPiBsb2FkX2VsZmNvcmVoZHJfc2VnbWVudCgpIGJ1aWxk
cyB0aGUgZWxmIGNvcmUgaGVhZGVyIGZyb20gdGhlIHBvd2VycGMKPiBjcmFzaCBtZW1vcnkgcmFu
Z2VzIGFuZCBwbGFjZXMgaXQgYXMgYSBzZWdtZW50LiAgVGhlIGhlYWRlciBuZWVkcwo+IHBvd2Vy
cGMgc3BlY2lmaWMgcG9zdCBwcm9jZXNzaW5nLCBzbyBrZWVwIGJ1aWxkaW5nIGl0IGhlcmUsIGJ1
dCB1c2UKPiBrZXhlY19hZGRfZWxmX2NvcmVfaGVhZGVyKCkgdG8gcGxhY2UgaXQuCj4gCj4gZWxm
NjRfbG9hZCgpIGFsc28gbG9hZHMgdGhlIGluaXRyZCBieSBoYW5kLCB1c2Uga2V4ZWNfYWRkX2lu
aXRyZCgpCj4gZm9yIGl0Lgo+IAo+IENjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4u
aWQuYXU+Cj4gQ2M6IE5pY2hvbGFzIFBpZ2dpbiA8bnBpZ2dpbkBnbWFpbC5jb20+Cj4gQ2M6IENo
cmlzdG9waGUgTGVyb3kgPGNobGVyb3lAa2VybmVsLm9yZz4KPiBDYzogQW5kcmV3IE1vcnRvbiA8
YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZz4KPiBDYzogQmFvcXVhbiBIZSA8YmFvcXVhbi5oZUBs
aW51eC5kZXY+Cj4gQ2M6IE1pa2UgUmFwb3BvcnQgPHJwcHRAa2VybmVsLm9yZz4KPiBTaWduZWQt
b2ZmLWJ5OiBKaW5qaWUgUnVhbiA8cnVhbmppbmppZUBodWF3ZWkuY29tPgo+IC0tLQo+ICBhcmNo
L3Bvd2VycGMva2V4ZWMvZWxmXzY0LmMgICAgICAgfCAgOSArKy0tLS0tLS0KPiAgYXJjaC9wb3dl
cnBjL2tleGVjL2ZpbGVfbG9hZF82NC5jIHwgMTQgKysrKy0tLS0tLS0tLS0KPiAgMiBmaWxlcyBj
aGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDE3IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQg
YS9hcmNoL3Bvd2VycGMva2V4ZWMvZWxmXzY0LmMgYi9hcmNoL3Bvd2VycGMva2V4ZWMvZWxmXzY0
LmMKPiBpbmRleCBkOWE0NjZjZDYwMmUuLjFlZjQ0NDQ5NDY0MSAxMDA2NDQKPiAtLS0gYS9hcmNo
L3Bvd2VycGMva2V4ZWMvZWxmXzY0LmMKPiArKysgYi9hcmNoL3Bvd2VycGMva2V4ZWMvZWxmXzY0
LmMKPiBAQCAtOTYsMTggKzk2LDEzIEBAIHN0YXRpYyB2b2lkICplbGY2NF9sb2FkKHN0cnVjdCBr
aW1hZ2UgKmltYWdlLCBjaGFyICprZXJuZWxfYnVmLAo+ICAKPiAgCWtleGVjX2RwcmludGsoIkNv
bW1hbmQgbGluZTogJXMiLCBjbWRsaW5lID8gY21kbGluZSA6ICIiKTsKPiAgCj4gLQlpZiAoaW5p
dHJkICE9IE5VTEwpIHsKPiAtCQlrYnVmLmJ1ZmZlciA9IGluaXRyZDsKPiAtCQlrYnVmLmJ1ZnN6
ID0ga2J1Zi5tZW1zeiA9IGluaXRyZF9sZW47Cj4gKwlpZiAoaW5pdHJkKSB7Cj4gIAkJa2J1Zi5i
dWZfYWxpZ24gPSBQQUdFX1NJWkU7Cj4gIAkJa2J1Zi50b3BfZG93biA9IGZhbHNlOwo+IC0JCWti
dWYubWVtID0gS0VYRUNfQlVGX01FTV9VTktOT1dOOwo+IC0JCXJldCA9IGtleGVjX2FkZF9idWZm
ZXIoJmtidWYpOwo+ICsJCXJldCA9IGtleGVjX2FkZF9pbml0cmQoaW1hZ2UsICZrYnVmKTsKPiAg
CQlpZiAocmV0KQo+ICAJCQlnb3RvIG91dDsKPiAgCQlpbml0cmRfbG9hZF9hZGRyID0ga2J1Zi5t
ZW07Cj4gLQo+IC0JCWtleGVjX2RwcmludGsoIkxvYWRlZCBpbml0cmQgYXQgMHglbHhcbiIsIGlu
aXRyZF9sb2FkX2FkZHIpOwo+ICAJfQo+ICAKPiAgCXJldCA9IGdldF9yZXNlcnZlZF9tZW1vcnlf
cmFuZ2VzKCZybWVtKTsKPiBkaWZmIC0tZ2l0IGEvYXJjaC9wb3dlcnBjL2tleGVjL2ZpbGVfbG9h
ZF82NC5jIGIvYXJjaC9wb3dlcnBjL2tleGVjL2ZpbGVfbG9hZF82NC5jCj4gaW5kZXggMGNmMDNj
ZWUzNWE3Li43NzY1MmRiN2QxY2EgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9wb3dlcnBjL2tleGVjL2Zp
bGVfbG9hZF82NC5jCj4gKysrIGIvYXJjaC9wb3dlcnBjL2tleGVjL2ZpbGVfbG9hZF82NC5jCj4g
QEAgLTQxNiw5ICs0MTYsOCBAQCBzdGF0aWMgaW50IGxvYWRfZWxmY29yZWhkcl9zZWdtZW50KHN0
cnVjdCBraW1hZ2UgKmltYWdlLCBzdHJ1Y3Qga2V4ZWNfYnVmICprYnVmKQo+ICAJLyogRml4IHRo
ZSBvZmZzZXQgZm9yIGJhY2t1cCByZWdpb24gaW4gdGhlIEVMRiBoZWFkZXIgKi8KPiAgCXN5bmNf
YmFja3VwX3JlZ2lvbl9waGRyKGltYWdlLCBoZWFkZXJzLCBmYWxzZSk7Cj4gIAo+IC0Ja2J1Zi0+
YnVmZmVyID0gaGVhZGVyczsKPiAtCWtidWYtPm1lbSA9IEtFWEVDX0JVRl9NRU1fVU5LTk9XTjsK
PiAtCWtidWYtPmJ1ZnN6ID0gaGVhZGVyc19zejsKPiArCWltYWdlLT5lbGZfaGVhZGVycyA9IGhl
YWRlcnM7Cj4gKwlpbWFnZS0+ZWxmX2hlYWRlcnNfc3ogPSBoZWFkZXJzX3N6Owo+ICAKPiAgCS8q
Cj4gIAkgKiBBY2NvdW50IGZvciBleHRyYSBzcGFjZSByZXF1aXJlZCB0byBhY2NvbW1vZGF0ZSBh
ZGRpdGlvbmFsIG1lbW9yeQo+IEBAIC00MjcsMTMgKzQyNiw5IEBAIHN0YXRpYyBpbnQgbG9hZF9l
bGZjb3JlaGRyX3NlZ21lbnQoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIHN0cnVjdCBrZXhlY19idWYg
KmtidWYpCj4gIAlrYnVmLT5tZW1zeiA9IGhlYWRlcnNfc3ogKyBrZHVtcF9leHRyYV9lbGZjb3Jl
aGRyX3NpemUoY21lbSk7Cj4gIAlrYnVmLT50b3BfZG93biA9IGZhbHNlOwo+ICAKPiAtCXJldCA9
IGtleGVjX2FkZF9idWZmZXIoa2J1Zik7Cj4gLQlpZiAocmV0KSB7Cj4gLQkJdmZyZWUoaGVhZGVy
cyk7Cj4gKwlyZXQgPSBrZXhlY19hZGRfZWxmX2NvcmVfaGVhZGVyKGltYWdlLCBrYnVmKTsKPiAr
CWlmIChyZXQpCj4gIAkJZ290byBvdXQ7Cj4gLQl9Cj4gLQo+IC0JaW1hZ2UtPmVsZl9sb2FkX2Fk
ZHIgPSBrYnVmLT5tZW07Cj4gIAo+ICAJLyoKPiAgCSAqIElmIENPTkZJR19DUkFTSF9IT1RQTFVH
IGlzIGVuYWJsZWQsIHRoZSBlbGZjb3JlaGRyIGtleGVjIHNlZ21lbnQKPiBAQCAtNDQyLDcgKzQz
Nyw2IEBAIHN0YXRpYyBpbnQgbG9hZF9lbGZjb3JlaGRyX3NlZ21lbnQoc3RydWN0IGtpbWFnZSAq
aW1hZ2UsIHN0cnVjdCBrZXhlY19idWYgKmtidWYpCj4gIAkgKiBtZW1vcnkgaW4gdGhlIEZEVCBw
cmVwYXJlZCBmb3Iga2R1bXAuCj4gIAkgKi8KPiAgCWltYWdlLT5lbGZfaGVhZGVyc19zeiA9IGti
dWYtPm1lbXN6Owo+IC0JaW1hZ2UtPmVsZl9oZWFkZXJzID0gaGVhZGVyczsKPiAgb3V0Ogo+ICAJ
a2ZyZWUoY21lbSk7Cj4gIAlyZXR1cm4gcmV0OwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcmlzY3YK
