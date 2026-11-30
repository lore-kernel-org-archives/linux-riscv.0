Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0572D606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 04:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0T2TN9No;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rYtAoLJM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jvtxE6JcaGMWh74ajOZdkGEADqO92mImjyTviKwPbJU=; b=0T2TN9No7Bu3Uhn3SXuTy01z/f
	v3VCZrXHqhx18Tgj7pAnyD+3PROOcH/WypL8feUlW03kNcJF/O3UNuPf3fwV6gwICFWgrEgKGi148
	jbAHev18uMvA3pts9W7FjnNowdzmolwqx7gMrTz73Uee0gXr08PPO4hkts9yyb3wrHeRNum7L7C/Z
	DSmWVCUUS3cT31Qfs+FUFoU8aB+20dbrDK1CRCTv6uRqKEAJ+hYAM1QfJ4LiSnDX4KZZL0DWhQhc4
	PtmAqhx1fiBwjdCDy5J7X9OqVtI2Yk/HdhMizX3eNpxvlcAi5mBsk7tBmVrqoksPXvqwsa/QAmpZZ
	hg0oAP4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt0B-00000003CU3-3PC3;
	Mon, 30 Nov 2026 04:28:31 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt08-00000003CT6-3vUC
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 04:28:30 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4b467581b98so93212695e9.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 20:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012906; cv=none;
        d=google.com; s=arc-20260327;
        b=iPR3zrWFqsLRpOMBoPfx81ueoss0LnyQ0NLzJN8EBfLEvfAk8BIBiSw+EF3XUpwpYN
         XDJ6rRycdbG6chpW/seHcUNJkxuL2/4K4Fs571nfTxng083aVwIY2VPrs5lLxVC3W0OZ
         zb3m39MQNUm1+6zV57izaXBNicnNpwO+PCheKCvcPaMp+8ghwab5GiGLfD33ndmcz3Rj
         u7L+JHds7D2Ed/utOgymjY+hp82CKTeTUaNl+UZx6fEdq17Rx/HihDZ77eZF6l+ewZm1
         LU+RAvbc+iaRpWEaBfN+g+vlPxJg21W3BvJENjTcROUK2qRDh9k2ySkodrqmapbvOfsu
         zmuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        fh=Ct47liz/N1SXP+A9mWaj+GSAZHQP3kBhS5E0sH3PRUE=;
        b=lpJQ2WN6uaCjbFq286bbU3NAZ6nE88syOb9JuggPXhnkGAt2/LBxcaxPLm5oBxYevW
         83mh8CwLkE17rkDwSocT5BaflVEPdG5LJk1MosZYBC8mHL7Oj4lH4gH5dNn51jZF98pk
         qfWbeGTI3By2x+bRtMBPi9/fbSiVmd4dbasVBkj21KovdcVAsvZJ/4koqilSVJvCDr9V
         /UuzHHta4yxG6novYrOkvxGGYi8XWIJWSklzS9vwr+Ht5dm/kmpCHqmeZ0K3jhgiJ4MD
         GQrjyGgWfdzRrcHePqeDdHHgapTrp/jYggneOnUriBmzaCTmzNduaez6geKZU+YNQW7o
         ZjMg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796012906; x=1796617706; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=rYtAoLJMYjsy0dcN4o/IhVi2I9UrM7wGvoLn55wTUQaoms9bAIxRxHdaGAQEMn+D/5
         J0IFlkE4tyJZtyNx7H0XJO9700JVfzmIZLdiM77B5pvoyxp0NOKyfXPBy9MyPJrcr4+x
         zVgXZdjf3X6HGmFUZuPWM5MkGiE75tGOFZDh1QBxnTXSbqzNhX6O5Q1l23YPOhMn5ejO
         7nmBLac3UXsopzfvu8yr225+6uG27YN72ohZE4U+n5kMInUnwi79tbnEGRykHo8QSjQR
         qkWGvbj5sAlnpblS6lv0HuPsujva5zDLd8GvUfX2H1zic5YBbLHlBRHDmDuRAeTXoKck
         UYlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012906; x=1796617706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=bKmWpGsiqkAKtqu1fc8HcVZ7QjGwL/cUoqSD/H6Aj6ongUwokhw7gnDrgVaS4ZZ+/p
         q8ChCQiAQh+HZAQb+BP04eIjbYeiNHQLAql5idlEjtNuDIhGKIFxeQrW9Z/8lQHlJMIM
         hm0KLdMIsmpur8zfntyv/W18zJqsHnEPhH8q6wg2jPC2EflD7yXHS2jvLuRSlSHtN7RB
         R3Bw8c2isg0vP+vzb7wk7yCWG7e2k4pLsjJrmO320KAhfqqGjcq5Us1VuIhHjkxosMTe
         +SzmECxsZBKSZac8BliUAIDVmKMwQwAD7/ttfPeXb1hrU8yFFOPiBeucHvaPGx3MdZa0
         sQTQ==
