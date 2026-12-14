Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CA8606A331
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 08:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ktNweRxj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Izxq/zP+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=suxeuK540Fv9VZ9njynAgndz1/t1JM6fwQiROfsiOuY=; b=ktNweRxjOYEkwJtpqUjI4wI5Fd
	Ug4VbwzjxuMspbRwPiTv2+cOo1mQ3xGhnxQRn5t6Zn0BvGYEV88jVYO3hjjtvLiikoFo4YCYv9Q6C
	EVMo8rGSyEaFr56HTVptIGZI5hnJoQ4up/diIIngxx8coxcYL750PMv1UW/vXcmU2Cgo06zfoYHgc
	AACNdDJHbRTisUCqeQdj6DewBrb7wnwGHgzAMJnlBtlcAEBI+NUqLiaHZhRD7qJo1bak/5EjBzGbE
	bfLXT9o4EkfqkZAn7ZJcviagUwmlIiG2HOwtae1YAlW5Lvv2K9l/ItNcWlGbGf0S9gXZmQ/fOHvog
	+Evn6YKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0yT-00000006b64-33TE;
	Mon, 14 Dec 2026 07:59:57 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0yP-00000006b2t-0yxD;
	Mon, 14 Dec 2026 07:59:54 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=yOf7L9Uk/Pl6boLtOWYN6FhkhwlNkcw1Kk5Dw2v5ymM=;
	b=Izxq/zP+daE/5MMTdX41AJTMuay1miAXAUZuy8+6tU674bK+hV+A6pUR7ekz6AT1TXOertuDl
	3oOkLHPSdAdEOAgoLsIqm1CECP/uz477YCxXN+PQFX06/sjULpP+VEY3KWBAZxqecb8PRfdlrmL
	JTr5KSfZb3ANAW2+L9w3CQw=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnsx863Hszcb3l;
	Mon, 14 Dec 2026 15:58:04 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 420AB4056E;
	Mon, 14 Dec 2026 15:59:45 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:59:43 +0800
Message-ID: <fe92984e-7e4b-4a70-aeb9-231d7120eb46@huawei.com>
Date: Mon, 14 Dec 2026 15:59:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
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
 <20261127100925.3019877-11-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-11-ruanjinjie@huawei.com>
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235953_598603_6E84CFC0 
X-CRM114-Status: GOOD (  21.59  )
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

