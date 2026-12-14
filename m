Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54243606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 08:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dstk30e9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=We6ymBP6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1uSEuVYfBctEiu+N1if5yp1ce5l32lp+aJIROS4uTQ=; b=dstk30e9ZzjRf1ZykemsV9FYng
	TBzEW2P0ze3jwIm4gAfyHnWX9xDFKzvmkaVvYo5OBZaCUFidoVXjQp8RigPHAzM0rxcbBpC1dZwuq
	D7vZR7hyAGwc0Dk/DlzYtHcGmGk4SQ4CHHFHQkmETsyGsJUL6EkChSLA/y1iHvFw96nSYYtjjzJ/2
	8PRxh6wh6KUEnTIACey+o+uUD48mg9mfyyuqyrSUD0Gu/ZsdYd2aiqfVsXPFycwBSXUqoCZIdQydS
	q5YAMC8iC4B/hQPkXPsHQPsauQItXd3QqyPwe7yqn1JIDNVqHB3wQhywx0J9Qb0tzhpyCKATJjSZD
	+oRxVKxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd11z-00000006boz-330E;
	Mon, 14 Dec 2026 08:03:35 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd11v-00000006blz-1hPh;
	Mon, 14 Dec 2026 08:03:33 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=U6K1TlVaHdYEDABUNmwKlc3NvfFTuc/5tSgl+rRGtg0=;
	b=We6ymBP65BlFuK4XTS9WzhsBELi2SU59nh2CNapd0emn6F1a+JnBqCPlKkGW/hmviMx5MrKze
	9hoNjxQqm3WaTKUy9JpeRxE6ZIbebxIf6rnvmB3mrWntxdRL4PvhdHk45bBmlbBemTdlDOLGana
	zbPzsmMdBDsJu+In0O6MN80=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jnt1Q1cT5z12Lc7;
	Mon, 14 Dec 2026 16:01:46 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id E4670202E6;
	Mon, 14 Dec 2026 16:03:24 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:03:22 +0800
Message-ID: <235dbaf3-0b8c-450d-a283-e96fd1dd9aba@huawei.com>
Date: Mon, 14 Dec 2026 16:03:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 11/11] LoongArch: kexec_file: Fix CMA segment placement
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
 <20261127100925.3019877-12-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-12-ruanjinjie@huawei.com>
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000331_761406_A9F11792 
X-CRM114-Status: GOOD (  22.26  )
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

