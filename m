Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5795606A332
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 18:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E17DlFfJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4F2fWsW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8J72VXhpZY6iHnduymRL3hGDnjlE+VpxcIH76no/2fI=; b=E17DlFfJW7dz0b6br/OVkB1Leg
	jlYtItboDL7q0nAKgEZD2u5FY4BfLVANnL+FG2o9VSv2Pop0a6FU0gF94udq+5EZ/yCCdhgYBTLnC
	gQLT1hiWAjFoFUyxE9AV31YJMy5/hn8pOFV50a/pyh61zWVK52WYpWKFtTZ4zVi/rCRmyDDCTZWAj
	xn17Qjw7sdSTmFe2a4pJ6eZnW4YVMU2Yx5Acy9zrG0up9HwmMJHHm/qFSZYuKgUz5AQa9TS44SpwJ
	FtHLUoCx77GvXaTpBzbYcrBGE7UFAcN9Ov7Hm/wAkxFaPMAatIq9usjNQ9QQP43dDiBWI1i9z96Zm
	bqbAF90g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGNo-000000008b0-1867;
	Thu, 17 Dec 2026 18:39:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGNm-000000008an-1PUa;
	Thu, 17 Dec 2026 18:39:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 137E341613;
	Thu, 17 Dec 2026 18:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27EA1F000DA;
	Thu, 17 Dec 2026 18:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532754;
	bh=5PJDaE3apPsdd3S+ZbVbaunI8Xe+iHUBtebaouKt4Ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B4F2fWsW5wKoPdQXYbM6TBeMzgeDyhZpZe3w2WLZUzuGliGYHWhxr+Oh2ZMlAFQ3G
	 H2/18FsZagYslP8Z8Q+kGDzVLRqljEczOvBLBAqgO31xiynCYjDtgO/KOT6tViq+s8
	 eS/lcHbccwgRMqay6tpJFhbv9cbCvsa7emRkr6Uz1pzJUnDMDduf8FXbVvIKgZHukK
	 LH+7YmzKPEkGE8oq+2iIeTNmp1evSWOPKoIP2/wQ7qhBwJOT7HXVLEMFkVndzLLd9Z
	 enKjHcRA4w5GqE+uwSJxBzeUX+zcb61y675NnQMlsuNER4T3o8S3+LZDQ7vWBx+dTG
	 WdZwp9PdEolVQ==
Date: Thu, 17 Dec 2026 11:39:07 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Anup Patel <anup@brainfault.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Atish Patra <atish.patra@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org, Clement Leger <clement.leger@linux.dev>,
	Sean Christopherson <seanjc@google.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
