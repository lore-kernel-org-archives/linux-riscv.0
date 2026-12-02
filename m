Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C93606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVJ6tJnD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt7E/N3D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fpiGacRCpXLlXzGRv3H5CFKdTMIrZN3A9raNn7A+6g8=; b=tVJ6tJnDbbMOybv8I7/CvD2oAv
	BVgBYhWBZUQWvnWCBm04OIbGpnrvewd68ycZbT4EwLuyZh6vxwNb+RsF7PbmZFbsPtIaFhIcLNfNv
	OaaejX7QufC/ruDL13vsdELKboAg4Td9WIe9iARhAubOOTwvuL+vVYWagOPUHJjvIYwzHiG9qMESH
	n4feDG8Gcbue5yBkPC0gXRZnTEuhapU2CcsjuCoWpoTlg1Vxu1rL69Xvnl6gMACqHegoBhzooYltO
	9qoGsAVXTZk+BZACy+ALdX16xywipFls7V1fIuEtJJJ/7etv/gcrzk6ulCI2KjqWQRUX3ky6UQR/h
	ZEyiNDTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtFq-0000000Cxf2-1h0c;
	Wed, 02 Dec 2026 22:56:50 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtFn-0000000CxeH-1Wkq
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 22:56:48 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so12224302f8f.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 14:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252205; x=1796857005; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=Lt7E/N3DweXJpz5YXXwDS7iBocBDQqqk2q04pUT6gJh0yogtACiyLj0L9OnlXWV5ZJ
         wnLL632O03o2zCFNdhEE2Ko1jFH2qN6As6zwIByfrz99fNcmgqduf5MBBy109jyexaiJ
         jZCplj5DPVK8dLGctMXvW1YBdFF5QrbMiEGNLXVkZAu9vXG3NCEUD7ETzPW3b1J/kWFr
         Xr9E9z+35eGUE3ZN8pKsXXWXGQCutjKpuFCXGCh4DL7rrQRkuW+yiCXDZYm4BiU/lfvU
         wHfVlWhkD/pYjPrhlsVTvQtLedea8lwJqspkQKM9jILIzcc4yL2ZGQgo00TGL2BbY7Db
         CTlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252205; x=1796857005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=ZtjMaa+3uWb5qiLCivy04dGPD6W2hkZ4aYSuLqDLTXn1UzBWdcZrfyC5qe++PDvKlR
         cMjbC4u+RduEiXqPxjnTaUKTJ/OpwnfnmwR54mFAjVUd+K1wjbzK2HadLqy6upjGrk8V
         u8gxHIUMVFYU4yyZUJGXefYMdwMPSU8S/HO64vnfgeLfZRac1l4m5flqlr2Q111RP98x
         YPqQcc4iAnPjq3ZfJNu2URXf196D6JmtyxBZFAMfxSKeiNRZepHQ661zNzW3TPuWO0lA
         lDQtof9CoYeEHTwrYPM0FnZGL6DG6GKKpzdlDaXFf1nVmwtjMgRfVF1NkBEo5P5HR1SY
         y13w==
X-Forwarded-Encrypted: i=1; AL+hErGFkbTAcvbq8qI6ao3XyCpODsPP2JjvXhVQ28H4m0RzscUF0lelB7yjLvRpCw0o9stT0zdzeqaoN0ygoA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8+QywknqVOsNQ+w9KV8Xc3nsU1RYpq0bUqUqCyjq1HQkju0XeV
	VpTeH7eGzLhbskhHiDCIIkN6ZMr8wj3+30kwZyIgNjCB2rpxdh55MnA9
