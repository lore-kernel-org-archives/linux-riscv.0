Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5EC606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vhm/q+wx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oIu4Q4N0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pkzw5eLDUL7Zb3QR1iwGy1/MMn+NdBsh2EB+5wv34+s=; b=Vhm/q+wxQuXrPDinifAMr6urhP
	psGvaYS/mYB8wnmDxA1v7UJLUeHmHv29rEUg8G0gn6yEPIXE3qhYs/U6N6bNN6WsTGDZWSoO9kk7I
	UWivHIGN6Uu2+SqMqERQxXtyECgPN/vQ4TZ9bC41PfRUPJDlmeul3bm94dXS4xXsxtJ0vD1+yXGwz
	WX1kEbBcNU+LCurmeTR8zxMWdYn2y5PEzu4I+US52zIjJt0IuwC7b0BytzV1zuhpJ9Fq3RMSNpzuL
	OcER50ciGuc+wfpGQRqN6vBvnzxmZDdTotYE7hQ8kk+C+OnqgRubZsNPhhNn8+XPlfKjXtz0+pRGu
	8cFlGFqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAnH-00000008Wv3-2ZJe;
	Mon, 14 Dec 2026 18:29:03 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAnF-00000008WtR-0TlR
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:29:02 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c55410acdb0so494993566b.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:28:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272938; cv=none;
        d=google.com; s=arc-20260327;
        b=PCDX1Skb5uHZ3e+b9GbnpvT3h+yCddfoj1Hr/8ClJ3YUc+QL2OeNrSAHBUR+eqO8L4
         mtDhovmFr6ktmXPeU8Lc12h+MlZ6YFMuZj7krsoKUCEaL5wJKhc94s6gOZgp5S71qsvM
         A+DFcOe3X/aw5OeXoS8OB7NRfHF0AOMsUlM3hqvyajZN83xgffSApQgkbGAdybxaWbcH
         NWv+sKTM/RPYsIC9fKXcj4u5UFFHS6jFE9EFd7fTSqCXcV8uhzUWsgWdQl0KE9lj5Pjh
         wH6aaaKwMyZRHssOQQGUGLdJvByz9kZcN3r9FVoaYF9Z4pylnkzonX0PK7tTI2lpfL3h
         As2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        fh=iQsUTa4ovlKn3Ay7urxOY2AycJzwK4xEXZEOWcKtOH0=;
        b=bonpKfyutTd2XHq2CS73d2wM7zFA5GcvpqrIMjabYsJTnbn9+v6n9u9lDERqQLopsi
         Siah7tkv64zbOmgw+typoKeUcSZQZbVYGDfpwcXD2FpPsIF8CEDI7lkOl0p5aG1cs4wE
         6q5etpjmBbbO59AWRXIOcVPPhi4UjbWn1FzQomOFs/yt8s6IfcEXy1eC3oyQd4YlEwp/
         Wf0ojKY+wQDhgVGp7RFAT6xLbsazPG35+ZjeAmPrVIwz1PApBEKgJyf7DdZndLP1xU3s
         YMbzZwzduSwXJ3hHW9NSyKvxnGe9DTpa4r/dVQsYWOCI+UpBoYJSpvisH7M0NReN/eqt
         HBfg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272938; x=1797877738; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=oIu4Q4N03E/K2Aj7hZmwJfYUJyX9IrZbCGxBHxF5rgOXfPXTaHql+Y6pp2rgLndwdv
         Bb+oYJ5Nfigj/eslRWJ639B0BssWFHTlLZj2vCeQM52fTMO9qMLMXYr7DnY77E+C6da0
         7TTWR9arT4i/+dmH2F4ohVpXdec4fX/dqmQtMY5sBW+uPeU2FaQNlFamD6i0f12zzzGB
         9OJ4W8rd5L7qDttcTebkOOI0S1eOLFD4r1boE4VedYseSfqk9H+0L0ueAqGSgOML7zjh
         Zs27YUZmsVMXr7Cpf1d4X7bDl4bnkMfVfNwwC2n5g+rm6he6q2Djt/Kjp8dkZzzTVAFJ
         x8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272938; x=1797877738;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=D19OoiUmFbsSlWXLuMwDExk+uCunMwtVbZsBY11LqFtm9HIfqq2E0K3Sf2oT9unctJ
         av68lW0gPH6ERS5yo4Yqd6qNdawNC6MBBChZD2JQlnUszI1HBXaZrOo/pvqd4xLYldjj
         NFAu8QWqDZTOIDwZhxjidGw24SddAfehjJul7Kj0xcdkVWOD6kFBVVnyXv9OqJj7+w40
         KUMuLS7Nr7HExUmRAmqUn/KIKEmy8QnG7y4cRCRX2YQg99HkekBOOxuYyiY8WJ5K2OhB
         4oLeU7VwwPC4IHM711FnSEY2jJMm7SRRvRjZD8uqZy+QCtXnpcjvXkqifDRbLUG1ljXA
         XAtQ==
