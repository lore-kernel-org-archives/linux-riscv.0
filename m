Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D88606A325
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 07:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OlXoqt8M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R7o4pvB8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8kz6lI5G16JEIGtx74x32YekwpsBYuvk2+l2gk2j2zU=; b=OlXoqt8MADSgmcmir1pnQFpF6u
	GvGLsbCtUy0cYI3oPAT73xyXfrqWKwN/xvFMw3J3pECe0f/lRIsJR9twVD62dz0woEIQSpa+3u9e1
	oQJXt/HTNqjUZbzVjpf6g00jrsFxhkkfiQ6osrxEnfZ4RBKWswqvN/IGqHA2lIocTqif5/B7UWd+o
	xphzQX0p+JxG0Lv6LHYW7erRmCCj0eY9DdXFuN6Z7FbXtIqaQO9tlogRCBAyRWsBoYbd1aI7fPssY
	50dTC4WkOg0ddnJ3whEm7Mm7N6Chbhri64cYBpziAOq+0loQLPW1FrG1nL5VIsPmxA9GGgYvmLv+D
	OAfKCpNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv10-0000000HXOp-2H3W;
	Fri, 11 Dec 2026 07:26:02 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv0y-0000000HXNh-2MNV
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 07:26:01 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8633b750a12so360113a34.2
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 23:26:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973959; cv=none;
        d=google.com; s=arc-20260327;
        b=eEGePHr+Q8x8zNrU/5+Spa7LLSPYe5NmoZd3COVTuYgCVZ46iSri3lpuES47O6NPw5
         r9JkIJRTd8Dx9tvjLlyICH1Nm1ET6G7UcfBzJdpl+rT2m0oqsN6eSd2tjoBho6T8QeKd
         tPBWBwoOUlSpPoe+u2txTsOLKANwnUgt/WM4OdLyseD1unLHmRExeKjU0Xbu3XFXQtQ3
         pp4vRHPOQxB9zkeIbvPmxv8YAFNMSR8/76phYn18NMOYTxlrRMerglxavX1J1AzUXjeB
         tSFyyfKgUrSmiUEU7KXvkuxxszfpT3SXcAJKCTCID0G9ebYQNb8egFFueHjsXXP0Qy8N
         6N4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        fh=0F6o+EE1tdGnRwt4QqOlNXwcbxse1xDfBTgzlucVqJA=;
        b=Qh/UPfsDm6LW4qxiM+EPbUA6wPnoHNQou9H8E/qfdCu0WDsLfTsl51JfxXOFuaC99r
         j+wNztBS1RuNbqhKAZrGOZ9rEALqErjTLYzXhe2miiqEWrIXi2hZCI5ankI3wgKrUeLV
         jD5XX++8dkNqcw/neNRx56y/8+04oGqFFIGwAJufdSw6MNqacbqniWJD7sUCEyZ7Ifzb
         HJ1KIRbWCDyb4xT/wbZW11t8U+LRH3UDsmp70t3l3ZC/e/MQ8k52GfsNGzwTyTaQiAzd
         BaVl+Tktm+1ktyQ8XbqmPJhV4+e52OnoEzlpabzIh9xYtTQrvRgU37JQK+ljYkQUR+7k
         LVmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796973959; x=1797578759; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=R7o4pvB8rSCj92wpaRgH91BGZtSsCbsKgx7D4S49hbQWBnlrPA18GOEGsqkGMjhEp4
         uYQzm+yRyp/CKE53mizi2jnEFLB8VOd1cXMcFzFx2xdeoNPapyvjmvYfebkacLb2I3TG
         blRwEi6ML2PZaD5+Fqicz9y0JD+8gAonIB20x6239jwVdTJZe4r0vMErQlmSgsTlRGda
         ftCDY7b2M2DJ30Sv3SsjTizII5fsFLn2YHLVcjht0bneBVkYL07slL2pxu9gZDIRBn2E
         wawCbQHHE8lAk4vOirVyamRDQaF8TOCP6pWVl4T3y4Z13pG/gNipQ239fZxPI29Ykn94
         eKyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973959; x=1797578759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=Q5L4VzCXrrrSU5OduBQ4kbRz1AmGt5z+QbPvXA7DXVTzcaejoEZxEk7kQiBbTVGWgu
         5ua/PFy13p63HsohP3YWsjUXqysiJsGBYlsWE8dO4ZKazXxZ6sCq1QrJqEsCmgZnZQ91
         qowbQeZSBnMSxwrtRKZVNgiKMyGMHs662Q3Mrmct/UNT9OGw4xHixseyNJZOCxbbPTt8
         VGTytfsvWDWlZUmAiSh56wfoVFeVWEhGx5B+k7Om6knXZYtQ7+EdgQRzgcpWl5FYUplm
         yPR251wXE9X+7Oa3BxNPhEIPnU3gdHIfcgbdHlvV76YLFBDLKrHZRD94kCWVbNo4yfeq
         M/aQ==
