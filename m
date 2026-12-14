Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC27606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ie/uVC4B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1FvtBnUO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w+pFHWiL8qa1Cu8wuWbb0WVoI4n2UM40XE9sgYfBzNQ=; b=ie/uVC4B2bEebibtGQaSNxGntT
	q4JMi3qPT9M+zHLhM19u5qaAfFUISwkSnPbkyDtEIDVeVsDqwFNvI2iVg7nAPOdLzMjPIZPVvL3Qp
	KSiJ+T9wk4f5pW1ApCac/6VKworzla6Iydq8En1AQrYH7zZpAcbKC5e6ZpY6d/oU33wOT/Q3GLMLG
	FA8UOPPOkESd6KWSGE0HaRDh942/Z069aOlHGgY8Ar5Odm3DED8VDMAlNTsc+mR+ctqDyUZ0zUQh3
	VbozuwytQYT/9YCyCz7MeLcfEwi2Zi42GJ6BiepGlqIyC+iA4wNd4su+krkOHjBGua9CQPOMDh8Ha
	NVUXL33g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Wc-00000006TLP-3mAs;
	Mon, 14 Dec 2026 07:31:10 +0000
Received: from canpmsgout07.his.huawei.com ([113.46.200.222])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Uq-00000006RHV-3b1C;
	Mon, 14 Dec 2026 07:29:23 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kXbASzy6yunatSBxfGqf2RwEZy9ROLJXi5tumaNyNHM=;
	b=1FvtBnUODoC1L8B6wMMUtt9ii4UXV78XrExR5+ceQsxRU3rG7vF5ipbOM3OxuRYGfLK/AUl0Z
	X3mxoXP2pYiQJAXwDxIRskRdcwSpgwJYbK5svTzNJ6xVY3bY7qs3iv1jYRiDVfwEkXZqzkStzdx
	J/Ti2dIz+jkOgFfOqdqhb0U=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jnsFy1ph9zLlTP;
	Mon, 14 Dec 2026 15:27:34 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C24FC40561;
	Mon, 14 Dec 2026 15:29:11 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:29:09 +0800
Message-ID: <7ab293da-88f5-4b14-ae80-ded83765c7d0@huawei.com>
Date: Mon, 14 Dec 2026 15:29:09 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 07/11] powerpc: kexec_file: Use the common segment
 helpers
To: Mike Rapoport <rppt@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@Red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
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
 <179717188471.3624414.7555114513021755089.b4-review@b4>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <179717188471.3624414.7555114513021755089.b4-review@b4>
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_232921_607944_989D6C72 
X-CRM114-Status: GOOD (  18.21  )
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

