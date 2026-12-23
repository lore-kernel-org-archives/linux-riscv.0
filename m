Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4A8606A336
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fMdt4e2X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=cRkHYJTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cSyvLLLmyAocxhOpFRnoNvbdhRW7/mwoDU/IDKe2dMs=; b=fMdt4e2XBIUEVT8p5m6ePKPq8i
	Xwu0KYKQjVUNYpw+1L5+7jO89Fej3NGtK5K+5mViqh6JhhM4DpUyH+ASwzb0VZOBRcceFRLfwAC6J
	pM0PhYOeiMCXdyLuEzAUTOoKfgqNVqlEDLvHJg1Emi9nHJtIjfBX5fO10BIzNVx/Meax9mHmkftq8
	VXW97fs7noyHyqO4EQLdg/1d/jKOC5TemZeMR9+0P76YK/vN9F7Bq/ATkiH/rPmWh/crvZrlePc4t
	VtMh05NWKdQYJLcpfLuVB22NzOEFCn2UUFzM0+C2sWau0YnSeB0387w/8Oj7HLKe8KyZ4Ci9UlAv/
	f4BATRDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI7g-0000000Cr1U-457L;
	Wed, 23 Dec 2026 08:55:00 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI7b-0000000CqzS-2mfU
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 08:55:00 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798016079; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FMf26qJvKQFpgmEansCTZsZAgoLkqF7zEMSVVZBhNMAVWxZdv7Sqgw75tCEEW94t/vYSS8a5PUDGn3TMyH4aLoPi3LmEr8iqDe37kHDq44J569lOL4iB7KLPEpABJ5zyP6Qd3QJUPqbyNob/+Are6LI6WzBr7SR8RpcoAMsXUWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798016079; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=l1xwzK0xgZu/whGoIWpsQqDD7rCqm+d9H18H7BronaM=; 
	b=hzo2MFmHoJa0nMrZzsj+i8ds99nn2YSyJypterVS29Ew28NbHyVE0f+MCcAQ6DiN9J1MUmp58AfOV7G7fDIQ5fKxo6oM2Vmo5J0fDEHxhKrPm+VrZmq7tGpVlxEOEAfxXn8LMjZJUy6eSSuHLZxMt2v9doAJ7XYs8CqCX461zfI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=cRkHYJTLlCu2KyTmijoN230VDabdKzCfP5If//oU9Pf2i4O0GRsns8CvAtM/Y6OJCEmictV4GshxOeYKG8axBYinEpKAhfgd5RGUtXOQd1k9MKemnIC7hbfe4SiI+XyIxnErcQy8Dovq/mLf6YW5I1irTBtKeBmIorYGYt4ptEf1jTS7IXaoATuX0osGYnVPJSOu/lxgYxHNbyRuApkAqP8zHO6vAUVBh5QYpXEBEevqlMHNCbRva/D41kbdnryzMXpk6MfaL44ATF2NoSjdtTgtA93ICkretyiqtfg0rAy0tkhDlRH2pG8L1va7uEMx0ashPBFVaGr2L89yzHghJQ==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=l1xwzK0xgZu/whGoIWpsQqDD7rCqm+d9H18H7BronaM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798016075191288.839104016732;
	Wed, 23 Dec 2026 00:54:35 -0800 (PST)
Message-ID: <bc02474e45dab4958027e6cd692907179178b387.camel@icenowy.me>
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT
 supervisor timer compare registers
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>, Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
 Inochi Amaoto <inochiama@gmail.com>,  Paul Walmsley	 <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann	 <arnd@arndb.de>, Guo Ren
 <guoren@kernel.org>, Daniel Lezcano	 <daniel.lezcano@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Peter Zijlstra	 <peterz@infradead.org>, Chen
 Wang <unicorn_wang@outlook.com>, Inochi Amaoto	 <inochiama@outlook.com>,
 devicetree@vger.kernel.org, 	linux-riscv@lists.infradead.org,
 sophgo@lists.linux.dev, 	linux-kernel@vger.kernel.org, Yao Zi
 <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>
