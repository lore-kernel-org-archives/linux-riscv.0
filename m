Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC67606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2u5d7mWG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bXPGFLSD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MPVM2r/G7JMkoLMK/wFrAbF2atU8GwTlv27At99Ckos=; b=2u5d7mWG3nPrx1uTpg0s3UEerZ
	Ty5z1xwSPbafM8A5ocsbKpgMHfPo5XfK+qLiAFKSjVVcGxmHsqnpDa3mbGBgX39gVIbDl+r/LO7Dw
	3NIVxVBEHKX7qX/X7x060IVUrWewaZ90/69nadgi01o9eQVN97dVzTOK6oFyyEBwbB7H5Bqp1TKHI
	S2AMoNW/neigxkPd4PSTX/IEWdcQBfmDVVwpX55fEqZOdqSiER4tEwNif4RQjuSvOiddfAAx9p+a/
	7lX5M0uKl/8zGDMvqcNaBtgRJyjLTHbeplRgpGEqUtgZh2Y4dhUssDZZogJv7i0Y2gIS6uMEIXd/O
	pXTSu2Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0x7-00000006anB-1MYB;
	Mon, 14 Dec 2026 07:58:33 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0x3-00000006amI-1Aps;
	Mon, 14 Dec 2026 07:58:31 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+UDmAN3ScUom9UT78wdzc8yq5WCBPa2CnImIEtL302g=;
	b=bXPGFLSDvEXeQ4kQV9e7z9uC0l40zrncMeOtu53/zZGYekRSLhMdg/0iigjApROA70E5tN1zv
	8Pt3TRfFCVKhgr1n9qQwbk/HcQRnadVnjV+QwDLooSWl4oDXXTYNtUpDGqTXsLqDuefOk4/p395
	VdWfZmNEBxpiX2JGittv2sM=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jnsvY62Ycz1cynV;
	Mon, 14 Dec 2026 15:56:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4B51040563;
	Mon, 14 Dec 2026 15:58:19 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:58:16 +0800
Message-ID: <c66454ea-9572-4dcd-8394-9750f1c6fcc2@huawei.com>
Date: Mon, 14 Dec 2026 15:58:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 03/11] arm64: kexec_file: Load the other segments with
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
 <20261127100925.3019877-4-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-4-ruanjinjie@huawei.com>
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235830_010650_6649425E 
X-CRM114-Status: GOOD (  18.36  )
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

