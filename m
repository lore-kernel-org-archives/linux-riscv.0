Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240B060A3804
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qcXlGC+7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcMyrRb8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EDAPaKWUFdxvWWg5I0yntcyFispw1ybJviy4cvtIj7k=; b=qcXlGC+7XMAFLvz8BsRkOBjYvf
	b/XZaQ+QnViRvEWP9uiss1CUbSI5H9Qs/JCYGfA0OYEtuFPzI1V7SBGfoB8C1yFPq/pAFPcnEcmn4
	nrfZbI8tKkfJZx6DWV3pv+afZNVyU8XPFoFPGMOaa/6qwlgMOryHQFr5LWBvCZ0o0qahLsvJjbItg
	iSjyHdCgXedY+YrrMwXbtY1de2q4blF624687USZ8qE9/WJkPVeG9sfPADRfMLGKFaN5Paoss63we
	cT9UeV6BXwdBdPeakCq1U4t8qtPloaigP/y8ImY21VOvr/E5E1LkKOr8k/6kEeq3UTR6haiUvfRS5
	oS58vVqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQU-000000087hB-0JCl;
	Mon, 21 Dec 2026 13:27:42 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQC-000000087XK-2CZI
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 13:27:28 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so469869a91.2
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 05:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859643; x=1798464443; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7q+/dK4LNoYDviVHompKt/Zi/f32053DmeXqjJsL0ks=;
        b=XcMyrRb85rMzmUbnlJ3mmCuy9out+XLrXquJQkl0b64EOJaonwY284ncavv1ZqTJar
         jkffxtQb35RSB+DR6ByZNu3qa+ewCmdjDrALL7GhAdOL7xhiaqmjZsSxR06ldHNUCdzc
         Ldj+//iou9h+3I2d6hVSP+1W3dr6lmaRMXJ160HaYuXJ8Eu3aTTWEEuMjwl3nEWUT8wD
         a5ut4IPa7ZgvMbwW8J/03s71HyN4MwmjLlb0O6UOt/bS+vefD19pQaMKB7FVpN1XhXj9
         zxTNqF0HNrBRHf5vwUfvy7gxTol3YOMxhpS1CnPWNUVSRzeOby1hNBef4sTLafcE2wCg
         ya+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859643; x=1798464443;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7q+/dK4LNoYDviVHompKt/Zi/f32053DmeXqjJsL0ks=;
        b=sWERfkXZlxbwzOMhG0Su28KAcbChAPeo7FX7w4qWA2tJ+XilfKLXn8k22h6ko6KWUZ
         ToO3W5PrxBzPs6RmoepSzAqU2doJRo83+NX812J724u2A9hDkqT6rWdGHERXMmTpkqur
         tQA4aZAnNkMmKSIhmAo2cVNpcqOF/jjH/hD4XD1Qf7RVtk9poQwaB/QV7az0yaZ/2RKu
         FGfOMSlm1WdgqeljWdqvd9pxQBBVBAEMzbdHRyQW01cpfv9ZarZnbUT7khC4pIExfpMx
         igbVj3G+8MJq7/qkfRYIOuT106WSvT2FLNxlAzRg7/CxUCbVqVOTC2sHbMk+MNoOA8Z8
         76hw==
X-Forwarded-Encrypted: i=1; AL+hErHHV5v7XaacqIzyzC85KYtFflTwPZzJ/w5dsSPYogufWz1rfl25hMU4qfnPOJ27Pj1U71a2riTuzfcuhg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEKi8s2L85iEmgNl8fntpP1U/En/EMWX4urlWh1Y9lGjUSQJlKt
	LF62ux/q5w8BK4nj2cSmCzMh2xYfUzZ8dmYLNigaA0BJvhKrNFBAVWwB
