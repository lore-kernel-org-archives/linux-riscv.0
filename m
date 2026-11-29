Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47314606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 08:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EgRJhx9s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=R+vqWEeB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pIqXKf1QAftwQTrqqzNvEUSvWYEmvbAxlKwGk8sNars=; b=EgRJhx9sEh4ySxllmrB3I+oKBr
	FItGMGMWoHQjvkcGcEuaR2VgfDvy7oPw+wDs5x0s80Ojm+At45BCsBMLpnfE8sP0x8Tc8z2JltZ/q
	lyiThX+4xHKkAJODX6lpSWBP/ML9GlUVH9BmQCdz8SAW1nWkf94zxI4wByf/xZh+cFoydvPH93kgp
	PUfkjUXb8G6NK+JMKm0z+XUdGamx6IQvudmIh2iBrdi+Etoh7DKog0yPtGP1h/XooBkk76qZEiXGS
	Z80PYQYs+Z0bhOqvC9t86UCQGab36RHDre/XQG/Xwt1J92+19bGktVg/0Wk9Uu8Xnlg4ddk35Sf2l
	n3DYS5ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaI8-00000001hBT-06Kz;
	Sun, 29 Nov 2026 08:29:48 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaI4-00000001hAf-2OWK
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 08:29:46 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-49412eb1474so6220312f8f.3
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795940982; cv=none;
        d=google.com; s=arc-20260327;
        b=p0RXS8tgt4QkH74pKRF02ANv9/JkWLgWjt45ker9hDWHPVP4Oji7JqRgOWaK89ymkM
         fw55BC5UP8UOiGK7rHSHCIBVakz/+qbCUBgtY9Z5QAWUr4cPP2grxnWscObjORkee5Qj
         wnOKYVSbUhhmR6xdL5znKtjEafFeydN0RkNr/Fy5ekNl0iSFNv69UIInVyqBLZBC/jUw
         1ZqCq9MdgT4WyOpH6fOGzl+gp7CJc2/N3UJIrF7HgifZCQZ+71R71aAz6mZbZALuGzJM
         EgIp5Pdcgi4S4AVvcgRp+XlRLWWH0KnBhOorSZivZ8YM1XJpqC/OGAfkMhJV9kx7KBPk
         UiZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        fh=7rxtIYmn2F5cRZXqYfKEuWcfKR3a9irAJ9Cs6tLJhLE=;
        b=NrOqMP/2nfmUbcdSFnpwr70WqEQ9O9O8rQ0EOTM6PSrrtoJ/UBBVvFafnGbm+dzzMT
         5SYza3s90kWhjG4cvd+jXv8rkrIb8JszBVNy6D3QhTATcTHgo/hRg0tbVg6Tp61CfttH
         kXd6FgKzYcU7rEs5IfAnXI/EVb6O2Rjs/3l/aZFWto2hTA7In8D1kv3ke5zEw1Vxmqtl
         l+iApIYeTafR6nOKVYhxGyVaJyHp/egGzJlkc8QjrqbImgl8zZK//XmJuwsOERAlJi+9
         Fj+914pYzit4LRPzHXv4n0H62TC+ArYNSKECITqBUcddylxcDSaxxah0emDRDO1lZ8HG
         YwIA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795940982; x=1796545782; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        b=R+vqWEeBLvfBnUoihsVi1O9Max6UPcfy1Nw6kxRFsNVUbAcAD7dW2rgPPLwjs1Vbyf
         I+Xs7e/aiO8o0+kxG0WNI49UtaxB94V+COnHW+1YmIwQaYRhwpON57vrW91hCjY9SlYK
         Yhc9UmXwD3WdM/z6f9T4MiFJyshDnHYpdAMZHOpDt4iNR3VeRoR3VTxPWjexvp80bkYS
         ZXf94DPCLtQc4VV59ijSVvowYlNt1I3hrOPEuVC5AIsP6yEQz0zl5FsBYjCtoUH12k04
         8vkI46lasgkUfF1yKeRDh0mjKqjpYUmxWrkYlc2tT6RtP6wzsnUwla45b1oWwuOJ/U7c
         KdDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940982; x=1796545782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        b=ThNEelvhFIAsXKKgFHkgfEOxKN/7uWQ/8aP0FwVUpFS+H5BKrQcpjeHHML5LxVdFbf
         CS6yE3OeFKWhDr0WzZP6bH0mIZZIVp+QLgCXFpZGJEddqRMz+4ZS1b+DA7sO6Jmi31yY
         6bv1mYIVJKwwd6i10h0TPZIoAgPFNPIPxrATroRTVuMa55nMycTdFQjsFs29RSa1eYRK
         biqu04wBlfWLHk45bI+3qN23HJegZ94h3nfoFQMb6G/NKNr8l4LIRNsq89NFek1PwJpP
         gktnrYyE3c5bDTxL6Sf+jCrQ8bA/waElP26SmhQqzj8OxL9C2oLBjsB1l7Q1K8NBNIeW
         40sg==
