Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878C8606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 22:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhEI9Fvi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=N/GTm4JA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oaryB2aElt0th8sIHHNaBGojGkesbRrUh7abU3T4aKA=; b=mhEI9FvivUbaU1lchgVBQfKUB2
	X3tMBqbp4Udh8Syc80RK0Lo+Eh4kgAsN/RZFzYh9iKzr8xsXvvAayXqzKrIpG+m5zqiwAzv5ArkZL
	Ma/Hw9+yGF2zfk+iFWo2p95evdkCLsQt/e8fGwKa1xzdYonYmgAMVKxZTMWzBfxvSWeSXivjEl4Z4
	WyeKtL4IbKI5ef69cSowP4MKj2bSJqdfXUujiRv+F0c2zhm5HEvLCN6HpeP2omj8Mwyu4PqbCSXCs
	gf5D6P/3PZi+NOFnEYE2i1h/ennWNue6hkPB8Ol/YPOvUBZJSV4LnKhDFBl+/UoRE0hIYeGsjzzHT
	MCclVaxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaw6-0000000BhYr-2sLv;
	Tue, 15 Dec 2026 22:23:54 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaw2-0000000BhYF-37Lv
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 22:23:52 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso813772f8f.2
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 14:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797373428; x=1797978228; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=N/GTm4JAFMSxpUzlih4wZE7lIPlk/4uFFenhqxCpoi1iAih37vVaBCSOAe+7LFU4qR
         sN/Bw2nlzMw5byZhANmj6/q5aQl7TGesU3kD9kJSWYijmlrX2xDwxbKjmq30gWzfD85T
         UUOO1q2uHBXS9rswebP7HSRVRUWfCFsx2sDleKbEW4xiUgvFlXJdI95eGII6ypFoXARC
         mr6rh4MVgvfXsgFhmSbuWu2Miu7HUILc6QPVy0sfKeLSAN3Q2e8SUm0Xt27eykyziP68
         ue1OO4EOLno2AmF1dIU3Mx7vWr3aV9rYxpAsJErQ008Pbs70whc3sPCMtZS9nvkF6ATW
         aflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373428; x=1797978228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=EYYwQCvWur1Jta74Aq65WVZVaBkypiGg6Oe0CQPtMKxzhC6gHU0wx08VjgRdTp79Ay
         lMVvymWWSO3Zd1YmfCQ4ZRby+2BZ3chFcvu/+v/w6rn0+kDfNi1bqwVwngMx+ahUkJ3Y
         ijl3mQLUjnL5ZGAdkCNUrqWSuAL5Gh19JgxdnvFV9iWulHDnZESzosrHhDwzr8IFnWnz
         SREMzOevOyuvpUwLZ1ALsl5agdTLoyVLghzOOtmSY5HLPVuZevk6ZIAJX7Wzx47BX231
         Yi82tue5IS/gOZOELPk/RDH/EvpcOVjZVNUCykPeuGAaYIhFQh/kvHWvW+mO6974dhun
         Yy1A==
X-Forwarded-Encrypted: i=1; AL+hErFchKyBEpsfzYFTbvxU0QAHXiygwUkXobrye9n0t1cVPcexL/+h44g6hNybxp3EHyWlYkZfc4uzVa+AqQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEcq9jXjhVZ8x8NQYopBtHKbF7RLLXMl0WJg2OmMmq5t6ZgCPVk
	KDandcM23aZIpI0LhPIMtifKfYv1C/gYD3mY1f5yLhw222aajbsaWwk3W6JoFlNesm4=