Date: Wed, 23 Dec 2026 16:54:27 +0800
In-Reply-To: <a27220a4-3f80-4fa7-a3da-cbdbaec62390@kernel.org>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
	 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
	 <20261222-rational-cassowary-of-influence-f0dd19@quoll>
	 <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
	 <a27220a4-3f80-4fa7-a3da-cbdbaec62390@kernel.org>
User-Agent: Evolution 3.62.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_005455_867468_21035719 
X-CRM114-Status: GOOD (  21.20  )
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMjPkuInnmoQgMDk6MDkgKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gMjIvMTIvMjAyNiAxMToxNywgSWNlbm93eSBaaGVuZyB3cm90ZToKPiA+IOWc
qCAyMDI2LTEyLTIy5LqM55qEIDExOjA4ICswMTAw77yMS3J6eXN6dG9mIEtvemxvd3NraeWGmemB
k++8mgo+ID4gPiBPbiBNb24sIERlYyAxNCwgMjAyNiBhdCAwNTo1ODo1OVBNICswODAwLCBIYW4g
R2FvIHdyb3RlOgo+ID4gPiA+ICsgIHJlZzoKPiA+ID4gPiArICAgIGl0ZW1zOgo+ID4gPiA+ICsg
ICAgICAtIGRlc2NyaXB0aW9uOiBTdXBlcnZpc29yIHRpbWVyIGNvbXBhcmUgcmVnaXN0ZXJzLCBv
bmUgNjQtYml0Cj4gPiA+ID4gKyAgICAgICAgICByZWdpc3RlciBmb3IgZWFjaCBoYXJ0Cj4gPiA+
ID4gKwo+ID4gPiA+ICsgIGludGVycnVwdHMtZXh0ZW5kZWQ6Cj4gPiA+IAo+ID4gPiBpbnRlcnJ1
cHRzIGluc3RlYWQKPiA+ID4gCj4gPiA+ID4gKyAgICBkZXNjcmlwdGlvbjoKPiA+ID4gPiArICAg
ICAgRW50cnkgTiBpcyB0aGUgc3VwZXJ2aXNvciB0aW1lciBpbnRlcnJ1cHQgb2YgdGhlIGhhcnQg
d2hvc2UgY29tcGFyZQo+ID4gPiA+ICsgICAgICByZWdpc3RlciBpcyBhdCBvZmZzZXQgTiAqIDgu
Cj4gPiA+ID4gKyAgICBtaW5JdGVtczogMQo+ID4gPiA+ICsgICAgbWF4SXRlbXM6IDQwOTUKPiA+
ID4gCj4gPiA+IFdoeSBpcyB0aGlzIGZsZXhpYmxlPwo+ID4gCj4gPiBBbnN3ZXIgdG8gYm90aCBx
dWVzdGlvbnM6Cj4gPiAKPiA+IFRoaXMgaW50ZXJydXB0cy1leHRlbmRlZCBhcnJheSBwb2ludHMg
dG8gbXVsdGlwbGUgaGFydHMgKHJvdWdobHkgZXF1YWxzIHRvCj4gPiAiQ1BVIHRocmVhZHMiKS4K
PiA+IAo+ID4gU28gdGhlIGVudHJ5IG51bWJlciBkZXBlbmRzIG9uIGhvdyBtYW55IGhhcnRzIGFy
ZSByZWFsbHkgY29uZmlndXJlZCwgYW5kCj4gPiBiZWNhdXNlIGVhY2ggaGFydCBoYXMgYSBpbnRl
Z3JhdGVkIENTUi1iYXNlZCBpbnRlcnJ1cHQgZGlzcGF0Y2hlciAobW9kZWxsZWQKPiA+IGluIGlu
dGVycnVwdC1jb250cm9sbGVyL3Jpc2N2LGNwdS1pbnRjLnlhbWwpLCBlYWNoIGVudHJ5IHdvdWxk
IHBvaW50IHRvIGEKPiA+IGRpZmZlcmVudCBjb250cm9sbGVyICh1bmxlc3MgaWYgdGhpcyBpcyBy
ZWFsbHkgYSBzaW5nbGUgaGFydAo+ID4gY29uZmlndXJhdGlvbikuCj4gCj4gU28gd2hlcmUgaW4g
dGhlIHNjaGVtYSBkaWQgeW91IGVuY29kZSBkaWZmZXJlbnQgaW50ZXJydXB0IGNvbnRyb2xsZXI/
CgpJcyBpdCBhbnkgZmFjaWxpdHkgdG8gZW5jb2RlIHRoZSBlbmZvcmNlbWVudCBvZiBkaWZmZXJl
bnQgaW50ZXJydXB0CmNvbnRyb2xsZXJzIGludG8gdGhlIHNjaGVtYT8KCldlbGwgYWZ0ZXIgY2hl
Y2tpbmcgdGhlIHNvdXJjZSBjb2RlIG9mIGR0LXNjaGVtYSwgaXQgbG9va3MgbGlrZSBpdCB3b3Vs
ZAphbGxvdyBgaW50ZXJydXB0cy1leHRlbmRlZGAgd2hlbiBgaW50ZXJydXB0c2AgaXMgc3VwcG9y
dGVkLCBzbyBtYXliZSBpdCdzCm9rYXkgdG8gdXNlIGBpbnRlcnJ1cHRzYCBpbiB0aGUgc2NoZW1h
LgoKPiAKPiA+IAo+ID4gVGhpcyBiaW5kaW5nIGlzIG5lYXJseSBlcXVhbCB0byB0aW1lci90aGVh
ZCxjOTAwLWFjbGludC1tdGltZXIueWFtbCAsCj4gPiBleGNlcHQgdGhhdCBpdCdzIGZvciBhbm90
aGVyIHByaXZpbGVnZSBsZXZlbCAodGh1cyBkaXNwYXRjaGluZyB0byBkaWZmZXJlbnQKPiA+IENQ
VSBJTlRDIElEcykuCj4gV2VsbCwgeW91ciBEVFMgaGFzIHRoZSBzYW1lIG51bWJlciBvZiBpdGVt
cyBmb3IgZXZlcnkgZGV2aWNlLCBJIHRoaW5rLAo+IHNvIEkgZG8gbm90IHVuZGVyc3RhbmQgdGhh
dCBleHBsYW5hdGlvbiBvZiB2YXJpYWJsZSBudW1iZXIgb2YgaGFydHMKPiBjb25maWd1cmVkLgoK
V2VsbCwgSSB0aGluayB0aGlzIGlzIGJlY2F1c2Ugb25seSBvbmUgc3BlY2lmaWMgU29DIGlzIGN1
cnJlbnRseSByZWFsbHkKdGVzdGVkLiBUaGUgWHVhbnRpZSBjb3JlIGNvbXBsZXggZG8gY29tZSB3
aXRoIG11bHRpcGxlIHNldHVwcywgZnJvbSAxIGNvcmVzCm9mIEFsbHdpbm5lciBEMSB0byA0IGNv
cmVzIG9mIFRIMTUyMC9TRzIwNDIuIEl0J3MgZXZlbiBwb3NzaWJsZSB0bwpyZXBsaWNhdGUgYSBz
aW5nbGUtY29yZSBzeXN0ZW0gd2l0aCB0aGlzIGludGVycnVwdCBjb250cm9sbGVyIG9uIEZQR0Eg
d2l0aAp0aGUgb3Blbi1zb3VyY2Ugb3BlbkM5MDYgY29yZSBjb21wbGV4LgoKVGhlIGRvY3VtZW50
YXRpb24gb2YgWHVhbnRpZSBDOTA4UjFTMCBkZWNsYXJlcyB0aGF0IHRoZSBtYXhpbXVtIGhhcnQg
Y291bnQKb2YgYSBzaW5nbGUgQ0xJTlQgaXMgMjU2LCBhbHRob3VnaCB0aGlzIHNlZW1zIHRvIGJl
IG9ubHkgYSB0aGVvcnRpY2FsIHVwcGVyCmxpbWl0IGFuZCBubyBzeXN0ZW1zIGFyZSBzaGlwcGVk
IHdpdGggc3VjaCBjb25maWd1cmF0aW9uLgoKVGhhbmtzLApJY2Vub3d5Cgo+IAo+IEJlc3QgcmVn
YXJkcywKPiBLcnp5c3p0b2YKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
