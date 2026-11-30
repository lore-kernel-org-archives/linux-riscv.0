Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51656606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 04:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OnRSwIVa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRXKbpKL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7EQaCDi/SzeAB+f8EasGfR4nXM3yt1CDTkykgZYdyGY=; b=OnRSwIVaUFH5pV/KAD3Z4gNxWY
	GTL615h1xTlo5vIgUc2S3jsYdYLXHbEVxsIEjAI868N48EIYXJVdrwuoUZ7kWn9aWkvKlU/mz30Si
	eGN8iVXOnbbwze3l6mxo2xxNDwGEAbgSE4SGZ4M2JQmNGt59GfDSFhkKlwXyIl0tYicHQmEP/pprB
	wKzMjkKpB9MSaQ8iQCx3zpRtjEQybcuhPfs4/ZjqMvxr1Pc6CFVF1gUeP8e24JsDaefdMkwop20hs
	hwNX/mE4uhoWhBtVcJoObZEJ6x3GGFvbmYCZCWatkuOqvlp6HKH0i7Zz4TreGgBcV+gyae8sWezJl
	4G28msmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtKJ-00000003Dww-02kO;
	Mon, 30 Nov 2026 04:49:19 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtKG-00000003DwX-2YJt
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 04:49:18 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so7093963b3a.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 20:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014155; x=1796618955; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=XRXKbpKLD0sNTXgmwYQ1CKuMebf3fljqOwqyYUh4j4eZV7R3Qmb/YjYgQ/RTXuSWu3
         Jav9Ey/0p3KsZeLyqz+9wzfnvLe8j+Cg7S43JI+y/zc9aM12mNYtB8e+GbKY1GMTn2Yr
         UQmc+eL3ltgLHu8IQcqlrLz/SgS2CIfiH7kp1bGcTFeuo8r+CTs2vhfVcw2sSb4p+Rx8
         S09vzOr02zRnrCLruuE8cU0Sl7rSOw42cgYv5XhmvSDAI/SbdfewJL2dPL8bPjV2KNvJ
         gYSzXCFZRINIFa3ZrTazM1tTEWyb0FT0MaO+voGwgQIrxlrmflSus0VcHl1mRpD0iKVX
         QcCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014155; x=1796618955;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=Hhmh+33fRh8Gdveoo46+oKWRsCd0AMnbkMI0ijWSxpGx+u2I/1M8qArOueTr5amVAy
         E2dfYOfWJ8djWjyvBEBnv0QDIfhf4l1cqPPpkNXC5w5fEG3KwMPR/IZrgzDzD4W+40xv
         wFsYVYLsdp5pwc2Wx1SqspLPeXbIyqdqO5b56E8UL/gVmWb4RDmWfzfjk/x6l1nhICIu
         BwL2/eCaviHizMLXfzmxDPTIrCgtnBWFeyWKRMR7GZSJeRDDwHxBBTWZT4LfX9h5AfXS
         52Q321nqfMaSVPmAr1mgVm38pMHdsVFz34wCv2cbpbjJlCGguuf3QzQJIQhm7IUwKIZF
         TH3A==
X-Forwarded-Encrypted: i=1; AL+hErEZVYXZ8Rgl9UVbswBy/EUGzjfK8ee/UqfcArYNZOVtd0pP0+kKtqM/vGVLPV9yZPIOYIq4zmHd/UEK2g==@lists.infradead.org
X-Gm-Message-State: APuU4Z/nj5KHaFNVrY97jXJBANIslEWtBgU4ltugl9iJrIxFXibObkuW
	pPnVMi5TxOR+w42Ia7LcP6xrY8GI/AlYwlJNxGkkzVMlsnVK5aU/MFrE
X-Gm-Gg: AZFdTZdSWYyze6ZGNT6cCtEjOXZgrZ4sL55sd81FV0W0Ed5Ioid3UgUNb2xSuahWQON
	ufY6qmTv65t1YRjmY6zLvIr5NUW+YiF3Al6QZ7KoiiiGRl7KXzZey6n4wXAIHAM+t2ydDKwbRUj
	E9cR4BbIKwN3ObYSZZHqgwCA1grAw9bB1ZuWyw1e8S4ZwzIZgeSs6bzx8wlXvGdB+Pgfr5Xrir4
	aLpzqcp4cq/rqUgSdXum9pdYprlnPTUTwvPlG7vaonhOkDWTNfgfg9sDukG9P/RAwo5Prbzggoh
	Uu5ybbR8MqGP3KsEMX3A+x0aabTe85VZ3384NJ4kkVbABD8+MB9uIHzQxzE/UPvy07Vn3nvx9ea
	HOuzWER7GpRslKAUjbV4oaylRX5v///GcdB+ZS10GE5GcA1luG+SGfwofn3qpCpEFNdfex2uyCR
	vAQq+fptAx9+mqw8WzGbGMxkf06kWEJkYR7buWS2ZswZQjL11ITkztScYAnCUvQ6tg6AWxMBUha
	CBjs7Aqz1lBnzl5fvF+1Cl4K/VH8orlEVyYDdg5YFsY9XXRhVkttQx/pVZtRYGriS3/Qo0995+t
	Nod7taINt//gPuEbAXd0aXd/JVraTWkzRAvxkHkJexPpaKlE
