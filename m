Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6904606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 04:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3gSaM4WB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nGIE7Bug;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pn/IdAei
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3yzwbaxyP3YBhY+5VTgJzTNDwuTCFqs7OAmHgZ7ZdjY=; b=3gSaM4WBkVk5frbjY5ey/wvXug
	ss+pQVbCoY7T4eE5ovrmwM7SdMbBcS5adx/TKJJbdK4i2qtELxCR5AWdVLsYlFgEJHdeIxiVv9SdV
	0naDHkfpRfvWIRROSTNa9FzA5+2A4OxJnidIIIzRshpd2WxdE3uLDlsCptNU+9wDsEWq5N9f3XGWn
	+qVqralO9qSibaPqY915FuhyBbTsaPjjVDEkQAKo3pBz2YdU7Fkk1Zm+hHXtP1V4fFuHOG/HhJ7or
	CBHDNKf5odc8dH2um1gRRjkEaLgG5VLRbt7rg6Ta9221VfnEJ/vxiKDz2TVkfuCAtXspnLfArIclX
	onWeVhFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFKh-00000006Vcg-3Pn6;
	Tue, 01 Dec 2026 04:19:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFKg-00000006VcO-2wfL
	for linux-riscv@bombadil.infradead.org;
	Tue, 01 Dec 2026 04:19:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=; b=nGIE7BugvHvcXzAbOLNCqKG7T6
	PEthRWG82KeFiC+abquP4xvUA9Vkt+TGxKb88bcQRWbTnUJAWbmp+/zFFINA6hltcUOqs5oyZ+Rfb
	HJYIaO0Rq0ZSyH5GYgy59VTZw19AbWrf8DGHgq/vwgsZJyqNCQlvJoT+v5GhbUbPY/XmbysALa/VV
	lIRZqKuPjd4jFATKP2UTSGPi9+sJDLDkMQBF0Z20RGG2MdiyWQMLCsRkZMdGW/qjQ5NnAhwocf615
	iiagFD0MAXMEJIsLoh9pmNOV0joJFswpQGlXFeRm6wyMcSd9bPaWevZKU/XCyW//I6YtYMNAPjyLs
	ejyW7tQw==;
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYELD-0000000Ab7S-1RoM
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 03:15:42 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso1906134a91.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 19:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094936; x=1796699736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=Pn/IdAeiTfboULDQs6WlQ+wADe2JO1I1KLMfXvFaFK2igRImnq26ZUPnt2HCDmjADV
         eFVaDSdk2xosnyr3JRkpX53wiDMoy2LqkgC16giYbT1ZlNT7/VRZ48CzHg3vxVi7xqRS
         QBDRlRWkczPCHESZRQKnpjFstCGnDXbMpkKsYGJjyASO+jKuekRLLnJJ8qchFAK0iZV/
         PY1Gl4I/iPgeeSIFfbIbl1Z7U+2WynABInGlwO/cmTlRp8rlAVQraOaQ5rzLBdWL4obd
         kEv3ahKC+lsDpwORfT3zE1oczRYqdbYbHGC3AhqJmLG4q2RN/5f9aaoadz9kRCApcm8K
         Cqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094936; x=1796699736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJ6nEhLrNfJKTHcm7mRk0fizV0CdFlNbnpstq9jsqok=;
        b=nRt9LGm8CBSCABBUQqK3EVAfvGLlEqoQs6FCEUHrOC6xJV6pcUiFXHeqzJ8msisIhp
         59w5sxgpWUHhuycsqFff8icsHhH3EbzHVwn9FvNAgfxkf1mhIO/LsKdgSZTJc2g1zpi+
         3aeUw3U31vhPpsfvuDNkQjsCEw5W4oO1SIYwt273Txb13W4IHPwtRdQJesbtqRLWxQ2q
         t7kDTobznh148/Nyvbr6P2kTJvnMoD3R1fT7Z3KisG+tPwYrJSwtiWfslPYf5JTQaN3h
         4zVBtTYZWi1cxlIwzTzDERmmCIuIk+H8/uWVrBeiBA8vB3QfMI2bo7KedIQcH/xN3XYH
         QwGw==
