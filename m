Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A14606A334
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqse+KnW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHaIKTpv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fF0DhEYgAkuYugk9Fy3EXu6+2fc6TRq37PvPy8iOkmM=; b=oqse+KnWXBsUSMgR5YIusCkPui
	dSU6h6NT6ZSPF5MrYFf5cVofhzvamAwXIxBRlcqZKzx/nJPwRlfDojXXg7OwXE+Oxzm3OmSXJ/wn1
	d/uDRtZjKH50okTZJq7aVmn4tSmz9RwnyijqFjswNrQdOaZr4x/VYTl+Cyaw2jtFwrwKL5hIskjnA
	IlCy3Qh5w6pfhYPmqCbnBPd1AtZsksb3ApiHN9XT2jN1vpkKBdDIodn15goJDlNAWdDmLjEXfg3ZM
	Usi5F0ZzE+HLgaRTxfLI8ehLI6FrOadTKpfEiCmpzwCQiyVC/sF1vEgYaNavbpFVEYnYEyBScq8zu
	une3KDTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSwq-000000097Fa-3iu9;
	Tue, 01 Dec 2026 18:51:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSwq-000000097FR-081a
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:51:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 260FF618C9
	for <linux-riscv@lists.infradead.org>; Tue,  1 Dec 2026 18:51:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A0B1F00923
	for <linux-riscv@lists.infradead.org>; Tue,  1 Dec 2026 18:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151086;
	bh=SMKYK2t3Rv61jhbjahwnOnB1ksnq5UfveSWr2jx18+A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CHaIKTpvG1Zzn90xxjOR1Z904L4r5DBDDXgEg15XOgfTSSNyR17i9DDvNJxWXZaFU
	 X4JLJSG3AhRipJ30jIeSNEHTaw5zLpPBFSCrPkPb9Kpi7Gh/LMbHkhQK8ZXA3vCAYN
	 Ml9KlU5b9J0mORNJ7Z5B2jH3U7n8Y4a5i+KalV8cU3fyVw0JkhwFwV6vf3ib1zLMz4
	 oB47orzxIEuSbANmGeM4hdmXaz49rM9z8FhduJl5FWu6F7+7XOFeUkelonpLz4F0J/
	 cUJSHhAa/EkfR3uqnQMlZ6PRHLzh0Rn8pE8grWCKJSK96OzMipmCzDvnpAeZLuymfa
	 uokTsNlPjOyYA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so7185101e87.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 10:51:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFMgbCE7hadvT/vC/CxszVbNlmonA2sTiuW7J+pZTGtt6aPNS8tBjq1WdePW5diED5n/xRF2XoEuDdVZA==@lists.infradead.org
X-Gm-Message-State: APuU4Z94kCqhONqiSDXORNhjZMFpjKzk8/2zcogdSaKyOrChwjHg1kHs
	ZFGmr6dWaurK3Gnarfel2KoinkBsEcdWoKH7F69Zso+krp9+8GVAhDXl4RywNgt6DefIiORPyLn
	vJYc4kyiMF55fWLFMxpkNPTzRKDbc9rc=
X-Received: by 2002:a05:6512:3ca9:b0:5c1:4f88:9af6 with SMTP id
 2adb3069b0e04-5c1bc8198fcmr12340937e87.54.1796151085578; Tue, 01 Dec 2026
 10:51:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn> <20261128110229.875394-3-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110229.875394-3-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:51:13 +0100
X-Gmail-Original-Message-ID: <CAD++jLkgSbpp3csO=D0dkxngmLQrXqWJii=en+VMfJS8ZrrtSw@mail.gmail.com>
X-Gm-Features: Aa3M54ow0Grq_7rZCPIg2KRg9RNguqbt4R7rekhYzSPYexeZysFJkwTdLLCFD60
Message-ID: <CAD++jLkgSbpp3csO=D0dkxngmLQrXqWJii=en+VMfJS8ZrrtSw@mail.gmail.com>
Subject: Re: [PATCH 2/2] gpio: xlp: Unregister the GPIO chip on unbind
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: brgl@kernel.org, pjw@kernel.org, samuel.holland@sifive.com, maz@kernel.org, 
	atish.patra@linux.dev, wesley@sifive.com, yash.shah@sifive.com, 
	kamlakant.patel@broadcom.com, linux-gpio@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjgsIDIwMjYgYXQgMTI6MDLigK9QTSBUaWFuIFh1ZWNoZW4KPDIwMjMwMDQ2
MDA2NEBtYWlsLnNkdS5lZHUuY24+IHdyb3RlOgoKPiBGcm9tOiBUaWFuIFh1ZWNoZW4gPDIwMjMw
MDQ2MDA2NEBtYWlsLnNkdS5lZHUuY24+Cj4KPiBUaGUgWExQIGRyaXZlciByZWdpc3RlcnMgaXRz
IEdQSU8gY2hpcCB3aXRob3V0IHJlbW92aW5nIGl0IG9uIHVuYmluZC4KPiBUaGUgR1BJTyBjaGlw
IGFuZCBpdHMgSVJRIHBhcmVudCBhcnJheSBhcmUgYm90aCBtYW5hZ2VkIGFsbG9jYXRpb25zLgo+
Cj4gVXNlIG1hbmFnZWQgR1BJTyByZWdpc3RyYXRpb24gc28gdGhlIGNoaXAgaXMgcmVtb3ZlZCBi
ZWZvcmUgaXRzCj4gYmFja2luZyBzdG9yYWdlIGlzIGZyZWVkLgo+Cj4gVGhpcyBpc3N1ZSB3YXMg
Zm91bmQgYnkgb3VyIHN0YXRpYyBhbmFseXNpcyB0b29sIHVuZGVyIGRldmVsb3BtZW50Lgo+Cj4g
Rml4ZXM6IGZmNzE4ODAwMDY3OSAoImdwaW86IHhscDogR1BJTyBjb250cm9sbGVyIGZvciBOZXRs
b2dpYyBYTFAgU29DcyIpCj4gU2lnbmVkLW9mZi1ieTogVGlhbiBYdWVjaGVuIDwyMDIzMDA0NjAw
NjRAbWFpbC5zZHUuZWR1LmNuPgoKT0sgdGhhdCB3b3Jrcy4KUmV2aWV3ZWQtYnk6IExpbnVzIFdh
bGxlaWogPGxpbnVzd0BrZXJuZWwub3JnPgoKWW91cnMsCkxpbnVzIFdhbGxlaWoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
