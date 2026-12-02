Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6157B606A332
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aoa77Yh4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z5GkCNwf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Owsk1xgqorWnvcR6YHm8DB4zLBLjUL08QlF2anVGyIc=; b=Aoa77Yh4miNteNtXXgs9DigcNH
	WrYkR2HTQxhuzmNR3p4L0c7diEQIZal2GuaNw0FerFKAVvlzxXqBAws8GpwHOOeqcEubxKEQb6OXa
	DfVrJDPQcrIy8G9VmR3KbUeZrCmwf4XQHHVJU2i5LA9omNUu5QQ6LYDwI/XqMP5IyKclXBQeUcaf4
	RlCD+YkIhlQzGjP/cNLPb9qGuJP76WcD1NLn1uYxAH6fwzS/snI3GLSFanGTfKdC/Rul6NFei/+Nb
	UzSgyvcjGojV5FDxeXIcGUzmHWjBbgjWv/A11lJmB5+GPJsVWg61c9QEa3qw8MZygAGTXHUB915+H
	8P3j0rlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqv-0000000CVZE-1zo0;
	Wed, 02 Dec 2026 18:14:49 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqs-0000000CVX9-3c83
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 18:14:48 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2283468566b.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=ZHbQaN9oPAyVOkWSJZ0FKZbXZgB82LW6wSbBzAYWa81j2apwiISVUpKd0No50QL555
         atxwBIC4cLw7Rm+vUO5KWg4K4nfKrlImFYFYMaKKTKibgVwo8wUw6qmB1MnfF8iXZJVE
         ieySXY5vyEe8AhbbOLr64QCuifnbyPGG9LaQhXOo2H4+Ba9siwI1wD853PjEZ4fXy0k+
         4DgAXqvZiSWm7fNUKKff9ZmPsvMz41mIA6BTLmJ5M27j1eCRplTSMsXzcdR+/pNyMYNK
         oe+HxLGcWGD6GBvMf7xP7LP7Tz4oztiQ03Cko9lPhSnoqLgrNH8oUmkRp4SsUsEVugu/
         aYEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=8GTYHq5EFAb9Rxqnhz/0fU0uX3eTBreie5EyZvZ0wFQ=;
        b=kwBHEGPKXyZbu5WKFkX4aIyE5C2DRqMIjbbsSTueAjdMTmb9sTU1mNBQ0yqP4y9eCI
         IYT81gnyCjuMrYHOwWFUajLT6vzZ0cba11/ui1lgcooZQ1CuUbcgcBm1mFtEdsfpTZWh
         1+4/wkjhG4/HoB5BVtg+Us/2aLqQlM0Ra6R6nMIoXNwbO5IDHSo6cgrdVJEXbqh9EeJQ
         JN6+50X/Cu3s0QT7tda9ZXVRx7t4jI7VUpq1nZDj3VVmthjy54ZzIAPWluPC9k0tpklr
         buiBdQqjdu8XO7hliGZ1nzObvnAGMcWuCdm+kTmBElGthnxe8oXN/m8WXSc/vBDd46yd
         e/QQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=Z5GkCNwfX9RIXUL7PXchpSibpDVn9ouW60DzNneyOKRl73nDjLcRkWmqdbA+RPU664
         +1h5+rOTtTraxHI71acjlhNy0S5lm+b7RsNfJGjn6BejumykmPgoeCzWmwv1Q2fDyCFC
         7Sr1WoZwY1qkSjVFtQGwCrSyDJho5/DYVOCaZUPtqkT895hY1V0MXnGH9nbuA5vH26C3
         JmKpt3siGa3vT7JTg2teH5iz3YWF9zFeR2+rmVccM7Em8VCBsvj4aR6WGfraXtvII0t6
         a4PqYB5IxYjM3dpy3QnPT4F83HazOfXQ0C5dsniUKKC+L/ZIqvbpoPl17/LybB0mXMSf
         Norg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=2kzkpItf6LAlQgVsD7vEz9KtDoDijxn4zHTNVH5loi42AmaJkLSJeKVPqnQpJlGexp
         qymsI5SOXNIh4+iQXF7jq3h2KWUGMGWLzUN7rEwYL+UZxdq1XO8C3LFhJAsw17/ALFf4
         VorCMMHdekfUXLSxDuj86g5xgzoyqBXrjruPmXT8xJ22K79mgJ5QtjzgyRsY3qx7No+M
         XRGjyqaaKaNqXKDDq+Dmvi21VaD4xe456874cIDtCxNol8LYdTLY56TzANjqfLg1CLXS
         XgE792qAfSM5oE0Dhxl1EDCun+UwgvSLpvSTMay+sY+xK8AQX0UkayzIIz+n9vI+wQ48
         mw5Q==