SGkgSHVhY2FpLCBYdWVydWksCgpXaGF0IGRvIHlvdSB0aGluayBhYm91dCB0aGUgZml4PwoKVGhh
bmtzLApKaW5qaWUKCuWcqCAyMDI2LzExLzI3IDE4OjA5LCBKaW5qaWUgUnVhbiDlhpnpgZM6Cj4g
VGhlIGZpbGUtYmFzZWQga2V4ZWMgc3lzdGVtIGNhbGwgcGxhY2VzIHNlZ21lbnRzIHdpdGgga2V4
ZWNfYWRkX2J1ZmZlcigpLAo+IHdoaWNoIHRha2VzIHRoZW0gZnJvbSBDTUEgd2hlbiBrZXhlY19h
bGxvY19jb250aWcoKSBzdWNjZWVkcywgdG8gYXZvaWQKPiBjb3B5aW5nIHRoZSBwYXlsb2FkIGF0
IGtleGVjIHRpbWUuCj4gCj4gV2hlbiBsb2FkX290aGVyX3NlZ21lbnRzKCkgY2Fubm90IHBsYWNl
IHRoZSBpbml0cmQsIHRoZSBzZWdtZW50cyBvZiB0aGUKPiBhdHRlbXB0IGFyZSBkcm9wcGVkIGJ1
dCB0aGVpciBDTUEgcGFnZXMgYXJlIGxlYWtlZC4gIFJlbGVhc2UgdGhlbSB3aXRoCj4ga2V4ZWNf
cm9sbGJhY2tfc2VnbWVudHMoKSBpbiB0aGUgcmV0cnkgbG9vcCBhbmQgaW4gdGhlIGVycm9yIHBh
dGggb2YKPiBsb2FkX290aGVyX3NlZ21lbnRzKCkuCj4gCj4gVGhlIGxvb3AgbWFrZXMgcHJvZ3Jl
c3MgYnkgYWR2YW5jaW5nIGJ1Zl9taW4gcGFzdCBhIHNlZ21lbnQgcGxhY2VkIGJ5IHRoZQo+IHdh
bGsuICBrZXhlY19hbGxvY19jb250aWcoKSBpZ25vcmVzIGJ1Zl9taW4sIHNvIG9uY2UgdGhlIHBh
Z2VzIG9mIGEgQ01BCj4gc2VnbWVudCBhcmUgcmVsZWFzZWQsIHRoZSBuZXh0IGF0dGVtcHQgY2Fu
IGdldCB0aGUgc2FtZSByZWdpb24gYWdhaW4gYW5kCj4gdGhlIHJldHJ5IG1ha2VzIG5vIHByb2dy
ZXNzLiAgRGlzYWJsZSBDTUEgZm9yIHRoZSByZXRyeS4KPiAKPiBBIENNQSBzZWdtZW50IGNhbiBi
ZSBhbnl3aGVyZSBpbiBSQU0sIHNvIG1vdmluZyBidWZfbWluIHRvIGl0cyBlbmQgY2FuCj4gcmFp
c2UgdGhlIHdhbGsncyBsb3dlciBib3VuZCBjbG9zZSB0byB0aGUgdG9wIG9mIG1lbW9yeSBhbmQg
bGVhdmUgdGhlCj4gcmV0cnkgd2l0aCB0b28gbGl0dGxlIHNwYWNlIGZvciB0aGUgaW5pdHJkLCBm
YWlsaW5nIHdpdGggLUVBRERSTk9UQVZBSUwuCj4gT25seSBhZHZhbmNlIGJ1Zl9taW4gZm9yIHNl
Z21lbnRzIGZvdW5kIGJ5IHRoZSB3YWxrLgo+IAo+IFRlc3RlZCB3aXRoIGEgbm9uLWNyYXNoIGtl
eGVjX2ZpbGVfbG9hZCgpIG9uIFFFTVUgdmlydCwgMiBHaUIgUkFNIGFuZAo+IGNtYT02NE1AMHhl
ODAwMDAwMCwgd2hpY2ggbGVhdmVzIG9ubHkgNjQgTWlCIGFib3ZlIHRoZSBDTUEgYXJlYS4KPiAK
PiBCZWZvcmUgdGhlIGZpeDoKPiAJVGhlIHJldHJ5IGxlYWtzIHRoZSBDTUEgcGFnZXMgYW5kIGtl
eGVjX2ZpbGVfbG9hZCgpIHJldHVybnMKPiAJLUVBRERSTk9UQVZBSUwgZXZlbiB0aG91Z2ggUkFN
IGJlbG93IENNQSBpcyBmcmVlLgo+IAo+IEFmdGVyIHRoZSBmaXg6Cj4gCVRoZSBrZXJuZWwgYW5k
IGluaXRyZCBhcmUgcGxhY2VkIGJlbG93IENNQSBhbmQgdGhlIHNlY29uZAo+IAlrZXJuZWwgYm9v
dHMuCj4gCj4gRml4ZXM6IDU1ZDk5MGYwMDg0YyAoIkxvb25nQXJjaDogQWRkIEVGSSBiaW5hcnkg
c3VwcG9ydCBmb3Iga2V4ZWNfZmlsZSIpCj4gQ2M6IEh1YWNhaSBDaGVuIDxjaGVuaHVhY2FpQGtl
cm5lbC5vcmc+Cj4gQ2M6IFdBTkcgWHVlcnVpIDxrZXJuZWxAeGVuMG4ubmFtZT4KPiBDYzogWW91
bGluZyBUYW5nIDx0YW5neW91bGluZ0BreWxpbm9zLmNuPgo+IENjOiBNaWtlIFJhcG9wb3J0IChN
aWNyb3NvZnQpIDxycHB0QGtlcm5lbC5vcmc+Cj4gQ2M6IFNvdXJhYmggSmFpbiA8c291cmFiaGph
aW5AbGludXguaWJtLmNvbT4KPiBDYzogS2VlcyBDb29rIDxrZWVzQGtlcm5lbC5vcmc+Cj4gQ2M6
IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBKaW5qaWUgUnVhbiA8cnVh
bmppbmppZUBodWF3ZWkuY29tPgo+IExpbms6IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MDcyOTAzMTIzNS4yODQwMjU1LTEtcnVhbmppbmppZSU0MGh1YXdlaS5jb20KPiAtLS0K
PiAgYXJjaC9sb29uZ2FyY2gva2VybmVsL2tleGVjX2VmaS5jICAgICAgICAgIHwgMTIgKysrKysr
KystLS0tCj4gIGFyY2gvbG9vbmdhcmNoL2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyB8ICAy
ICstCj4gIDIgZmlsZXMgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQo+
IAo+IGRpZmYgLS1naXQgYS9hcmNoL2xvb25nYXJjaC9rZXJuZWwva2V4ZWNfZWZpLmMgYi9hcmNo
L2xvb25nYXJjaC9rZXJuZWwva2V4ZWNfZWZpLmMKPiBpbmRleCA0ODI0YzQ3OTA3YWMuLjFmYmQw
ZWUxZGViNiAxMDA2NDQKPiAtLS0gYS9hcmNoL2xvb25nYXJjaC9rZXJuZWwva2V4ZWNfZWZpLmMK
PiArKysgYi9hcmNoL2xvb25nYXJjaC9rZXJuZWwva2V4ZWNfZWZpLmMKPiBAQCAtODIsMTEgKzgy
LDE1IEBAIHN0YXRpYyB2b2lkICplZmlfa2V4ZWNfbG9hZChzdHJ1Y3Qga2ltYWdlICppbWFnZSwK
PiAgCQkJYnJlYWs7Cj4gIAo+ICAJCS8qCj4gLQkJICogV2UgY291bGRuJ3QgZmluZCBzcGFjZSBm
b3IgdGhlIG90aGVyIHNlZ21lbnRzOyBlcmFzZSB0aGUKPiAtCQkgKiBrZXJuZWwgc2VnbWVudCBh
bmQgdHJ5IHRoZSBuZXh0IGF2YWlsYWJsZSBob2xlLgo+ICsJCSAqIGtleGVjX2FsbG9jX2NvbnRp
ZygpIGlnbm9yZXMgYnVmX21pbiBhbmQgYWx3YXlzIHJldHVybnMKPiArCQkgKiBDTUEgbWVtb3J5
LCBzbyBkaXNhYmxlIGl0IGFuZCBrZWVwIGJ1Zl9taW4uCj4gIAkJICovCj4gLQkJaW1hZ2UtPm5y
X3NlZ21lbnRzIC09IDE7Cj4gLQkJa2J1Zi5idWZfbWluID0ga2VybmVsX3NlZ21lbnQtPm1lbSAr
IGtlcm5lbF9zZWdtZW50LT5tZW1zejsKPiArCQlpZiAoaW1hZ2UtPnNlZ21lbnRfY21hW2tlcm5l
bF9zZWdtZW50X251bWJlcl0pCj4gKwkJCWltYWdlLT5ub19jbWEgPSB0cnVlOwo+ICsJCWVsc2UK
PiArCQkJa2J1Zi5idWZfbWluID0ga2VybmVsX3NlZ21lbnQtPm1lbSArIGtlcm5lbF9zZWdtZW50
LT5tZW1zejsKPiArCj4gKwkJa2V4ZWNfcm9sbGJhY2tfc2VnbWVudHMoaW1hZ2UsIGtlcm5lbF9z
ZWdtZW50X251bWJlcik7Cj4gIAkJa2J1Zi5tZW0gPSBLRVhFQ19CVUZfTUVNX1VOS05PV047Cj4g
IAl9Cj4gIAo+IGRpZmYgLS1naXQgYS9hcmNoL2xvb25nYXJjaC9rZXJuZWwvbWFjaGluZV9rZXhl
Y19maWxlLmMgYi9hcmNoL2xvb25nYXJjaC9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPiBp
bmRleCAwMDk0MGYyMGI0NWUuLmFkZjc0MTZmZjQ5ZiAxMDA2NDQKPiAtLS0gYS9hcmNoL2xvb25n
YXJjaC9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPiArKysgYi9hcmNoL2xvb25nYXJjaC9r
ZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPiBAQCAtMTkwLDcgKzE5MCw3IEBAIGludCBsb2Fk
X290aGVyX3NlZ21lbnRzKHN0cnVjdCBraW1hZ2UgKmltYWdlLAo+ICAJcmV0dXJuIDA7Cj4gIAo+
ICBvdXRfZXJyOgo+IC0JaW1hZ2UtPm5yX3NlZ21lbnRzID0gb3JpZ19zZWdtZW50czsKPiArCWtl
eGVjX3JvbGxiYWNrX3NlZ21lbnRzKGltYWdlLCBvcmlnX3NlZ21lbnRzKTsKPiAgCWtmcmVlKG1v
ZGlmaWVkX2NtZGxpbmUpOwo+ICAJcmV0dXJuIHJldDsKPiAgfQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdAps
aW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