X-Forwarded-Encrypted: i=1; AL+hErH97Z1lA/DpH4q75DanMOGfQolbudOWNJBTzW+jd0r7MMXhockaL7mKnise+8AW99NUz43OkWOnNnfY3w==@lists.infradead.org
X-Gm-Message-State: AB4q+uE+BsvqVeI2TjYq1WiWl4l6qQhz4tdpshv8fOMkmCdwFoBtoPU6
	T/LfgxX7VLb2kIAh5pHxceOMOgd9U8F8fD3RBEndoNdIvoIu7sMAHORvg+51gwQkTBf1HngDV6k
	tm4mreSVjz78TXqOULruOT0mK+21dJbnDHkKv91A/
X-Gm-Gg: AZFdTZfuE5gfajEkBB8ZjlBDTp3F4/DkK2vDlDCteqt5rvihAudcl9B1GgGb7g+Gn7y
	uSVKw7KjsoaeemxiaZlGrWeEt4OtxUennPofEKmb7PMPm0KE4ssAUcOY9fJEtwG/I7+RJBHWiJr
	avSy8Q/9vNb93gO/7oxxI2phKgaXiE+XOj6Uar/dXLwIdvDRXNbIOD560P+M1eXHmMBx9UcoAnj
	XCzGQoX7hGneJ0ewfLKIjweoaTR0qm9Nn5O/eL/Vz3sbdvGVuPLJ7f6SQOlnenj9Xu2lwgvjGI8
	ANqf8ybQuGf28uj9vWA6699tlTbc8keDvvSyBliUmOXrqdULBv3yYdTxBXU/Rk8bOZhKliY2wdJ
	95W45UCu5ZzKaZfxpI/mmKFFclY+PIEBS15KtmVBQYYVJM5M+N6Cck10MWvsJn+J1nOeQZLNWhR
	nKEqC5
X-Received: by 2002:a17:907:3f88:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c55f3a7bc76mr475532666b.10.1797272937197; Mon, 14 Dec 2026
 10:28:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com> <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org> <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
