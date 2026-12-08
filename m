Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5A8606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 17:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmVDZFMS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W4L/45ez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HxQItW1VwkmHn1204PfNjoW+h3M81lXVzwMvWqPgCeM=; b=DmVDZFMSENXFL8muzF3OglNRKh
	bi2Puh1xEqkNkDpom/uTUGn8XSIxvBmURN9PCyOWgpKrarjLFiDDvzi6PiXa3Tqa0r2wP8/nFp8E0
	BXwezaB6dqDT3yBZc1v91S6jfMdITnX0p5ERLR4oJjfG5S1gpBeBEffxzZOcqnZlt7pPt1IoOkPNL
	mwcpb/yPKMazBqcJFvSyVfwB8nv4CwaRZeF5pACyBfJEMSpFshdpeNynauzlgW+DwgZgcKCxJgNOV
	OK7QDLqs5JZsnwIstZ5AeK4JkaucJ3EGlCjG6JcLqzX6iEP1AactZNnCwMkqdV7QgkGKnL1JGyIgM
	y8T6DQSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz08-00000009omY-114y;
	Tue, 08 Dec 2026 17:29:16 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz05-00000009olF-2wv1
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 17:29:15 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb61185057so27742465e9.1
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 09:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750951; cv=none;
        d=google.com; s=arc-20260327;
        b=jiMNy4tjsq3Aw3MV8cW/H+diwM35D0HYC8XzMEGav8vzr730rZha4quJ2uz7CKaGwe
         Mt0Bf0h1uBuHWkRvj3iqBH+taMjUCCQXOISPzLqPuyRORz3Oinwou/yOrMJmzq+7Cjbz
         mtJ5VSS4Zqbid3vgkIHYRgdbTnmscDtkNryqshpLUAdSR9PCcMTxzhfxL4xPXwOxDkZT
         YkNLzco9G3/ecnCsGk0f5Lioxmz5qTvckPKtYnuK4p4oBL1pK6HUekHW6RvdNl06hsys
         p0kp3UyPZd26duXNC6PDanYAwKlfEjj+zquPnvMSZlGrfI6hfmp7mQ7B5ScJy4X6MgKN
         uyfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        fh=5pi+KHaDKwii4mWRVSFN5/aSANXEtYxsvHbRg0rJH84=;
        b=Da+XghAqGuEO1Xgn/VbzTPMfXusJA+qNusbblS5WjmxqAOp0C72ySflBqT+b8CwtcS
         HX+MQVTnmoNwBRCzre+UJFYiTTY+FW/i5gmttnpAsC8ozPAEmbEz1IvH6PwoR6Y2nr4M
         eUxjY0mxro/7tbNNLvm/1T/KEVQnuxl+IPVpFvsr3m50o62d3PA+rbQvcdGctdaqJbpg
         bkW0IrGWpFiJYhNWdiilcWE/q1eene4fCR9+XIPk4FZFTM/8yGnYa/RnUYyRz7uDcxPp
         jfATQggae75uN9kzX6rmwd3mOun9LWO2DdMebrtoxUFQ7EIb8PFuhQoaecrcgXxtskvJ
         IBrQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750951; x=1797355751; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        b=W4L/45ezQbDE/tHH0zMIB/aNpD1dm1gb3smUEGsa+pPIcK567hDRjmWcQaGI/Fu4TN
         WJzuNSoKHrhA7a3Ke4KFV3TnTF7zK0YibtitD1rPGqs5pVQrrfdZcubKP5Uzmgq9a0qm
         aBgZ9vvYqlgNMjDF4sCwahDZU+/ZwloaUOw/ZkxnzVYpGzirY6tkeEKZ4RsXOpAdXmwo
         XFNpov0D+i/IHX4OKRTtwR1AbGtVHHapfCRig3fcze6lgBBq7VnZHAd+IrO1zTBSMH0J
         jN1mnDWQTEeP7WEds6GyeyaOzErW1hwpm2vah8ax2Xwp8RCr6pdcg7wtVNWl+jCtBsZ/
         v1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750951; x=1797355751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        b=yqTwwa7Lj9LSD/z6ArQSQt39RhaxiwQTk87KO3YtUQ9RjxVUCUlWwxoKInQ7YPem00
         y2Xoi+nblCKf70wnA9RcVTe6UC7spcHZDsO3KROChygKI7UMBi0nWEiuX5YLF3519a/R
         ftQVNhU64FxAANxh5hNejscJ6wjPFzRjf+7UbLQQTpDo2rPp2CYVgFipWSljZCN3Hq9t
         UWFv8U8hhsGgMrRisbkTdI6GjW+xCdFyDlTtvddwKS9YFlKQkft1JAmwIS+DEIpwXKc3
         lMoiFFoOtfxRmxUamp55Zf4j28rnSDGRIQMEdSVo8LLoPuJbgGMyl52cCxdva+DlF5f/
         URJQ==
