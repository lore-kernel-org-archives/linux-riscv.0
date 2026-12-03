Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579B9606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 11:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WS1XwOyS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HE7QheJO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HnGA/zGYgbTLE/kbCXeRUGWuzwQAbwUZUeqsVsYoSoU=; b=WS1XwOySPzxSlM/woAtSXBuphZ
	WFtDQNF8pQR8Huf08zbXna1CSPH5VfwpT+M7VKl2Iq7qLuWfAiD61pUKgiqHCDPA3lYgfD/+HFSPi
	KrjK63mtIXV7rKYrVtjDoYW/RmJDVV0wfOY/sGleEQ64TRhYOXgbh/A90kpYm5LA4jZTyx0ttX6L/
	3Dq5z6D9fqIO7OS/ukxjgkCukeFkcQVwO62kT/Hz7GIDMfiaZpIem//bRvS4ynlVEkFalESr22oby
	pz/2fUv44gBKHTyB78bsNhKgEfkL6ArFDpVTgR63OZ4zp1lH7qHdguN1q1JPKOUQc4i2FEaCq11SZ
	61ZHoLMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4kH-0000000ELsB-0Nxm;
	Thu, 03 Dec 2026 11:13:01 +0000
Received: from canpmsgout07.his.huawei.com ([113.46.200.222])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4kC-0000000ELrA-0Rjn;
	Thu, 03 Dec 2026 11:12:59 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=lyEx3TLpWYOmNpSppAlzN5BziGk+7lfIVU0w+EFWPjE=;
	b=HE7QheJOUfQqFFrqnvYarzOxY7Wy9h/cxpVby7VNUnST1qbESKAPud+7Tdkdl4jmSqaFRQVpL
	1gBcR6yIGydjAspP4lxcb23hzNMS6yK766Pqh7VXw67CX9NozswoB7tLRhwLC/cAqxiwwOj0fxF
	3W8dR3hyji6t3ZLmB2g1RHg=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jgBmH5R8mzLlY4;
	Thu,  3 Dec 2026 19:12:15 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A2F3940563;
	Thu,  3 Dec 2026 19:12:44 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 19:12:42 +0800