X-Forwarded-Encrypted: i=1; AL+hErGeP6co7d2Z5cr1gFqUD+gnr6T4gZn/b6BrBZR2o92qp/KiK1LA2jmyZMgARPj6GL8k0yXoy4EGgBVRGQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8pAt//jJoXbKetlM/w+zUtB5BLF5LvEDeAmKNTkXb3lpMoiB7p
	0Vw/jG/VPgks8ZyM9ndrHglpRaqv89ZtA8IkGAJko2bcraZie6q9sZnK7RekPU+fXXyMdgJOQ+/
	kEdZCk3Ng0ifActZZzOFvO0y9QpvPwM6Jxp5RmVfL9g==
X-Gm-Gg: AZFdTZct3kyCIstkrnHCxd7aaRdw4VeP05kXJ2DbaSrtSvwq8G3Tv2cdyX+wEDP7Noz
	ovbhhSmWgNYFteH63yyuH9NyWnHBIXow4D76sjAOCglbuXOCgZoa+2rsvE/hn9dGJORzLca8ybu
	z0sRaQExilNfXQiiAnkMwCO3rUMiLsfZTb67ym3PyWoUcJuvgm8BDsjg94uYPbodqiELRk5Cdld
	XEP3g0gt54/1pAh3w0UwKB6XBeTUh/DrB/NlIDmTEdXNoh/xGte+8f4fQROe+agxN2NoHnsQDUU
	w5DdSbf+y3TpCWlo73z4P13BL2nqTBun9kQgutuP4DIIaXIcxOpNvFzmgKeoYwFqZHHm8xAumW/
	evfNvnLidoN/aOF4gYCXrNB7olgJWWJ3hPKbYLhNmMY7XLtpzEiVbHZkCOQD5K+wBY0H9h6qD02
	grRv/L15/4DNXwIKeBUgVGnU0Hy8YSTDEjDU16d0cO33uWQ/LzEht+I++h
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr640715255e9.2.1796012906566; Sun, 29 Nov 2026
 20:28:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118062104.2912910-1-den@valinux.co.jp>
In-Reply-To: <20261118062104.2912910-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 09:58:15 +0530
X-Gm-Features: Aa3M54qqFvFmFNjmocDsPDAQ3XqFDdKuyQLTXkZzJ2f9pyxQ5TyaI17e1QF_Kfw
Message-ID: <CAAhSdy1RgEj1MwuiCz1e+-i5-ssT4hJQuWWgiOkvU9W33a4Zcg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Run vCPU timer callbacks in hardirq context
 on RT
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_202829_001549_8E7B13FE 
X-CRM114-Status: GOOD (  20.12  )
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