X-Received: by 2002:a05:6a00:17a3:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8c87bdb43aemr31657588b3a.11.1796014155089;
        Sun, 29 Nov 2026 20:49:15 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm16981498b3a.18.2026.11.29.20.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:49:14 -0800 (PST)
Date: Mon, 30 Nov 2026 12:49:02 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Guo Ren <guoren@kernel.org>, Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awz_5OWxt6tiblE7@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
 <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_204916_672681_74461271 
X-CRM114-Status: GOOD (  22.36  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDk6MjY6MzdBTSArMDgwMCwgR3VvIFJlbiB3cm90ZToK
PiBPbiBTdW4sIE5vdiAyOSwgMjAyNiBhdCAxMjowM+KAr1BNIElub2NoaSBBbWFvdG8gPGlub2No
aWFtYUBnbWFpbC5jb20+IHdyb3RlOgo+ID4KPiA+IE9uIFN1biwgTm92IDI5LCAyMDI2IGF0IDAz
OjI1OjIxQU0gKzAwMDAsIEdVTyBSZW4gKFh1YW5UaWUpIHdyb3RlOgo+ID4gPiBBZGQgdGhlICJj
c2t5LGM5MDAtYWNsaW50LXNzd2kiIGNvbXBhdGlibGUgZm9yIHRoZSBYdWFuVGllIEM5WFggU1NX
SQo+ID4gPiBkZXZpY2UuIFRoZSAidGhlYWQsYzkwMC1hY2xpbnQtc3N3aSIgY29tcGF0aWJsZSBp
cyBkZXByZWNhdGVkLgo+ID4gPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHVU8gUmVuIChYdWFuVGll
KSA8Z3VvcmVuQGtlcm5lbC5vcmc+Cj4gPiA+IC0tLQo+ID4gPiAgLi4uL2JpbmRpbmdzL2ludGVy
cnVwdC1jb250cm9sbGVyL3RoZWFkLGM5MDAtYWNsaW50LXNzd2kueWFtbCAgICAgICAgIHwgNCAr
KystCj4gPiA+ICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
Cj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvaW50ZXJydXB0LWNvbnRyb2xsZXIvdGhlYWQsYzkwMC1hY2xpbnQtc3N3aS55YW1sIGIvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2ludGVycnVwdC1jb250cm9sbGVyL3RoZWFk
LGM5MDAtYWNsaW50LXNzd2kueWFtbAo+ID4gPiBpbmRleCAwYjM0ZWQ1YjQ2MzkuLmVkYWYzYWY0
OTkxMiAxMDA2NDQKPiA+ID4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L2ludGVycnVwdC1jb250cm9sbGVyL3RoZWFkLGM5MDAtYWNsaW50LXNzd2kueWFtbAo+ID4gPiAr
KysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaW50ZXJydXB0LWNvbnRyb2xs
ZXIvdGhlYWQsYzkwMC1hY2xpbnQtc3N3aS55YW1sCj4gPiA+IEBAIC0xOCwxMyArMTgsMTUgQEAg
ZGVzY3JpcHRpb246Cj4gPiA+Cj4gPiA+ICAgIEZvbGxvd2luZyB2YXJpYW50cyBvZiB0aGUgU1NX
SSBBQ0xJTlQgc3VwcG9ydGVkLCB1c2luZyBkZWRpY2F0ZWQKPiA+ID4gICAgY29tcGF0aWJsZSBz
dHJpbmcKPiA+ID4gLSAgLSBUSEVBRCBDOTAwCj4gPiA+ICsgIC0gVEhFQUQgQzkwMCAoZGVwcmVj
YXRlZCkKPiA+ID4gICAgLSBNSVBTIFA4NzAwCj4gPiA+ICsgIC0gQy1TS1kgQzkwMAo+ID4gPgo+
ID4gPiAgcHJvcGVydGllczoKPiA+ID4gICAgY29tcGF0aWJsZToKPiA+ID4gICAgICBvbmVPZjoK
PiA+ID4gICAgICAgIC0gZW51bToKPiA+ID4gKyAgICAgICAgICAtIGNza3ksYzkwMC1hY2xpbnQt
c3N3aQo+ID4gPiAgICAgICAgICAgIC0gbWlwcyxwODcwMC1hY2xpbnQtc3N3aQo+ID4gPiAgICAg
ICAgICAgIC0gc3BhY2VtaXQsazMtYWNsaW50LXNzd2kKPiA+ID4gICAgICAgIC0gaXRlbXM6Cj4g
PiA+Cj4gPiA+IC0tCj4gPiA+IDIuNDMuMAo+ID4gPgo+ID4KPiA+IEhpIEd1bywKPiA+Cj4gPiBT
aW5jZSBULUhFQUQgQzkwMCBpcyBtYXJrZWQgYXMgZGVwcmVjYXRlZCwgaXMgaXQgYmV0dGVyIHRv
IGFsc28gbWFyayB0aGUKPiA+IGNvbXBhdGlibGUgdGhlYWQsYzkwMC1hY2xpbnQtc3N3aSBhcyBk
ZXByZWNhdGVkLgo+IFllcywgSSB3b3VsZCBwdXQgYmVsb3cgaW4gdGhlIG5leHQgdmVyc2lvbjoK
PiAKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaW50ZXJydXB0LWNv
bnRyb2xsZXIvdGhlYWQsYzkwMC1hY2xpbnQtc3N3aS55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL2ludGVycnVwdC1jb250cm9sbGVyL3RoZWFkLGM5MDAtYWNs
aW50LXNzd2kueWFtbAo+IEBAIC0xOCw4ICsxOCw5IEBAIGRlc2NyaXB0aW9uOgo+IAo+ICAgIEZv
bGxvd2luZyB2YXJpYW50cyBvZiB0aGUgU1NXSSBBQ0xJTlQgc3VwcG9ydGVkLCB1c2luZyBkZWRp
Y2F0ZWQKPiAgICBjb21wYXRpYmxlIHN0cmluZwo+IC0gIC0gVEhFQUQgQzkwMAo+ICsgIC0gVEhF
QUQgQzkwMCAoZGVwcmVjYXRlZCkKPiAgICAtIE1JUFMgUDg3MDAKPiArICAtIEMtU0tZIEM5MDAK
PiAKPiAgcHJvcGVydGllczoKPiAgICBjb21wYXRpYmxlOgo+IEBAIC0yNywxMCArMjgsMTUgQEAg
cHJvcGVydGllczoKPiAgICAgICAgLSBlbnVtOgo+ICAgICAgICAgICAgLSBtaXBzLHA4NzAwLWFj
bGludC1zc3dpCj4gICAgICAgICAgICAtIHNwYWNlbWl0LGszLWFjbGludC1zc3dpCj4gKyAgICAg
IC0gaXRlbXM6Cj4gKyAgICAgICAgICAtIGVudW06Cj4gKyAgICAgICAgICAgICAgLSBzb3BoZ28s
c2cyMDQ0LWFjbGludC1zc3dpCj4gKyAgICAgICAgICAtIGNvbnN0OiBjc2t5LGM5MDAtYWNsaW50
LXNzd2kKPiAgICAgICAgLSBpdGVtczoKPiAgICAgICAgICAgIC0gZW51bToKPiAgICAgICAgICAg
ICAgICAtIHNvcGhnbyxzZzIwNDQtYWNsaW50LXNzd2kKPiAgICAgICAgICAgIC0gY29uc3Q6IHRo
ZWFkLGM5MDAtYWNsaW50LXNzd2kKPiArICAgICAgICBkZXByZWNhdGVkOiB0cnVlCj4gICAgICAg
IC0gaXRlbXM6Cj4gICAgICAgICAgICAtIGVudW06Cj4gICAgICAgICAgICAgICAgLSBhbmxvZ2lj
LGRyMXY5MC1hY2xpbnQtc3N3aQo+IEBAIC04Miw3ICs4OCw3IEBAIGV4YW1wbGVzOgo+ICAgIC0g
fAo+ICAgICAgLy9FeGFtcGxlIDEKPiAgICAgIGludGVycnVwdC1jb250cm9sbGVyQDk0MDAwMDAw
IHsKPiAtICAgICAgY29tcGF0aWJsZSA9ICJzb3BoZ28sc2cyMDQ0LWFjbGludC1zc3dpIiwgInRo
ZWFkLGM5MDAtYWNsaW50LXNzd2kiOwo+ICsgICAgICBjb21wYXRpYmxlID0gInNvcGhnbyxzZzIw
NDQtYWNsaW50LXNzd2kiLCAiY3NreSxjOTAwLWFjbGludC1zc3dpIjsKPiAgICAgICAgcmVnID0g
PDB4OTQwMDAwMDAgMHgwMDAwNDAwMD47Cj4gICAgICAgICNpbnRlcnJ1cHQtY2VsbHMgPSA8MD47
Cj4gICAgICAgIGludGVycnVwdC1jb250cm9sbGVyOwo+IAo+IC0tIAo+IEJlc3QgUmVnYXJkcwo+
ICBHdW8gUmVuCgpUaGF0J3MgZ29vZCBmb3IgbWUuIEp1c3QgYSByZW1pbmRlcjogcGxlYXNlIHB1
dCB0aGUgZGV2aWNldHJlZSBjaGFuZ2UKYXMgYSBzZXBhcmF0ZWQgcGF0Y2guCgpGb3IgdGhlc2Ug
dHdvIHNlcGFyYXRlZCBwYXRjaCBpbiB0aGUgbmV4dCB2ZXJzaW9uOgoKUmV2aWV3ZWQtYnk6IElu
b2NoaSBBbWFvdG8gPGlub2NoaWFtYUBnbWFpbC5jb20+CgpSZWdhcmRzLApJbm9jaGkKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1h
aWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
