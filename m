Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B107606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uDYzuyhZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=d/NPWX0s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OiOd2viHhgpOohHL5N9u4xOITPJSRwxmUVGVxDVAP2c=; b=uDYzuyhZqDCtJEY9jZiDXYoI15
	XWaP+p38sSoExqo5jPrkuAw5fAK9Wq4+FXkfU7eb4JLlTdRM8SpLBpAsTZ4vMRBKO5/Sa2CjDGKNV
	Knq+QzgAH7+I+1stCA7uMhFuHGGoAapfk8VP8xxNAAc71koEMP+AXG6ezkgZ2MhP4DiEDeq3tnVzm
	FaDbz2jOkKq/yG9uGjJo3f5cweIzZEAjeKHvg31I/mW2mWcAiX8BDe3HDazQ5UL/S4kthxHbvZm8C
	bk1t5RM8IFwKr+vBvp9TW1NDBHYV11E9UYhzw5tVGutdR8TzUnpkBUeCRibT0ZIaHQc+xoqguax84
	oNjDwdhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0fK-00000006WjL-22ns;
	Mon, 14 Dec 2026 07:40:10 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0fG-00000006WiZ-1GqZ;
	Mon, 14 Dec 2026 07:40:08 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=K7YmPqcHy5GXInC2346HsC6Fi3mOtY8rbczaPsLLr8Y=;
	b=d/NPWX0sx1e64lAA3g0TFdAiaTZf81B7OfcE/W0UUR1zittViVf+Uh0PmKEV+rj9qnHJe5nJt
	DJu9ZIZy/kpRqsXtT4cJME4uVBjEBcyXIZ8OoyKkJLZz03He8q6EMJpmRJLb+hYbq6AI1cCK2CH
	bEeSv3StZs0q4WIBJjyLUGw=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jnsVL1Qdsz1cyRG;
	Mon, 14 Dec 2026 15:38:18 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A3FC040563;
	Mon, 14 Dec 2026 15:39:55 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:39:53 +0800