X-Gm-Gg: AZFdTZc4Z7o4XuT0SBgpcWhPya/AwGb5yQTKgHJhFaWLgN6BPl3qd5cR02DcUntdlEo
	XHyMZTf2TS7oAxdO8wcnRNFfbsWPkEwgxNbimv/QKLb4OoVUwzqY0W/NHtXoyhk1LCLRG8abXpN
	5e51WcVmLkrNvoQdgPl5j+g3oldPrR1EQ3guvI1uEELmejSaKJakjx7JrKpeHsSDUK/MdfxtGux
	EbnAsi4glasSA6oe2Z/WkbDruUcI6DJkMJNZsj9hZ5xapVhkjJdM8YJpeXnJbqeYkgOlE32Ejeo
	TH0Xgu6a29u/Uio2jZojpAfVGQMV2FZU0m1Nu2OYmgcm73uunvGcqhJ/t9rlTBM0Al9k1td7VkE
	jxxAm8llezsY6/J5PdCotsQqxjQGbNk0Y5kYjqcmq7xUWJHdtxzEiR/RCf4YCV5P4wDGemRTPQW
	S3XZ/zLOkT0PFN5+eW87cNuozxDhFmdoFeqjn6FU5FNvDncZ2Aw3ylomWVbWWnN9Van2cR1ZFvT
	/04Mjdj9Czly+wnbHAYypvS0qLXHS4o+S/2HH2zMc7n0Y9IR/keJKpCpGXfEAOyD5MkGI9Jk3c0
	ZfVjynbkmrle3oCZ9j2IXtJj4plYyPfSupokrp8uU0bkOhmtk8XxFI+5gjLjW++d3jYmlP/AxTb
	hBxdSKekPJJOGLgCv76nGBVfTHhE=
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4ea5c41f2bbmr1301508f8f.33.1797373427535;
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1222338f8f.11.2026.12.15.14.23.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Natanael Copa <ncopa@alpinelinux.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Tue, 15 Dec 2026 23:23:41 +0100
Message-ID: <20261215222341.64978-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
References: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_142350_849976_23163335 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU2h1d2VpLAoKVGhhbmtzIGZvciB0aGUgcXVpY2sgcmVwcm9kdWN0aW9uIGFuZCB0aGUgc2Vy
aWVzLgoKVGhlIG1lY2hhbmlzbSBpbiB5b3VyIGNvdmVyIGxldHRlciBtYXRjaGVzIHRoZSBib290
LXRpbWUgcGFydCBvZiBteQpyZXBvcnQ6IHdpdGggZXZlcnkgT1BQIGF0IDEuMDUgViwgdGhlIGZh
dWx0cyBhdCB+MTktMjIgcyB3ZW50IGF3YXkKKDAvMTIgZmFpbGVkIGJvb3RzLCBhZ2FpbnN0IDYv
MTMgd2l0aCB0aGUgc3RvY2sgdGFibGUpLgoKSSBhbSBsZXNzIHN1cmUgaXQgZXhwbGFpbnMgdGhl
IHNpbGVudCBoYW5nLiBUd28gb2YgbXkgcnVucyBodW5nIGV2ZW4KdGhvdWdoIEJVQ0sxIGNvdWxk
IG5vdCBoYXZlIGRyb3BwZWQgYmVsb3cgd2hhdCBlaXRoZXIgY2x1c3RlciBuZWVkZWQ6CgotICJh
bGwgT1BQcyBhdCAxLjA1IFYiOiBpbiB0aGF0IERUQiBldmVyeSBPUFAgb2YgYm90aCBjbHVzdGVy
cyBoYXMKICBvcHAtbWljcm92b2x0ID0gPDEwNTAwMDAgMTA1MDAwMCAxMDUwMDAwPiwgc28gbm8g
Y3B1ZnJlcSByZXF1ZXN0IGNhbgogIGxvd2VyIEJVQ0sxLiBVbmRlciBzY2hlZHV0aWwgd2l0aCB0
aGUgY2h1cm4gbG9hZCBpdCBodW5nIGFmdGVyCiAgMzcgbWludXRlcyAob25lIHJ1bikuIEkgZGlk
IG5vdCByZWFkIGJhY2sgdGhlIHJlZ3VsYXRvciBkdXJpbmcgdGhhdAogIHJ1bi4KLSAibWF4IGZy
ZXEgMTIyOC44IE1IeiwgYnVjazEgZml4ZWQgYXQgMC45NSBWIjogc2NhbGluZ19tYXhfZnJlcSB3
YXMKICBjYXBwZWQgYXQgMTIyOC44IE1IeiBvbiBib3RoIHBvbGljaWVzIHNob3J0bHkgYWZ0ZXIg
Ym9vdCwgc28gZnJvbSB0aGVuCiAgb24gbmVpdGhlciBjbHVzdGVyIG5lZWRlZCAxLjA1IFYuIEl0
IGh1bmcgYWZ0ZXIgOC4yIGguCgpBIGNvcnJlY3Rpb24gdG8gZm9vdG5vdGUgKGIpIG9mIG15IHJl
cG9ydDogdGhhdCA4LjIgaCBydW4gd2FzIG5vdCB0aGUKbm9ybWFsIHdvcmtsb2FkLiBJdCB1c2Vk
IGFuIGVhcmxpZXIgdmFyaWFudCBvZiB0aGUgY2h1cm4gbG9hZCwgdGhlIHNhbWUKZGQgbG9vcHMg
d3JpdGluZyA0IEtpQiB0byBhIGZpbGUgb24gdGhlIE5WTWUgZGlzayAob2ZsYWc9ZGlyZWN0LGRz
eW5jKQppbnN0ZWFkIG9mIC9kZXYvbnVsbC4KClNvIHRoZSBoYW5nIG1heSBiZSBhIHNlY29uZCBw
cm9ibGVtLiBNeSBvbmx5IHN0YWJsZSBjb25maWd1cmF0aW9ucyBzbwpmYXIga2VwdCB0aGUgQ1BV
cyBhdCBhIGZpeGVkIDEuNiBHSHouCgpGcsOpZMOpcmljJ3MgQlBJLUYzIHJlc3VsdCAoMTIgaCBv
ZiBzY2hlZHV0aWwgKyBjaHVybiBvbiB2Ny40LXJjNiwgfjEwLjVNCnRyYW5zaXRpb25zLCBubyBm
YXVsdCkgc3VnZ2VzdHMgdGhhdCB0aGUgaGFuZyBkZXBlbmRzIG9uIHNvbWV0aGluZyBpbgpteSBz
ZXR1cDogdGhlIGJvYXJkLCBpdHMgNCBHQiBvZiBSQU0sIG9yIG15IDcuMy41LWJhc2VkIHRyZWUu
IFRoYW5rcywKRnLDqWTDqXJpYywgZm9yIHJ1bm5pbmcgaXQuCgpGb3IgeW91ciBsb25nIHJ1biwg
dGhlIGNodXJuIGxvYWQgcmVwcm9kdWNlZCB0aGUgaGFuZyBtb3N0IHJlbGlhYmx5IGZvcgptZSAo
c3RvY2sgdGFibGUgKyBzY2hlZHV0aWw6IDE0LjYgaDsgYWxsIE9QUHMgYXQgMS4wNSBWOiAzNyBt
aW4pOgoKICB3aGlsZSA6OyBkbyBkZCBpZj0vZGV2L3plcm8gb2Y9L2Rldi9udWxsIGJzPTRrIGNv
dW50PTE7IHNsZWVwIDAuMDE7IGRvbmUgJgogIHdoaWxlIDo7IGRvIGRkIGlmPS9kZXYvemVybyBv
Zj0vZGV2L251bGwgYnM9NGsgY291bnQ9MTsgc2xlZXAgMC4wNTsgZG9uZSAmCgpTaW5jZSB0aGUg
aGFuZyB0b29rIHVwIHRvIH4yNiBoLCBJIHdvdWxkIHRyZWF0IGEgcnVuIGFzIGNsZWFuIG9ubHkK
YWZ0ZXIgYWJvdXQgNDggaC4KCkkgd2lsbCB0ZXN0IHlvdXIgc2VyaWVzIG9uIG15IGJvYXJkLCBv
biBteSA3LjMuNS1iYXNlZCB0cmVlICh5b3VyCnBhdGNoZXMgYXBwbHkgY2xlYW5seSB0aGVyZSk6
IHlvdXIgcmVwcm9kdWNlciBmaXJzdCwgdGhlbiB0aGUgc3RvY2sgT1BQCnRhYmxlIHdpdGggc2No
ZWR1dGlsLCBhIGJvb3Qgc2VyaWVzIGFuZCA0OCBoIHdpdGggdGhlIGNodXJuIGxvYWQuIEkKd2ls
bCBhbHNvIHJ1biBhIHNpbmdsZSAxMjI4LjggTUh6IE9QUCB0byBzZXBhcmF0ZSBmcmVxdWVuY3kg
dHJhbnNpdGlvbnMKZnJvbSB0aGUgbG93LWZyZXF1ZW5jeSBjbG9jayBzZXR1cCBpdHNlbGYuIEkg
d2lsbCByZXBvcnQgdGhlIHJlc3VsdHMgaGVyZS4KClRoaXMgcmVwbHkgd2FzIGRyYWZ0ZWQgd2l0
aCB0aGUgaGVscCBvZiBhbiBBSSBjb2RpbmcgYXNzaXN0YW50IChDbGF1ZGUsCkFudGhyb3BpYyk7
IEkgaGF2ZSByZXZpZXdlZCB0aGUgY29udGVudC4KClRoYW5rcywKSW1yZQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBs
aXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