CgrlnKggMjAyNi8xMi8xMyAyMjoyNCwgTWlrZSBSYXBvcG9ydCDlhpnpgZM6Cj4gSGkgSmluamll
LAoKSGkgTWlrZSwKCj4gCj4+IGxvYWRfZWxmY29yZWhkcl9zZWdtZW50KCkgYnVpbGRzIHRoZSBl
bGYgY29yZSBoZWFkZXIgZnJvbSB0aGUgcG93ZXJwYwo+PiBjcmFzaCBtZW1vcnkgcmFuZ2VzIGFu
ZCBwbGFjZXMgaXQgYXMgYSBzZWdtZW50LiAgVGhlIGhlYWRlciBuZWVkcwo+PiBwb3dlcnBjIHNw
ZWNpZmljIHBvc3QgcHJvY2Vzc2luZywgc28ga2VlcCBidWlsZGluZyBpdCBoZXJlLCBidXQgdXNl
Cj4+IGtleGVjX2FkZF9lbGZfY29yZV9oZWFkZXIoKSB0byBwbGFjZSBpdC4KPj4KPj4gZWxmNjRf
bG9hZCgpIGFsc28gbG9hZHMgdGhlIGluaXRyZCBieSBoYW5kLCB1c2Uga2V4ZWNfYWRkX2luaXRy
ZCgpCj4+IGZvciBpdC4KPj4KPj4gQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5p
ZC5hdT4KPj4gQ2M6IE5pY2hvbGFzIFBpZ2dpbiA8bnBpZ2dpbkBnbWFpbC5jb20+Cj4+IENjOiBD
aHJpc3RvcGhlIExlcm95IDxjaGxlcm95QGtlcm5lbC5vcmc+Cj4+IENjOiBBbmRyZXcgTW9ydG9u
IDxha3BtQGxpbnV4LWZvdW5kYXRpb24ub3JnPgo+PiBDYzogQmFvcXVhbiBIZSA8YmFvcXVhbi5o
ZUBsaW51eC5kZXY+Cj4+IENjOiBNaWtlIFJhcG9wb3J0IDxycHB0QGtlcm5lbC5vcmc+Cj4+IFNp
Z25lZC1vZmYtYnk6IEppbmppZSBSdWFuIDxydWFuamluamllQGh1YXdlaS5jb20+Cj4+IC0tLQo+
PiAgYXJjaC9wb3dlcnBjL2tleGVjL2VsZl82NC5jICAgICAgIHwgIDkgKystLS0tLS0tCj4+ICBh
cmNoL3Bvd2VycGMva2V4ZWMvZmlsZV9sb2FkXzY0LmMgfCAxNCArKysrLS0tLS0tLS0tLQo+PiAg
MiBmaWxlcyBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDE3IGRlbGV0aW9ucygtKQo+Pgo+PiBk
aWZmIC0tZ2l0IGEvYXJjaC9wb3dlcnBjL2tleGVjL2VsZl82NC5jIGIvYXJjaC9wb3dlcnBjL2tl
eGVjL2VsZl82NC5jCj4+IGluZGV4IGQ5YTQ2NmNkNjAyZTkuLjFlZjQ0NDQ5NDY0MTEgMTAwNjQ0
Cj4+IC0tLSBhL2FyY2gvcG93ZXJwYy9rZXhlYy9lbGZfNjQuYwo+PiArKysgYi9hcmNoL3Bvd2Vy
cGMva2V4ZWMvZWxmXzY0LmMKPj4gQEAgLTk2LDE4ICs5NiwxMyBAQCBzdGF0aWMgdm9pZCAqZWxm
NjRfbG9hZChzdHJ1Y3Qga2ltYWdlICppbWFnZSwgY2hhciAqa2VybmVsX2J1ZiwKPj4gIAo+PiAg
CWtleGVjX2RwcmludGsoIkNvbW1hbmQgbGluZTogJXMiLCBjbWRsaW5lID8gY21kbGluZSA6ICIi
KTsKPj4gIAo+PiAtCWlmIChpbml0cmQgIT0gTlVMTCkgewo+PiAtCQlrYnVmLmJ1ZmZlciA9IGlu
aXRyZDsKPj4gLQkJa2J1Zi5idWZzeiA9IGtidWYubWVtc3ogPSBpbml0cmRfbGVuOwo+PiArCWlm
IChpbml0cmQpIHsKPj4gIAkJa2J1Zi5idWZfYWxpZ24gPSBQQUdFX1NJWkU7Cj4+ICAJCWtidWYu
dG9wX2Rvd24gPSBmYWxzZTsKPj4gLQkJa2J1Zi5tZW0gPSBLRVhFQ19CVUZfTUVNX1VOS05PV047
Cj4+IC0JCXJldCA9IGtleGVjX2FkZF9idWZmZXIoJmtidWYpOwo+PiArCQlyZXQgPSBrZXhlY19h
ZGRfaW5pdHJkKGltYWdlLCAma2J1Zik7Cj4+ICAJCWlmIChyZXQpCj4+ICAJCQlnb3RvIG91dDsK
Pj4gIAkJaW5pdHJkX2xvYWRfYWRkciA9IGtidWYubWVtOwo+PiAtCj4+IC0JCWtleGVjX2Rwcmlu
dGsoIkxvYWRlZCBpbml0cmQgYXQgMHglbHhcbiIsIGluaXRyZF9sb2FkX2FkZHIpOwo+PiAgCX0K
Pj4gIAo+PiAgCXJldCA9IGdldF9yZXNlcnZlZF9tZW1vcnlfcmFuZ2VzKCZybWVtKTsKPj4gZGlm
ZiAtLWdpdCBhL2FyY2gvcG93ZXJwYy9rZXhlYy9maWxlX2xvYWRfNjQuYyBiL2FyY2gvcG93ZXJw
Yy9rZXhlYy9maWxlX2xvYWRfNjQuYwo+PiBpbmRleCAwY2YwM2NlZTM1YTdlLi43NzY1MmRiN2Qx
Y2FhIDEwMDY0NAo+PiAtLS0gYS9hcmNoL3Bvd2VycGMva2V4ZWMvZmlsZV9sb2FkXzY0LmMKPj4g
KysrIGIvYXJjaC9wb3dlcnBjL2tleGVjL2ZpbGVfbG9hZF82NC5jCj4+IEBAIC00MTYsOSArNDE2
LDggQEAgc3RhdGljIGludCBsb2FkX2VsZmNvcmVoZHJfc2VnbWVudChzdHJ1Y3Qga2ltYWdlICpp
bWFnZSwgc3RydWN0IGtleGVjX2J1ZiAqa2J1ZikKPj4gIAkvKiBGaXggdGhlIG9mZnNldCBmb3Ig
YmFja3VwIHJlZ2lvbiBpbiB0aGUgRUxGIGhlYWRlciAqLwo+PiAgCXN5bmNfYmFja3VwX3JlZ2lv
bl9waGRyKGltYWdlLCBoZWFkZXJzLCBmYWxzZSk7Cj4+ICAKPj4gLQlrYnVmLT5idWZmZXIgPSBo
ZWFkZXJzOwo+PiAtCWtidWYtPm1lbSA9IEtFWEVDX0JVRl9NRU1fVU5LTk9XTjsKPj4gLQlrYnVm
LT5idWZzeiA9IGhlYWRlcnNfc3o7Cj4+ICsJaW1hZ2UtPmVsZl9oZWFkZXJzID0gaGVhZGVyczsK
Pj4gKwlpbWFnZS0+ZWxmX2hlYWRlcnNfc3ogPSBoZWFkZXJzX3N6Owo+PiAgCj4+ICAJLyoKPj4g
IAkgKiBBY2NvdW50IGZvciBleHRyYSBzcGFjZSByZXF1aXJlZCB0byBhY2NvbW1vZGF0ZSBhZGRp
dGlvbmFsIG1lbW9yeQo+PiBAQCAtNDI3LDEzICs0MjYsOSBAQCBzdGF0aWMgaW50IGxvYWRfZWxm
Y29yZWhkcl9zZWdtZW50KHN0cnVjdCBraW1hZ2UgKmltYWdlLCBzdHJ1Y3Qga2V4ZWNfYnVmICpr
YnVmKQo+PiAgCWtidWYtPm1lbXN6ID0gaGVhZGVyc19zeiArIGtkdW1wX2V4dHJhX2VsZmNvcmVo
ZHJfc2l6ZShjbWVtKTsKPj4gIAlrYnVmLT50b3BfZG93biA9IGZhbHNlOwo+PiAgCj4+IC0JcmV0
ID0ga2V4ZWNfYWRkX2J1ZmZlcihrYnVmKTsKPj4gLQlpZiAocmV0KSB7Cj4+IC0JCXZmcmVlKGhl
YWRlcnMpOwo+PiArCXJldCA9IGtleGVjX2FkZF9lbGZfY29yZV9oZWFkZXIoaW1hZ2UsIGtidWYp
Owo+PiArCWlmIChyZXQpCj4+ICAJCWdvdG8gb3V0Owo+PiAtCX0KPj4gLQo+PiAtCWltYWdlLT5l
bGZfbG9hZF9hZGRyID0ga2J1Zi0+bWVtOwo+PiAgCj4+ICAJLyoKPj4gIAkgKiBJZiBDT05GSUdf
Q1JBU0hfSE9UUExVRyBpcyBlbmFibGVkLCB0aGUgZWxmY29yZWhkciBrZXhlYyBzZWdtZW50Cj4+
IEBAIC00NDIsNyArNDM3LDYgQEAgc3RhdGljIGludCBsb2FkX2VsZmNvcmVoZHJfc2VnbWVudChz
dHJ1Y3Qga2ltYWdlICppbWFnZSwgc3RydWN0IGtleGVjX2J1ZiAqa2J1ZikKPj4gIAkgKiBtZW1v
cnkgaW4gdGhlIEZEVCBwcmVwYXJlZCBmb3Iga2R1bXAuCj4+ICAJICovCj4+ICAJaW1hZ2UtPmVs
Zl9oZWFkZXJzX3N6ID0ga2J1Zi0+bWVtc3o7Cj4gCj4ga2V4ZWNfYWRkX2VsZl9jb3JlX2hlYWRl
cigpIGFscmVhZHkgc2V0cyBlbGZfaGVhZGVyc19zeiB0byBrYnVmLT5tZW1zego+IHdoZW4gaXQg
aXMgbGFyZ2VyLCBzbyB0aGlzIGFzc2lnbm1lbnQgaXMgcmVkdW5kYW50IG5vdy4KCnY5IGRvIG5v
dCBzZXQgZWxmX2hlYWRlcnNfc3ogdG8ga2J1Zi0+bWVtc3ogaW4Ka2V4ZWNfYWRkX2VsZl9jb3Jl
X2hlYWRlcigpLCAgYmVjYXVkZSB3ZSBoYXZlIGFscmVhZHkgYWdyZWVkIGluIHRoZQpkaXNjdXNz
aW9uIG9mIHY4IHRvIGtlZXAgdGhlIGVsZiBjb3JlIGhlYWRlciByZXNlcnZhdGlvbiBvZiBjcmFz
aApob3RwbHVnIGluIHg4NiBhbmQgcG93ZXJwYy4KCnY4OiBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9hbGwvYXdnbWxuaWJGUnBqZ0cyYUBrZXJuZWwub3JnLwoKPiAKPiBUaGUgaGVscGVyIGFsc28g
c2V0cyBlbGZjb3JlaGRyX2luZGV4IG9uIHBvd2VycGMgd2l0aCBDUkFTSF9IT1RQTFVHIGFuZAo+
IE1FTU9SWV9IT1RQTFVHLCB3aGVyZSBpdCB1c2VkIHRvIGJlIGZvdW5kIGJ5IHRoZSBFTEZNQUcg
c2NhbiBpbgo+IGNyYXNoX2hhbmRsZV9ob3RwbHVnX2V2ZW50KCkuIFRoYXQgYWxzbyBleGNsdWRl
cyB0aGUgc2VnbWVudCBmcm9tIHRoZQo+IHB1cmdhdG9yeSBkaWdlc3QuIEl0J3MgaGFybWxlc3Mg
c2luY2UgcG93ZXJwYyBwdXJnYXRvcnkgZG9lcyBub3QgdmVyaWZ5Cj4gdGhlIGRpZ2VzdCwgYnV0
IGl0J3MgYSBiZWhhdmlvdXIgY2hhbmdlIHRoYXQgc2hvdWxkIGJlIHNwZWxsZWQgb3V0IChvcgo+
IGF2b2lkZWQgaWYgdGhlIGluZGV4IGFzc2lnbm1lbnQgc3RheXMgaW4gYXJjaCBjb2RlIGFzIHN1
Z2dlc3RlZCBvbgo+IHBhdGNoIDIpLgo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcmlzY3YK