X-Forwarded-Encrypted: i=1; AL+hErHCzyMiREvU728/zNbraseTxVwX0SMYq8P1MhPhr8zL+4EDrW1DRkcyorqvn9xehg+dbrI77E8KyQ9JiQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9VrcfZWyHKSFXQ6eQr+Gk/vATrqU3RtAKNQxP3PwPj3lvlV2zL
	1HeGw1TrSCLVljtuMaiz+n8XkP9lu9l6I5MywFLmDZ+Q2SyztAuXGwSc
X-Gm-Gg: AZFdTZdE4gF2no4KcKIvJPKmTPEHqw3RH6UwZh0xkICCWeuA5Bdw3zaYgz+1+yUTC3D
	kJbY62o/cbLdiTONGpZxxRYVWfwEjkka98+x4B1SoCFUpCwvHYEwwtcqj+QxbWk0+GxOjfgo/Tc
	Xmd7I0OzeYmd3yzapi96o1RoXf8V9pgh2BlCqvVSmozCdEsTt4X522v5akxLtLSBKh0n2TyTlEN
	e+8eluBh3RmOPQQYfmX2/ZMu9gi9kHH/KtqoCj85Xzt2bsD0RG6ufBY/tM3fdIEr6PGbWU7hJMZ
	QovWRd2wJsY5Hci6RS31rHbz8htKFazlKlkJdnRGUoyv8LH4fY6wX310y9FEUB74NHxedZJ93Vc
	agsvPPvQkbg3KPOh9ITyW9m1bbUB/W+Gd5NBaujDCk+tbIeUZl3Ky+m3PO9MeAxK4uqijx2SeOq
	Vqzhz7c0m0lwV7rrRhSaqMi5zj/5jcBn0PsE52Hhzbqud76+IA5fnkFp9C2XlGrvjGKiTrZe2Mu
	vUpwOzady6LfmCGXTnsps9kyYh4M4fJy/b4zmHVCPDS61RpqK5erFink4RRf6tMPwM89t0WvzGc
	z6exvBvolMGEnbbYfx0rJn0uI1+27URJngEIftnmFchlTk0l4MrVbClG
X-Received: by 2002:a17:90b:2688:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b41c92a209mr33874208a91.36.1796094935870;
        Mon, 30 Nov 2026 19:15:35 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm39559765a91.5.2026.11.30.19.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:15:34 -0800 (PST)
Message-ID: <982984d2-11ab-44a1-a91c-09bed3ac2b83@gmail.com>
Date: Tue, 1 Dec 2026 11:15:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 3/8] crash_core: serialize crash header preparation
 against hotplug
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org,
 iommu@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <20261127090723.741253-4-chenwandun1@gmail.com>
 <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6448a512-9c1a-441b-a8b8-7bf654e8b2a5@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_031539_558068_71D2750E 