X-Forwarded-Encrypted: i=1; AL+hErF0BH5K1KifOnRS1TR48JE5IGJE3cg7dWFnd4JbsaYKG+Vgu1rKQvJo6YgFJApBofFWC40APfitliOBjw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/48nw8WRNjh+zbERdvQ+rhtbJUTNVoU6UibGV4UbGRyj3i9vg7
	6s1CJGm9WFB0IbJhbLtmnx8WkO1mvDCEfkjuD0VH2E3yXoFeRUQxsKlLvmRFogxQd2FPQthxlSY
	y3EVNE/haY0EBLe4FP2IPJDWS/Z7EgnAMs3BTTUkEcqJMg6wqAPBZ
X-Gm-Gg: AZFdTZfx4PlXB2B/N9epcO+qDaV4r4XPBba5S5+WDsVm377N7wbFV8GWIN5kcdT4lMd
	vR96/7H2lywnPhYsMr5W2sP50vucPfoaagnDRw+tOBOaXMTU/IH9jKm8qBEJHjlroS6ByWLMX8K
	ytfx4wzXVLABCJ1aurHwvLeTz+deAcA/fTsi/lzK5DCWM09kkwWCkc8gW6q9z6nLdzTCvBxytPw
	dgaD54/zRr3EqAr4j8qJR+iwnlfhZ80hQQHYj+kwGEHPKbEwBAWmacuq4PDS5w8ZWPy1SzNDmye
	i5ATxtF5ea0nhoc9d5BdFO0LYwPSIXpnrsPxBT6KK+pHw3ARWK80Z1wTkH0ACq09w53gskCtO5x
	wVI82V2p4G8MRfvaUBB662/fqc5I/SKgcqQWjw3UOQozibRDcWff4uK8nTRHld9ZLnAU5uEH4g8
	v+459qfkJFzjNAitrh5Dc17s2Va5i3fJ9SQbeG9rZ4lv+aibku2rTt
X-Received: by 2002:a5d:5888:0:b0:48b:1a0:5630 with SMTP id
 ffacd0b85a97d-4abb627ee7fmr53301090f8f.41.1795940982244; Sun, 29 Nov 2026
 00:29:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029120307.721902-1-xiangwencheng@lanxincomputing.com>