SGkgQ2F0YWxpbiwgQnJlbm8sCgpEbyB5b3UgYWdyZWUgd2l0aCB0aGlzIGZpeCBtZXRob2Q/IEFu
eSBuZXcgc3VnZ2VzdGlvbnMgYW5kIGlkZWE/CgpUaGFua3MsCkppbmppZQoK5ZyoIDIwMjYvMTEv
MjcgMTg6MDksIEppbmppZSBSdWFuIOWGmemBkzoKPiBUaGUgZmlsZS1iYXNlZCBrZXhlYyBzeXN0
ZW0gY2FsbCBwbGFjZXMgc2VnbWVudHMgd2l0aCBrZXhlY19hZGRfYnVmZmVyKCksCj4gd2hpY2gg
dGFrZXMgdGhlbSBmcm9tIENNQSB3aGVuIGtleGVjX2FsbG9jX2NvbnRpZygpIHN1Y2NlZWRzLCB0
byBhdm9pZAo+IGNvcHlpbmcgdGhlIHBheWxvYWQgYXQga2V4ZWMgdGltZS4KPiAKPiBXaGVuIGxv
YWRfb3RoZXJfc2VnbWVudHMoKSBjYW5ub3QgcGxhY2UgdGhlIGluaXRyZCBvciB0aGUgRFRCLCB0
aGUKPiBzZWdtZW50cyBvZiB0aGUgYXR0ZW1wdCBhcmUgZHJvcHBlZCBidXQgdGhlaXIgQ01BIHBh
Z2VzIGFyZSBsZWFrZWQuCj4gUmVsZWFzZSB0aGVtIHdpdGgga2V4ZWNfcm9sbGJhY2tfc2VnbWVu
dHMoKSBpbiB0aGUgcmV0cnkgbG9vcCBhbmQgaW4gdGhlCj4gZXJyb3IgcGF0aCBvZiBsb2FkX290
aGVyX3NlZ21lbnRzKCkuCj4gCj4gVGhlIGxvb3AgbWFrZXMgcHJvZ3Jlc3MgYnkgYWR2YW5jaW5n
IGJ1Zl9taW4gcGFzdCBhIHNlZ21lbnQgcGxhY2VkIGJ5IHRoZQo+IHdhbGsuICBrZXhlY19hbGxv
Y19jb250aWcoKSBpZ25vcmVzIGJ1Zl9taW4sIHNvIG9uY2UgdGhlIHBhZ2VzIG9mIGEgQ01BCj4g
c2VnbWVudCBhcmUgcmVsZWFzZWQsIHRoZSBuZXh0IGF0dGVtcHQgY2FuIGdldCB0aGUgc2FtZSBy
ZWdpb24gYWdhaW4gYW5kCj4gdGhlIHJldHJ5IG1ha2VzIG5vIHByb2dyZXNzLiAgRGlzYWJsZSBD
TUEgZm9yIHRoZSByZXRyeS4KPiAKPiBBIENNQSBzZWdtZW50IGNhbiBiZSBhbnl3aGVyZSBpbiBS
QU0sIHNvIG1vdmluZyBidWZfbWluIHRvIGl0cyBlbmQgY2FuCj4gcmFpc2UgdGhlIHdhbGsncyBs
b3dlciBib3VuZCBjbG9zZSB0byB0aGUgdG9wIG9mIG1lbW9yeSBhbmQgbGVhdmUgdGhlCj4gcmV0
cnkgd2l0aCB0b28gbGl0dGxlIHNwYWNlIGZvciB0aGUgaW5pdHJkIGFuZCBEVEIsIGZhaWxpbmcg
d2l0aAo+IC1FQUREUk5PVEFWQUlMLiAgT25seSBhZHZhbmNlIGJ1Zl9taW4gZm9yIHNlZ21lbnRz
IGZvdW5kIGJ5IHRoZSB3YWxrLgo+IAo+IFRlc3RlZCB3aXRoIGEgbm9uLWNyYXNoIGtleGVjX2Zp
bGVfbG9hZCgpIG9uIFFFTVUgdmlydCwgMSBHaUIgUkFNIGFuZAo+IGNtYT02NE0sIHdoaWNoIHBs
YWNlcyBDTUEgYXQgdGhlIHRvcCBvZiBSQU0uCj4gCj4gQmVmb3JlIHRoZSBmaXg6Cj4gCVRoZSBy
ZXRyeSBsZWFrcyB0aGUgQ01BIHBhZ2VzIGFuZCBrZXhlY19maWxlX2xvYWQoKSByZXR1cm5zCj4g
CS1FQUREUk5PVEFWQUlMIGV2ZW4gdGhvdWdoIFJBTSBiZWxvdyBDTUEgaXMgZnJlZS4KPiAKPiBB
ZnRlciB0aGUgZml4Ogo+IAlUaGUga2VybmVsIGFuZCBpbml0cmQgYXJlIHBsYWNlZCBiZWxvdyBD
TUEgYW5kIHRoZSBzZWNvbmQKPiAJa2VybmVsIGJvb3RzLgo+IAo+IEZpeGVzOiAwN2QyNDkwMjk3
N2UgKCJrZXhlYzogZW5hYmxlIENNQSBiYXNlZCBjb250aWd1b3VzIGFsbG9jYXRpb24iKQo+IENj
OiBDYXRhbGluIE1hcmluYXMgPGNhdGFsaW4ubWFyaW5hc0Bhcm0uY29tPgo+IENjOiBXaWxsIERl
YWNvbiA8d2lsbEBrZXJuZWwub3JnPgo+IENjOiBCcmVubyBMZWl0YW8gPGxlaXRhb0BkZWJpYW4u
b3JnPgo+IENjOiBQcmF0eXVzaCBZYWRhdiA8cHJhdHl1c2hAa2VybmVsLm9yZz4KPiBDYzogQW5k
cmV3IE1vcnRvbiA8YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZz4KPiBDYzogWWVvcmV1bSBZdW4g
PHllb3JldW0ueXVuQGFybS5jb20+Cj4gQ2M6IEJhb3F1YW4gSGUgPGJoZUByZWRoYXQuY29tPgo+
IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogSmluamllIFJ1YW4g
PHJ1YW5qaW5qaWVAaHVhd2VpLmNvbT4KPiAtLS0KPiAgYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNf
aW1hZ2UuYyAgICAgICAgfCAxMiArKysrKysrKy0tLS0KPiAgYXJjaC9hcm02NC9rZXJuZWwvbWFj
aGluZV9rZXhlY19maWxlLmMgfCAgMiArLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDkgaW5zZXJ0aW9u
cygrKSwgNSBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9rZXJuZWwv
a2V4ZWNfaW1hZ2UuYyBiL2FyY2gvYXJtNjQva2VybmVsL2tleGVjX2ltYWdlLmMKPiBpbmRleCBh
MmE3YzI4M2IzMzEuLjFjYmIzYzczYzZlOSAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2tlcm5l
bC9rZXhlY19pbWFnZS5jCj4gKysrIGIvYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYwo+
IEBAIC0xMDksMTEgKzEwOSwxNSBAQCBzdGF0aWMgdm9pZCAqaW1hZ2VfbG9hZChzdHJ1Y3Qga2lt
YWdlICppbWFnZSwKPiAgCQkJYnJlYWs7Cj4gIAo+ICAJCS8qCj4gLQkJICogV2UgY291bGRuJ3Qg
ZmluZCBzcGFjZSBmb3IgdGhlIG90aGVyIHNlZ21lbnRzOyBlcmFzZSB0aGUKPiAtCQkgKiBrZXJu
ZWwgc2VnbWVudCBhbmQgdHJ5IHRoZSBuZXh0IGF2YWlsYWJsZSBob2xlLgo+ICsJCSAqIGtleGVj
X2FsbG9jX2NvbnRpZygpIGlnbm9yZXMgYnVmX21pbiBhbmQgYWx3YXlzIHJldHVybnMKPiArCQkg
KiBDTUEgbWVtb3J5LCBzbyBkaXNhYmxlIGl0IGFuZCBrZWVwIGJ1Zl9taW4uCj4gIAkJICovCj4g
LQkJaW1hZ2UtPm5yX3NlZ21lbnRzIC09IDE7Cj4gLQkJa2J1Zi5idWZfbWluID0ga2VybmVsX3Nl
Z21lbnQtPm1lbSArIGtlcm5lbF9zZWdtZW50LT5tZW1zejsKPiArCQlpZiAoaW1hZ2UtPnNlZ21l
bnRfY21hW2tlcm5lbF9zZWdtZW50X251bWJlcl0pCj4gKwkJCWltYWdlLT5ub19jbWEgPSB0cnVl
Owo+ICsJCWVsc2UKPiArCQkJa2J1Zi5idWZfbWluID0ga2VybmVsX3NlZ21lbnQtPm1lbSArIGtl
cm5lbF9zZWdtZW50LT5tZW1zejsKPiArCj4gKwkJa2V4ZWNfcm9sbGJhY2tfc2VnbWVudHMoaW1h
Z2UsIGtlcm5lbF9zZWdtZW50X251bWJlcik7Cj4gIAkJa2J1Zi5tZW0gPSBLRVhFQ19CVUZfTUVN
X1VOS05PV047Cj4gIAl9Cj4gIAo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2tlcm5lbC9tYWNo
aW5lX2tleGVjX2ZpbGUuYyBiL2FyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5j
Cj4gaW5kZXggZGZmMmNkNjEzZjg3Li4xNjlkOTkxNDg4ZmYgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9h
cm02NC9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPiArKysgYi9hcmNoL2FybTY0L2tlcm5l
bC9tYWNoaW5lX2tleGVjX2ZpbGUuYwo+IEBAIC0xMzIsNyArMTMyLDcgQEAgaW50IGxvYWRfb3Ro
ZXJfc2VnbWVudHMoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIHVuc2lnbmVkIGxvbmcga2VybmVsX2xv
YWRfYWRkciwKPiAgCXJldHVybiAwOwo+ICAKPiAgb3V0X2VycjoKPiAtCWltYWdlLT5ucl9zZWdt
ZW50cyA9IG9yaWdfc2VnbWVudHM7Cj4gKwlrZXhlY19yb2xsYmFja19zZWdtZW50cyhpbWFnZSwg
b3JpZ19zZWdtZW50cyk7Cj4gIAlrdmZyZWUoZHRiKTsKPiAgCXJldHVybiByZXQ7Cj4gIH0KCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNj
diBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