X-Forwarded-Encrypted: i=1; AL+hErHzBzPEH+t83hH+y3zNoW+aHxLM2JDomI994ypF0MTS1bLUntZ0DmO1O4bpHDEjTTeNLxqxwO6NoYUA/Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z+hw/KMdw7PbQG0GVwNicAhKBrrC/LpfmUQX5DY5qngWQH9kZXG
	skk4KXepGDrI/yPmAtYmEIfKQWxfbK9Kx7Vr43gs+qcVk7t0lKPtZYXxn/f/i0rE3kmgEZMYpm4
	hJ5/H2Ktr6A4ibTdhNhNLsTFjsiGZKKjed5MF15OF
X-Gm-Gg: AZFdTZfjRA4KsQYqBCVZTptHwQy/sk5FN0xvGqXWZ2xcmWYf1wG7K7cjR/BAn+4Fipg
	1cNAT4zO0xU/h3DJI+LM5+WESHUBwO8evpomWalReWL50I2Ubc+drfJ1GOtO6cBjNOjEcK9V5ta
	MEm2HmVU25Y+yvbuhoC/p5J6PLXzMqSzi6gPUHLFNvAAxzrl6V9yoNw29ipb7VJUBgNDOAj/mWS
	NuXNfSyEAKjUuYPVxmN5ZCWW653GEWLPzBkc6f3CeyjZce7XLdLcl7+/0cA2ywZzoeDCgb/kCte
	yw6GIWwSVj9ovmuvD8vC9mblJhV8uISSso5LK8tyxrfnWbWVeZVxuWMNXDr1jLS9NTbEdV5ieuA
	T4uofO8/r39G/JJvi/gbDIKEwDI0lGB0Qk9wS+V8nUYOOHFyrwBpwdm0w/WVAIvH5Zhec4Jke79
	VhlmjIq2X892Oh/gY9CbRxcCFH7ttmT3gMQGAfdGE9/EpDxa3aAzEsacIEXTqrCLxB63BqfzgEI
	LLVdIjZcdSp17lmSOm04h20r5ayEj8=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bc0ed3d200mr111185e9.22.1796750950412; Tue, 08 Dec 2026
 09:29:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com> <axfPeEoRWCmwMRpN@gremlin>