In-Reply-To: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Mon, 14 Dec 2026 10:28:30 -0800
X-Gm-Features: Aa3M54q45W1dsi0-iASfzYqN6WFKiK1NoYHmL3F3E5fXVJKUMoIozjxARgrSlcs
Message-ID: <CALzav=cYKs3_zBTMnWJrsFLhP_uXJGhYbTL7wuj_Ls=mTZtudA@mail.gmail.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>, kexec <kexec-bounces@lists.infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_102901_167255_A3DCBDEC 
X-CRM114-Status: GOOD (  18.94  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgNzozM+KAr0FNIFBhc2hhIFRhdGFzaGluIDx0YXRhc2hp
bkBrZXJuZWwub3JnPiB3cm90ZToKPgo+IE9uIEZyaSBEZWMgMTEsIDIwMjYgYXQgMTE6MDkgQU0g
RVNULCBDaHJpc3RvcGggSGVsbHdpZyB3cm90ZToKPiA+IE9uIFRodSwgRGVjIDAzLCAyMDI2IGF0
IDEwOjU4OjI2QU0gKzAwMDAsIFByYXR5dXNoIFlhZGF2IHdyb3RlOgo+ID4+ID4+IGl0LCBzaW5j
ZSB0aGF0J3MgaG93IGRyaXZlcnMgbGlrZSB2ZmlvLXBjaSBhcmUgZXhwZWN0ZWQgdG8gcHJlc2Vy
dmUKPiA+PiA+Cj4gPj4gPiBUaGUgbWFpbiBjb25jZXJ0IGlzIGFkZGluZyBpdCB3aXRob3V0IGEg
cmVhbCB1c2VyLCB3aGljaCBpcyBhIGNvbXBsZXRlCj4gPj4gPiBuby1nby4gIEJ1dCBldmVuIHdp
dGggYSB1c2VyIGxpa2UgdmZpby1wY2kgKHdoaWNoIHNob3VsZCBoYXZlIGJlZW4gcGFydAo+ID4+
ID4gb2YgdGhlIHNlcmllcykgdGhpcyBsb29rcyBkYW5nZXJvdXMgZW5vdWdoIHRvIG5vdCBiZSBl
eHBvcnRlZCBnbG9iYWxseS4KPiA+Pgo+ID4+IFdoeSBkbyB5b3Ugc2F5IGl0IGlzIGRhbmdlcm91
cz8gV2hhdCdzIHNvIGJhZCB3aXRoIG1vZHVsZXMgYmVpbmcgYWJsZSB0bwo+ID4+IHJlZ2lzdGVy
IHdpdGggbGl2ZSB1cGRhdGU/Cj4gPgo+ID4gVGhhdCB5b3UgY2FuIG5vdyBwZXJzaXN0IGFyYml0
cmFyeSBzdGF0ZSBmb3IgZXZlcnkgcGllY2Ugb2YgbG9hZGFibGUKPiA+IGNvZGUuICBUaGlzIGlu
Y2x1ZGVzIGV2ZXJ5IGJpdCBvZiBtYWx3YXJlLgo+Cj4gQXMgRGF2aWQgc2FpZCwgZHJvcHBpbmcg
dGhpcyBleHBvcnQgZnJvbSB0aGlzIHNlbGZ0ZXN0IHNlcmllcyBhbmQKPiBsYW5kaW5nIGl0IHRv
Z2V0aGVyIHdpdGggdXNlcnMgdmZpby1wY2kgb3IgaW9tbXVmZCBtYWtlcyBzZW5zZSB0byBtZS4K
CkJhc2VkIG9uIHlvdXIgcmVwbHkgb24gcGF0Y2ggNyBhbmQgb3VyIGRpc2N1c3Npb24gYXQgdGhl
IExpdmUgVXBkYXRlCmJpLXdlZWtseSBtZWV0aW5nLCBJIHdpbGwga2VlcCB0aGlzIHBhdGNoIGlu
IHYyLgoKSW4gdjIgSSBoYXZlIGFkZGVkIGEgbm90ZSB0byB0aGUgcGF0Y2ggdW5kZXIgdGhlIC0t
LSB0aGF0IGV4cGxhaW5zCnRoaXMgcGF0Y2ggaXMgYWxzbyBuZWVkZWQgYnkgaW9tbXVmZCBhbmQg
dmZpby1wY2kgd2l0aCBsaW5rcyB0byB0aGVpcgpzZXJpZXMgc28gdGhhdCByZXZpZXdlcnMgaGF2
ZSB0aGUgZnVsbCBjb250ZXh0LgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yaXNjdgo=