X-Gm-Gg: AZFdTZeQwp+o3OxEpGmuKTsdrukueSuFB4dsqy1ghe/2/JNN7/RtVYOmCgTEw/ZWaSd
	lHEVtnPI6Gs5WaVYq/R++9hjiBE6BdonC5Y7bY9XZ+OO+hVEg8Z4fJnrZI5T0EA7ywWZyHzQXlo
	YFEWIh6McnaNoS8Iyl3GrEaudOggMbkv3YnuZvDAHHjyFU1A94lx2DhfBQgPb82zwEgSEOrl7tj
	jH9Tc1ydsFtJRstg+KKPMHw0q8uCPZXHYwxXJfDcyvC4emGCqm4/JP+wmV8VVgL6QAHY7VTmBx6
	7FARpwUVo+jtlu5IRcAl/sWxZiSVJ+o1HtjvmW1gdJFQiBEc0EZRnxfjIES54Ujp84MgCZ1tUYj
	6nPwOM070RTxjT2+AnROKz/s/CPO3KJynl/G+flO3mHex81VwWRPONEHRZvC85jb/3v/CylbhBX
	PbIIx/KD2Mb+WS21bJzZtKle3sG/QLVaFbsij3CsXCUd2nyKjERISNpST5Lv1I/1Nmxkw0c53KY
	J/4vDFtNFocJ4LCyur1u9qPh4mmbIM44tq5gDjfZUwlCMDe4czA5LLC4rzaC++hplFUj4lyfKky
	gsDjQ1VcmE9LC30bM3SWRWtAvBpYuuKB6PA9wZSG5J6QnSuwPduafIWgRP40CWHV/CrZ50diUnT
	KQbo=
X-Received: by 2002:a17:90b:4a48:b0:3bb:76fa:c3de with SMTP id 98e67ed59e1d1-3bb76fad270mr3231751a91.34.1797859643011;
        Mon, 21 Dec 2026 05:27:23 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm3484141a91.3.2026.12.21.05.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:27:22 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 21:27:11 +0800