Message-ID: <0f6c7c68-ef84-4e7f-90f7-e267d8d34756@huawei.com>
Date: Thu, 3 Dec 2026 19:12:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
To: Wandun Chen <chenwandun1@gmail.com>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<ben@cressey.dev>, <leitao@debian.org>, <mpilaniy@redhat.com>,
	<yeoreum.yun@arm.com>, <coiby.xu@gmail.com>, <Yeking@red54.com>,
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
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
 <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <6qertvtuc6g7lx2f2r4pmvivbhw6m3orwlg5m6k3kr3kshzaqy@w33lihepgyhd>
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_031256_993958_340ECEF2 
X-CRM114-Status: GOOD (  26.85  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkhpIFdhbmR1biwKCuWcqCAyMDI2LzEyLzMgMTc6NDgsIFdhbmR1biBDaGVuIOWGmemBkzoKPiBP
biBGcmksIE5vdiAyNywgMjAyNiBhdCAwNjowOToxNlBNICswODAwLCBKaW5qaWUgUnVhbiB3cm90
ZToKPj4gYXJtNjQsIExvb25nQXJjaCBhbmQgUklTQy1WIGxvYWQgdGhlIGtkdW1wIGtlcm5lbCdz
IGVsZiBjb3JlIGhlYWRlciBhbmQKPj4gaW5pdHJkIGJ5IGhhbmQsIGFuZCBhcm02NCBhbmQgUklT
Qy1WIGFsc28gYnVpbGQgdGhlIGRldmljZSB0cmVlIGZvciB0aGUKPj4ga2V4ZWMga2VybmVsIGFu
ZCBwbGFjZSBpdCBhcyBhIHNlZ21lbnQuICBBZGQgaGVscGVycyBmb3IgdGhlbSBzbyB0aGF0Cj4+
IGV2ZXJ5IGFyY2hpdGVjdHVyZSBrZWVwcyBpdHMgb3duIHBsYWNlbWVudCBwb2xpY3ksIHdoaWNo
IHRoZSBjYWxsZXIKPj4gcHV0cyBpbnRvIHRoZSBrZXhlY19idWY6Cj4+Cj4+IC0ga2V4ZWNfcHJl
cGFyZV9lbGZfY29yZV9oZWFkZXIoKSBidWlsZHMgdGhlIGhlYWRlciBvbmNlIHBlciBpbWFnZSBh
bmQKPj4gICByZXR1cm5zIHRoZSBudW1iZXIgb2YgbWVtb3J5IHJhbmdlcywgd2hpY2ggeDg2IG5l
ZWRzIHRvIHNpemUgaXRzCj4+ICAgY3Jhc2ggaG90cGx1ZyByZXNlcnZhdGlvbi4KPj4KPj4gLSBr
ZXhlY19hZGRfZWxmX2NvcmVfaGVhZGVyKCkgcGxhY2VzIHRoZSBwcmVwYXJlZCBoZWFkZXIgYXMg
YSBzZWdtZW50Lgo+PiAgIFRoZSBjYWxsZXIgcHJvdmlkZXMgdGhlIGtleGVjX2J1ZiB3aXRoIGl0
cyBwbGFjZW1lbnQgcG9saWN5IGFuZCB0aGUKPj4gICBzaXplIHRvIHJlc2VydmU6IHg4NiBhbmQg
cG93ZXJwYyBwdXQgdGhlaXIgY3Jhc2ggaG90cGx1ZyByZXNlcnZhdGlvbgo+PiAgIHRoZXJlLCB0
aGUgb3RoZXIgYXJjaGl0ZWN0dXJlcyB0aGUgaGVhZGVyIHNpemUuCj4+Cj4+IC0ga2V4ZWNfYWRk
X2luaXRyZCgpIHBsYWNlcyB0aGUgaW5pdHJkIGZyb20gdGhlIGltYWdlLgo+Pgo+PiAtIG9mX2tl
eGVjX2FkZF9mZHQoKSBidWlsZHMgdGhlIGRldmljZSB0cmVlIGZvciB0aGUga2V4ZWMga2VybmVs
LCBwYWNrcwo+PiAgIGl0IGFuZCBwbGFjZXMgaXQuCj4+Cj4+IENjOiBBbmRyZXcgTW9ydG9uIDxh
a3BtQGxpbnV4LWZvdW5kYXRpb24ub3JnPgo+PiBDYzogQmFvcXVhbiBIZSA8YmFvcXVhbi5oZUBs
aW51eC5kZXY+Cj4+IENjOiBNaWtlIFJhcG9wb3J0IDxycHB0QGtlcm5lbC5vcmc+Cj4+IFN1Z2dl
c3RlZC1ieTogTWlrZSBSYXBvcG9ydCA8cnBwdEBrZXJuZWwub3JnPgo+PiBTaWduZWQtb2ZmLWJ5
OiBKaW5qaWUgUnVhbiA8cnVhbmppbmppZUBodWF3ZWkuY29tPgo+PiAtLS0KPj4gIGRyaXZlcnMv
b2Yva2V4ZWMuYyAgICB8IDM1ICsrKysrKysrKysrKysrKysrKysrKysrKysKPj4gIGluY2x1ZGUv
bGludXgva2V4ZWMuaCB8ICA2ICsrKysrCj4+ICBpbmNsdWRlL2xpbnV4L29mLmggICAgfCAgNCAr
KysKPj4gIGtlcm5lbC9rZXhlY19maWxlLmMgICB8IDYwICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysKPj4gIDQgZmlsZXMgY2hhbmdlZCwgMTA1IGluc2VydGlvbnMo
KykKPj4KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvb2Yva2V4ZWMuYyBiL2RyaXZlcnMvb2Yva2V4
ZWMuYwo+PiBpbmRleCBiYjRlMGQ5YmZkMzguLmE2ZjA3YzMzZmM0MCAxMDA2NDQKPj4gLS0tIGEv
ZHJpdmVycy9vZi9rZXhlYy5jCj4+ICsrKyBiL2RyaXZlcnMvb2Yva2V4ZWMuYwo+PiBAQCAtNTMz
LDMgKzUzMywzOCBAQCB2b2lkICpvZl9rZXhlY19hbGxvY19hbmRfc2V0dXBfZmR0KGNvbnN0IHN0
cnVjdCBraW1hZ2UgKmltYWdlLAo+PiAgCj4+ICAJcmV0dXJuIGZkdDsKPj4gIH0KPj4gKwo+PiAr
aW50IG9mX2tleGVjX2FkZF9mZHQoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIHN0cnVjdCBrZXhlY19i
dWYgKmtidWYsCj4+ICsJCSAgICAgdW5zaWduZWQgbG9uZyBpbml0cmRfbG9hZF9hZGRyLCBjb25z
dCBjaGFyICpjbWRsaW5lLAo+PiArCQkgICAgIHZvaWQgKipmZHQpCj4+ICt7Cj4+ICsJdm9pZCAq
bmV3X2ZkdDsKPj4gKwlpbnQgcmV0Owo+PiArCj4+ICsJbmV3X2ZkdCA9IG9mX2tleGVjX2FsbG9j
X2FuZF9zZXR1cF9mZHQoaW1hZ2UsIGluaXRyZF9sb2FkX2FkZHIsCj4+ICsJCQkJCSAgICAgICBp
bWFnZS0+aW5pdHJkX2J1Zl9sZW4sCj4+ICsJCQkJCSAgICAgICBjbWRsaW5lLCAwKTsKPj4gKwlp
ZiAoIW5ld19mZHQpIHsKPj4gKwkJcHJfZXJyKCJQcmVwYXJpbmcgZm9yIG5ldyBkdGIgZmFpbGVk
XG4iKTsKPj4gKwkJcmV0dXJuIC1FSU5WQUw7Cj4+ICsJfQo+PiArCj4+ICsJZmR0X3BhY2sobmV3
X2ZkdCk7Cj4+ICsKPj4gKwlrYnVmLT5idWZmZXIgPSBuZXdfZmR0Owo+PiArCWtidWYtPmJ1ZnN6
ID0ga2J1Zi0+bWVtc3ogPSBmZHRfdG90YWxzaXplKG5ld19mZHQpOwo+PiArCWtidWYtPm1lbSA9
IEtFWEVDX0JVRl9NRU1fVU5LTk9XTjsKPj4gKwo+PiArCXJldCA9IGtleGVjX2FkZF9idWZmZXIo
a2J1Zik7Cj4+ICsJaWYgKHJldCkgewo+PiArCQlrdmZyZWUobmV3X2ZkdCk7Cj4+ICsJCXJldHVy
biByZXQ7Cj4+ICsJfQo+PiArCj4+ICsJKmZkdCA9IG5ld19mZHQ7Cj4+ICsKPj4gKwlrZXhlY19k
cHJpbnRrKCJMb2FkZWQgZHRiIGF0IDB4JWx4IGJ1ZnN6PTB4JWx4IG1lbXN6PTB4JWx4XG4iLAo+
PiArCQkgICAgICBrYnVmLT5tZW0sIGtidWYtPmJ1ZnN6LCBrYnVmLT5tZW1zeik7Cj4+ICsKPj4g
KwlyZXR1cm4gMDsKPj4gK30KPj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvbGludXgva2V4ZWMuaCBi
L2luY2x1ZGUvbGludXgva2V4ZWMuaAo+PiBpbmRleCBiYWMxMWU5NDBlNzQuLjQ5MTA0NmE5MGZm
YSAxMDA2NDQKPj4gLS0tIGEvaW5jbHVkZS9saW51eC9rZXhlYy5oCj4+ICsrKyBiL2luY2x1ZGUv
bGludXgva2V4ZWMuaAo+PiBAQCAtMjU4LDYgKzI1OCwxMiBAQCBpbnQga2V4ZWNfa2VybmVsX3Zl
cmlmeV9wZV9zaWcoY29uc3QgY2hhciAqa2VybmVsLCB1bnNpZ25lZCBsb25nIGtlcm5lbF9sZW4p
Owo+PiAgCj4+ICBleHRlcm4gaW50IGtleGVjX2FkZF9idWZmZXIoc3RydWN0IGtleGVjX2J1ZiAq
a2J1Zik7Cj4+ICBpbnQga2V4ZWNfbG9jYXRlX21lbV9ob2xlKHN0cnVjdCBrZXhlY19idWYgKmti
dWYpOwo+PiAraW50IGtleGVjX2FkZF9pbml0cmQoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIHN0cnVj
dCBrZXhlY19idWYgKmtidWYpOwo+PiArI2lmZGVmIENPTkZJR19DUkFTSF9EVU1QCj4+ICtpbnQg
a2V4ZWNfcHJlcGFyZV9lbGZfY29yZV9oZWFkZXIoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIGJvb2wg
bmVlZF9rZXJuZWxfbWFwLAo+PiArCQkJCSAgdW5zaWduZWQgbG9uZyAqbnJfcmFuZ2VzKTsKPj4g
K2ludCBrZXhlY19hZGRfZWxmX2NvcmVfaGVhZGVyKHN0cnVjdCBraW1hZ2UgKmltYWdlLCBzdHJ1
Y3Qga2V4ZWNfYnVmICprYnVmKTsKPj4gKyNlbmRpZgo+PiAgCj4+ICAjaWZuZGVmIGFyY2hfa2V4
ZWNfYXBwbHlfcmVsb2NhdGlvbnNfYWRkCj4+ICAvKgo+PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9s
aW51eC9vZi5oIGIvaW5jbHVkZS9saW51eC9vZi5oCj4+IGluZGV4IDQ0ZDgzMTMzYTY1YS4uNTkz
NDA5N2U3YTIxIDEwMDY0NAo+PiAtLS0gYS9pbmNsdWRlL2xpbnV4L29mLmgKPj4gKysrIGIvaW5j
bHVkZS9saW51eC9vZi5oCj4+IEBAIC00ODAsMTAgKzQ4MCwxNCBAQCBpbnQgb2ZfbWFwX21zaV9p
ZChjb25zdCBzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wLCB1MzIgaWQsCj4+ICBwaHlzX2FkZHJfdCBv
Zl9kbWFfZ2V0X21heF9jcHVfYWRkcmVzcyhzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wKTsKPj4gIAo+
PiAgc3RydWN0IGtpbWFnZTsKPj4gK3N0cnVjdCBrZXhlY19idWY7Cj4+ICB2b2lkICpvZl9rZXhl
Y19hbGxvY19hbmRfc2V0dXBfZmR0KGNvbnN0IHN0cnVjdCBraW1hZ2UgKmltYWdlLAo+PiAgCQkJ
CSAgIHVuc2lnbmVkIGxvbmcgaW5pdHJkX2xvYWRfYWRkciwKPj4gIAkJCQkgICB1bnNpZ25lZCBs
b25nIGluaXRyZF9sZW4sCj4+ICAJCQkJICAgY29uc3QgY2hhciAqY21kbGluZSwgc2l6ZV90IGV4
dHJhX2ZkdF9zaXplKTsKPj4gK2ludCBvZl9rZXhlY19hZGRfZmR0KHN0cnVjdCBraW1hZ2UgKmlt
YWdlLCBzdHJ1Y3Qga2V4ZWNfYnVmICprYnVmLAo+PiArCQkgICAgIHVuc2lnbmVkIGxvbmcgaW5p
dHJkX2xvYWRfYWRkciwgY29uc3QgY2hhciAqY21kbGluZSwKPj4gKwkJICAgICB2b2lkICoqZmR0
KTsKPj4gICNlbHNlIC8qIENPTkZJR19PRiAqLwo+PiAgCj4+ICBzdGF0aWMgaW5saW5lIHZvaWQg
b2ZfY29yZV9pbml0KHZvaWQpCj4+IGRpZmYgLS1naXQgYS9rZXJuZWwva2V4ZWNfZmlsZS5jIGIv
a2VybmVsL2tleGVjX2ZpbGUuYwo+PiBpbmRleCAxZjEyOGM2ZTZmYTMuLjY2ZjM4OTM0NmMyYiAx
MDA2NDQKPj4gLS0tIGEva2VybmVsL2tleGVjX2ZpbGUuYwo+PiArKysgYi9rZXJuZWwva2V4ZWNf
ZmlsZS5jCj4+IEBAIC0xMDksNiArMTA5LDY2IEBAIHN0YXRpYyB2b2lkIGtleGVjX2ZyZWVfZWxm
X2hlYWRlcnMoc3RydWN0IGtpbWFnZSAqaW1hZ2UpCj4+ICAJaW1hZ2UtPmVsZl9oZWFkZXJzX3N6
ID0gMDsKPj4gIH0KPj4gIAo+PiArI2lmZGVmIENPTkZJR19DUkFTSF9EVU1QCj4+ICtpbnQga2V4
ZWNfcHJlcGFyZV9lbGZfY29yZV9oZWFkZXIoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIGJvb2wgbmVl
ZF9rZXJuZWxfbWFwLAo+PiArCQkJCSAgdW5zaWduZWQgbG9uZyAqbnJfcmFuZ2VzKQo+PiArewo+
PiArCWludCByZXQ7Cj4+ICsKPj4gKwkvKgo+PiArCSAqIFRoZSBoZWFkZXIgZG9lcyBub3QgZGVw
ZW5kIG9uIHdoZXJlIHRoZSBzZWdtZW50cyBhcmUgcGxhY2VkLCBzbwo+PiArCSAqIHRoZSBsb2Fk
ZXJzJyBwbGFjZW1lbnQgcmV0cmllcyBjYW4gcmV1c2UgdGhlIHNhbWUgYnVpbGQuCj4+ICsJICov
Cj4+ICsJaWYgKGltYWdlLT5lbGZfaGVhZGVycykKPj4gKwkJcmV0dXJuIDA7Cj4gCj4gVGhlIGhl
YWRlciBpcyBub3cgYnVpbHQgb25seSBhdCB0aGUgZmlyc3QgYXR0ZW1wdCBhbmQgcmV1c2VkIGFm
dGVyd2FyZHMsCj4gaWYgbmV3IG1lbW9yeSBpcyBob3RwbHVnZ2VkIGFmdGVyIHRoYXQgYnVpbGQs
IHRoZSByZXVzZWQgaGVhZGVyIHdvdWxkIG1pc3MKPiB0aGUgbmV3bHkgYWRkZWQgbWVtb3J5IGFu
ZCB0aGUgcmVzdWx0aW5nIHZtY29yZSB3b3VsZCBub3QgY292ZXIgaXQsIGlzIHRoYXQKPiByaWdo
dD8KClRoZSBoZWFkZXIgaXMgYnVpbHQgb25jZSBwZXIgaW1hZ2Ugd2hlbiBjYWxsaW5nIGtleGVj
X2ZpbGVfbG9hZCgpLiBUaGUKYXJtNjQvTG9vbmdBcmNoIHJldHJpZXMgb25seSB0cnkgYW5vdGhl
ciBzZWdtZW50IHBsYWNlbWVudCwKdGhleSBuZXZlciBjaGFuZ2UgdGhlIG1lbW9yeSBtYXAsIHNv
IHJlYnVpbGRpbmcgdGhlIGhlYWRlciBvbiBldmVyeQpyZXRyeSByZXBlYXRzIHRoZSBzYW1lIHdv
cmsuCgpBIGhvdHBsdWcgdGhhdCBoYXBwZW5zIGFmdGVyIHRoZSBpbWFnZSBpcyBsb2FkZWQgaXMg
YSBzZXBhcmF0ZSBwYXRoLgpPbiB4ODYsIFJJU0MtViBhbmQgUG93ZXJwYywgY3Jhc2hfaGFuZGxl
X2hvdHBsdWdfZXZlbnQoKSB3aWxsIHVwZGF0ZQp0aGUgZWxmY29yZWhkciBpbiBwbGFjZSB1c2lu
ZyBjcmFzaF9wcmVwYXJlX2hlYWRlcnMoKSBkaXJlY3RseSwgc28gdGhlCnZtY29yZSBzdGlsbCBj
b3ZlcnMgdGhlIG5ldyBtZW1vcnkuCgpPbiBhcm02NCBhbmQgTG9vbmdBcmNoIHRoYXQgc3VwcG9y
dCBkb2VzIG5vdCBleGlzdCB5ZXQgYW5kIHRoZSBoZWFkZXIKaGFzIGFsd2F5cyBiZWVuIGEgbG9h
ZC10aW1lIHNuYXBzaG90OyB0aGlzIGNoYW5nZSBkb2VzIG5vdCBhbHRlciB0aGF0LgoKQmVzdCBy
ZWdhcmRzLApKaW5qaWUKCj4gCj4gVGhhbmtzLAo+IFdhbmR1bgo+PiArCj4+ICsJcmV0ID0gY3Jh
c2hfcHJlcGFyZV9oZWFkZXJzKG5lZWRfa2VybmVsX21hcCwgJmltYWdlLT5lbGZfaGVhZGVycywK
Pj4gKwkJCQkgICAgJmltYWdlLT5lbGZfaGVhZGVyc19zeiwgbnJfcmFuZ2VzKTsKPj4gKwlpZiAo
cmV0KQo+PiArCQlwcl9lcnIoIlByZXBhcmluZyBlbGYgY29yZSBoZWFkZXIgZmFpbGVkXG4iKTsK
Pj4gKwo+PiArCXJldHVybiByZXQ7Cj4+ICt9Cj4+ICsKPj4gK2ludCBrZXhlY19hZGRfZWxmX2Nv
cmVfaGVhZGVyKHN0cnVjdCBraW1hZ2UgKmltYWdlLCBzdHJ1Y3Qga2V4ZWNfYnVmICprYnVmKQo+
PiArewo+PiArCWludCByZXQ7Cj4+ICsKPj4gKwlrYnVmLT5idWZmZXIgPSBpbWFnZS0+ZWxmX2hl
YWRlcnM7Cj4+ICsJa2J1Zi0+YnVmc3ogPSBpbWFnZS0+ZWxmX2hlYWRlcnNfc3o7Cj4+ICsJa2J1
Zi0+bWVtID0gS0VYRUNfQlVGX01FTV9VTktOT1dOOwo+PiArCj4+ICsJcmV0ID0ga2V4ZWNfYWRk
X2J1ZmZlcihrYnVmKTsKPj4gKwlpZiAocmV0KQo+PiArCQlyZXR1cm4gcmV0Owo+PiArCj4+ICsJ
aW1hZ2UtPmVsZl9sb2FkX2FkZHIgPSBrYnVmLT5tZW07Cj4+ICsKPj4gKwlrZXhlY19kcHJpbnRr
KCJMb2FkZWQgZWxmIGNvcmUgaGVhZGVyIGF0IDB4JWx4IGJ1ZnN6PTB4JWx4IG1lbXN6PTB4JWx4
XG4iLAo+PiArCQkgICAgICBpbWFnZS0+ZWxmX2xvYWRfYWRkciwga2J1Zi0+YnVmc3osIGtidWYt
Pm1lbXN6KTsKPj4gKwo+PiArCXJldHVybiAwOwo+PiArfQo+PiArI2VuZGlmIC8qIENPTkZJR19D
UkFTSF9EVU1QICovCj4+ICsKPj4gK2ludCBrZXhlY19hZGRfaW5pdHJkKHN0cnVjdCBraW1hZ2Ug
KmltYWdlLCBzdHJ1Y3Qga2V4ZWNfYnVmICprYnVmKQo+PiArewo+PiArCWludCByZXQ7Cj4+ICsK
Pj4gKwlrYnVmLT5idWZmZXIgPSBpbWFnZS0+aW5pdHJkX2J1ZjsKPj4gKwlrYnVmLT5idWZzeiA9
IGtidWYtPm1lbXN6ID0gaW1hZ2UtPmluaXRyZF9idWZfbGVuOwo+PiArCWtidWYtPm1lbSA9IEtF
WEVDX0JVRl9NRU1fVU5LTk9XTjsKPj4gKwo+PiArCXJldCA9IGtleGVjX2FkZF9idWZmZXIoa2J1
Zik7Cj4+ICsJaWYgKHJldCkKPj4gKwkJcmV0dXJuIHJldDsKPj4gKwo+PiArCWtleGVjX2Rwcmlu
dGsoIkxvYWRlZCBpbml0cmQgYXQgMHglbHggYnVmc3o9MHglbHggbWVtc3o9MHglbHhcbiIsCj4+
ICsJCSAgICAgIGtidWYtPm1lbSwga2J1Zi0+YnVmc3osIGtidWYtPm1lbXN6KTsKPj4gKwo+PiAr
CXJldHVybiAwOwo+PiArfQo+PiArCj4+ICAvKgo+PiAgICogRnJlZSB1cCBtZW1vcnkgdXNlZCBi
eSBrZXJuZWwsIGluaXRyZCwgYW5kIGNvbW1hbmQgbGluZS4gVGhpcyBpcyB0ZW1wb3JhcnkKPj4g
ICAqIG1lbW9yeSBhbGxvY2F0aW9uIHdoaWNoIGlzIG5vdCBuZWVkZWQgYW55IG1vcmUgYWZ0ZXIg
dGhlc2UgYnVmZmVycyBoYXZlCj4+IC0tIAo+PiAyLjM0LjEKPj4KPiAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