X-Forwarded-Encrypted: i=1; AL+hErGnX4iOpIdrAgKFrVTfgVl3uABHgThz3g7GetNcscmgnbKleLC4PzMue/hh/Udh7lImFAiIejq/LGFIiQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFkZbz7C+AX1IUvvDwqBuevS7xA03+P2Gpl1skU8comhN27mdvA
	+1wcG3mpkNlNpUURiHEf971EX3eoI6cPj45y4vBWvNbafS9uryKY3LWmoik3bV9wA9qboVOZnfW
	OxLISl9SASSLzmBofDEHzcXOFlJXdrySR2ECj866+dA==
X-Gm-Gg: AZFdTZdAO33Bf3uYf1UkdAOahc6lJDHwicQvlShqXN7cES8gjD98zd1mKmKCR9iRx71
	fEkfa/Rs3V4P+duNdxv7PA14ceSt6+QNCAt7JM7ngsCET11ODLNxjwZhb+R3V/bZIsFY92wiqFi
	ZeD8wKnzYd/M+iTAnKyaoKWtb1mMrAl8cLex8eIArbnYiwh2BXuIP0CI7iUyuxuZaWp+TfdH0Ys
	LGCFbcQF+NnhKJrx5Wd7LlYEj+E3RUmVgLPF2WqIGMx3E/EfgnR4Zs9V9OvW1SCu0Rmy0wOzNpo
	R3ReFQZaxA0KC91WDW2Li+eNi+WGC1zt52XxroTUR/2x8OcUFX7eNVtAde6Hfg1awQHNfNo8HPj
	lEE87gQdiihQJ/d2B+vGFMgpj5hniWl55U1q9U2E=
X-Received: by 2002:a05:6808:23ce:b0:4f3:e98f:fa26 with SMTP id
 5614622812f47-57fc63889a8mr1863064b6e.58.1796973959456; Thu, 10 Dec 2026
 23:25:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
 <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