T24gV2VkLCBOb3YgMTgsIDIwMjYgYXQgMTE6NTHigK9BTSBLb2ljaGlybyBEZW4gPGRlbkB2YWxp
bnV4LmNvLmpwPiB3cm90ZToKPgo+IE9uIGhvc3RzIHdpdGggU3N0Yywga3ZtX2FyY2hfdmNwdV9s
b2FkKCkgY2FuY2VscyB0aGUgdkNQVSB3YWtldXAgaHJ0aW1lcgo+IHdpdGggcHJlZW1wdGlvbiBk
aXNhYmxlZCwgaW5jbHVkaW5nIHdoZW4gY2FsbGVkIGZyb20gc2NoZWQtaW4gcHJlZW1wdGlvbgo+
IG5vdGlmaWVyLiBUaGUgdkNQVSByZXNldCBwYXRoIGFsc28gY2FuY2VscyB0aGUgdGltZXIgdW5k
ZXIgZ2V0X2NwdSgpLAo+IHdpdGggb3Igd2l0aG91dCBTc3RjLgo+Cj4gT24gUFJFRU1QVF9SVCwg
dGhlc2UgY2FsbGJhY2tzIHJ1biBpbiBzb2Z0aXJxIHRocmVhZCBjb250ZXh0LCBzbwo+IGhydGlt
ZXJfY2FuY2VsKCkgbWF5IHNsZWVwIHdhaXRpbmcgZm9yIGEgcnVubmluZyBjYWxsYmFjaywgd2hp
Y2ggaXMKPiBpbnZhbGlkIHdpdGggcHJlZW1wdGlvbiBkaXNhYmxlZC4KPgo+IExldCB0aGUgY2Fs
bGJhY2tzIHJ1biBpbiBoYXJkaXJxIGNvbnRleHQgb24gLVJULiBUaGV5IG9ubHkgcmVhcm0gdGhl
Cj4gdGltZXIsIHVwZGF0ZSBpbnRlcnJ1cHQgc3RhdGUgdW5kZXIgYSByYXcgc3BpbmxvY2ssIGFu
ZCBraWNrIHRoZSB2Q1BVLgo+IFNpbWlsYXIgdG8gY29tbWl0IDkwOTA4MjVmYTk5NyAoIktWTTog
YXJtL2FybTY0OiBMZXQgdGhlIHRpbWVyIGV4cGlyZSBpbgo+IGhhcmRpcnEgY29udGV4dCBvbiBS
VCIpLgo+Cj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBGaXhlczogM2UxZDg2NTY5YzIx
ICgiUklTQy1WOiBLVk06IEFkZCBTQkkgSFNNIGV4dGVuc2lvbiBpbiBLVk0iKQo+IEZpeGVzOiA4
ZjVjYjQ0YjFiYWUgKCJSSVNDLVY6IEtWTTogU3VwcG9ydCBzc3RjIGV4dGVuc2lvbiIpCj4gU2ln
bmVkLW9mZi1ieTogS29pY2hpcm8gRGVuIDxkZW5AdmFsaW51eC5jby5qcD4KCkxHVE0uCgpSZXZp
ZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KClF1ZXVlZCB0aGlzIHBh
dGNoIGZvciBMaW51eC03LjUKClRoYW5rcywKQW51cAoKPiAtLS0KPiBUZXN0ZWQgb24gU3BhY2Vt
aVQgSzMgKHdoaWNoIGhhcyBTc3RjKSB3aXRoIGFuIC1SVCBob3N0IGtlcm5lbC4KPiAtIFdpdGhv
dXQgdGhpcyBwYXRjaCwgd2l0aCB0aGUgdkNQVSB0aHJlYWQgcnVubmluZyBhdCBzYXkgU0NIRURf
RklGTy81MCwKPiAgIGp1c3QgYm9vdGluZyBhIExpbnV4IGd1ZXN0IHRyaWdnZXJlZCAic2NoZWR1
bGluZyB3aGlsZSBhdG9taWMiIHNwbGF0cy4KPiAtIFdpdGggdGhpcyBwYXRjaCwgdGhlIGlzc3Vl
IGRpc2FwcGVhcmVkLgo+IC0tLQo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3RpbWVyLmMgfCA4ICsr
KystLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rdm0vdmNwdV90aW1lci5jIGIvYXJjaC9yaXNj
di9rdm0vdmNwdV90aW1lci5jCj4gaW5kZXggYWRiZDE2MTdiNzhhLi43OTUwMGFhNjExMzAgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vdmNwdV90aW1lci5jCj4gKysrIGIvYXJjaC9yaXNj
di9rdm0vdmNwdV90aW1lci5jCj4gQEAgLTk4LDcgKzk4LDcgQEAgc3RhdGljIGludCBrdm1fcmlz
Y3ZfdmNwdV91cGRhdGVfaHJ0aW1lcihzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUsIHU2NCBuY3ljbGVz
KQo+Cj4gICAgICAgICBkZWx0YV9ucyA9IGt2bV9yaXNjdl9kZWx0YV9jeWNsZXMybnMobmN5Y2xl
cywgZ3QsIHQpOwo+ICAgICAgICAgdC0+bmV4dF9jeWNsZXMgPSBuY3ljbGVzOwo+IC0gICAgICAg
aHJ0aW1lcl9zdGFydCgmdC0+aHJ0LCBrdGltZV9zZXQoMCwgZGVsdGFfbnMpLCBIUlRJTUVSX01P
REVfUkVMKTsKPiArICAgICAgIGhydGltZXJfc3RhcnQoJnQtPmhydCwga3RpbWVfc2V0KDAsIGRl
bHRhX25zKSwgSFJUSU1FUl9NT0RFX1JFTF9IQVJEKTsKPiAgICAgICAgIHQtPm5leHRfc2V0ID0g
dHJ1ZTsKPgo+ICAgICAgICAgcmV0dXJuIDA7Cj4gQEAgLTE0OCw3ICsxNDgsNyBAQCBzdGF0aWMg
dm9pZCBrdm1fcmlzY3ZfdmNwdV90aW1lcl9ibG9ja2luZyhzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUp
Cj4gICAgICAgICAgICAgICAgIHJldHVybjsKPgo+ICAgICAgICAgZGVsdGFfbnMgPSBrdm1fcmlz
Y3ZfZGVsdGFfY3ljbGVzMm5zKHQtPm5leHRfY3ljbGVzLCBndCwgdCk7Cj4gLSAgICAgICBocnRp
bWVyX3N0YXJ0KCZ0LT5ocnQsIGt0aW1lX3NldCgwLCBkZWx0YV9ucyksIEhSVElNRVJfTU9ERV9S
RUwpOwo+ICsgICAgICAgaHJ0aW1lcl9zdGFydCgmdC0+aHJ0LCBrdGltZV9zZXQoMCwgZGVsdGFf
bnMpLCBIUlRJTUVSX01PREVfUkVMX0hBUkQpOwo+ICAgICAgICAgdC0+bmV4dF9zZXQgPSB0cnVl
Owo+ICB9Cj4KPiBAQCAtMjU2LDEyICsyNTYsMTIgQEAgaW50IGt2bV9yaXNjdl92Y3B1X3RpbWVy
X2luaXQoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KQo+ICAgICAgICAgaWYgKCFrdm1fcmlzY3ZfaXNh
X2NoZWNrX2hvc3QoU1NUQykpIHsKPiAgICAgICAgICAgICAgICAgdC0+c3N0Y19lbmFibGVkID0g
dHJ1ZTsKPiAgICAgICAgICAgICAgICAgaHJ0aW1lcl9zZXR1cCgmdC0+aHJ0LCBrdm1fcmlzY3Zf
dmNwdV92c3RpbWVyX2V4cGlyZWQsIENMT0NLX01PTk9UT05JQywKPiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBIUlRJTUVSX01PREVfUkVMKTsKPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBIUlRJTUVSX01PREVfUkVMX0hBUkQpOwo+ICAgICAgICAgICAgICAgICB0LT50aW1l
cl9uZXh0X2V2ZW50ID0ga3ZtX3Jpc2N2X3ZjcHVfdXBkYXRlX3ZzdGltZWNtcDsKPiAgICAgICAg
IH0gZWxzZSB7Cj4gICAgICAgICAgICAgICAgIHQtPnNzdGNfZW5hYmxlZCA9IGZhbHNlOwo+ICAg
ICAgICAgICAgICAgICBocnRpbWVyX3NldHVwKCZ0LT5ocnQsIGt2bV9yaXNjdl92Y3B1X2hydGlt
ZXJfZXhwaXJlZCwgQ0xPQ0tfTU9OT1RPTklDLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIEhSVElNRVJfTU9ERV9SRUwpOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEhS
VElNRVJfTU9ERV9SRUxfSEFSRCk7Cj4gICAgICAgICAgICAgICAgIHQtPnRpbWVyX25leHRfZXZl
bnQgPSBrdm1fcmlzY3ZfdmNwdV91cGRhdGVfaHJ0aW1lcjsKPiAgICAgICAgIH0KPgo+Cj4gYmFz
ZS1jb21taXQ6IGU5YmY0OWJiYzQyMjcwNDg2ODVjNzhmOTdlMTQ0Njg0NTc2MGRmNGYKPiAtLQo+
IDIuNTQuMAo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2
Cg==
