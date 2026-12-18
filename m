Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432C7606A338
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 01:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2kxDVUt6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Jw6BS9gP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Sx4aFeYBz0ZP6UULQlwBhFxl2hCy5Q8eNBTz2Q1jKQ=; b=2kxDVUt6wfRXQyhobQihpUU3tL
	pwM/D3BJvv8gL96QkYEQcovdotOZkqfWoFnVbZIbgZs1XOOCr+uVLkP9y+/ElaKqz4jYbZp32yxGK
	wHscNWXxSS98ReVnmWsxqvUZNur25caPim0nV0VYu3KPP5lkQ4Y1kEFZjteJ/59uhkX/VMd1czYCC
	tJ2ulThH9VAwj8TUllsmTtx59nQcXhk/Tp2zr4lyNb1/qGgMh1vSnGcGOugt37L1rzUJ5WRVU8C0O
	RVoyGysXIoni0DXvvhA1MLcCTJeWAXE+XfNESmUFC/fhbslTJfe/CLU+VXq9unbOhhAx27X6R3qNF
	ge9weT3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMVe-00000000vDC-34Nr;
	Fri, 18 Dec 2026 01:11:49 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMVZ-00000000vBG-36hL;
	Fri, 18 Dec 2026 01:11:44 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3cS0x+zV0Pv32aLfMsWWbYU0VJkZ7CPie6FueJbf7+k=;
	b=Jw6BS9gPvUvaiRf/KPH2cHi+4bFCW+Q7FwyvWjBcUkud3vzcW92E/MmFVwZ5jK9zZhPoR78iu
	PTR9YGTdkZPUfkiC5ca0q+pInxzozyflTrORmCz0mDPtBcJgZQmrSdHtkptLoAcaA5oScrC8U1u
	hOvFNp2C1JNEcjRfiMnd+ys=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jr8hk24XVz1T4mp;
	Fri, 18 Dec 2026 09:10:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7AE644056E;
	Fri, 18 Dec 2026 09:11:36 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:11:34 +0800
Message-ID: <c99fa4fc-c85a-4086-90b0-08a82c15d520@huawei.com>
Date: Fri, 18 Dec 2026 09:11:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/11] arm64: kexec_file: Fix CMA segment placement
 retries
To: Catalin Marinas <catalin.marinas@arm.com>
CC: <will@kernel.org>, <mark.rutland@arm.com>, <chenhuacai@kernel.org>,
	<kernel@xen0n.name>, <maddy@linux.ibm.com>, <mpe@ellerman.id.au>,
	<npiggin@gmail.com>, <chleroy@kernel.org>, <ritesh.list@gmail.com>,
	<sshegde@linux.ibm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <robh@kernel.org>, <saravanak@kernel.org>,
	<akpm@linux-foundation.org>, <baoquan.he@linux.dev>, <rppt@kernel.org>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@red54.com>, <prudo@redhat.com>,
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
 <20261127100925.3019877-11-ruanjinjie@huawei.com> <ayP7xut2AUUv3AJg@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ayP7xut2AUUv3AJg@arm.com>
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_171142_537001_2A345A0A 
X-CRM114-Status: GOOD (  11.95  )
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