In-Reply-To: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 15:25:08 +0800
X-Gm-Features: Aa3M54rfhPGEovD3H6YQcCnWTo6bbQ_XEdnr1Q9bMRwxiK7RmsQdn1aA0iUoLm4
Message-ID: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Atish Patra <atish.patra@linux.dev>
Cc: Yicong Yang <yang.yicong@picoheart.com>, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232600_601601_129D7853 
X-CRM114-Status: GOOD (  22.98  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQXRpc2gsCgpPbiBGcmksIERlYyAxMSwgMjAyNiBhdCAzOjIx4oCvUE0gQXRpc2ggUGF0cmEg
PGF0aXNoLnBhdHJhQGxpbnV4LmRldj4gd3JvdGU6Cj4KPgo+IE9uIDEyLzEwLzI2IDc6NDYgUE0s
IHl1bmh1aSBjdWkgd3JvdGU6Cj4gPiBIaSBZaWNvbmcsCj4gPgo+ID4gT24gVGh1LCBEZWMgMTAs
IDIwMjYgYXQgNDo0NOKAr1BNIFlpY29uZyBZYW5nIDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29t
PiB3cm90ZToKPiA+PiBPbiAyMDI2LzEyLzEwIDEzOjUwLCBZdW5odWkgQ3VpIHdyb3RlOgo+ID4+
PiBBZnRlciB1bmJpbmRpbmcgdGhlIHJpc2N2LXBtdS1zYmkgZHJpdmVyIGFuZCBhdHRlbXB0aW5n
IHRvIGJpbmQgaXQgYWdhaW4KPiA+Pj4gdGhyb3VnaCBzeXNmcywgYSBzdWJzZXF1ZW50IHBlcmZf
ZXZlbnRfb3BlbigpIGRlcmVmZXJlbmNlcyBOVUxMIGluCj4gPj4+IHBtdV9zYmlfY3RyX2dldF93
aWR0aCgpLgo+ID4+Pgo+ID4+PiBUaGUgYnVpbHQtaW4gZHJpdmVyIGluaXRpYWxpemVzIGEgc2lu
Z2xlIFBNVSBhdCBib290IGFuZCBoYXMgbm8gcmVtb3ZlCj4gPj4+IGNhbGxiYWNrLiBVbmJpbmRp
bmcgdGhlcmVmb3JlIGxlYXZlcyB0aGUgb3JpZ2luYWwgUE1VIHJlZ2lzdGVyZWQuCj4gPj4+IFJl
YmluZGluZyBmYWlscyB3aXRoIC1FRVhJU1QsIGFuZCB0aGUgcHJvYmUgZmFpbHVyZSBwYXRoIGZy
ZWVzIGFuZCBjbGVhcnMKPiA+Pj4gdGhlIGdsb2JhbCBwbXVfY3RyX2xpc3Qgc3RpbGwgdXNlZCBi
eSB0aGUgb3JpZ2luYWwgUE1VLgo+ID4+Pgo+ID4+PiBDUFUgUE1VIGRyaXZlcnMgZ2VuZXJhbGx5
IGRvIG5vdCBuZWVkIG1hbnVhbCBiaW5kaW5nIG9yIHVuYmluZGluZy4gU2V0Cj4gPj4+IHN1cHBy
ZXNzX2JpbmRfYXR0cnMgdG8gZGlzYWJsZSB0aGVzZSBzeXNmcyBpbnRlcmZhY2VzLgo+ID4+Pgo+
ID4+PiBGaXhlczogZTk5OTE0MzQ1OTZmICgiUklTQy1WOiBBZGQgcGVyZiBwbGF0Zm9ybSBkcml2
ZXIgYmFzZWQgb24gU0JJIFBNVSBleHRlbnNpb24iKQo+ID4+PiBDYzogc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZwo+ID4+PiBTaWduZWQtb2ZmLWJ5OiBZdW5odWkgQ3VpIDxjdWl5dW5odWlAYnl0ZWRh
bmNlLmNvbT4KPiA+Pj4gLS0tCj4gPj4+ICAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9zYmkuYyB8
IDEgKwo+ID4+PiAgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQo+ID4+Pgo+ID4+PiAt
LS0gYS9kcml2ZXJzL3BlcmYvcmlzY3ZfcG11X3NiaS5jCj4gPj4+ICsrKyBiL2RyaXZlcnMvcGVy
Zi9yaXNjdl9wbXVfc2JpLmMKPiA+Pj4gQEAgLTE1ODcsNiArMTU4Nyw3IEBACj4gPj4+ICAgICAg
ICAucHJvYmUgICAgICAgICAgPSBwbXVfc2JpX2RldmljZV9wcm9iZSwKPiA+Pj4gICAgICAgIC5k
cml2ZXIgICAgICAgICA9IHsKPiA+Pj4gICAgICAgICAgICAgICAgLm5hbWUgICA9IFJJU0NWX1BN
VV9TQklfUERFVl9OQU1FLAo+ID4+PiArICAgICAgICAgICAgIC5zdXBwcmVzc19iaW5kX2F0dHJz
ID0gdHJ1ZSwKPiA+PiByZWFzb24gZm9yIG5vdCBmaXhpbmcgdGhlIGxlZ2FjeSBkcml2ZXIgYXMg
d2VsbD8gdGhlCj4gPj4gaXNzdWUgYWxzbyBleGlzdHMgdGhlcmUuCj4gPiBJbiBteSBvcGluaW9u
LCB0aGUgbGVnYWN5IGRyaXZlciBtYXkgYmUgY2xlYW5lZCB1cCBzZXBhcmF0ZWx5IGxhdGVyLgo+
Cj4gSSB0aGluayBpdCdzIHRpbWUgdG8gcmVtb3ZlIHRoZSBsZWdhY3kgZHJpdmVyIGFsdG9nZXRo
ZXIuIEl0IHdhcyBhZGRlZAo+IGJlY2F1c2UgdGhlcmUKPiB3ZXJlIG5vdCBtYW55IHBsYXRmb3Jt
cyBzdXBwb3J0aW5nIGhwbWNvdW50ZXIgYXQgdGhhdCB0aW1lLgoKQWdyZWVkLCB0aGF0IGlzIHdo
YXQgSSBtZWFudCBhcyB3ZWxsLgoKVGhhbmtz77yMCll1bmh1aQoKPgo+IEkgdGhpbmsgdGhlcmUg
YXJlIGVub3VnaCBib2FyZHMgYXZhaWxhYmxlIG5vdy1hLWRheXMgaW4gUklTQy1WIHRoYXQgSQo+
IGRvdWJ0IGlmIGxlZ2FjeQo+IGRyaXZlciBnZXRzIHVzZWQgYXQgYWxsLiBJIGFtIGFsbCBmb3Ig
ZGVsZXRpbmcgaXQgY29tcGxldGVseS4KPgo+IEkgd2lsbCB0YWtlIGEgc3RhYiBhdCBpdCBvbmNl
IHRoZSBjb3VudGVyIGRlbGVnYXRpb24gc2VyaWVzIGlzIG1lcmdlZCBpbgo+IDcuNSB1bmxlc3Mg
c29tZW9uZQo+IG9iamVjdHMgdG8gaXQuCj4KPiA+IFRoYW5rcywKPiA+IFl1bmh1aQo+ID4KPiA+
PiB0aGFua3MuCj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