X-Gm-Gg: AZFdTZf18QVOQCJAYDYOOK86dvMqvO2STo/A7MP5DBGW3RrjeyipU7+jQBGvFXjrPpC
	ad6fMfEpyrzRFL0eAgoOuTiW3s511I8r/X/MXS37KSVdxkX6mUH+Fisn3ALdag/hcLZPLbi2pa8
	+kXb07Im5FL2PQcp8+kVraYRFsEJltvZMiI4ybcAbhMfcj0VxHMaQcZ4XWfKw1e6rTGxayhyJG+
	qDK8Ghk3UrFN3IKRqTIhpbwhKo7bJOWQ4ru6xxkWZoIqqJLtPc0Lzgcm+fTQFxxeZ/qW+xmHEWp
	aaTZolzT9NqbGtG8v+iZPdvS8MBYIRUzlEvwUuBi5koDejKR4eXtiKo24jYGx//zE0m/Mrs8XXz
	zcP+Z06rRprUZx04KNeZKaBqRWRjKG5BDbDNCG/oVZrAi7smAkJksY1Fh1RxhNf0bOb13DIhx+G
	b217kcS7rC4YzjEiXKKjMsAJhPT0ynlWKj0CnB1TmhpJUuidP7EGA3ZPlgzDiYlThaVGbsC4JhX
	BtvtLdZIZsn9EmrWmvVgSMNKsfXBJ7LQ8JFLFHk+nXE/gGGKTKFlyJTjwQ1pPfldi4Y/6tf08KT
	0ygNH/6kmsheMV+9Oey4fSffaMh6RWoIjQRTzalyqxQGseGkgNXnuqQley8YuJ/HKVlB49JMAkW
	7a12Up10AxA==
X-Received: by 2002:a05:6000:428a:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4abb8406ea4mr84829745f8f.41.1796252205424;
        Wed, 02 Dec 2026 14:56:45 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm79902710f8f.10.2026.12.02.14.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:44 -0800 (PST)
