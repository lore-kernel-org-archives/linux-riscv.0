Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77C4606A325
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uFXFfshy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=il5EmYqY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+JA5qnl19SMuxqql+rFBNOx4uTiicNoEzNFcOXYlMro=; b=uFXFfshyjpFfBNaCmboxzBhkK3
	+kg+duU/IGuET8Q3IuqLcfpFupDfYQaZjZOxUJ1P5rZzR33t8hFWyTZJy4/EjdyonLAluMdhSpTyp
	dHrK1GyuYmObJ8B2V5HkxaYBTTxwQd7FNbvcWJV6Jm4Hizy7nDJGF/RbRS0dDxEkcKwhrHqhFU3n6
	LelxlBn1IdLmncA7DBDL1ly3HL7XYhonbfF9bXuhpiT70Ljx9AZdNETlfq39UvjwWASRKeCKfYcHH
	CU8Zh23VIvDyKtGPt6TWAU9ajSP9dLGdAX3vR+fCT7DRyLHcBhepE/P6qEmlb9OOIHA/YeEPL/Bob
	SFMONNBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnR2-0000000CFVf-1QGn;
	Wed, 02 Dec 2026 16:44:00 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnQx-0000000CFUd-1pCS
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 16:43:59 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c4395d31228so2331527766b.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=GFvN3pKAdVEH7Juv55wdBmvdhFl1X5/AQnPHOrmaTPmxHoyUsXMVajXGMqcph4YfNe
         xYXLEoQr6RzSku1DAn5lCAaFvAgQ66G+Hj49MUZiZlPZePVzZyTQ+Ecu7BQDXjKKHfI0
         E/CfAswcwnwJ9uKZPXeO9J5vwndbuSLce0MGaWeWq6qYk8yGQKO1ZZCR5DaeNs/iHueK
         kscjIrdMExn/jTkyUTx18BvMCj4veb9BDEanNPh2adDlYQJ8eNhvlHaksbRQIikWfwU2
         n+hCN2TClB3eysq4/RwGbx4t4dUAuQNpgpVNe91af2EdKNIKcKuuQG9qioBfodS3l1Yt
         j8/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=OsFI0QdFFw8kMBhX/jCLr4mFGpe3awUW+cprONvQjtw=;
        b=fqYhazKa7tj8SG5ScrwcYvYyX0wL+mOhTpOvTsntlemihzQlcbtyZLBRVfXxVHeY4c
         3fGIT34rKSMHUa1GzHvYM6Jo6LkcxXIqZ4TbPUXsXss4Hz+ycruAbNAZt+ficafanRuF
         EVieEjMr0aaDoTRTH123GKb3gwTCKAzmnQBv/TywU2EnZl/GWgCUH7CzfdioHuEns6lu
         URN8pyzO4CB8rax0f09dhfUyDnvOH4wBdc62HPgXuQ2UZqIdIjrjTF8yxF/10jHxlf0L
         V45gibSTHSxVW0YSf0eYcyOOwMzyIWZRoCOwo0H0fsM3wac3tflSsjGsIXAirFSM0CeE
         MNow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=il5EmYqYD6N6ypXTS1tu94XlY5edZOjWHQkixTBlX/8O594rJgUj80GINVP3lgiUS/
         j7/W1VpmMDvkfLUGiMLO2nJUnd/wd4sCTlt2d5WF4QZHEDTkLoEBitGJu9g0mXi3vGXr
         meJiMlvhIwiyy415C0dARxjcoqVnnV4MJUbgjXS58Etg6gmASBsAgP6ADNFtJlYrAsfy
         Pa/31+l9qkupxeFsfX4QRNppEWqgQKvVuFDFIiPBNf3aGkQinph5qxVebjFTjux5ybuV
         zAI5dzYBrN4FZgh8Kexq4jmnRks8vhaVufp+9K9jk+I8oCpMxmxWsVHCHT4J9c5wHlzJ
         8LSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=0QMEaMYwuEtG3KDN7YS571N7AvA0vy4NixUYyH5E2uIFW7SlYF6FNCENyGWtxRWs2l
         02CHSwUDgTGaTtJOlBtXC13gZWawOsPDzAZXl4r3OQpxqrv9BPJUHrnLjTYqxzilveEm
         n0687QeEU4aIEAbmrqOpv0sCORMxxAlXF+RrEaDxBZsf2EebG59PL0HLHzGxC9ByiNx7
         TmmEWaQAo8SseX6rvz4lgZH2UOMwQ5yDZK44fBHINxvH0xHnSbPTDznoMKakeBV9yODv
         B1gfJAT7FsuhKHavyB6uyY/eTClj1t8EBgc3wg5GdQorMM4bMK4mMFHQpi5eT6oCkkmF
         J4gw==