SGkgQ2F0YWxpbiwgQnJlbm8sCgpEbyB5b3UgYWdyZWUgd2l0aCB0aGlzIHJlZmFjdG9yaW5nIGRp
cmVjdGlvbj8gQXMgTWlrZSBwb2ludGVkIG91dCwgeW91cgphY2tlZC1ieSBhbmQgcmV2aWV3ZWQt
YnkgYXJlIHZlcnkgbXVjaCBuZWVkZWQuCgpUaGFua3MsCkppbmppZQoK5ZyoIDIwMjYvMTEvMjcg
MTg6MDksIEppbmppZSBSdWFuIOWGmemBkzoKPiBVc2UgdGhlIGNvbW1vbiBzZWdtZW50IGhlbHBl
cnMgdG8gbG9hZCB0aGUgZWxmIGNvcmUgaGVhZGVyLCB0aGUgaW5pdHJkCj4gYW5kIHRoZSBEVEIg
aW5zdGVhZCBvZiBvcGVuIGNvZGluZyB0aGVtLiAgVGhlIGluaXRyZCBhbmQgdGhlIGNvbW1hbmQg
bGluZQo+IGNvbWUgZnJvbSB0aGUgaW1hZ2UuCj4gCj4gQ2M6IENhdGFsaW4gTWFyaW5hcyA8Y2F0
YWxpbi5tYXJpbmFzQGFybS5jb20+Cj4gQ2M6IFdpbGwgRGVhY29uIDx3aWxsQGtlcm5lbC5vcmc+
Cj4gQ2M6IEFuZHJldyBNb3J0b24gPGFrcG1AbGludXgtZm91bmRhdGlvbi5vcmc+Cj4gQ2M6IEJh
b3F1YW4gSGUgPGJhb3F1YW4uaGVAbGludXguZGV2Pgo+IENjOiBNaWtlIFJhcG9wb3J0IDxycHB0
QGtlcm5lbC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogSmluamllIFJ1YW4gPHJ1YW5qaW5qaWVAaHVh
d2VpLmNvbT4KPiAtLS0KPiAgYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9rZXhlYy5oICAgICAgICAg
fCAgNCArLQo+ICBhcmNoL2FybTY0L2tlcm5lbC9rZXhlY19pbWFnZS5jICAgICAgICB8ICAzICst
Cj4gIGFyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jIHwgODEgKysrKysrLS0t
LS0tLS0tLS0tLS0tLS0tLS0KPiAgMyBmaWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCA2
OCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9r
ZXhlYy5oIGIvYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9rZXhlYy5oCj4gaW5kZXggMGJlMDQyZWMy
MmMxLi5mODQ0ZmI1ZmUzZWYgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9r
ZXhlYy5oCj4gKysrIGIvYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9rZXhlYy5oCj4gQEAgLTEyNyw5
ICsxMjcsNyBAQCBpbnQgYXJjaF9raW1hZ2VfZmlsZV9wb3N0X2xvYWRfY2xlYW51cChzdHJ1Y3Qg
a2ltYWdlICppbWFnZSk7Cj4gICNkZWZpbmUgYXJjaF9raW1hZ2VfZmlsZV9wb3N0X2xvYWRfY2xl
YW51cCBhcmNoX2tpbWFnZV9maWxlX3Bvc3RfbG9hZF9jbGVhbnVwCj4gIAo+ICBleHRlcm4gaW50
IGxvYWRfb3RoZXJfc2VnbWVudHMoc3RydWN0IGtpbWFnZSAqaW1hZ2UsCj4gLQkJdW5zaWduZWQg
bG9uZyBrZXJuZWxfbG9hZF9hZGRyLCB1bnNpZ25lZCBsb25nIGtlcm5lbF9zaXplLAo+IC0JCWNo
YXIgKmluaXRyZCwgdW5zaWduZWQgbG9uZyBpbml0cmRfbGVuLAo+IC0JCWNoYXIgKmNtZGxpbmUp
Owo+ICsJCXVuc2lnbmVkIGxvbmcga2VybmVsX2xvYWRfYWRkciwgdW5zaWduZWQgbG9uZyBrZXJu
ZWxfc2l6ZSk7Cj4gICNlbmRpZgo+ICAKPiAgI2VuZGlmIC8qIF9fQVNTRU1CTEVSX18gKi8KPiBk
aWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYyBiL2FyY2gvYXJtNjQv
a2VybmVsL2tleGVjX2ltYWdlLmMKPiBpbmRleCBmNGFkMjI0NDcyNTkuLmEyYTdjMjgzYjMzMSAx
MDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2tlcm5lbC9rZXhlY19pbWFnZS5jCj4gKysrIGIvYXJj
aC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYwo+IEBAIC0xMDQsOCArMTA0LDcgQEAgc3RhdGlj
IHZvaWQgKmltYWdlX2xvYWQoc3RydWN0IGtpbWFnZSAqaW1hZ2UsCj4gIAkJLyogVHJ5IHRvIGxv
YWQgYWRkaXRpb25hbCBkYXRhICovCj4gIAkJa2VybmVsX3NlZ21lbnQgPSAmaW1hZ2UtPnNlZ21l
bnRba2VybmVsX3NlZ21lbnRfbnVtYmVyXTsKPiAgCQlyZXQgPSBsb2FkX290aGVyX3NlZ21lbnRz
KGltYWdlLCBrZXJuZWxfc2VnbWVudC0+bWVtLAo+IC0JCQkJCSAga2VybmVsX3NlZ21lbnQtPm1l
bXN6LCBpbml0cmQsCj4gLQkJCQkJICBpbml0cmRfbGVuLCBjbWRsaW5lKTsKPiArCQkJCQkgIGtl
cm5lbF9zZWdtZW50LT5tZW1zeik7Cj4gIAkJaWYgKCFyZXQpCj4gIAkJCWJyZWFrOwo+ICAKPiBk
aWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMgYi9hcmNo
L2FybTY0L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYwo+IGluZGV4IDA5N2VlMzk3ZTk0OS4u
ZGZmMmNkNjEzZjg3IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4
ZWNfZmlsZS5jCj4gKysrIGIvYXJjaC9hcm02NC9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMK
PiBAQCAtNjgsNTQgKzY4LDMzIEBAIGludCBhcmNoX2NyYXNoX3BvcHVsYXRlX2NtZW0oc3RydWN0
IGNyYXNoX21lbSAqY21lbSkKPiAgICogdmFsaWQgbG9jYXRpb25zLCB0aGlzIGZ1bmN0aW9uIHdp
bGwgdW5kbyBjaGFuZ2VzIHRvIHRoZSBpbWFnZSBhbmQgcmV0dXJuIG5vbgo+ICAgKiB6ZXJvLgo+
ICAgKi8KPiAtaW50IGxvYWRfb3RoZXJfc2VnbWVudHMoc3RydWN0IGtpbWFnZSAqaW1hZ2UsCj4g
LQkJCXVuc2lnbmVkIGxvbmcga2VybmVsX2xvYWRfYWRkciwKPiAtCQkJdW5zaWduZWQgbG9uZyBr
ZXJuZWxfc2l6ZSwKPiAtCQkJY2hhciAqaW5pdHJkLCB1bnNpZ25lZCBsb25nIGluaXRyZF9sZW4s
Cj4gLQkJCWNoYXIgKmNtZGxpbmUpCj4gK2ludCBsb2FkX290aGVyX3NlZ21lbnRzKHN0cnVjdCBr
aW1hZ2UgKmltYWdlLCB1bnNpZ25lZCBsb25nIGtlcm5lbF9sb2FkX2FkZHIsCj4gKwkJCXVuc2ln
bmVkIGxvbmcga2VybmVsX3NpemUpCj4gIHsKPiAtCXN0cnVjdCBrZXhlY19idWYga2J1ZiA9IHt9
Owo+ICsJdW5zaWduZWQgbG9uZyBpbml0cmRfbG9hZF9hZGRyID0gMCwgb3JpZ19zZWdtZW50cyA9
IGltYWdlLT5ucl9zZWdtZW50czsKPiArCXN0cnVjdCBrZXhlY19idWYga2J1ZiA9IHsKPiArCQku
aW1hZ2UgPSBpbWFnZSwKPiArCQkvKiBub3QgYWxsb2NhdGUgYW55dGhpbmcgYmVsb3cgdGhlIGtl
cm5lbCAqLwo+ICsJCS5idWZfbWluID0ga2VybmVsX2xvYWRfYWRkciArIGtlcm5lbF9zaXplLAo+
ICsJCS5idWZfbWF4ID0gVUxPTkdfTUFYLAo+ICsJfTsKPiAgCXZvaWQgKmR0YiA9IE5VTEw7Cj4g
LQl1bnNpZ25lZCBsb25nIGluaXRyZF9sb2FkX2FkZHIgPSAwLCBkdGJfbGVuLAo+IC0JCSAgICAg
IG9yaWdfc2VnbWVudHMgPSBpbWFnZS0+bnJfc2VnbWVudHM7Cj4gIAlpbnQgcmV0ID0gMDsKPiAg
Cj4gLQlrYnVmLmltYWdlID0gaW1hZ2U7Cj4gLQkvKiBub3QgYWxsb2NhdGUgYW55dGhpbmcgYmVs
b3cgdGhlIGtlcm5lbCAqLwo+IC0Ja2J1Zi5idWZfbWluID0ga2VybmVsX2xvYWRfYWRkciArIGtl
cm5lbF9zaXplOwo+IC0KPiAgI2lmZGVmIENPTkZJR19DUkFTSF9EVU1QCj4gIAkvKiBsb2FkIGVs
ZiBjb3JlIGhlYWRlciAqLwo+IC0Jdm9pZCAqaGVhZGVyczsKPiAtCXVuc2lnbmVkIGxvbmcgaGVh
ZGVyc19zejsKPiAgCWlmIChpbWFnZS0+dHlwZSA9PSBLRVhFQ19UWVBFX0NSQVNIKSB7Cj4gLQkJ
cmV0ID0gY3Jhc2hfcHJlcGFyZV9oZWFkZXJzKHRydWUsICZoZWFkZXJzLCAmaGVhZGVyc19zeiwg
TlVMTCk7Cj4gLQkJaWYgKHJldCkgewo+IC0JCQlwcl9lcnIoIlByZXBhcmluZyBlbGYgY29yZSBo
ZWFkZXIgZmFpbGVkXG4iKTsKPiArCQlyZXQgPSBrZXhlY19wcmVwYXJlX2VsZl9jb3JlX2hlYWRl
cihpbWFnZSwgdHJ1ZSwgTlVMTCk7Cj4gKwkJaWYgKHJldCkKPiAgCQkJZ290byBvdXRfZXJyOwo+
IC0JCX0KPiAgCj4gLQkJa2J1Zi5idWZmZXIgPSBoZWFkZXJzOwo+IC0JCWtidWYuYnVmc3ogPSBo
ZWFkZXJzX3N6Owo+IC0JCWtidWYubWVtID0gS0VYRUNfQlVGX01FTV9VTktOT1dOOwo+IC0JCWti
dWYubWVtc3ogPSBoZWFkZXJzX3N6Owo+ICAJCWtidWYuYnVmX2FsaWduID0gU1pfNjRLOyAvKiBs
YXJnZXN0IHN1cHBvcnRlZCBwYWdlIHNpemUgKi8KPiAtCQlrYnVmLmJ1Zl9tYXggPSBVTE9OR19N
QVg7Cj4gIAkJa2J1Zi50b3BfZG93biA9IHRydWU7Cj4gKwkJa2J1Zi5tZW1zeiA9IGltYWdlLT5l
bGZfaGVhZGVyc19zejsKPiAgCj4gLQkJcmV0ID0ga2V4ZWNfYWRkX2J1ZmZlcigma2J1Zik7Cj4g
LQkJaWYgKHJldCkgewo+IC0JCQl2ZnJlZShoZWFkZXJzKTsKPiArCQlyZXQgPSBrZXhlY19hZGRf
ZWxmX2NvcmVfaGVhZGVyKGltYWdlLCAma2J1Zik7Cj4gKwkJaWYgKHJldCkKPiAgCQkJZ290byBv
dXRfZXJyOwo+IC0JCX0KPiAtCj4gLQkJdmZyZWUoaW1hZ2UtPmVsZl9oZWFkZXJzKTsKPiAtCQlp
bWFnZS0+ZWxmX2hlYWRlcnMgPSBoZWFkZXJzOwo+IC0JCWltYWdlLT5lbGZfbG9hZF9hZGRyID0g
a2J1Zi5tZW07Cj4gLQkJaW1hZ2UtPmVsZl9oZWFkZXJzX3N6ID0gaGVhZGVyc19zejsKPiAtCj4g
LQkJa2V4ZWNfZHByaW50aygiTG9hZGVkIGVsZiBjb3JlIGhlYWRlciBhdCAweCVseCBidWZzej0w
eCVseCBtZW1zej0weCVseFxuIiwKPiAtCQkJICAgICAgaW1hZ2UtPmVsZl9sb2FkX2FkZHIsIGti
dWYuYnVmc3osIGtidWYubWVtc3opOwo+ICAKPiAgCQlyZXQgPSBjcmFzaF9sb2FkX2RtX2NyeXB0
X2tleXMoaW1hZ2UpOwo+ICAJCWlmIChyZXQpCj4gQEAgLTEyNCw1NiArMTAzLDMyIEBAIGludCBs
b2FkX290aGVyX3NlZ21lbnRzKHN0cnVjdCBraW1hZ2UgKmltYWdlLAo+ICAjZW5kaWYKPiAgCj4g
IAkvKiBsb2FkIGluaXRyZCAqLwo+IC0JaWYgKGluaXRyZCkgewo+IC0JCWtidWYuYnVmZmVyID0g
aW5pdHJkOwo+IC0JCWtidWYuYnVmc3ogPSBpbml0cmRfbGVuOwo+IC0JCWtidWYubWVtID0gS0VY
RUNfQlVGX01FTV9VTktOT1dOOwo+IC0JCWtidWYubWVtc3ogPSBpbml0cmRfbGVuOwo+ICsJaWYg
KGltYWdlLT5pbml0cmRfYnVmKSB7Cj4gIAkJa2J1Zi5idWZfYWxpZ24gPSAwOwo+ICAJCS8qIHdp
dGhpbiAxR0ItYWxpZ25lZCB3aW5kb3cgb2YgdXAgdG8gMzJHQiBpbiBzaXplICovCj4gIAkJa2J1
Zi5idWZfbWF4ID0gcm91bmRfZG93bihrZXJuZWxfbG9hZF9hZGRyLCBTWl8xRykKPiAgCQkJCQkJ
KyAodW5zaWduZWQgbG9uZylTWl8xRyAqIDMyOwo+ICAJCWtidWYudG9wX2Rvd24gPSBmYWxzZTsK
PiAgCj4gLQkJcmV0ID0ga2V4ZWNfYWRkX2J1ZmZlcigma2J1Zik7Cj4gKwkJcmV0ID0ga2V4ZWNf
YWRkX2luaXRyZChpbWFnZSwgJmtidWYpOwo+ICAJCWlmIChyZXQpCj4gIAkJCWdvdG8gb3V0X2Vy
cjsKPiAgCQlpbml0cmRfbG9hZF9hZGRyID0ga2J1Zi5tZW07Cj4gLQo+IC0JCWtleGVjX2Rwcmlu
dGsoIkxvYWRlZCBpbml0cmQgYXQgMHglbHggYnVmc3o9MHglbHggbWVtc3o9MHglbHhcbiIsCj4g
LQkJCSAgICAgIGluaXRyZF9sb2FkX2FkZHIsIGtidWYuYnVmc3osIGtidWYubWVtc3opOwo+ICAJ
fQo+ICAKPiAgCS8qIGxvYWQgZHRiICovCj4gLQlkdGIgPSBvZl9rZXhlY19hbGxvY19hbmRfc2V0
dXBfZmR0KGltYWdlLCBpbml0cmRfbG9hZF9hZGRyLAo+IC0JCQkJCSAgIGluaXRyZF9sZW4sIGNt
ZGxpbmUsIDApOwo+IC0JaWYgKCFkdGIpIHsKPiAtCQlwcl9lcnIoIlByZXBhcmluZyBmb3IgbmV3
IGR0YiBmYWlsZWRcbiIpOwo+IC0JCXJldCA9IC1FSU5WQUw7Cj4gLQkJZ290byBvdXRfZXJyOwo+
IC0JfQo+IC0KPiAtCS8qIHRyaW0gaXQgKi8KPiAtCWZkdF9wYWNrKGR0Yik7Cj4gLQlkdGJfbGVu
ID0gZmR0X3RvdGFsc2l6ZShkdGIpOwo+IC0Ja2J1Zi5idWZmZXIgPSBkdGI7Cj4gLQlrYnVmLmJ1
ZnN6ID0gZHRiX2xlbjsKPiAtCWtidWYubWVtID0gS0VYRUNfQlVGX01FTV9VTktOT1dOOwo+IC0J
a2J1Zi5tZW1zeiA9IGR0Yl9sZW47Cj4gIAkvKiBub3QgYWNyb3NzIDJNQiBib3VuZGFyeSAqLwo+
ICAJa2J1Zi5idWZfYWxpZ24gPSBTWl8yTTsKPiAgCWtidWYuYnVmX21heCA9IFVMT05HX01BWDsK
PiAgCWtidWYudG9wX2Rvd24gPSB0cnVlOwo+ICAKPiAtCXJldCA9IGtleGVjX2FkZF9idWZmZXIo
JmtidWYpOwo+ICsJcmV0ID0gb2Zfa2V4ZWNfYWRkX2ZkdChpbWFnZSwgJmtidWYsIGluaXRyZF9s
b2FkX2FkZHIsCj4gKwkJCSAgICAgICBpbWFnZS0+Y21kbGluZV9idWYsICZkdGIpOwo+ICAJaWYg
KHJldCkKPiAgCQlnb3RvIG91dF9lcnI7Cj4gIAlpbWFnZS0+YXJjaC5kdGIgPSBkdGI7Cj4gIAlp
bWFnZS0+YXJjaC5kdGJfbWVtID0ga2J1Zi5tZW07Cj4gIAo+IC0Ja2V4ZWNfZHByaW50aygiTG9h
ZGVkIGR0YiBhdCAweCVseCBidWZzej0weCVseCBtZW1zej0weCVseFxuIiwKPiAtCQkgICAgICBr
YnVmLm1lbSwga2J1Zi5idWZzeiwga2J1Zi5tZW1zeik7Cj4gLQo+ICAJcmV0dXJuIDA7Cj4gIAo+
ICBvdXRfZXJyOgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