Message-ID: <20261217183907.GA599975@ax162>
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW51cCwKCk9uIFR1ZSwgRGVjIDA4LCAyMDI2IGF0IDA4OjM0OjA1UE0gKzA1MzAsIEFudXAg
UGF0ZWwgd3JvdGU6Cj4gT24gTW9uLCBEZWMgNywgMjAyNiBhdCA1OjQz4oCvUE0gQW51cCBQYXRl
bCA8YW51cC5wYXRlbEBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToKPiA+Cj4gPiBGcm9tOiBLeWxl
IFplbmcgPGt5bGVib3RAb3BlbmFpLmNvbT4KPiA+Cj4gPiBXaGVuIHVubWFwcGluZyBhIEdQQSBy
YW5nZSwgZmx1c2ggVExCcyBmb3IgdGhlIHByb2Nlc3NlZCBHUEEgcmFuZ2UgKmJlZm9yZSoKPiA+
IGRyb3BwaW5nIG1tdV9sb2NrLiBUaGUgRU5USVJFIHBvaW50IG9mIGhvbGRpbmcgbW11X2xvY2sg
aXMgdG8gZW5zdXJlIG90aGVyCj4gPiBNTVUgb3BlcmF0aW9ucyB3aWxsIGVpdGhlciBzZWUgdGhl
IHByZXNlbnQgc3RhZ2UtMiBQVEVzLCBvciBjYW4gcmVseSBvbiBhbnkKPiA+IHJlZmVyZW5jZXMg
dG8gdGhlIG9sZCBQVEVzIGJlaW5nIGZ1bGx5IHphcHBlZC4KLi4uCj4gUXVldWVkIHRoaXMgcGF0
Y2ggZm9yIExpbnV4LTcuNQouLi4KPiA+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS9tbXUu
YyBiL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gPiBpbmRleCBlOTJkNTY0ZjljNzcuLjFmODZmODBk
YWM5YiAxMDA2NDQKPiA+IC0tLSBhL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gPiArKysgYi9hcmNo
L3Jpc2N2L2t2bS9tbXUuYwo+ID4gQEAgLTIwNSwxNiArMjA3LDE0IEBAIHZvaWQga3ZtX2FyY2hf
Zmx1c2hfc2hhZG93X21lbXNsb3Qoc3RydWN0IGt2bSAqa3ZtLAo+ID4gICAgICAgICBncGFfdCBn
cGEgPSBzbG90LT5iYXNlX2dmbiA8PCBQQUdFX1NISUZUOwo+ID4gICAgICAgICBwaHlzX2FkZHJf
dCBzaXplID0gc2xvdC0+bnBhZ2VzIDw8IFBBR0VfU0hJRlQ7Cj4gPiAgICAgICAgIHN0cnVjdCBr
dm1fZ3N0YWdlIGdzdGFnZTsKPiA+IC0gICAgICAgYm9vbCBmbHVzaDsKPiA+Cj4gPiAgICAgICAg
IGt2bV9yaXNjdl9nc3RhZ2VfaW5pdCgmZ3N0YWdlLCBrdm0pOwo+ID4gKyAgICAgICBnc3RhZ2Uu
Zmx1c2hfdGxic19yYW5nZSA9IGt2bV9mbHVzaF9yZW1vdGVfdGxic19yYW5nZTsKPiA+ICsgICAg
ICAgZ3N0YWdlLnlpZWxkID0gcmlzY3ZfbW11X3Jlc2NoZWRfcndsb2NrX3dyaXRlOwo+ID4KPiA+
ICAgICAgICAgd3JpdGVfbG9jaygma3ZtLT5tbXVfbG9jayk7Cj4gPiAtICAgICAgIGZsdXNoID0g
a3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9yYW5nZSgmZ3N0YWdlLCBncGEsIHNpemUsIGZhbHNlKTsK
PiA+ICsgICAgICAga3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9yYW5nZSgmZ3N0YWdlLCBncGEsIHNp
emUsIGZhbHNlKTsKPiA+ICAgICAgICAgd3JpdGVfdW5sb2NrKCZrdm0tPm1tdV9sb2NrKTsKPiA+
IC0gICAgICAgaWYgKGZsdXNoKQo+ID4gLSAgICAgICAgICAgICAgIGt2bV9mbHVzaF9yZW1vdGVf
dGxic19yYW5nZShrdm0sIGdwYSA+PiBQQUdFX1NISUZULAo+ID4gLSAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplID4+IFBBR0VfU0hJRlQpOwo+ID4gIH0KPiA+
Cj4gPiAgc3RhdGljIHZvaWQgbW11X3NwbGl0X21lbW9yeV9yZWdpb24oc3RydWN0IGt2bSAqa3Zt
LCBpbnQgc2xvdCkKClRoZSB2ZXJzaW9uIG9mIHRoaXMgcGF0Y2ggYXBwbGllZCB0byB5b3VyIEtW
TSB0cmVlIHRoYXQgaXMgbm93IGZsb3dpbmcKaW50byAtbmV4dCAoNjY0YzZhNTA4ZDkzMGNhZmQ5
ZDNjN2Q3ZDYzZDY5M2VlZDMwYTE4MCkgaXMgbWlzc2luZyB0aGUKZmlyc3QgZGVsZXRpb24gbGlu
ZSBvZiB0aGlzIGh1bmssIHJlc3VsdGluZyBpbiB0aGUgZm9sbG93aW5nIGJ1aWxkCndhcm5pbmcg
aW4gbmV4dC0yMDI2MTIxNzoKCiAgYXJjaC9yaXNjdi9rdm0vbW11LmM6IEluIGZ1bmN0aW9uICdr
dm1fYXJjaF9mbHVzaF9zaGFkb3dfbWVtc2xvdCc6CiAgYXJjaC9yaXNjdi9rdm0vbW11LmM6MjEw
OjE0OiB3YXJuaW5nOiB1bnVzZWQgdmFyaWFibGUgJ2ZsdXNoJyBbLVd1bnVzZWQtdmFyaWFibGVd
CiAgICAyMTAgfCAgICAgICAgIGJvb2wgZmx1c2g7CiAgICAgICAgfCAgICAgICAgICAgICAgXn5+
fn4KCi0tIApDaGVlcnMsCk5hdGhhbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yaXNjdgo=