In-Reply-To: <20261029120307.721902-1-xiangwencheng@lanxincomputing.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 13:59:29 +0530
X-Gm-Features: Aa3M54obdVvnXCUC1ZBnuqoAX-F8mXCWkeCzfqWmQVAX0aiRd7ljN79yKFjlaSY
Message-ID: <CAAhSdy0zFwLZPxKM8M8PObkSMa8CJJco1Qa8oHT2wRt_k9TSuw@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection
To: BillXiang <xiangwencheng@lanxincomputing.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, nutty.liu@hotmail.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_002944_654823_D0E40179 
X-CRM114-Status: GOOD (  24.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBPY3QgMjksIDIwMjYgYXQgNTozM+KAr1BNIEJpbGxYaWFuZwo8eGlhbmd3ZW5jaGVu
Z0BsYW54aW5jb21wdXRpbmcuY29tPiB3cm90ZToKPgo+IFJlcGxhY2UgbGluZWFyIHNlYXJjaGVz
IG92ZXIgYWxsIHZDUFVzIGluIE1TSSBpbmplY3Rpb24gcGF0aHMgd2l0aCBhCj4gaGFydF9pbmRl
eCAtPiB2Q1BVIHhhcnJheSBsb29rdXAgdGFibGUuIFRoaXMgYXZvaWRzIE8obikgc2NhbnMgb24K
PiBldmVyeSBpbmplY3RlZCBpbnRlcnJ1cHQgYW5kIGltcHJvdmVzIHBlcmZvcm1hbmNlIHdoZW4g
dGhlIG51bWJlciBvZgo+IHZDUFVzIGlzIGxhcmdlLgo+Cj4gQm90aCBrdm1fcmlzY3ZfYWlhX2lu
amVjdF9tc2lfYnlfaWQoKSBhbmQga3ZtX3Jpc2N2X2FpYV9pbmplY3RfbXNpKCkKPiBub3cgdXNl
IHRoZSB0YWJsZSBpbnN0ZWFkIG9mIGl0ZXJhdGluZyBvdmVyIHRoZSB2Q1BVIGxpc3QuCj4KPiBT
aWduZWQtb2ZmLWJ5OiBCaWxsWGlhbmcgPHhpYW5nd2VuY2hlbmdAbGFueGluY29tcHV0aW5nLmNv
bT4KPiAtLS0KPiBDaGFuZ2VzIGluIHYzOgo+IC0gRml4IGZvcm1hdC4KPgo+IENoYW5nZXMgaW4g
djI6Cj4gLSBVc2UgeGFycmF5IGluc3RlYWQgb2Ygbm9ybWFsIGFycmF5IHRvIGhhbmRsZSBpbmNv
bnRpZ3VvdXMgaGFydF9pbmRleC4KPiAtIExpbmsgdG8gdjE6Cj4gICBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9rdm0tcmlzY3YvMjAyNjA3MzAwOTM2MTQuOTgzNTA4LTEteGlhbmd3ZW5jaGVuZ0Bs
YW54aW5jb21wdXRpbmcuY29tLwo+IC0tLQo+ICBhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV9h
aWEuaCB8ICAzICsrCj4gIGFyY2gvcmlzY3Yva3ZtL2FpYV9kZXZpY2UuYyAgICAgIHwgNDggKysr
KysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCAyOSBpbnNl
cnRpb25zKCspLCAyMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2lu
Y2x1ZGUvYXNtL2t2bV9haWEuaCBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20va3ZtX2FpYS5oCj4g
aW5kZXggYWIwM2Y4NTNlNTA3Li4zYjA3NWYxOGUxZDYgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNj
di9pbmNsdWRlL2FzbS9rdm1fYWlhLmgKPiArKysgYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2
bV9haWEuaAo+IEBAIC0xMiw2ICsxMiw3IEBACj4KPiAgI2luY2x1ZGUgPGxpbnV4L2p1bXBfbGFi
ZWwuaD4KPiAgI2luY2x1ZGUgPGxpbnV4L2t2bV90eXBlcy5oPgo+ICsjaW5jbHVkZSA8bGludXgv
eGFycmF5Lmg+Cj4gICNpbmNsdWRlIDxhc20vY3NyLmg+Cj4KPiAgc3RydWN0IGt2bV9haWEgewo+
IEBAIC00Nyw2ICs0OCw4IEBAIHN0cnVjdCBrdm1fYWlhIHsKPgo+ICAgICAgICAgLyogSW50ZXJu
YWwgc3RhdGUgb2YgQVBMSUMgKi8KPiAgICAgICAgIHZvaWQgICAgICAgICAgICAqYXBsaWNfc3Rh
dGU7Cj4gKwo+ICsgICAgICAgc3RydWN0IHhhcnJheSBoYXJ0X3RvX3ZjcHU7CgpVc2luZyBoYXJ0
X2luZGV4X3RvX3ZjcHUgYXMgeGFycmF5IG5hbWUgd291bGQgaGF2ZSBiZWVuIGJldHRlci4KSSB3
aWxsIHVwZGF0ZSBhdCB0aGUgdGltZSBvZiBtZXJnaW5nIGFuZCBhbHNvIGFkZCBzaW5nbGUgbGlu
ZSBjb21tZW50cwphdCBhcHByb3ByaWF0ZSBwbGFjZXMuCgo+ICB9Owo+Cj4gIHN0cnVjdCBrdm1f
dmNwdV9haWFfY3NyIHsKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rdm0vYWlhX2RldmljZS5j
IGIvYXJjaC9yaXNjdi9rdm0vYWlhX2RldmljZS5jCj4gaW5kZXggZWZjN2MwYmNmYmE5Li5iNzZj
ZTBiNDY2OWEgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vYWlhX2RldmljZS5jCj4gKysr
IGIvYXJjaC9yaXNjdi9rdm0vYWlhX2RldmljZS5jCj4gQEAgLTI1OSw2ICsyNTksOCBAQCBzdGF0
aWMgaW50IGFpYV9pbml0KHN0cnVjdCBrdm0gKmt2bSkKPiAgICAgICAgIGlmIChyZXQpCj4gICAg
ICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4KPiArICAgICAgIHhhX2luaXQoJmFpYS0+aGFydF90
b192Y3B1KTsKPiArCj4gICAgICAgICAvKiBJdGVyYXRlIG92ZXIgZWFjaCBWQ1BVICovCj4gICAg
ICAgICBrdm1fZm9yX2VhY2hfdmNwdShpZHgsIHZjcHUsIGt2bSkgewo+ICAgICAgICAgICAgICAg
ICB2YWlhID0gJnZjcHUtPmFyY2guYWlhX2NvbnRleHQ7Cj4gQEAgLTI4MSw2ICsyODMsMTEgQEAg
c3RhdGljIGludCBhaWFfaW5pdChzdHJ1Y3Qga3ZtICprdm0pCj4gICAgICAgICAgICAgICAgIHZh
aWEtPmhhcnRfaW5kZXggPSBhaWFfaW1zaWNfaGFydF9pbmRleChhaWEsCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2YWlhLT5pbXNpY19h
ZGRyKTsKPgo+ICsgICAgICAgICAgICAgICByZXQgPSB4YV9pbnNlcnQoJmFpYS0+aGFydF90b192
Y3B1LCB2YWlhLT5oYXJ0X2luZGV4LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
dmNwdSwgR0ZQX0tFUk5FTCk7Cj4gKyAgICAgICAgICAgICAgIGlmIChyZXQpCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgZ290byBmYWlsX2NsZWFudXBfaW1zaWNzOwo+ICsKPiAgICAgICAgICAg
ICAgICAgLyogSW5pdGlhbGl6ZSBJTVNJQyBmb3IgdGhpcyBWQ1BVICovCj4gICAgICAgICAgICAg
ICAgIHJldCA9IGt2bV9yaXNjdl92Y3B1X2FpYV9pbXNpY19pbml0KHZjcHUpOwo+ICAgICAgICAg
ICAgICAgICBpZiAocmV0KQo+IEBAIC0yOTksNiArMzA2LDcgQEAgc3RhdGljIGludCBhaWFfaW5p
dChzdHJ1Y3Qga3ZtICprdm0pCj4gICAgICAgICAgICAgICAgICAgICAgICAgY29udGludWU7Cj4g
ICAgICAgICAgICAgICAgIGt2bV9yaXNjdl92Y3B1X2FpYV9pbXNpY19jbGVhbnVwKHZjcHUpOwo+
ICAgICAgICAgfQo+ICsgICAgICAgeGFfZGVzdHJveSgmYWlhLT5oYXJ0X3RvX3ZjcHUpOwo+ICAg
ICAgICAga3ZtX3Jpc2N2X2FpYV9hcGxpY19jbGVhbnVwKGt2bSk7Cj4gICAgICAgICByZXR1cm4g
cmV0Owo+ICB9Cj4gQEAgLTU1NywzMCArNTY1LDI1IEBAIHZvaWQga3ZtX3Jpc2N2X3ZjcHVfYWlh
X2RlaW5pdChzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUpCj4gIGludCBrdm1fcmlzY3ZfYWlhX2luamVj
dF9tc2lfYnlfaWQoc3RydWN0IGt2bSAqa3ZtLCB1MzIgaGFydF9pbmRleCwKPiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIHUzMiBndWVzdF9pbmRleCwgdTMyIGlpZCkKPiAgewo+
IC0gICAgICAgdW5zaWduZWQgbG9uZyBpZHg7Cj4gICAgICAgICBzdHJ1Y3Qga3ZtX3ZjcHUgKnZj
cHU7Cj4gKyAgICAgICBzdHJ1Y3Qga3ZtX2FpYSAqYWlhID0gJmt2bS0+YXJjaC5haWE7Cj4KPiAg
ICAgICAgIC8qIFByb2NlZWQgb25seSBpZiBBSUEgd2FzIGluaXRpYWxpemVkIHN1Y2Nlc3NmdWxs
eSAqLwo+ICAgICAgICAgaWYgKCFrdm1fcmlzY3ZfYWlhX2luaXRpYWxpemVkKGt2bSkpCj4gICAg
ICAgICAgICAgICAgIHJldHVybiAtRUJVU1k7Cj4KPiAtICAgICAgIC8qIEluamVjdCBNU0kgdG8g
bWF0Y2hpbmcgVkNQVSAqLwo+IC0gICAgICAga3ZtX2Zvcl9lYWNoX3ZjcHUoaWR4LCB2Y3B1LCBr
dm0pIHsKPiAtICAgICAgICAgICAgICAgaWYgKHZjcHUtPmFyY2guYWlhX2NvbnRleHQuaGFydF9p
bmRleCA9PSBoYXJ0X2luZGV4KQo+IC0gICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBrdm1f
cmlzY3ZfdmNwdV9haWFfaW1zaWNfaW5qZWN0KHZjcHUsCj4gLSAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3Vlc3RfaW5kZXgsCj4g
LSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgMCwgaWlkKTsKPiAtICAgICAgIH0KPiArICAgICAgIHZjcHUgPSB4YV9sb2FkKCZhaWEt
PmhhcnRfdG9fdmNwdSwgaGFydF9pbmRleCk7Cj4gKyAgICAgICBpZiAoIXZjcHUpCj4gKyAgICAg
ICAgICAgICAgIHJldHVybiAwOwo+Cj4gLSAgICAgICByZXR1cm4gMDsKPiArICAgICAgIHJldHVy
biBrdm1fcmlzY3ZfdmNwdV9haWFfaW1zaWNfaW5qZWN0KHZjcHUsIGd1ZXN0X2luZGV4LCAwLCBp
aWQpOwo+ICB9Cj4KPiAgaW50IGt2bV9yaXNjdl9haWFfaW5qZWN0X21zaShzdHJ1Y3Qga3ZtICpr
dm0sIHN0cnVjdCBrdm1fbXNpICptc2kpCj4gIHsKPiAgICAgICAgIGdwYV90IHRwcG4sIGlwcG47
Cj4gLSAgICAgICB1bnNpZ25lZCBsb25nIGlkeDsKPiAgICAgICAgIHN0cnVjdCBrdm1fdmNwdSAq
dmNwdTsKPiAtICAgICAgIHUzMiBnLCB0b2ZmLCBpaWQgPSBtc2ktPmRhdGE7Cj4gKyAgICAgICB1
MzIgZywgdG9mZiwgaWlkID0gbXNpLT5kYXRhLCBoYXJ0X2luZGV4Owo+ICAgICAgICAgc3RydWN0
IGt2bV9haWEgKmFpYSA9ICZrdm0tPmFyY2guYWlhOwo+ICAgICAgICAgZ3BhX3QgdGFyZ2V0ID0g
KCgoZ3BhX3QpbXNpLT5hZGRyZXNzX2hpKSA8PCAzMikgfCBtc2ktPmFkZHJlc3NfbG87Cj4KPiBA
QCAtNTk1LDE4ICs1OTgsMTYgQEAgaW50IGt2bV9yaXNjdl9haWFfaW5qZWN0X21zaShzdHJ1Y3Qg
a3ZtICprdm0sIHN0cnVjdCBrdm1fbXNpICptc2kpCj4gICAgICAgICBnID0gdHBwbiAmIChCSVQo
YWlhLT5ucl9ndWVzdF9iaXRzKSAtIDEpOwo+ICAgICAgICAgdHBwbiAmPSB+KChncGFfdCkoQklU
KGFpYS0+bnJfZ3Vlc3RfYml0cykgLSAxKSk7Cj4KPiAtICAgICAgIC8qIEluamVjdCBNU0kgdG8g
bWF0Y2hpbmcgVkNQVSAqLwo+IC0gICAgICAga3ZtX2Zvcl9lYWNoX3ZjcHUoaWR4LCB2Y3B1LCBr
dm0pIHsKPiAtICAgICAgICAgICAgICAgaXBwbiA9IHZjcHUtPmFyY2guYWlhX2NvbnRleHQuaW1z
aWNfYWRkciA+Pgo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBJTVNJ
Q19NTUlPX1BBR0VfU0hJRlQ7Cj4gLSAgICAgICAgICAgICAgIGlmIChpcHBuID09IHRwcG4pIHsK
PiAtICAgICAgICAgICAgICAgICAgICAgICB0b2ZmID0gdGFyZ2V0ICYgKElNU0lDX01NSU9fUEFH
RV9TWiAtIDEpOwo+IC0gICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBrdm1fcmlzY3ZfdmNw
dV9haWFfaW1zaWNfaW5qZWN0KHZjcHUsIGcsCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdG9mZiwgaWlkKTsKPiAtICAgICAg
ICAgICAgICAgfQo+IC0gICAgICAgfQo+ICsgICAgICAgaGFydF9pbmRleCA9IGFpYV9pbXNpY19o
YXJ0X2luZGV4KGFpYSwgdGFyZ2V0KTsKPiArICAgICAgIHZjcHUgPSB4YV9sb2FkKCZhaWEtPmhh
cnRfdG9fdmNwdSwgaGFydF9pbmRleCk7Cj4gKyAgICAgICBpZiAoIXZjcHUpCj4gKyAgICAgICAg
ICAgICAgIHJldHVybiAwOwo+Cj4gLSAgICAgICByZXR1cm4gMDsKPiArICAgICAgIGlwcG4gPSB2
Y3B1LT5hcmNoLmFpYV9jb250ZXh0Lmltc2ljX2FkZHIgPj4gSU1TSUNfTU1JT19QQUdFX1NISUZU
Owo+ICsgICAgICAgaWYgKGlwcG4gIT0gdHBwbikKPiArICAgICAgICAgICAgICAgcmV0dXJuIDA7
Cj4gKyAgICAgICB0b2ZmID0gdGFyZ2V0ICYgKElNU0lDX01NSU9fUEFHRV9TWiAtIDEpOwo+ICsg
ICAgICAgcmV0dXJuIGt2bV9yaXNjdl92Y3B1X2FpYV9pbXNpY19pbmplY3QodmNwdSwgZywgdG9m
ZiwgaWlkKTsKPiAgfQo+Cj4gIGludCBrdm1fcmlzY3ZfYWlhX2luamVjdF9pcnEoc3RydWN0IGt2
bSAqa3ZtLCB1bnNpZ25lZCBpbnQgaXJxLCBib29sIGxldmVsKQo+IEBAIC02NDcsMTAgKzY0OCwx
MyBAQCB2b2lkIGt2bV9yaXNjdl9haWFfaW5pdF92bShzdHJ1Y3Qga3ZtICprdm0pCj4KPiAgdm9p
ZCBrdm1fcmlzY3ZfYWlhX2Rlc3Ryb3lfdm0oc3RydWN0IGt2bSAqa3ZtKQo+ICB7Cj4gKyAgICAg
ICBzdHJ1Y3Qga3ZtX2FpYSAqYWlhID0gJmt2bS0+YXJjaC5haWE7Cj4gICAgICAgICAvKiBQcm9j
ZWVkIG9ubHkgaWYgQUlBIHdhcyBpbml0aWFsaXplZCBzdWNjZXNzZnVsbHkgKi8KPiAgICAgICAg
IGlmICgha3ZtX3Jpc2N2X2FpYV9pbml0aWFsaXplZChrdm0pKQo+ICAgICAgICAgICAgICAgICBy
ZXR1cm47Cj4KPiArICAgICAgIHhhX2Rlc3Ryb3koJmFpYS0+aGFydF90b192Y3B1KTsKPiArCj4g
ICAgICAgICAvKiBDbGVhbnVwIEFQTElDIGNvbnRleHQgKi8KPiAgICAgICAgIGt2bV9yaXNjdl9h
aWFfYXBsaWNfY2xlYW51cChrdm0pOwo+ICB9Cj4gLS0KPiAyLjUzLjAKCk90aGVyd2lzZSwgTEdU
TS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKUXVldWVk
IHRoaXMgcGF0Y2ggZm9yIExpbnV4LTcuNQoKVGhhbmtzLApBbnVwCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QK
bGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