SGkgQ2F0YWxpbiwKCuWcqCAyMDI2LzEyLzE3IDIzOjEyLCBDYXRhbGluIE1hcmluYXMg5YaZ6YGT
Ogo+IE9uIEZyaSwgTm92IDI3LCAyMDI2IGF0IDA2OjA5OjI0UE0gKzA4MDAsIEppbmppZSBSdWFu
IHdyb3RlOgo+PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYyBi
L2FyY2gvYXJtNjQva2VybmVsL2tleGVjX2ltYWdlLmMKPj4gaW5kZXggYTJhN2MyODNiMzMxLi4x
Y2JiM2M3M2M2ZTkgMTAwNjQ0Cj4+IC0tLSBhL2FyY2gvYXJtNjQva2VybmVsL2tleGVjX2ltYWdl
LmMKPj4gKysrIGIvYXJjaC9hcm02NC9rZXJuZWwva2V4ZWNfaW1hZ2UuYwo+PiBAQCAtMTA5LDEx
ICsxMDksMTUgQEAgc3RhdGljIHZvaWQgKmltYWdlX2xvYWQoc3RydWN0IGtpbWFnZSAqaW1hZ2Us
Cj4+ICAJCQlicmVhazsKPj4gIAo+PiAgCQkvKgo+PiAtCQkgKiBXZSBjb3VsZG4ndCBmaW5kIHNw
YWNlIGZvciB0aGUgb3RoZXIgc2VnbWVudHM7IGVyYXNlIHRoZQo+PiAtCQkgKiBrZXJuZWwgc2Vn
bWVudCBhbmQgdHJ5IHRoZSBuZXh0IGF2YWlsYWJsZSBob2xlLgo+PiArCQkgKiBrZXhlY19hbGxv
Y19jb250aWcoKSBpZ25vcmVzIGJ1Zl9taW4gYW5kIGFsd2F5cyByZXR1cm5zCj4+ICsJCSAqIENN
QSBtZW1vcnksIHNvIGRpc2FibGUgaXQgYW5kIGtlZXAgYnVmX21pbi4KPj4gIAkJICovCj4gCj4g
QXMgcGVyIE1pa2UncyBwb2ludCwgbWF5YmUgc29tZXRoaW5nIGxpa2U6Cj4gCj4gCQkvKgo+IAkJ
ICoga2V4ZWNfYWxsb2NfY29udGlnKCkgaWdub3JlcyBidWZfbWluLCBzbyBhIHJldHJ5IGNvdWxk
IGdldAo+IAkJICogdGhlIHNhbWUgQ01BIGJsb2NrIGFnYWluLiBEaXNhYmxlIENNQSBmb3IgdGhl
IHJlc3Qgb2YgdGhpcwo+IAkJICogbG9hZCBhbmQgc2VhcmNoIGZyb20gdGhlIGN1cnJlbnQgYnVm
X21pbi4KPiAJCSAqLwoKVGhhbmtzIGZvciB0aGUgcmV2aWV3LCB0aGUgY29tbWVudCBsb29rcyBt
b3JlIGNsZWFyLgoKPiAKPj4gLQkJaW1hZ2UtPm5yX3NlZ21lbnRzIC09IDE7Cj4+IC0JCWtidWYu
YnVmX21pbiA9IGtlcm5lbF9zZWdtZW50LT5tZW0gKyBrZXJuZWxfc2VnbWVudC0+bWVtc3o7Cj4+
ICsJCWlmIChpbWFnZS0+c2VnbWVudF9jbWFba2VybmVsX3NlZ21lbnRfbnVtYmVyXSkKPj4gKwkJ
CWltYWdlLT5ub19jbWEgPSB0cnVlOwo+PiArCQllbHNlCj4+ICsJCQlrYnVmLmJ1Zl9taW4gPSBr
ZXJuZWxfc2VnbWVudC0+bWVtICsga2VybmVsX3NlZ21lbnQtPm1lbXN6Owo+PiArCj4+ICsJCWtl
eGVjX3JvbGxiYWNrX3NlZ21lbnRzKGltYWdlLCBrZXJuZWxfc2VnbWVudF9udW1iZXIpOwo+PiAg
CQlrYnVmLm1lbSA9IEtFWEVDX0JVRl9NRU1fVU5LTk9XTjsKPiAKPiBJIGRvbid0IGhhdmUgYSBi
ZXR0ZXIgaWRlYSwgc286Cj4gCj4gQWNrZWQtYnk6IENhdGFsaW4gTWFyaW5hcyA8Y2F0YWxpbi5t
YXJpbmFzQGFybS5jb20+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yaXNjdgo=