X-Forwarded-Encrypted: i=1; AL+hErFib8izQO+Ul8fgCtHtKcwJs31d4+qX2ptLJU1jzyHIbqpv17WIFvmusG/0Q37RM1vumV6SowZMmtu3gQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8YjW3kcMDIryaUdkp56DvRAaVYh49JIIGXGRYHvJOEjj5HzdSH
	ph7QeRcs1pIiFkcHJMR9Hr8siTH8Hvdn0UzZXXgCqghlv8+gIf4jRoG0lQQh+ssrTw9/RjeKL1S
	VK2RU8tow4zb364vwYXU+NDQUwh2AGqVJ9bFc+6xm
X-Gm-Gg: AZFdTZemIZR0fFueVLB9DV1EtKv1Cf6FhcMIJ5aVYCLeHfApZ1sDmkxkN/7hiqjDcv2
	IxKcg5BoE11UlrO28t1KrAX/4nzh0Z6h0pDSIkAOg6OG69h5jB2O7OD2hBqBWLAEwAs2aB8E9VX
	UaJcUiaqit1YpAkvXoDIeWybO6yHRdiSMu2BvNwQmTkGYCUoCy1Il2EeGqZjM7g24Mcgk/AS3+D
	AdIKkAhU0Ger9kXtHMhzkdvEJ/nYMS/R3R64fElpcKYMxIsgT/IxNr5hQWc6hRYy5AlMOpgQzo3
	D7hnZVxzVL40nAsH1I3uQsz6aSzGqfEt8vpnTg84t5mUbsvnNxtv9zLaWC6OdcDBvbqLjk3Fjn7
	7gLvaS0UjavY0BfR5s1Gl312czsL9qQevDiqkOawrSJUplCf3A5WAhnsGQXMOkJWv1+3R2JDN8/
	Zg6Z7/+eKaADSkQI3zNzyabvvkYuttMQBqKrWMQSDU+XCdnm3hXPv/0vi/QOMu+31tnVzk5hGFH
	y1VP2YO
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_084357_708629_836D3BAE 
X-CRM114-Status: GOOD (  22.45  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA4OjMz4oCvQU0gU3RldmVuIFJvc3RlZHQgPHJvc3RlZHRA
Z29vZG1pcy5vcmc+IHdyb3RlOgo+Cj4gT24gV2VkLCAgMiBEZWMgMjAyNiAwMjozOToxNCArMDAw
MAo+IEphbWVzIEhvdWdodG9uIDxqdGhvdWdodG9uQGdvb2dsZS5jb20+IHdyb3RlOgo+Cj4gPiAg
I2lmZGVmIENPTkZJR19BUkNIX0hBU19OT05fT1ZFUkxBUFBJTkdfQUREUkVTU19TUEFDRQo+ID4g
LSAgICAgICAgICAgICBpZiAoKHVuc2lnbmVkIGxvbmcpc3RyX3ZhbCA8IFRBU0tfU0laRSkKPiA+
IC0gICAgICAgICAgICAgICAgICAgICByZXQgPSBzdHJuY3B5X2Zyb21fdXNlcl9ub2ZhdWx0KHN0
cl9maWVsZCwgKGNvbnN0IHZvaWQgX191c2VyICopc3RyX3ZhbCwgU1RSX1ZBUl9MRU5fTUFYKTsK
PiA+IC0gICAgICAgICAgICAgZWxzZQo+ID4gKyAgICAgICAgICAgICBpZiAoKHVuc2lnbmVkIGxv
bmcpc3RyX3ZhbCA8IFRBU0tfU0laRSkgewo+ID4gKyAgICAgICAgICAgICAgICAgICAgIC8qCj4g
PiArICAgICAgICAgICAgICAgICAgICAgICogU3ludGhldGljIGV2ZW50cyBtYXkgZmlyZSBpbiBh
bnkgY29udGV4dCwgaW5jbHVkaW5nCj4gPiArICAgICAgICAgICAgICAgICAgICAgICoga2VybmVs
IHRocmVhZHMsIHdoaWNoIGhhdmUgbm8gdXNlciBtZW1vcnkgdG8gcmVhZC4KPiA+ICsgICAgICAg
ICAgICAgICAgICAgICAgKi8KPiA+ICsgICAgICAgICAgICAgICAgICAgICBpZiAodW5saWtlbHko
IWN1cnJlbnQtPm1tKSkKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJldCA9IC1F
RkFVTFQ7Cj4gPiArICAgICAgICAgICAgICAgICAgICAgZWxzZQo+ID4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgcmV0ID0gc3RybmNweV9mcm9tX3VzZXJfbm9mYXVsdChzdHJfZmllbGQs
Cj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKGNvbnN0
IHZvaWQgX191c2VyICopc3RyX3ZhbCwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBTVFJfVkFSX0xFTl9NQVgpOwo+ID4gKyAgICAgICAgICAgICB9IGVs
c2UKPiA+ICAjZW5kaWYKPgo+IEluc3RlYWQgb2YgYWRkaW5nIGFsbCB0aGVzZSBjcmF6eSBjaGVj
a3MsIGFuZCB0aGVuIHdlIG5lZWQgdG8gcGxheQo+IHdoYWNrLWEtbW9sZSB3aGVuIHdlIGFkZCBh
IG5ldyBvbmUgdGhhdCB0cmlnZ2VycyB0aGUgd2FybmluZywgY2FuJ3QgeW91IGFkZAo+IGEgaGVs
cGVyIGZ1bmN0aW9uIGZvciB0aGlzPwo+Cj4gICAgICAgICBzdHJuY3B5X2Zyb21fdXNlcl90cmFj
ZV9ub2ZhdWx0KCk/Cj4KPiBXaGVyZSBpdCBjYW4gYmUgdXNlZCBieSBwbGFjZXMgdGhhdCBkbyBu
b3QgY2FyZSBpZiB0aGVyZSdzIGFuIGN1cnJlbnQtPm1tIG9yIG5vdC4KPgo+IElmIHlvdSBhcmUg
cmVhZGluZyB1c2VyIHNwYWNlIGZvciB0cmFjaW5nIHB1cnBvc2VzLCBpdCBtYXkgYmUgZG9uZSBm
cm9tIGEKPiBrZXJuZWwgdGhyZWFkIHRvbywgYW5kIHRoYXQncyBub3QgYSBidWcuIEl0IHNob3Vs
ZCBzaW1wbHkgcmV0dXJuIC1FRkFVTFQuCgpIaSBTdGV2ZSwKClRoYW5rcyBmb3IgdGhlIGZlZWRi
YWNrISBZZXMgYWRkaW5nIHN0cm5jcHlfZnJvbV91c2VyX3RyYWNlX25vZmF1bHQoKQp3b3VsZCBi
ZSBtdWNoIGJldHRlciwgYnV0IEkgdGhpbmsgSSdtIGdvaW5nIHRvIGRyb3AgdGhpcyBwYXRjaCBh
bnl3YXkKZ2l2ZW4gdGhlIGZlZWRiYWNrIG9uIGdvdCBvbiBwYXRjaCA2WzFdLgoKWzFdIGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2t2bS9hNjExYTFhNS1lMjBmLTRmZjEtYWViMS01MjBhMzA3ZTZk
MzBAYXBwLmZhc3RtYWlsLmNvbS8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcmlzY3YK