X-Forwarded-Encrypted: i=1; AL+hErHhvj5JB7eUA1Z7jjiFxJOEBj2N47ewmlkmAl9NstcTrtJrJpMMMIw60/PIRg6aj1a42Ohc4rbkGWDbnQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8kDAdAKIBq3wwc6fLRoTWZT3wifB2/1AapVR1gP/jHs3H+jq6e
	VgvrYRbSQ0MaEaMggqKSQqkJxeNNR66sfLlm+Njn8rRR4DZbqJBeWByyBZyDrJ1pzeIMBrcdd+v
	UBx8EL2/IJfsEAxS5b6ZI3b7Mhz06lydx8ZLSQsxY
X-Gm-Gg: AZFdTZc5Nz3tBYVtjkizM+GWySIVUmobSREgMH75iILotPwKKlRVSAa1BYKzf5oDa3v
	204Zuv2PIwSFq+4plBQEMe/FFtCpFiO+n3pwidjG6gtoj3A/abuTmVJAG9amYPEta3zYwMYHSSf
	Ul9ssVPKTkvitFvaXV8xWkq5ZcFWvSAcew8AGQXDOL1fBOsBvkc2Kqxzekdhdaox3TeEz67BZbq
	Y3Tr8rxiBzFI/kLotwPcLJXcC/fZn/T3N0s/kBAxwZFQqOyyZQHbTOF/TOMm0VD05OQ+Ze3ZugL
	S+7Ij5MqWHs4tObilOXGh7R7dIdKJM5aOAxU+G4KFotXapy/cmfbpFvl5J6IT7VAErKFcVNI+G+
	JxOQ7tCjNNRPuNIt6LXwKIqRpi4Zd+aH/ea88ZZUWq0mebxDfnNl+EP7UQXlgaM0uN7asA8vaWx
	ZFR/DmT7VqhYWyzUerXt/mJ5AWq87fV4v9OfE4zlqjJyTEI3vWvl8Wz7zTXb1UuyO7s0xTQVx2N
	HQIVqQ5
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
X-CRM114-CacheID: sfid-20261202_101446_944460_7B4552B4 
X-CRM114-Status: GOOD (  30.07  )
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

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMjoyOeKAr1BNIERhdmlkIExhaWdodAo8ZGF2aWQubGFp
Z2h0LmxpbnV4QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBPbiBXZWQsIDIgRGVjIDIwMjYgMDg6MzI6
NTkgLTA1MDAKPiBTdGV2ZW4gUm9zdGVkdCA8cm9zdGVkdEBnb29kbWlzLm9yZz4gd3JvdGU6Cj4K
PiA+IE9uIFdlZCwgIDIgRGVjIDIwMjYgMDI6Mzk6MTQgKzAwMDAKPiA+IEphbWVzIEhvdWdodG9u
IDxqdGhvdWdodG9uQGdvb2dsZS5jb20+IHdyb3RlOgo+ID4KPiA+ID4gICNpZmRlZiBDT05GSUdf
QVJDSF9IQVNfTk9OX09WRVJMQVBQSU5HX0FERFJFU1NfU1BBQ0UKPiA+ID4gLSAgICAgICAgICAg
aWYgKCh1bnNpZ25lZCBsb25nKXN0cl92YWwgPCBUQVNLX1NJWkUpCj4gPiA+IC0gICAgICAgICAg
ICAgICAgICAgcmV0ID0gc3RybmNweV9mcm9tX3VzZXJfbm9mYXVsdChzdHJfZmllbGQsIChjb25z
dCB2b2lkIF9fdXNlciAqKXN0cl92YWwsIFNUUl9WQVJfTEVOX01BWCk7Cj4gPiA+IC0gICAgICAg
ICAgIGVsc2UKPiA+ID4gKyAgICAgICAgICAgaWYgKCh1bnNpZ25lZCBsb25nKXN0cl92YWwgPCBU
QVNLX1NJWkUpIHsKPiA+ID4gKyAgICAgICAgICAgICAgICAgICAvKgo+ID4gPiArICAgICAgICAg
ICAgICAgICAgICAqIFN5bnRoZXRpYyBldmVudHMgbWF5IGZpcmUgaW4gYW55IGNvbnRleHQsIGlu
Y2x1ZGluZwo+ID4gPiArICAgICAgICAgICAgICAgICAgICAqIGtlcm5lbCB0aHJlYWRzLCB3aGlj
aCBoYXZlIG5vIHVzZXIgbWVtb3J5IHRvIHJlYWQuCj4gPiA+ICsgICAgICAgICAgICAgICAgICAg
ICovCj4gPiA+ICsgICAgICAgICAgICAgICAgICAgaWYgKHVubGlrZWx5KCFjdXJyZW50LT5tbSkp
Cj4gPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICByZXQgPSAtRUZBVUxUOwo+ID4gPiAr
ICAgICAgICAgICAgICAgICAgIGVsc2UKPiA+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
IHJldCA9IHN0cm5jcHlfZnJvbV91c2VyX25vZmF1bHQoc3RyX2ZpZWxkLAo+ID4gPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIChjb25zdCB2b2lkIF9fdXNlciAq
KXN0cl92YWwsCj4gPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgU1RSX1ZBUl9MRU5fTUFYKTsKPiA+ID4gKyAgICAgICAgICAgfSBlbHNlCj4gPiA+ICAjZW5k
aWYKPiA+Cj4gPiBJbnN0ZWFkIG9mIGFkZGluZyBhbGwgdGhlc2UgY3JhenkgY2hlY2tzLCBhbmQg
dGhlbiB3ZSBuZWVkIHRvIHBsYXkKPiA+IHdoYWNrLWEtbW9sZSB3aGVuIHdlIGFkZCBhIG5ldyBv
bmUgdGhhdCB0cmlnZ2VycyB0aGUgd2FybmluZywgY2FuJ3QgeW91IGFkZAo+ID4gYSBoZWxwZXIg
ZnVuY3Rpb24gZm9yIHRoaXM/Cj4gPgo+ID4gICAgICAgc3RybmNweV9mcm9tX3VzZXJfdHJhY2Vf
bm9mYXVsdCgpPwo+ID4KPiA+IFdoZXJlIGl0IGNhbiBiZSB1c2VkIGJ5IHBsYWNlcyB0aGF0IGRv
IG5vdCBjYXJlIGlmIHRoZXJlJ3MgYW4gY3VycmVudC0+bW0gb3Igbm90Lgo+ID4KPiA+IElmIHlv
dSBhcmUgcmVhZGluZyB1c2VyIHNwYWNlIGZvciB0cmFjaW5nIHB1cnBvc2VzLCBpdCBtYXkgYmUg
ZG9uZSBmcm9tIGEKPiA+IGtlcm5lbCB0aHJlYWQgdG9vLCBhbmQgdGhhdCdzIG5vdCBhIGJ1Zy4g
SXQgc2hvdWxkIHNpbXBseSByZXR1cm4gLUVGQVVMVC4KPgo+IElzIHRoZXJlIGFueXdoZXJlIHdo
ZXJlIGl0IGlzIHZhbGlkIHRvIGNhbGwgc3RybmNweV9mcm9tX3VzZXJfbm9mYXVsdCgpCj4gd2hl
biBjdXJyZW50LT5tbSBpcyBOVUxMPwoKWWVzLCB0cmFjaW5nIGlzIG9uZSBzdWNoIGNhc2UuIEJQ
RiBpcyBhbm90aGVyLCBzZWUgdGhlIHByZXZpb3VzIHBhdGNoWzFdLgoKPiBTbyB0aGUgY2hlY2sg
Y291bGQgYmUgbW92ZWQgaW5zaWRlLgoKSXQgY2FuIGJlIG1vdmVkIGluc2lkZTsgSSdsbCBkbyB0
aGF0IGluIHYzIChzYW1lIGFzIHYxKS4gSW4gdGhpcyBjYXNlLAppdCB3aWxsIHJlamVjdCB0aGUg
dWFjY2VzcywgYnV0IGl0ICp3b24ndCogV0FSTl9PTl9PTkNFKCkgZ2l2ZW4gdGhlCmxlZ2l0aW1h
dGUgY2FsbGVycy4KCj4gVW5saWtlIGFjY2Vzc19vaygpIChhbmQgZnJpZW5kcykgdGhpcyBpcyBh
IHNsb3cgZnVuY3Rpb24gYW5kIG5vIG9uZSB3aWxsCj4gbm90aWNlIHRoZSBleHRyYSBjaGVjay4K
CkluZGVlZC4KCj4gVGhpbmtzIG1vcmUuLi4KPgo+IEknZCBhbHNvIGhhdmUgdGhvdWdodCB0aGF0
IGtlcm5lbCB0aHJlYWRzIHdvbid0IGhhdmUgYW55dGhpbmcgbWFwcGVkIGZvcgo+IHVzZXIgYWRk
cmVzc2VzLCBzbyB0aGUgYWNjZXNzIHdpbGwgZmF1bHQsIHRoZSBmYXVsdCBoYW5kbGVyIHdpbGwg
c2VlIHRoZQo+IGZsYWcgdGhhdCAnbm9mYXVsdCcgc2V0cyAob3IgaXRzZWxmIGNoZWNrIGN1cnJl
bnQtPm1tKSBhbmQgcmV0dXJuIC1FRkFVTFQKPiBpbnN0ZWFkIG9mIHRyeWluZyB0byBmYXVsdC1p
biB0aGUgbWlzc2luZyBwYWdlLgo+IFNvIHRoZSBleHRyYSBjaGVjayBvbmx5IGFmZmVjdHMgdGhy
ZWFkcyB0aGF0IGhhdmUgbWFwcGVkIHVzZXIgYWRkcmVzc2VzIGJ1dAo+IGRvbid0IGhhdmUgY3Vy
cmVudC0+bW0uCgpXaXRoIGxhenkgVExCLCBrZXJuZWwgdGhyZWFkcyAqZG8qIGhhdmUgdmFsaWQg
dXNlciBwYWdlIHRhYmxlcy4gVGhlCnVzZXIgcGFnZSB0YWJsZXMgdGhhdCBhcmUgcHJlc2VudCBh
cmUgdGhvc2Ugb2YgdGhlIGxhc3QgcHJvY2VzcyB0aGF0CnJhbiBvbiB0aGUgY29yZS4gV2UgY2Fu
J3QgcmVhbGx5IGdldCByaWQgb2YgbGF6eSBUTEIgKGV2YWx1YXRlZApzb21ld2hhdCBpbiB0aGUg
Y292ZXIgbGV0dGVyWzJdKSwgc28gd2UgaGF2ZSB0byBkZWFsIHdpdGggdGhlIGZhY3QKdGhhdCB0
aGVzZSBhY2Nlc3NlcyBhcmUgbm90IGd1YXJhbnRlZWQgdG8gZmF1bHQuCgpbMV0gaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcva3ZtLzIwMjYxMjAyMDIzOTIwLjU5NTIwNy03LWp0aG91Z2h0b25AZ29v
Z2xlLmNvbS8KWzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LW1tLzIwMjYxMjAyMDIz
OTIwLjU5NTIwNy0xLWp0aG91Z2h0b25AZ29vZ2xlLmNvbS8KUGxlYXNlIHNlZSB0aGUgIkZvciBj
b21wYXJpc29uLCBJIGFsc28gbWVhc3VyZWQgbWFraW5nIHRoZSB4ODYgbGF6eQpUTEIgbW9kZSBl
YWdlciIgYml0CgpUaGFua3MgZm9yIGFsbCB5b3VyIGZlZWRiYWNrLCBEYXZpZCEKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