X-CRM114-Status: GOOD (  18.69  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMS8yOC8yNiAxMDowMywgSmluamllIFJ1YW4gd3JvdGU6Cj4gCj4gCj4g5ZyoIDIwMjYv
MTEvMjcgMTc6MDcsIFdhbmR1biBDaGVuIOWGmemBkzoKPj4gRnJvbTogV2FuZHVuIENoZW4gPGNo
ZW53YW5kdW5AbGl4aWFuZy5jb20+Cj4+Cj4+IGNyYXNoX3ByZXBhcmVfaGVhZGVycygpIGNvdW50
cyBtZW1vcnkgcmFuZ2VzIGJlZm9yZSBwb3B1bGF0aW5nIHRoZQo+PiBhbGxvY2F0ZWQgY3Jhc2hf
bWVtIGFycmF5LiBUaGUgd2VhayBpbXBsZW1lbnRhdGlvbiB1c2VkIGJ5IEFSTTY0LAo+PiBSSVND
LVYgYW5kIExvb25nQXJjaCB3YWxrcyBtZW1ibG9jay5tZW1vcnksIHdoaWxlIHg4NiBwZXJmb3Jt
cyB0aGUKPj4gc2FtZSB0d28tcGFzcyBvcGVyYXRpb24gb3ZlciBzeXN0ZW0gUkFNIHJlc291cmNl
cy4gQ29uY3VycmVudCBtZW1vcnkKPj4gaG90cGx1ZyBjYW4gY2hhbmdlIHJhbmdlIHNvdXJjZSBi
ZXR3ZWVuIHRoZSB0d28gd2Fsa3MgYW5kIG1ha2UgdGhlCj4+IHBvcHVsYXRlIHBhc3Mgb3ZlcmZs
b3cgY21lbS0+cmFuZ2VzLgo+Pgo+PiBUYWtlIGRldmljZV9ob3RwbHVnX2xvY2sgd2hlbiBwcmVw
YXJpbmcgY3Jhc2ggaGVhZGVycyBkdXJpbmcKPj4ga2V4ZWNfZmlsZV9sb2FkKCkuIFRoZSB4ODYv
cmlzY3YgbWVtb3J5IGhvdHBsdWcgcGF0aCBhbHJlYWR5IHRha2VzCj4+IGRldmljZV9ob3RwbHVn
X2xvY2ssIHNvIGNhbGwgX19jcmFzaF9wcmVwYXJlX2hlYWRlcnMoKSBkaXJlY3RseQo+PiB0byBh
dm9pZCByZWN1cnNpdmUgbG9ja2luZy4KPj4KPj4gU2FzaGlrbyByZXBvcnRlZCB0aGlzIGlzc3Vl
IGluIFsxXS4KPj4KPj4gRml4ZXM6IDM3NTFlNzI4Y2VmMiAoImFybTY0OiBrZXhlY19maWxlOiBh
ZGQgY3Jhc2ggZHVtcCBzdXBwb3J0IikKPj4gRml4ZXM6IDFiY2NhODYyMGE5MSAoIkxvb25nQXJj
aDogQWRkIGNyYXNoIGR1bXAgc3VwcG9ydCBmb3Iga2V4ZWNfZmlsZSIpCj4+IEZpeGVzOiA4YWNl
YTQ1NWZhZmEgKCJSSVNDLVY6IFN1cHBvcnQgZm9yIGtleGVjX2ZpbGUgb24gcGFuaWMiKQo+PiBG
aXhlczogZGQ1ZjcyNjA3NmNjICgia2V4ZWM6IHN1cHBvcnQgZm9yIGtleGVjIG9uIHBhbmljIHVz
aW5nIG5ldyBzeXN0ZW0gY2FsbCIpCj4+IFNpZ25lZC1vZmYtYnk6IFdhbmR1biBDaGVuIDxjaGVu
d2FuZHVuQGxpeGlhbmcuY29tPgo+PiBMaW5rOiBodHRwczovL3Nhc2hpa28uZGV2LyMvbWVzc2Fn
ZS8yMDI2MDgwNjEwMTAwMi4xRjg0RTFGMDAwRTlAc210cC5rZXJuZWwub3JnIFsxXQo+PiBBY2tl
ZC1ieTogQmFvcXVhbiBIZSA8YmFvcXVhbi5oZUBsaW51eC5kZXY+Cj4+IC0tLQo+PiAgYXJjaC9y
aXNjdi9rZXJuZWwvY3Jhc2guYyAgfCAgMiArLQo+PiAgYXJjaC94ODYva2VybmVsL2NyYXNoLmMg
ICAgfCAgMiArLQo+PiAgaW5jbHVkZS9saW51eC9jcmFzaF9jb3JlLmggfCAgMiArKwo+PiAga2Vy
bmVsL2NyYXNoX2NvcmUuYyAgICAgICAgfCAxNyArKysrKysrKysrKysrKystLQo+PiAgNCBmaWxl
cyBjaGFuZ2VkLCAxOSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+Pgo+PiBkaWZmIC0t
Z2l0IGEvYXJjaC9yaXNjdi9rZXJuZWwvY3Jhc2guYyBiL2FyY2gvcmlzY3Yva2VybmVsL2NyYXNo
LmMKPj4gaW5kZXggZmU1YTRiMzA2YWFlLi5hYzhkZjJlZGYyYTcgMTAwNjQ0Cj4+IC0tLSBhL2Fy
Y2gvcmlzY3Yva2VybmVsL2NyYXNoLmMKPj4gKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvY3Jhc2gu
Ywo+PiBAQCAtNzAsNyArNzAsNyBAQCB2b2lkIGFyY2hfY3Jhc2hfaGFuZGxlX2hvdHBsdWdfZXZl
bnQoc3RydWN0IGtpbWFnZSAqaW1hZ2UsIHZvaWQgKmFyZykKPj4gIAkgKiBDcmVhdGUgdGhlIG5l
dyBlbGZjb3JlaGRyIHJlZmxlY3RpbmcgdGhlIGNoYW5nZXMgdG8gQ1BVIGFuZC9vcgo+PiAgCSAq
IG1lbW9yeSByZXNvdXJjZXMuCj4+ICAJICovCj4+IC0JaWYgKGNyYXNoX3ByZXBhcmVfaGVhZGVy
cyh0cnVlLCAmZWxmYnVmLCAmZWxmc3osIE5VTEwpKSB7Cj4+ICsJaWYgKF9fY3Jhc2hfcHJlcGFy
ZV9oZWFkZXJzKHRydWUsICZlbGZidWYsICZlbGZzeiwgTlVMTCkpIHsKPj4gIAkJcHJfZXJyKCJ1
bmFibGUgdG8gY3JlYXRlIG5ldyBlbGZjb3JlaGRyIik7Cj4+ICAJCWdvdG8gb3V0Owo+PiAgCX0K
Pj4gZGlmZiAtLWdpdCBhL2FyY2gveDg2L2tlcm5lbC9jcmFzaC5jIGIvYXJjaC94ODYva2VybmVs
L2NyYXNoLmMKPj4gaW5kZXggZTZmMjM5MzNhNmRmLi5iZWYwMDhhMGNiMjIgMTAwNjQ0Cj4+IC0t
LSBhL2FyY2gveDg2L2tlcm5lbC9jcmFzaC5jCj4+ICsrKyBiL2FyY2gveDg2L2tlcm5lbC9jcmFz
aC5jCj4+IEBAIC00NjUsNyArNDY1LDcgQEAgdm9pZCBhcmNoX2NyYXNoX2hhbmRsZV9ob3RwbHVn
X2V2ZW50KHN0cnVjdCBraW1hZ2UgKmltYWdlLCB2b2lkICphcmcpCj4+ICAJICogQ3JlYXRlIHRo
ZSBuZXcgZWxmY29yZWhkciByZWZsZWN0aW5nIHRoZSBjaGFuZ2VzIHRvIENQVSBhbmQvb3IKPj4g
IAkgKiBtZW1vcnkgcmVzb3VyY2VzLgo+PiAgCSAqLwo+PiAtCWlmIChjcmFzaF9wcmVwYXJlX2hl
YWRlcnMoSVNfRU5BQkxFRChDT05GSUdfWDg2XzY0KSwgJmVsZmJ1ZiwgJmVsZnN6LCBOVUxMKSkg
ewo+PiArCWlmIChfX2NyYXNoX3ByZXBhcmVfaGVhZGVycyhJU19FTkFCTEVEKENPTkZJR19YODZf
NjQpLCAmZWxmYnVmLCAmZWxmc3osIE5VTEwpKSB7Cj4+ICAJCXByX2VycigidW5hYmxlIHRvIGNy
ZWF0ZSBuZXcgZWxmY29yZWhkciIpOwo+PiAgCQlnb3RvIG91dDsKPj4gIAl9Cj4+IGRpZmYgLS1n
aXQgYS9pbmNsdWRlL2xpbnV4L2NyYXNoX2NvcmUuaCBiL2luY2x1ZGUvbGludXgvY3Jhc2hfY29y
ZS5oCj4+IGluZGV4IGJjMDg3MTI0Y2Q3OC4uMjhlN2E4MWNmMjYzIDEwMDY0NAo+PiAtLS0gYS9p
bmNsdWRlL2xpbnV4L2NyYXNoX2NvcmUuaAo+PiArKysgYi9pbmNsdWRlL2xpbnV4L2NyYXNoX2Nv
cmUuaAo+PiBAQCAtNjEsNiArNjEsOCBAQCBleHRlcm4gaW50IGNyYXNoX3ByZXBhcmVfZWxmNjRf
aGVhZGVycyhzdHJ1Y3QgY3Jhc2hfbWVtICptZW0sIGludCBuZWVkX2tlcm5lbF9tYQo+PiAgCQkJ
CSAgICAgICB2b2lkICoqYWRkciwgdW5zaWduZWQgbG9uZyAqc3opOwo+PiAgZXh0ZXJuIGludCBj
cmFzaF9wcmVwYXJlX2hlYWRlcnMoaW50IG5lZWRfa2VybmVsX21hcCwgdm9pZCAqKmFkZHIsCj4+
ICAJCQkJIHVuc2lnbmVkIGxvbmcgKnN6LCB1bnNpZ25lZCBsb25nICpucl9tZW1fcmFuZ2VzKTsK
Pj4gK2ludCBfX2NyYXNoX3ByZXBhcmVfaGVhZGVycyhpbnQgbmVlZF9rZXJuZWxfbWFwLCB2b2lk
ICoqYWRkciwgdW5zaWduZWQgbG9uZyAqc3osCj4+ICsJCQkgICAgdW5zaWduZWQgbG9uZyAqbnJf
bWVtX3Jhbmdlcyk7Cj4+ICBleHRlcm4gaW50IGNyYXNoX2V4Y2x1ZGVfY29yZV9yYW5nZXMoc3Ry
dWN0IGNyYXNoX21lbSAqKmNtZW0pOwo+PiAgCj4+ICBzdHJ1Y3Qga2ltYWdlOwo+PiBkaWZmIC0t
Z2l0IGEva2VybmVsL2NyYXNoX2NvcmUuYyBiL2tlcm5lbC9jcmFzaF9jb3JlLmMKPj4gaW5kZXgg
ZmFhMGYyMmRiYjQxLi44YTg2MWE5NDZlMjYgMTAwNjQ0Cj4+IC0tLSBhL2tlcm5lbC9jcmFzaF9j
b3JlLmMKPj4gKysrIGIva2VybmVsL2NyYXNoX2NvcmUuYwo+PiBAQCAtMTYsNiArMTYsNyBAQAo+
PiAgI2luY2x1ZGUgPGxpbnV4L21tLmg+Cj4+ICAjaW5jbHVkZSA8bGludXgvY3B1aG90cGx1Zy5o
Pgo+PiAgI2luY2x1ZGUgPGxpbnV4L21lbWJsb2NrLmg+Cj4+ICsjaW5jbHVkZSA8bGludXgvZGV2
aWNlLmg+Cj4+ICAjaW5jbHVkZSA8bGludXgva21lbWxlYWsuaD4KPj4gICNpbmNsdWRlIDxsaW51
eC9jcmFzaF9jb3JlLmg+Cj4+ICAjaW5jbHVkZSA8bGludXgvcmVib290Lmg+Cj4gCj4gVGhlIG9y
ZGVyIG9mIHRoZSBoZWFkZXIgZmlsZXMgaXMgY29tcGxldGVseSBtZXNzZWQgdXAgbm93LgoKVGhl
IGluY2x1ZGUgYmxvY2sgd2FzIGFscmVhZHkgdW5vcmRlcmVkIGJlZm9yZSB0aGlzIHBhdGNoLiBU
byBrZWVwIHRoZQpmaXggZm9jdXNlZCwgaW4gdjExIEkgd2lsbCBvbmx5IHBsYWNlIHRoZSBuZXcg
PGxpbnV4L2RldmljZS5oPiBpbmNsdWRlCmluIGEgcHJvcGVyIHBvc2l0aW9uLgoKVGhhbmtzLApX
YW5kdW4KCj4gCj4+IEBAIC0zNDQsOCArMzQ1LDggQEAgaW50IGNyYXNoX2V4Y2x1ZGVfY29yZV9y
YW5nZXMoc3RydWN0IGNyYXNoX21lbSAqKmNtZW0pCj4+ICAJcmV0dXJuIDA7Cj4+ICB9Cj4+ICAK
Pj4gLWludCBjcmFzaF9wcmVwYXJlX2hlYWRlcnMoaW50IG5lZWRfa2VybmVsX21hcCwgdm9pZCAq
KmFkZHIsIHVuc2lnbmVkIGxvbmcgKnN6LAo+PiAtCQkJICB1bnNpZ25lZCBsb25nICpucl9tZW1f
cmFuZ2VzKQo+PiAraW50IF9fY3Jhc2hfcHJlcGFyZV9oZWFkZXJzKGludCBuZWVkX2tlcm5lbF9t
YXAsIHZvaWQgKiphZGRyLCB1bnNpZ25lZCBsb25nICpzeiwKPj4gKwkJCSAgICB1bnNpZ25lZCBs
b25nICpucl9tZW1fcmFuZ2VzKQo+PiAgewo+PiAgCXVuc2lnbmVkIGludCBtYXhfbnJfcmFuZ2Vz
Owo+PiAgCXN0cnVjdCBjcmFzaF9tZW0gKmNtZW07Cj4+IEBAIC0zODIsNiArMzgzLDE4IEBAIGlu
dCBjcmFzaF9wcmVwYXJlX2hlYWRlcnMoaW50IG5lZWRfa2VybmVsX21hcCwgdm9pZCAqKmFkZHIs
IHVuc2lnbmVkIGxvbmcgKnN6LAo+PiAgCXJldHVybiByZXQ7Cj4+ICB9Cj4+ICAKPj4gK2ludCBj
cmFzaF9wcmVwYXJlX2hlYWRlcnMoaW50IG5lZWRfa2VybmVsX21hcCwgdm9pZCAqKmFkZHIsIHVu
c2lnbmVkIGxvbmcgKnN6LAo+PiArCQkJICB1bnNpZ25lZCBsb25nICpucl9tZW1fcmFuZ2VzKQo+
PiArewo+PiArCWludCByZXQ7Cj4+ICsKPj4gKwlsb2NrX2RldmljZV9ob3RwbHVnKCk7Cj4+ICsJ
cmV0ID0gX19jcmFzaF9wcmVwYXJlX2hlYWRlcnMobmVlZF9rZXJuZWxfbWFwLCBhZGRyLCBzeiwg
bnJfbWVtX3Jhbmdlcyk7Cj4+ICsJdW5sb2NrX2RldmljZV9ob3RwbHVnKCk7Cj4+ICsKPj4gKwly
ZXR1cm4gcmV0Owo+IAo+IG90aGVyd2lzZSwgTEdUTQo+IFJldmlld2VkLWJ5OiBKaW5qaWUgUnVh
biA8cnVhbmppbmppZUBodWF3ZWkuY29tPgo+IAo+PiArfQo+PiArCj4+ICAvKioKPj4gICAqIGNy
YXNoX2V4Y2x1ZGVfbWVtX3JhbmdlIC0gZXhjbHVkZSBhIG1lbSByYW5nZSBmb3IgZXhpc3Rpbmcg
cmFuZ2VzCj4+ICAgKiBAbWVtOiBtZW0tPnJhbmdlIGNvbnRhaW5zIGFuIGFycmF5IG9mIHJhbmdl
cyBzb3J0ZWQgaW4gYXNjZW5kaW5nIG9yZGVyCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJp
c2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yaXNjdgo=