In-Reply-To: <axfPeEoRWCmwMRpN@gremlin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:28:59 -0800
X-Gm-Features: Aa3M54qySu48ZnN6hYKKIrs8JogmOiKRpvSh8xyVrKBmnV71RVNY91YGRjHgMD8
Message-ID: <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_092914_207721_8BA1F4D7 
X-CRM114-Status: GOOD (  15.31  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAxOjQy4oCvQU0gTG9yZW56byBTdG9ha2VzIChBUk0pIDxs
anNAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBNb24sIERlYyAwNywgMjAyNiBhdCAwMTo0Mjox
OFBNIC0wODAwLCBOaWNrIERlc2F1bG5pZXJzIHdyb3RlOgo+ID4gT24gTW9uLCBEZWMgNywgMjAy
NiBhdCAxMjoxNOKAr1BNIExvcmVuem8gU3RvYWtlcyAoQVJNKSA8bGpzQGtlcm5lbC5vcmc+IHdy
b3RlOgo+ID4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC9tbS5oIGIvaW5jbHVkZS9saW51
eC9tbS5oCj4gPiA+IGluZGV4IDM4MjZlNTFiMWJjNS4uZDBiMzA0ZTY5YmMzIDEwMDY0NAo+ID4g
PiAtLS0gYS9pbmNsdWRlL2xpbnV4L21tLmgKPiA+ID4gKysrIGIvaW5jbHVkZS9saW51eC9tbS5o
Cj4gPiA+IEBAIC0zOSw2ICszOSw3IEBACj4gPiA+ICAjaW5jbHVkZSA8bGludXgvaW9tbXUtZGVi
dWctcGFnZWFsbG9jLmg+Cj4gPiA+ICAjaW5jbHVkZSA8bGludXgva2NzYW4tY2hlY2tzLmg+Cj4g
PiA+ICAjaW5jbHVkZSA8bGludXgvdm1lbW1hcC1vcHRpbWl6YXRpb24uaD4KPiA+ID4gKyNpbmNs
dWRlIDxsaW51eC91bnJvbGwuaD4KPiA+ID4KPiA+ID4gIHN0cnVjdCBtZW1wb2xpY3k7Cj4gPiA+
ICBzdHJ1Y3QgYW5vbl92bWE7Cj4gPiA+IEBAIC0xMDM0LDcgKzEwMzUsOCBAQCBzdGF0aWMgX19h
bHdheXNfaW5saW5lIHZvaWQgdm1hX2ZsYWdzX3NldF9mbGFnKHZtYV9mbGFnc190ICpmbGFncywK
PiA+ID4gIHsKPiA+ID4gICAgICAgICB1bnNpZ25lZCBsb25nICpiaXRtYXAgPSBmbGFncy0+X192
bWFfZmxhZ3M7Cj4gPiA+Cj4gPiA+IC0gICAgICAgX19zZXRfYml0KChfX2ZvcmNlIGludCliaXQs
IGJpdG1hcCk7Cj4gPiA+ICsgICAgICAgLyogeDg2IGFyY2hfX19zZXRfYml0KCkgaXMgaW5saW5l
IGFzbSwgcHJldmVudGluZyBjb25zdGFudC1mb2xkaW5nLiAqLwo+ID4KPiA+IF4gaXQncyBwZXJo
YXBzIHdvcnRoIGZpeGluZyB0aGF0LiBXZSd2ZSBoYWQgaXNzdWVzIGluIHRoZSBwYXN0IHdoZXJl
Cj4gPiBrZXJuZWwgZGV2cyB0aG91Z2h0ICJJIG5lZWQgdG8gZ28gZmFzdCwgaW5saW5lIGFzbSBp
cyB0aGUgcmlnaHQgdG9vbCEiCj4gPiB0aGVuIHBlc3NpbWl6ZWQgY29uc3RhbnQgZm9sZGluZyBh
dCBjb21waWxlIHRpbWUgKExPTCkuICBXZSd2ZSBoYWQKPiA+IGZpeGVzIGZvciB0aGF0IGluIHRo
ZSBwYXN0ICh0aGV5IHVzdWFsbHkgaW52b2x2ZSBfX2J1aWx0aW5fY29uc3RhbnRfcC4KPiA+IFNv
bWV0aGluZyBsaWtlCj4gPgo+ID4gdm9pZCBmb28gKGludCBiYXIpOgo+ID4gICBpZiBfX2J1aWx0
aW5fY29uc3RhbnRfcChiYXIpOgo+ID4gICAgIC8vIHN0cmFpZ2h0Zm9yd2FyZCBjIGNvZGUKPiA+
ICAgZWxzZToKPiA+ICAgICAvLyBpbmxpbmUgYXNtCj4KPiBUaGlzIGRvZXMgZml4IHRoYXQsIGFu
ZCBJIGRvbid0IHRoaW5rIGl0J3MgcmVhbGx5IHdvcnRoIGFkZGluZyBhZGRpdGlvbmFsCj4gY29t
cGxleGl0eSBoZXJlIGp1c3QgdG8gb3B0aW1pc2UgYW4gdW51c3VhbCBydW50aW1lIGVkZ2UgY2Fz
ZS4KCkknbSB0YWxraW5nIGFib3V0IHg4NiBhcmNoX19fc2V0X2JpdCgpLiAgSWYgdGhlcmUgYSBm
dXJ0aGVyIGNhbGxlcnMgb2YKdGhhdCwgbGlrZWx5IHRoZWlyIGNvbnN0YW50IGZvbGRpbmcgaXMg
Z2V0dGluZyBwZXNzaW1pemVkLgoKPgo+IFdoYXQgd2UgYWN0dWFsbHkgY2FyZSBhYm91dCBpcyBj
b25zdGFudC1mb2xkaW5nLCBhbmQgdXNpbmcgZ2VuZXJpY19fc2V0X2JpdCgpCj4gcmVzb2x2ZXMg
dGhlIGlzc3VlLgo+Cj4gLS0KPiBDaGVlcnMsIExvcmVuem8KCgoKLS0gClRoYW5rcywKfk5pY2sg
RGVzYXVsbmllcnMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