Date: Wed, 2 Dec 2026 22:56:43 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145647_427860_02DCBAE3 
X-CRM114-Status: GOOD (  31.79  )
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
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyIERlYyAyMDI2IDExOjEyOjA5IC0wODAwClNvbmcgTGl1IDxzb25nQGtlcm5lbC5v
cmc+IHdyb3RlOgoKPiBIaSBNYXNhbWksCj4gCj4gVGhhbmtzIGZvciB5b3VyIHJldmlldyEKPiAK
PiBPbiBXZWQsIERlYyAyLCAyMDI2IGF0IDY6NDnigK9BTSBNYXNhbWkgSGlyYW1hdHN1IChHb29n
bGUpCj4gPG1oaXJhbWF0QGtlcm5lbC5vcmc+IHdyb3RlOgo+IFsuLi5dCj4gPgo+ID4gSW4gbXkg
dmlldywgZnRyYWNlIG9wZXJhdGVzIG9uIHRoZSBmb2xsb3dpbmcgYXNzdW1wdGlvbjogaXQgaXMg
YWx3YXlzCj4gPiBzYWZlIHRvIGNhbGwgYSBzdGFuZGFyZCBgc3RhdGljIGlubGluZWAgaGVscGVy
IGZ1bmN0aW9uIGZyb20gd2l0aGluIGEKPiA+IGZ1bmN0aW9uIG1hcmtlZCBgbm90cmFjZWAgKG9y
IGZyb20gd2l0aGluIHRoZSBmdHJhY2UgcmVjdXJzaW9uLQo+ID4gcHJvdGVjdGlvbiBwYXRoIGlu
IGNvZGUgY29tcGlsZWQgZm9yIGluc3RydW1lbnRhdGlvbikuICAKPiAKPiBIbW0uLiBEbyB3ZSBy
ZWFsbHkgaGF2ZSB0aGUgcHJvdGVjdGlvbiB0b2RheT8gRm9yIGV4YW1wbGUsIG9uIHg4NiwKPiBf
X3N3aXRjaF90byBpcyBtYXJrZWQgd2l0aCBfX25vdHJhY2VfZnVuY2dyYXBoLiBCdXQgX19zd2l0
Y2hfdG8KPiBjYWxscyBzd2l0Y2hfdG9fZXh0cmEsIHdoaWNoIGNhbGxzIF9fc3dpdGNoX3RvX3h0
cmEsIGFuZCBfX3N3aXRjaF90b194dHJhCj4gaXMgYWN0dWFsbHkgdHJhY2VhYmxlLiAgSXMgdGhp
cyBhIHByb2JsZW0/Cj4gCj4gPiBJZiB0aGUgYG5vdHJhY2VgIGRlc2lnbmF0aW9uIHdlcmUgcmVt
b3ZlZCBmcm9tIGFuIGlubGluZSBmdW5jdGlvbiwgdGhhdAo+ID4gZnVuY3Rpb24gLSBzaG91bGQg
aXQgYmUgZ2VuZXJhdGVkIGFzIHN0YW5kYWxvbmUgY29kZSByYXRoZXIgdGhhbiBiZWluZwo+ID4g
aW5saW5lZCAtIHdvdWxkIGJlY29tZSBzdWJqZWN0IHRvIHRyYWNpbmcuIFRoaXMgY291bGQgdHJp
Z2dlciByZWN1cnNpb24KPiA+IHdpdGhpbiBmdHJhY2Ugb3IgZmdyYXBoLiBJZiB0aGlzIG9jY3Vy
cyBiZWZvcmUgdGhlIHJlY3Vyc2lvbi1wcm90ZWN0aW9uCj4gPiBmbGFnIGlzIHNldCwgaXQgY291
bGQgZXZlbiBsZWFkIHRvIGluZmluaXRlIHJlY3Vyc2lvbi4KPiA+Cj4gPiBJbiB2MywgdGhlcmUg
YXJlIHN0aWxsIHNvbWUgcHJvYmxlbXMgaGVyZToKPiA+Cj4gPiAtIFBhdGNoIDEyIG1hcmtzIHRy
YWNpbmdfZ2VuX2N0eCgpIGFuZCB0cmFjaW5nX2dlbl9jdHhfZmxhZ3MoKSBub3RyYWNlLAo+ID4g
ICBidXQgYXJjaF9sb2NhbF9zYXZlX2ZsYWdzKCkgYW5kIGFyY2hfaXJxc19kaXNhYmxlZF9mbGFn
cygpIHRoYXQgdGhleQo+ID4gICBjYWxsIHJlbWFpbiBwbGFpbiBzdGF0aWMgaW5saW5lIG9uIGFy
bSwgY3NreSwgbG9vbmdhcmNoLCBtaXBzLCBhbmQKPiA+ICAgcGFyaXNjLgo+ID4gLSB0cmFjZV90
ZXN0X2FuZF9zZXRfcmVjdXJzaW9uKCkgcmVhZHMgY3VycmVudF90aHJlYWRfaW5mbygpIGJlZm9y
ZQo+ID4gICBzZXR0aW5nIGN1cnJlbnQtPnRyYWNlX3JlY3Vyc2lvbiwgeWV0IGN1cnJlbnRfdGhy
ZWFkX2luZm8oKSBpbgo+ID4gICBhcmNoL21pY3JvYmxhemUvaW5jbHVkZS9hc20vdGhyZWFkX2lu
Zm8uaCBpcyBzdGlsbCBwbGFpbiBzdGF0aWMgaW5saW5lLgo+ID4gLSBQYXRjaCAxNCBtYXJrcyBp
c19rZXJuZWxfdGV4dCgpIG5vdHJhY2UgZm9yIGNvcmVfa2VybmVsX3RleHQoKSAoY2FsbGVkCj4g
PiAgIGJ5IHRoZSBNSVBTIGZ1bmN0aW9uIGdyYXBoIHRyYWNlciksIGJ1dCBpbl9nYXRlX2FyZWFf
bm9fbW0oKSB0aGF0IGl0Cj4gPiAgIGNhbGxzIHJlbWFpbnMgcGxhaW4gc3RhdGljIGlubGluZS4K
PiA+Cj4gPiBNb3JlIGltcG9ydGFudGx5LCB0aGVyZSBpcyBhIHN0cnVjdHVyYWwgbWFpbnRhaW5h
YmlsaXR5IHByb2JsZW0uCj4gPiBJdCBpcyBpbXBvc3NpYmxlIHRvIGtub3cgaW4gYWR2YW5jZSB3
aGV0aGVyIGEgYHN0YXRpYyBpbmxpbmVgIGhlbHBlcgo+ID4gZnVuY3Rpb24gd2lsbCBhY3R1YWxs
eSBiZSBpbmxpbmVkIG9yIGdlbmVyYXRlZCBhcyBzdGFuZGFsb25lIGNvZGUuCj4gPiBVbmxpa2Ug
YG5vaW5zdHJgIG9uIHg4NiwgdGhlcmUgaXMgbm8gY29tcGlsZS10aW1lIGNoZWNrIHRvb2wKPiA+
IChzdWNoIGFzIG9ianRvb2wpIGRldGVjdGluZyAtIGFjcm9zcyBkaWZmZXJlbnQgYXJjaGl0ZWN0
dXJlcyAtCj4gPiBjYWxscyBmcm9tIGEgZnVuY3Rpb24gbWFya2VkIGBub3RyYWNlYCB0byBhIGZ1
bmN0aW9uIHRoYXQgaXMKPiA+IHRyYWNlYWJsZS4gIAo+IAo+IFRvIGNsYXJpZnksIHRoZSBtb3Rp
dmF0aW9uIGlzIG5vdCB0byB0cmFjZSBmdW5jdGlvbnMgbWFya2VkIHdpdGgKPiAiaW5saW5lIi4g
V2Ugb2JzZXJ2ZWQgdGhlIGlzc3VlIHdoZW4gd2Ugd2FudCB0byBsaXZlcGF0Y2ggYQo+IGZ1bmN0
aW9uIG1hcmtlZCB3aXRoICJpbmxpbmUiLiBJZiB0aGUgZnVuY3Rpb24gaXMgYWN0dWFsbHkgaW5s
aW5lZAo+IGJ5IHRoZSBjb21waWxlciwgd2Ugd2lsbCBsaXZlcGF0Y2ggdGhlIGNhbGxlcnMgb2Yg
aXQsIHdoaWNoIHdvcmtzCj4gYXMtaXMuIEhvd2V2ZXIsIGlmIHRoZSBjb21waWxlciBkZWNpZGVz
IG5vdCB0byBpbmxpbmUgdGhpcyBmdW5jdGlvbiwKPiB3ZSBuZWVkIGV4dHJhIHdvcmsgZm9yIHRo
ZSBsaXZlcGF0Y2ggKGJhc2ljYWxseSBhcHBseSBhIGJ1bmNoIG9mCj4gcy9pbmxpbmUvX19hbHdh
eXNfaW5saW5lLykuIFRoaXMgaXMgbm90IHRvbyBkaWZmaWN1bHQgb3IgdG9vIG11Y2gKPiB3b3Jr
LiBIb3dldmVyLCBJIHN0aWxsIGRvbid0IHRoaW5rICJpbmxpbmUiIG1lYW5zICJpZiBub3QgaW5s
aW5lZCwKPiBzdGlsbCBub3QgdHJhY2VhYmxlL2xpdmVwYXRjaGFibGUiLgoKV2VsbCwgdGhlIGNv
bXBpbGVyIGNhbiBpbmxpbmUgc29tZSAoYnV0IG5vdCBhbGwpIGNhbGxzIHRvIGEgc3RhdGljCmZ1
bmN0aW9uIGFuZCBhbHNvIGlubGluZSBjYWxscyB0byBhIG5vbi1zdGF0aWMgZnVuY3Rpb24uClNv
IHVubGVzcyB5b3UgZm9yY2UgZXZlcnl0aGluZyBlaXRoZXIgbm9pbmxpbmUgb3IgYWx3YXlzX2lu
bGluZQp5b3UnbGwgYWx3YXlzIGdldCBtdWx0aXBsZSBjb3BpZXMuCk5vdCB0byBtZW50aW9uIHRo
ZSAnY29uc3Rwcm9wJyBhbHRlcm5hdGl2ZXMgaXQgY2FuIGdlbmVyYXRlIHdoZW4gb25lCmFyZ3Vt
ZW50IGlzIGNvbnN0YW50LgoKRGF2aWQKCj4gCj4gVGhhbmtzLAo+IFNvbmcKPiAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWls
aW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
