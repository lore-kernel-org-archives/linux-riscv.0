Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50A3606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 02:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZFdXje55;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZDKvQwK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z40G9VfBpbsspYNWqqzM8QG0HEcI35sbM8P+E1yjxPE=; b=ZFdXje55s4nIPDiFwhBqnP5T8F
	05uU2eesrEzVaLQVmOhlSj4nPJ7p4MCVL4jj/Rtt3GbkfK7RvFtuCzjTsvghoPTeAzYfLYzp3kyZf
	ApVuY/kdaR47SVMvr6a1dhCDExX1u7ZKKef8zwQieSyTXkpaZSwB0k2C9m/ZNQgdF4oCvQ/ztdz4X
	D2HAMor1P8A0jB44B8TuRzwBGDa1aMKTInT2YEc+5tjLxo+Y0uTVO2AZ+H/KZwCMBH02dSPwfM8mD
	9yAczkRsxoNlEMpZOwzjBCqlf9Du7Q+UzYJhKy29v5x5Lm4SdbeAFHMRaJcOrUJtATu8bib6bm6Ad
	d2GOyMUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE3b-00000006NdP-3GdM;
	Tue, 01 Dec 2026 02:57:27 +0000
Received: from mail-pi2-x08.google.com ([2607:f8b0:4864:3a::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYE3X-00000006Nb4-3lHl
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 02:57:26 +0000
Received: by mail-pi2-x08.google.com with SMTP id 41be03b00d2f7-cddb56fa486so2226347a12.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 18:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093843; x=1796698643; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=yZDKvQwK3zNCTG+8TlMJdEo8mz1zoM9leOgoGO29VIRkb9iBRwfKalpfvmsJL3Vook
         VHSZrG2T7av3D+GXtrUnY3E+LbzIYCvU/EDGMDdRCkpQWMNOATuTEziE/AecmmYG13lz
         X6Nmm/HR+pv/jzlEgBrkQbcVEvEfswQ2pzj68LSB862BayavBKN5SeQIZe2wRB8rx/pq
         vIC8SccvN89T+7VmoiJtsoGNYQ+aGmsz29NelnO9sA0rhcPnG3NS/lnR8f18Ryuq1Ecs
         CT2f2qMhwRIoFVct6lOrNlLKrgK9ucWd4nDWtwODDs4OESULdGfgs94ROU8+IfjKBUIM
         8XNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093843; x=1796698643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cAtktuhZa+6L6ypEHOJxuJQRUmiEkGqS7fZbOX6rtE=;
        b=vRkE6+M0yRqxqu+uGdsoT9HoZnFEXosWvyl4k7oc+ugki1MX1/2dWNBKDndfj3T40m
         kyod2t2rCgOSdacvwy7G6mlj7T1uYy9o2HYzPYR4lbhJf5EKHNZtk62B9zQtGhrVODzM
         tylM9urEAL3VFhZnjd/4KAzXwB2iPwnstMyIxqjaAUx4uzIEqAOYpgmNNL/AjQ2z8/Uw
         0ZvGOoUg1D/6PK7XofLznk1+9/onkdaFymE+DCDVlf8t79JVxOynF1RsbaWt9DTkrLbz
         CEDRjooL7YdonbK0UupXUqQHIehUSoMfTI9rMGflLZfXGOJFiWNMAx7B8bFkjfHFeXgO
         gZPQ==
X-Forwarded-Encrypted: i=1; AL+hErEQFUGO+sYkq8wfQ1mDBkRslIVEj9O1CMF3AZIs/PpSiOOGhykFHOTeOJ+9n0+FSB2/GtoYEAXJcaM+7A==@lists.infradead.org
X-Gm-Message-State: APuU4Z8oNE8OJ9k7id0CJ3T7b84rMDQJVQoYS1nOE8MBA572G0F9BabH
	acCPkIq8qBn4OLZmuoQp5BhFKcsTYsUC8HiZeQSgTAwtvMKFv11wWu9E
X-Gm-Gg: AZFdTZcJoieDc9ObhgGm3XiUq2k21yBcA2kI1n67VdF9BaxtRBbwFbA69MMiH42sRZV
	G+eNiuExj9CfevikwrRmz6xQkRuO/f2oeuM/ZFYYnB4e4GOpxvPEJOsaeeT3TnKkOSOiBxYpE6W
	8JNGyFRtIU03XiGpGX1mz5ZfpNo4dvI5GrVxAcHIKA+LD7Uk+l+b+fElHizSbkVrxJXTFTjzEZd
	2eP1f+mUkokRPMsBDNqpWkA1ykYwa7sMSP+/eGe8+TjGAsITPx3Eiw5J3OotgefFPpyRZCoWsCH
	019A/scdWfxSgA+8R5uQarri21dkGkSXVMHUPIWUkmlAiLJgRKWnUTGup8H3dRzuCJcPYRhcS6K
	t+B+mdYz49lNLKKGN2BsnuY1Q48+HtsoNOnTj530p52keVGpnegcXRYheuy7bsP+tcOo0Tmg5s1
	mLweNlnxAHTEXT7XYDbxnBg0XNH8q31C537ZildpioDQUpNCJIa56ssW7+Y3XkuOWULtGhge6Vo
	wVVhtg1MBErCNK/TSPin/8onfxus64657H00Th0HyRrKi3F2f0Pzdkv6uXTyR5AhSwSwNj7ICcP
	9FH1/xsJJD7ldV+xYrJbtJB5L44DCUlERi4=
X-Received: by 2002:a05:6a20:ef1b:b0:3e1:482c:77ca with SMTP id adf61e73a8af0-4014a2765a6mr35016241637.5.1796093842785;
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm18819966a12.5.2026.11.30.18.57.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:57:22 -0800 (PST)
Message-ID: <a7eb5b67-1e32-4b34-852b-11bdbbade550@gmail.com>
Date: Tue, 1 Dec 2026 10:57:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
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
 <20261127090723.741253-3-chenwandun1@gmail.com>
 <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <6339810b-1666-441c-a8b8-17bfb885fc8f@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_185723_968384_83E2D5D6 
X-CRM114-Status: GOOD (  20.34  )
X-Spam-Score: -1.7 (-)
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

CgpPbiAxMS8yOC8yNiAxMDoxOSwgSmluamllIFJ1YW4gd3JvdGU6Cj4gCj4gCj4g5ZyoIDIwMjYv
MTEvMjcgMTc6MDcsIFdhbmR1biBDaGVuIOWGmemBkzoKPj4gRnJvbTogV2FuZHVuIENoZW4gPGNo
ZW53YW5kdW5AbGl4aWFuZy5jb20+Cj4+Cj4+IGFybTY0LCBsb29uZ2FyY2ggYW5kIHJpc2N2IG9w
ZW4tY29kZSB0aGUgc2FtZSBtZW1ibG9jayB3YWxrIGluCj4+IGFyY2hfZ2V0X3N5c3RlbV9ucl9y
YW5nZXMoKSBhbmQgYXJjaF9jcmFzaF9wb3B1bGF0ZV9jbWVtKCkuIE1vdmUgaXQgaW50bwo+PiB0
aGUgX193ZWFrIGRlZmF1bHRzIGluIGtlcm5lbC9jcmFzaF9jb3JlLmMgYW5kIGRlbGV0ZSB0aGUg
YXJjaCBjb3BpZXMuCj4gCj4gVGhlIGNvZGUgbG9va3MgZ29vZCwgYnV0IHNob3VsZG4ndCB0aGUg
Y29tbWl0IG1lc3NhZ2UgYWxzbyBtZW50aW9uIHg4Ngo+IGFuZCBsb29uZ2FyY2g/IExvb25nYXJj
aCBkb2VzIG5vdCBpbXBsZW1lbnQgY3Jhc2ggQ01BIHJlc2VydmF0aW9uLCBzbwo+IGNyYXNoa19j
bWFfY250IGlzIDAuIHg4NiBoYXMgaXRzIG93biBhcmNoIGhvb2sgaW1wbGVtZW50YXRpb24sIHNv
IHRoZQo+IF9fd2VhayBpbXBsZW1lbnRhdGlvbiB3aWxsIGJlIG92ZXJyaWRkZW4gYnkgdGhlIGFy
Y2ggaW1wbGVtZW50YXRpb24uCgpXaWxsIHVwZGF0ZSBjb21taXQgbWVzc2FnZSBpbiBuZXh0IHZl
cnNpb24uCgpUaGFua3MsCldhbmR1bgoKCj4gCj4gb3RoZXJ3aXNlLCBMR1RNCj4gUmV2aWV3ZWQt
Ynk6IEppbmppZSBSdWFuIDxydWFuamluamllQGh1YXdlaS5jb20+Cj4gCj4gQmVzdCByZWdhcmRz
LAo+IEppbmppZQo+IAo+Pgo+PiBObyBmdW5jdGlvbmFsIGNoYW5nZS4KPj4KPj4gU2lnbmVkLW9m
Zi1ieTogV2FuZHVuIENoZW4gPGNoZW53YW5kdW5AbGl4aWFuZy5jb20+Cj4+IFRlc3RlZC1ieTog
TWVpamluZyBaaGFvIDx6aGFvbWVpamluZ0BsaXhpYW5nLmNvbT4KPj4gQWNrZWQtYnk6IEJhb3F1
YW4gSGUgPGJhb3F1YW4uaGVAbGludXguZGV2Pgo+PiAtLS0KPj4gIGFyY2gvYXJtNjQva2VybmVs
L21hY2hpbmVfa2V4ZWNfZmlsZS5jICAgICB8IDI5IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPj4g
IGFyY2gvbG9vbmdhcmNoL2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyB8IDI3IC0tLS0tLS0t
LS0tLS0tLS0tLS0tCj4+ICBhcmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyAg
ICAgfCAyNiAtLS0tLS0tLS0tLS0tLS0tLS0tCj4+ICBrZXJuZWwvY3Jhc2hfY29yZS5jICAgICAg
ICAgICAgICAgICAgICAgICAgfCAyNyArKysrKysrKysrKysrKysrKysrKwo+PiAgNCBmaWxlcyBj
aGFuZ2VkLCAyNyBpbnNlcnRpb25zKCspLCA4MiBkZWxldGlvbnMoLSkKPj4KPj4gZGlmZiAtLWdp
dCBhL2FyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jIGIvYXJjaC9hcm02NC9r
ZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPj4gaW5kZXggMTRmNDUzZGQwOTQ2Li4xODY5NWYw
MTA0M2MgMTAwNjQ0Cj4+IC0tLSBhL2FyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4ZWNfZmls
ZS5jCj4+ICsrKyBiL2FyY2gvYXJtNjQva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jCj4+IEBA
IC0xNCw3ICsxNCw2IEBACj4+ICAjaW5jbHVkZSA8bGludXgva2VybmVsLmg+Cj4+ICAjaW5jbHVk
ZSA8bGludXgva2V4ZWMuaD4KPj4gICNpbmNsdWRlIDxsaW51eC9saWJmZHQuaD4KPj4gLSNpbmNs
dWRlIDxsaW51eC9tZW1ibG9jay5oPgo+PiAgI2luY2x1ZGUgPGxpbnV4L29mLmg+Cj4+ICAjaW5j
bHVkZSA8bGludXgvb2ZfZmR0Lmg+Cj4+ICAjaW5jbHVkZSA8bGludXgvc2xhYi5oPgo+PiBAQCAt
MzksMzQgKzM4LDYgQEAgaW50IGFyY2hfa2ltYWdlX2ZpbGVfcG9zdF9sb2FkX2NsZWFudXAoc3Ry
dWN0IGtpbWFnZSAqaW1hZ2UpCj4+ICAJcmV0dXJuIGtleGVjX2ltYWdlX3Bvc3RfbG9hZF9jbGVh
bnVwX2RlZmF1bHQoaW1hZ2UpOwo+PiAgfQo+PiAgCj4+IC0jaWZkZWYgQ09ORklHX0NSQVNIX0RV
TVAKPj4gLXVuc2lnbmVkIGludCBhcmNoX2dldF9zeXN0ZW1fbnJfcmFuZ2VzKHZvaWQpCj4+IC17
Cj4+IC0JdW5zaWduZWQgaW50IG5yX3JhbmdlcyA9IDIgKyBjcmFzaGtfY21hX2NudDsgLyogZm9y
IGV4Y2x1c2lvbiBvZiBjcmFzaGtlcm5lbCByZWdpb24gKi8KPj4gLQlwaHlzX2FkZHJfdCBzdGFy
dCwgZW5kOwo+PiAtCXU2NCBpOwo+PiAtCj4+IC0JZm9yX2VhY2hfbWVtX3JhbmdlKGksICZzdGFy
dCwgJmVuZCkKPj4gLQkJbnJfcmFuZ2VzKys7Cj4+IC0KPj4gLQlyZXR1cm4gbnJfcmFuZ2VzOwo+
PiAtfQo+PiAtCj4+IC1pbnQgYXJjaF9jcmFzaF9wb3B1bGF0ZV9jbWVtKHN0cnVjdCBjcmFzaF9t
ZW0gKmNtZW0pCj4+IC17Cj4+IC0JcGh5c19hZGRyX3Qgc3RhcnQsIGVuZDsKPj4gLQl1NjQgaTsK
Pj4gLQo+PiAtCWZvcl9lYWNoX21lbV9yYW5nZShpLCAmc3RhcnQsICZlbmQpIHsKPj4gLQkJY21l
bS0+cmFuZ2VzW2NtZW0tPm5yX3Jhbmdlc10uc3RhcnQgPSBzdGFydDsKPj4gLQkJY21lbS0+cmFu
Z2VzW2NtZW0tPm5yX3Jhbmdlc10uZW5kID0gZW5kIC0gMTsKPj4gLQkJY21lbS0+bnJfcmFuZ2Vz
Kys7Cj4+IC0JfQo+PiAtCj4+IC0JcmV0dXJuIDA7Cj4+IC19Cj4+IC0jZW5kaWYKPj4gLQo+PiAg
LyoKPj4gICAqIFRyaWVzIHRvIGFkZCB0aGUgaW5pdHJkIGFuZCBEVEIgdG8gdGhlIGltYWdlLiBJ
ZiBpdCBpcyBub3QgcG9zc2libGUgdG8gZmluZAo+PiAgICogdmFsaWQgbG9jYXRpb25zLCB0aGlz
IGZ1bmN0aW9uIHdpbGwgdW5kbyBjaGFuZ2VzIHRvIHRoZSBpbWFnZSBhbmQgcmV0dXJuIG5vbgo+
PiBkaWZmIC0tZ2l0IGEvYXJjaC9sb29uZ2FyY2gva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5j
IGIvYXJjaC9sb29uZ2FyY2gva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jCj4+IGluZGV4IDBm
ZTYwOTA3Yjk3Zi4uYmVmNDU5Mjg3NjgzIDEwMDY0NAo+PiAtLS0gYS9hcmNoL2xvb25nYXJjaC9r
ZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMKPj4gKysrIGIvYXJjaC9sb29uZ2FyY2gva2VybmVs
L21hY2hpbmVfa2V4ZWNfZmlsZS5jCj4+IEBAIC0xMyw3ICsxMyw2IEBACj4+ICAjaW5jbHVkZSA8
bGludXgvaW9wb3J0Lmg+Cj4+ICAjaW5jbHVkZSA8bGludXgva2VybmVsLmg+Cj4+ICAjaW5jbHVk
ZSA8bGludXgva2V4ZWMuaD4KPj4gLSNpbmNsdWRlIDxsaW51eC9tZW1ibG9jay5oPgo+PiAgI2lu
Y2x1ZGUgPGxpbnV4L3NsYWIuaD4KPj4gICNpbmNsdWRlIDxsaW51eC9zdHJpbmcuaD4KPj4gICNp
bmNsdWRlIDxsaW51eC90eXBlcy5oPgo+PiBAQCAtNTYsMzIgKzU1LDYgQEAgc3RhdGljIHZvaWQg
Y21kbGluZV9hZGRfaW5pdHJkKHN0cnVjdCBraW1hZ2UgKmltYWdlLCB1bnNpZ25lZCBsb25nICpj
bWRsaW5lX3RtcGwKPj4gIH0KPj4gIAo+PiAgI2lmZGVmIENPTkZJR19DUkFTSF9EVU1QCj4+IC11
bnNpZ25lZCBpbnQgYXJjaF9nZXRfc3lzdGVtX25yX3Jhbmdlcyh2b2lkKQo+PiAtewo+PiAtCWlu
dCBucl9yYW5nZXMgPSAyOyAvKiBmb3IgZXhjbHVzaW9uIG9mIGNyYXNoa2VybmVsIHJlZ2lvbiAq
Lwo+PiAtCXBoeXNfYWRkcl90IHN0YXJ0LCBlbmQ7Cj4+IC0JdWludDY0X3QgaTsKPj4gLQo+PiAt
CWZvcl9lYWNoX21lbV9yYW5nZShpLCAmc3RhcnQsICZlbmQpCj4+IC0JCW5yX3JhbmdlcysrOwo+
PiAtCj4+IC0JcmV0dXJuIG5yX3JhbmdlczsKPj4gLX0KPj4gLQo+PiAtaW50IGFyY2hfY3Jhc2hf
cG9wdWxhdGVfY21lbShzdHJ1Y3QgY3Jhc2hfbWVtICpjbWVtKQo+PiAtewo+PiAtCXBoeXNfYWRk
cl90IHN0YXJ0LCBlbmQ7Cj4+IC0JdWludDY0X3QgaTsKPj4gLQo+PiAtCWZvcl9lYWNoX21lbV9y
YW5nZShpLCAmc3RhcnQsICZlbmQpIHsKPj4gLQkJY21lbS0+cmFuZ2VzW2NtZW0tPm5yX3Jhbmdl
c10uc3RhcnQgPSBzdGFydDsKPj4gLQkJY21lbS0+cmFuZ2VzW2NtZW0tPm5yX3Jhbmdlc10uZW5k
ID0gZW5kIC0gMTsKPj4gLQkJY21lbS0+bnJfcmFuZ2VzKys7Cj4+IC0JfQo+PiAtCj4+IC0JcmV0
dXJuIDA7Cj4+IC19Cj4+IC0KPj4gIC8qCj4+ICAgKiBBZGQgdGhlICJtZW09c2l6ZUBzdGFydCIg
Y29tbWFuZCBsaW5lIHBhcmFtZXRlciB0byBjb21tYW5kIGxpbmUsIGluZGljYXRpbmcgdGhlCj4+
ICAgKiBtZW1vcnkgcmVnaW9uIHRoZSBuZXcga2VybmVsIGNhbiB1c2UgdG8gYm9vdCBpbnRvLgo+
PiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMgYi9h
cmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYwo+PiBpbmRleCBkYWQ3ZjAyMzY1
ZDMuLmZkYzY2OTVlODU4OCAxMDA2NDQKPj4gLS0tIGEvYXJjaC9yaXNjdi9rZXJuZWwvbWFjaGlu
ZV9rZXhlY19maWxlLmMKPj4gKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19m
aWxlLmMKPj4gQEAgLTM3LDMyICszNyw2IEBAIGludCBhcmNoX2tpbWFnZV9maWxlX3Bvc3RfbG9h
ZF9jbGVhbnVwKHN0cnVjdCBraW1hZ2UgKmltYWdlKQo+PiAgfQo+PiAgCj4+ICAjaWZkZWYgQ09O
RklHX0NSQVNIX0RVTVAKPj4gLXVuc2lnbmVkIGludCBhcmNoX2dldF9zeXN0ZW1fbnJfcmFuZ2Vz
KHZvaWQpCj4+IC17Cj4+IC0JdW5zaWduZWQgaW50IG5yX3JhbmdlcyA9IDIgKyBjcmFzaGtfY21h
X2NudDsgLyogRm9yIGV4Y2x1c2lvbiBvZiBjcmFzaGtlcm5lbCByZWdpb24gKi8KPj4gLQlwaHlz
X2FkZHJfdCBzdGFydCwgZW5kOwo+PiAtCXU2NCBpOwo+PiAtCj4+IC0JZm9yX2VhY2hfbWVtX3Jh
bmdlKGksICZzdGFydCwgJmVuZCkKPj4gLQkJbnJfcmFuZ2VzKys7Cj4+IC0KPj4gLQlyZXR1cm4g
bnJfcmFuZ2VzOwo+PiAtfQo+PiAtCj4+IC1pbnQgYXJjaF9jcmFzaF9wb3B1bGF0ZV9jbWVtKHN0
cnVjdCBjcmFzaF9tZW0gKmNtZW0pCj4+IC17Cj4+IC0JcGh5c19hZGRyX3Qgc3RhcnQsIGVuZDsK
Pj4gLQl1NjQgaTsKPj4gLQo+PiAtCWZvcl9lYWNoX21lbV9yYW5nZShpLCAmc3RhcnQsICZlbmQp
IHsKPj4gLQkJY21lbS0+cmFuZ2VzW2NtZW0tPm5yX3Jhbmdlc10uc3RhcnQgPSBzdGFydDsKPj4g
LQkJY21lbS0+cmFuZ2VzW2NtZW0tPm5yX3Jhbmdlc10uZW5kID0gZW5kIC0gMTsKPj4gLQkJY21l
bS0+bnJfcmFuZ2VzKys7Cj4+IC0JfQo+PiAtCj4+IC0JcmV0dXJuIDA7Cj4+IC19Cj4+IC0KPj4g
IHN0YXRpYyBjaGFyICpzZXR1cF9rZHVtcF9jbWRsaW5lKHN0cnVjdCBraW1hZ2UgKmltYWdlLCBj
aGFyICpjbWRsaW5lLAo+PiAgCQkJCSB1bnNpZ25lZCBsb25nIGNtZGxpbmVfbGVuKQo+PiAgewo+
PiBkaWZmIC0tZ2l0IGEva2VybmVsL2NyYXNoX2NvcmUuYyBiL2tlcm5lbC9jcmFzaF9jb3JlLmMK
Pj4gaW5kZXggZDBiZDJkMGNmODk5Li5mYWEwZjIyZGJiNDEgMTAwNjQ0Cj4+IC0tLSBhL2tlcm5l
bC9jcmFzaF9jb3JlLmMKPj4gKysrIGIva2VybmVsL2NyYXNoX2NvcmUuYwo+PiBAQCAtMjgxLDgg
KzI4MSwzNSBAQCBzdGF0aWMgc3RydWN0IGNyYXNoX21lbSAqYWxsb2NfY21lbSh1bnNpZ25lZCBp
bnQgbnJfcmFuZ2VzKQo+PiAgCXJldHVybiBjbWVtOwo+PiAgfQo+PiAgCj4+ICsjaWZkZWYgQ09O
RklHX0FSQ0hfS0VFUF9NRU1CTE9DSwo+PiArdW5zaWduZWQgaW50IF9fd2VhayBhcmNoX2dldF9z
eXN0ZW1fbnJfcmFuZ2VzKHZvaWQpCj4+ICt7Cj4+ICsJdW5zaWduZWQgaW50IG5yX3JhbmdlcyA9
IDIgKyBjcmFzaGtfY21hX2NudDsgLyogY3Jhc2hrX3JlcyArIGNyYXNoa19sb3dfcmVzLCArQ01B
IHNwbGl0cyAqLwo+PiArCXBoeXNfYWRkcl90IHN0YXJ0LCBlbmQ7Cj4+ICsJdTY0IGk7Cj4+ICsK
Pj4gKwlmb3JfZWFjaF9tZW1fcmFuZ2UoaSwgJnN0YXJ0LCAmZW5kKQo+PiArCQlucl9yYW5nZXMr
KzsKPj4gKwlyZXR1cm4gbnJfcmFuZ2VzOwo+PiArfQo+PiArCj4+ICtpbnQgX193ZWFrIGFyY2hf
Y3Jhc2hfcG9wdWxhdGVfY21lbShzdHJ1Y3QgY3Jhc2hfbWVtICpjbWVtKQo+PiArewo+PiArCXBo
eXNfYWRkcl90IHN0YXJ0LCBlbmQ7Cj4+ICsJdTY0IGk7Cj4+ICsKPj4gKwlmb3JfZWFjaF9tZW1f
cmFuZ2UoaSwgJnN0YXJ0LCAmZW5kKSB7Cj4+ICsJCWNtZW0tPnJhbmdlc1tjbWVtLT5ucl9yYW5n
ZXNdLnN0YXJ0ID0gc3RhcnQ7Cj4+ICsJCWNtZW0tPnJhbmdlc1tjbWVtLT5ucl9yYW5nZXNdLmVu
ZCA9IGVuZCAtIDE7Cj4+ICsJCWNtZW0tPm5yX3JhbmdlcysrOwo+PiArCX0KPj4gKwlyZXR1cm4g
MDsKPj4gK30KPj4gKyNlbHNlCj4+ICB1bnNpZ25lZCBpbnQgX193ZWFrIGFyY2hfZ2V0X3N5c3Rl
bV9ucl9yYW5nZXModm9pZCkgeyByZXR1cm4gMDsgfQo+PiAgaW50IF9fd2VhayBhcmNoX2NyYXNo
X3BvcHVsYXRlX2NtZW0oc3RydWN0IGNyYXNoX21lbSAqY21lbSkgeyByZXR1cm4gLTE7IH0KPj4g
KyNlbmRpZgo+PiArCj4+ICBpbnQgX193ZWFrIGFyY2hfY3Jhc2hfZXhjbHVkZV9yYW5nZXMoc3Ry
dWN0IGNyYXNoX21lbSAqY21lbSkgeyByZXR1cm4gMDsgfQo+PiAgCj4+ICBpbnQgX193ZWFrIGFy
Y2hfY3Jhc2hfZXhjbHVkZV9tZW1fcmFuZ2Uoc3RydWN0IGNyYXNoX21lbSAqKm1lbSwKPiAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNj
diBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