Message-ID: <c032d860-c712-44e6-94fc-99915aa3f4ee@huawei.com>
Date: Mon, 14 Dec 2026 15:39:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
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
 <20261127100925.3019877-11-ruanjinjie@huawei.com>
 <179717188471.3624414.10906911884708599352.b4-review@b4>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <179717188471.3624414.10906911884708599352.b4-review@b4>
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234007_031894_494E77BA 
X-CRM114-Status: GOOD (  21.46  )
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
LAoKSGkgTWlrZSwKCj4gCj4+IFRoZSBmaWxlLWJhc2VkIGtleGVjIHN5c3RlbSBjYWxsIHBsYWNl
cyBzZWdtZW50cyB3aXRoIGtleGVjX2FkZF9idWZmZXIoKSwKPj4gd2hpY2ggdGFrZXMgdGhlbSBm
cm9tIENNQSB3aGVuIGtleGVjX2FsbG9jX2NvbnRpZygpIHN1Y2NlZWRzLCB0byBhdm9pZAo+PiBj
b3B5aW5nIHRoZSBwYXlsb2FkIGF0IGtleGVjIHRpbWUuCj4+Cj4+IFdoZW4gbG9hZF9vdGhlcl9z
ZWdtZW50cygpIGNhbm5vdCBwbGFjZSB0aGUgaW5pdHJkIG9yIHRoZSBEVEIsIHRoZQo+PiBzZWdt
ZW50cyBvZiB0aGUgYXR0ZW1wdCBhcmUgZHJvcHBlZCBidXQgdGhlaXIgQ01BIHBhZ2VzIGFyZSBs
ZWFrZWQuCj4+IFJlbGVhc2UgdGhlbSB3aXRoIGtleGVjX3JvbGxiYWNrX3NlZ21lbnRzKCkgaW4g
dGhlIHJldHJ5IGxvb3AgYW5kIGluIHRoZQo+PiBlcnJvciBwYXRoIG9mIGxvYWRfb3RoZXJfc2Vn
bWVudHMoKS4KPj4KPj4gVGhlIGxvb3AgbWFrZXMgcHJvZ3Jlc3MgYnkgYWR2YW5jaW5nIGJ1Zl9t
aW4gcGFzdCBhIHNlZ21lbnQgcGxhY2VkIGJ5IHRoZQo+PiB3YWxrLiAga2V4ZWNfYWxsb2NfY29u
dGlnKCkgaWdub3JlcyBidWZfbWluLCBzbyBvbmNlIHRoZSBwYWdlcyBvZiBhIENNQQo+PiBzZWdt
ZW50IGFyZSByZWxlYXNlZCwgdGhlIG5leHQgYXR0ZW1wdCBjYW4gZ2V0IHRoZSBzYW1lIHJlZ2lv
biBhZ2FpbiBhbmQKPj4gdGhlIHJldHJ5IG1ha2VzIG5vIHByb2dyZXNzLiAgRGlzYWJsZSBDTUEg
Zm9yIHRoZSByZXRyeS4KPj4KPj4gQSBDTUEgc2VnbWVudCBjYW4gYmUgYW55d2hlcmUgaW4gUkFN
LCBzbyBtb3ZpbmcgYnVmX21pbiB0byBpdHMgZW5kIGNhbgo+PiByYWlzZSB0aGUgd2FsaydzIGxv
d2VyIGJvdW5kIGNsb3NlIHRvIHRoZSB0b3Agb2YgbWVtb3J5IGFuZCBsZWF2ZSB0aGUKPj4gcmV0
cnkgd2l0aCB0b28gbGl0dGxlIHNwYWNlIGZvciB0aGUgaW5pdHJkIGFuZCBEVEIsIGZhaWxpbmcg
d2l0aAo+PiAtRUFERFJOT1RBVkFJTC4gIE9ubHkgYWR2YW5jZSBidWZfbWluIGZvciBzZWdtZW50
cyBmb3VuZCBieSB0aGUgd2Fsay4KPj4KPj4gVGVzdGVkIHdpdGggYSBub24tY3Jhc2gga2V4ZWNf
ZmlsZV9sb2FkKCkgb24gUUVNVSB2aXJ0LCAxIEdpQiBSQU0gYW5kCj4+IGNtYT02NE0sIHdoaWNo
IHBsYWNlcyBDTUEgYXQgdGhlIHRvcCBvZiBSQU0uCj4+Cj4+IEJlZm9yZSB0aGUgZml4Ogo+PiAJ
VGhlIHJldHJ5IGxlYWtzIHRoZSBDTUEgcGFnZXMgYW5kIGtleGVjX2ZpbGVfbG9hZCgpIHJldHVy
bnMKPj4gCS1FQUREUk5PVEFWQUlMIGV2ZW4gdGhvdWdoIFJBTSBiZWxvdyBDTUEgaXMgZnJlZS4K
Pj4KPj4gQWZ0ZXIgdGhlIGZpeDoKPj4gCVRoZSBrZXJuZWwgYW5kIGluaXRyZCBhcmUgcGxhY2Vk
IGJlbG93IENNQSBhbmQgdGhlIHNlY29uZAo+PiAJa2VybmVsIGJvb3RzLgo+Pgo+PiBGaXhlczog
MDdkMjQ5MDI5NzdlICgia2V4ZWM6IGVuYWJsZSBDTUEgYmFzZWQgY29udGlndW91cyBhbGxvY2F0
aW9uIikKPj4gQ2M6IENhdGFsaW4gTWFyaW5hcyA8Y2F0YWxpbi5tYXJpbmFzQGFybS5jb20+Cj4+
IENjOiBXaWxsIERlYWNvbiA8d2lsbEBrZXJuZWwub3JnPgo+PiBDYzogQnJlbm8gTGVpdGFvIDxs
ZWl0YW9AZGViaWFuLm9yZz4KPj4gQ2M6IFByYXR5dXNoIFlhZGF2IDxwcmF0eXVzaEBrZXJuZWwu
b3JnPgo+PiBDYzogQW5kcmV3IE1vcnRvbiA8YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZz4KPj4g
Q2M6IFllb3JldW0gWXVuIDx5ZW9yZXVtLnl1bkBhcm0uY29tPgo+PiBDYzogQmFvcXVhbiBIZSA8
YmhlQHJlZGhhdC5jb20+Cj4+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4+IFNpZ25lZC1v
ZmYtYnk6IEppbmppZSBSdWFuIDxydWFuamluamllQGh1YXdlaS5jb20+Cj4+IC0tLQo+PiAgYXJj
aC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYyAgICAgICAgfCAxMiArKysrKysrKy0tLS0KPj4g
IGFyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jIHwgIDIgKy0KPj4gIDIgZmls
ZXMgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQo+Pgo+PiBkaWZmIC0t
Z2l0IGEvYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYyBiL2FyY2gvYXJtNjQva2VybmVs
L2tleGVjX2ltYWdlLmMKPj4gaW5kZXggYTJhN2MyODNiMzMxOC4uMWNiYjNjNzNjNmU5NSAxMDA2
NDQKPj4gLS0tIGEvYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYwo+PiArKysgYi9hcmNo
L2FybTY0L2tlcm5lbC9rZXhlY19pbWFnZS5jCj4+IEBAIC0xMDksMTEgKzEwOSwxNSBAQCBzdGF0
aWMgdm9pZCAqaW1hZ2VfbG9hZChzdHJ1Y3Qga2ltYWdlICppbWFnZSwKPj4gIAkJCWJyZWFrOwo+
PiAgCj4+ICAJCS8qCj4+IC0JCSAqIFdlIGNvdWxkbid0IGZpbmQgc3BhY2UgZm9yIHRoZSBvdGhl
ciBzZWdtZW50czsgZXJhc2UgdGhlCj4+IC0JCSAqIGtlcm5lbCBzZWdtZW50IGFuZCB0cnkgdGhl
IG5leHQgYXZhaWxhYmxlIGhvbGUuCj4+ICsJCSAqIGtleGVjX2FsbG9jX2NvbnRpZygpIGlnbm9y
ZXMgYnVmX21pbiBhbmQgYWx3YXlzIHJldHVybnMKPj4gKwkJICogQ01BIG1lbW9yeSwgc28gZGlz
YWJsZSBpdCBhbmQga2VlcCBidWZfbWluLgo+PiAgCQkgKi8KPiAKPiAiYWx3YXlzIHJldHVybnMg
Q01BIG1lbW9yeSIgaXMgbm90IHF1aXRlIHJpZ2h0LCBrZXhlY19hbGxvY19jb250aWcoKSBjYW4K
PiBmYWlsIGFuZCB3ZSBmYWxsIGJhY2sgdG8gdGhlIHdhbGsuIFRoZSBwb2ludCBpcyB0aGF0IGl0
IGlnbm9yZXMgYnVmX21pbgoKWW91IGFyZSBhYnNvbHV0ZWx5IHJpZ2h0OyB0aGUgY3VycmVudCBj
b21tZW50IGlzIGluYWNjdXJhdGUgYW5kIG5lZWRzIHRvCmJlIGNvcnJlY3RlZC4KCj4gYW5kIGJ1
Zl9tYXgsIHNvIGFkdmFuY2luZyBidWZfbWluIHBhc3QgYSBDTUEgc2VnbWVudCBkb2VzIG5vdCBw
cmV2ZW50Cj4gZ2V0dGluZyB0aGUgc2FtZSBwYWdlcyBhZ2Fpbi4KPiAKPj4gLQkJaW1hZ2UtPm5y
X3NlZ21lbnRzIC09IDE7Cj4+IC0JCWtidWYuYnVmX21pbiA9IGtlcm5lbF9zZWdtZW50LT5tZW0g
KyBrZXJuZWxfc2VnbWVudC0+bWVtc3o7Cj4+ICsJCWlmIChpbWFnZS0+c2VnbWVudF9jbWFba2Vy
bmVsX3NlZ21lbnRfbnVtYmVyXSkKPj4gKwkJCWltYWdlLT5ub19jbWEgPSB0cnVlOwo+IAo+IGlt
YWdlLT5ub19jbWEgaXMgc2V0IGZyb20gS0VYRUNfRklMRV9OT19DTUEsIGFuZCBoZXJlIGl0IGJl
Y29tZXMKCkluZGVlZCBpdCBpcy4KCj4gaW50ZXJuYWwgc3RhdGUgdGhhdCBkaXNhYmxlcyBDTUEg
Zm9yIHRoZSByZXN0IG9mIHRoaXMgbG9hZCwgaW5jbHVkaW5nCj4gdGhlIGluaXRyZCBhbmQgRFRC
IG9uIHRoZSBuZXh0IGF0dGVtcHQuIFRoYXQncyBmaW5lLCBidXQgcGxlYXNlIHNheSBzbwoKWWVz
LCB5b3UgYXJlIHJpZ2h0IQoKPiBpbiB0aGUgY29tbWVudCBzbyBub2JvZHkgbWlzdGFrZXMgaXQg
Zm9yIGEgdXNlci1vbmx5IGZsYWcgbGF0ZXIuCgpGaW5lIHRvIGV4cGFpbiBpdC4KClRoYW5rcywK
SmluamllCgo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