Message-ID: <20261221132715.34498-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221121140.36526-1-matjss3346@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_052724_567025_41C08FF7 
X-CRM114-Status: GOOD (  36.98  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMSBEZWMgMjAyNiAxMzoxMTo0MCArMDEwMCBNYXRldXN6IFRyemVzacWEc2tpIDxt
YXRqc3MzMzQ2QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFRoZSBDOTA4IGltcGxlbWVudHMgWmljYm9t
LCBzbyB0aGUga2VybmVsIHVzZXMgY2JvLmNsZWFuIGFuZCBmcmllbmRzIGZvcgo+IGRldmljZXMg
dGhhdCBkbyBub3Qgc25vb3AgdGhlIGNhY2hlcy4gQnV0IG9uIHRoaXMgY29yZSB0aGUgZGF0YSBv
ZiBhCj4gY2xlYW4gY2FuIHN0aWxsIGJlIG9uIGl0cyB3YXkgdG8gdGhlIG1lbW9yeSBhZnRlciBh
IGZlbmNlLCBhbmQgZXZlbgo+IGFmdGVyIHRoZSB3cml0ZSB0byBhIGRldmljZSByZWdpc3RlciB0
aGF0IGZvbGxvd3MgaXQuIFRoZSBkZXZpY2UgdGhlbgo+IHJlYWRzIHdoYXQgd2FzIGluIHRoZSBt
ZW1vcnkgYmVmb3JlLgo+IAo+IE9uIGEgU2lmbG93ZXIgU0YyMUg4ODk4IGFib3V0IG9uZSBvZiAx
NDAsMDAwIHBhY2tldHMgc2VudCBieSB0aGUgQ1BVCj4gbGVmdCB0aGUgRXRoZXJuZXQgcG9ydCB3
aXRoIDE2IHRvIDIwMCBieXRlcyBvZiBvbGQgbWVtb3J5IGNvbnRlbnRzLgoKVGhpcyBpc3N1ZSBk
b2VzIG5vdCBvY2N1ciBkdXJpbmcgdGVzdGluZyBvbiB0aGUgWmhpaGUgQTIxMC9DYW5hYW4gSzIz
MC4KClRoYW5rcywKSGFuCgo+IAo+IEluIGZsb29kcyBvZiAyMDAtYnl0ZSBwYWNrZXRzLCB3aXRo
IHRoaXMgYmV0d2VlbiBkbWFfbWFwX3NpbmdsZSgpIGFuZAo+IHRoZSB3cml0ZSBvZiB0aGUgZGVz
Y3JpcHRvcjoKPiAKPiAgIG5vdGhpbmcgICAgIDIzIGJhZCBwYWNrZXRzIG9mIDMuNCBtaWxsaW9u
Cj4gICBkbWFfd21iKCkgICAxMyBvZiAxLjQgbWlsbGlvbgo+ICAgbWIoKSAgICAgICAgIDggb2Yg
MS40IG1pbGxpb24KPiAgIHRoLnN5bmMucyAgICAwIG9mIDIuMCBtaWxsaW9uCj4gCj4gVGhlIGNh
Y2hlIG9wZXJhdGlvbnMgZm9yIHRoZSBvbGRlciBULUhlYWQgY29yZXMgZW5kIHdpdGggdGguc3lu
Yy5zLiBUaGUKPiBDOTA4IGhhcyB0aGUgc2FtZSBpbnN0cnVjdGlvbnMsIHNvIHVzZSB0aGVzZSBv
cGVyYXRpb25zIHRoZXJlIHRvby4gVGhleQo+IHRha2UgcHJlY2VkZW5jZSBvdmVyIHRoZSBaaWNi
b20gb25lcy4gV2l0aCB0aGlzIHBhdGNoIHRoZXJlIHdhcyBubyBiYWQKPiBwYWNrZXQgaW4gMy41
IG1pbGxpb24uCj4gCj4gQW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB0byBmaW5kIHRo
ZSBidWcsIHdyaXRlIHRoZSBwYXRjaCBhbmQKPiB0ZXN0IGl0Lgo+IAo+IFN1Z2dlc3RlZC1ieTog
UWluZ2ZhbmcgRGVuZyA8cWluZ2ZhbmcuZGVuZ0BsaW51eC5kZXY+Cj4gU2lnbmVkLW9mZi1ieTog
TWF0ZXVzeiBUcnplc2nFhHNraSA8bWF0anNzMzM0NkBnbWFpbC5jb20+Cj4gLS0tCj4gdjM6Cj4g
LSB3cml0ZSB0aGUgaWQgb2YgdGhlIEM5MDggc28gdGhhdCBpdCBmaXRzIGludG8gdW5zaWduZWQg
bG9uZyBvbiAzMi1iaXQKPiAgIGtlcm5lbHMgdG9vLCBubyBvdGhlciBjaGFuZ2UgKHdhcm5pbmcg
ZnJvbSB0aGUga2VybmVsIHRlc3Qgcm9ib3QpLgo+IC0gdjI6IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2xpbnV4LXJpc2N2LzIwMjYxMjE5MTMzNjAxLjE2MDAwOTQtMS1tYXRqc3MzMzQ2QGdtYWls
LmNvbS8KPiAKPiB2MjoKPiAtIHVzZSB0aGUgZXhpc3RpbmcgVC1IZWFkIGNhY2hlIG9wZXJhdGlv
bnMgaW5zdGVhZCBvZiBhIG5ldyBlcnJhdHVtIHRoYXQKPiAgIGFkZHMgdGguc3luYy5zIGFmdGVy
IHRoZSBaaWNib20gb25lcywgYXMgc3VnZ2VzdGVkIGJ5IFFpbmdmYW5nIERlbmcuCj4gLSB2MTog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcmlzY3YvMjAyNjEyMTgxOTQ2MTMuMjg5NTQy
NC0xLW1hdGpzczMzNDZAZ21haWwuY29tLwo+IAo+IEkgZm91bmQgdGhpcyB3aXRoIElQc2VjOiB0
aGUgYmFkIHBhY2tldHMgZmFpbGVkIHRoZSBpbnRlZ3JpdHkgY2hlY2ssIGFuZAo+IGEgY2FwdHVy
ZSBzaG93ZWQgb2xkIHBsYWludGV4dCwgb3IgcGFydHMgb2Ygb2xkZXIgcGFja2V0cywgd2hlcmUg
dGhlCj4gY2lwaGVydGV4dCBzaG91bGQgYmUuCj4gCj4gVGVzdGVkIG9uIDYuMTguNjggb24gYSBC
YW5hbmEgUGkgQlBJLVJWMiwgd2l0aCBDT05GSUdfUklTQ1ZfSVNBX1pJQ0JPTQo+IGVuYWJsZWQg
dG9vLiBUaGUgc3BlZWQgb2YgTkFUIGFuZCBJUHNlYyBkaWQgbm90IGNoYW5nZS4gT24gZm9yLW5l
eHQgSQo+IG9ubHkgYnVpbHQgaXQsIGJlY2F1c2UgdGhlIFNvQyBpcyBub3Qgc3VwcG9ydGVkIGlu
IG1haW5saW5lLiBJIGhhdmUgbm8KPiBvdGhlciBib2FyZCB3aXRoIGEgQzkwOCAoc3VjaCBhcyB0
aGUgSzIzMCkgYW5kIG5vIGVycmF0YSBkb2N1bWVudCBmcm9tCj4gVC1IZWFkLCBzbyB0aGUgZGVz
Y3JpcHRpb24gaXMgYmFzZWQgb24gdGhlIHRlc3RzLgo+IAo+ICBhcmNoL3Jpc2N2L2VycmF0YS90
aGVhZC9lcnJhdGEuYyB8IDggKysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9u
cygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2VycmF0YS90
aGVhZC9lcnJhdGEuYyBiL2FyY2gvcmlzY3YvZXJyYXRhL3RoZWFkL2VycmF0YS5jCj4gaW5kZXgg
NmYxYzY4M2YwZWMwLi41ZTU5ODRiODIyNWIgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9lcnJh
dGEvdGhlYWQvZXJyYXRhLmMKPiArKysgYi9hcmNoL3Jpc2N2L2VycmF0YS90aGVhZC9lcnJhdGEu
Ywo+IEBAIC0yNCw2ICsyNCw4IEBACj4gICNkZWZpbmUgQ1NSX1RIX1NYU1RBVFVTCQkweDVjMAo+
ICAjZGVmaW5lIFNYU1RBVFVTX01BRUUJCV9BQygweDIwMDAwMCwgVUwpCj4gIAo+ICsjZGVmaW5l
IFRIRUFEX0M5MDhfQVJDSF9JRAkoQklUKEJJVFNfUEVSX0xPTkcgLSAxKSB8IDB4MDkxNDBkMDAp
Cj4gKwo+ICBzdGF0aWMgYm9vbCBlcnJhdGFfcHJvYmVfbWFlKHVuc2lnbmVkIGludCBzdGFnZSwK
PiAgCQkJICAgICB1bnNpZ25lZCBsb25nIGFyY2hfaWQsIHVuc2lnbmVkIGxvbmcgaW1waWQpCj4g
IHsKPiBAQCAtMTEyLDcgKzExNCwxMSBAQCBzdGF0aWMgYm9vbCBlcnJhdGFfcHJvYmVfY21vKHVu
c2lnbmVkIGludCBzdGFnZSwKPiAgCWlmICghSVNfRU5BQkxFRChDT05GSUdfRVJSQVRBX1RIRUFE
X0NNTykpCj4gIAkJcmV0dXJuIGZhbHNlOwo+ICAKPiAtCWlmIChhcmNoX2lkICE9IDAgfHwgaW1w
aWQgIT0gMCkKPiArCS8qCj4gKwkgKiBUaGUgQzkwOCBhbHNvIGhhcyBaaWNib20sIGJ1dCBhIGZl
bmNlIGRvZXMgbm90IHdhaXQgdW50aWwgdGhlIGRhdGEKPiArCSAqIG9mIGEgY2FjaGUgY2xlYW4g
aGFzIHJlYWNoZWQgdGhlIG1lbW9yeS4gdGguc3luYy5zIGRvZXMuCj4gKwkgKi8KPiArCWlmIChh
cmNoX2lkICE9IFRIRUFEX0M5MDhfQVJDSF9JRCAmJiAoYXJjaF9pZCAhPSAwIHx8IGltcGlkICE9
IDApKQo+ICAJCXJldHVybiBmYWxzZTsKPiAgCj4gIAlpZiAoc3RhZ2UgPT0gUklTQ1ZfQUxURVJO
QVRJVkVTX0VBUkxZX0JPT1QpCj4gCj4gYmFzZS1jb21taXQ6IDU3ODlmMDMwYWQ5NzZiZWFhNzhm
NTIzMWZjYTZhNmMwNDA5ODUzZWEKPiAtLSAKPiAyLjQ3LjMKPiAKPiAKPiBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IGxpbnV4LXJpc2N2IG1haWxpbmcg
bGlzdAo+IGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cj4gCgpTZW50IHVzaW5nIGhr
bWwgKGh0dHBzOi8vZ2l0aHViLmNvbS9zanAzOC9oYWNrZXJtYWlsKQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0
CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
