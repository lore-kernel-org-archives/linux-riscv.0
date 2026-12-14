Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71525606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jp3uKjJ0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Lna7Zoh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cBHDxupkf/LqTWBBtnvraQD44Ij0tqPTzykZBcDE+u4=; b=Jp3uKjJ0zefg0JNuVgnSTR/+xE
	m+iJ70YqCu1bpsq/Ro0Ad+q0el/Sq/UhyU1/2M/oPfHI8pOdOha5XCWhmpGXDgijyk/eOeTH+JhqF
	ahS+K2McOF1BbWXVneBSJP7jaJ8NglRtKyDPWyAbUDWiofVyDiP4JexmuJhDExoZ8F1CsVl8y1Kyu
	gBh73i+slUkUGcfx7qvNpYz4qGCk8NQQ6Fy6NroLVSUcTpBCk69NwC5JSV3HmAtdXezsKSeZarj+r
	/lzBLUc2SB7iaRtAhKiJVfLMolNMrdVs0iJCoCXWPXhcRL6dZU5QNqg2bBBpzTBon+q1QrwFEyBaS
	Byym4Hvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFAV-000000097ZF-2Ig3;
	Mon, 14 Dec 2026 23:09:19 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFAS-000000097YN-4ALv
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:09:18 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5588e01920so101984166b.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797289754; x=1797894554; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=Lna7Zoh23nmgdD0PhljSQjs2mhL3qWLx47QfjMYn90lzFVzoDkUtNBust+VMcIVSUn
         jfKaNw1wXcrecY/EdhV0kpLoCFcybqNThzkmtRbQJL4Am6OgLFRZK+3UOLtnzKOrqlCl
         5KWIu3cOG5ucKKtVu1YPKT4sGISpn2CBY+jEI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289754; x=1797894554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=lGjADTY5noFkjxWk9M14LsJa8fDmmjoIpXyyi/oTcAHFVMCOaW6C7j+/UdRyskXjIm
         YT6m31akY5DiOqdfG6Tad24Juun45NphjVujVJRZ4kkj+pqQO/geJ3ueAtpXNcLJusro
         EiJm84xb8L7N5EGE1ssi33JYJSCyXOwXLI5JIHfU3gj4bzgn0d2+eyaR9fGEZqnNVAfI
         0TOuifMrv9cYutqRKyLbTpMUgzV+Qv5aUzgg2+/gUML9UmA1hAy/T1cApXu5Q0GFJO/x
         Ql6G48weMN5UGxuVPX+qtLBGYX+5u2R+0laGgT/r+AmOWblw/EjeSOt63oHgX3MWhdh4
         b9EQ==
X-Forwarded-Encrypted: i=1; AL+hErE3+1WKyz5KDKS8zaoiT2P3W35lAngGnXeNQGVizsCrR/1qiEtaeyFiSWk7MzCz7tgjICIWOxEN4EnA7A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFS0XDm/W2PTJpkmq7L6aP+f1BguWyEvKnPSb0/qYPza3tepzDA
	eGUyGmQRHlQ+ym53tR6qqhlthTMgrR9h+Qi+al3rvQgrkpUEy1UJEw8Suc+x22Z2tNrQ5uXH15c
	hnf70Gm0=
X-Gm-Gg: AZFdTZdL1BA9t/AmasquhVhUIAI0+a9vmoFriQ9v88ST2ag+pU2HXSZGjGjoFLAaXeN
	oHzAMLtCYnaLsH4CMYK9vTE4R2YrhFPGndgYRAkyaSAghedoeJJT4ANf0p6RcZb6pVeuPKYT4Xy
	QUjKsEsdxa7X4H+qmJRS08pwsbU1Nvpj8XDSrIHRrKVm7MgFgd4ovvZBlD6V/K99hJ59sYgh1ig
	BvkiIptziVkCRzo1myezL61ZLqaCe92t08A7tpAl+KfS2esqE2hGHiPnm79KVzVvo2w2s2Gjfky
	jpyDcdbdMI2HULteOf9swjDygKoOD6zh2Og/178wCTSZSRy9q7LKrjzJgC8eZgrRY6W27FNYfoE
	S2TfwrH9+jwq1KmBjSS0gLdhJiex20wNagDhmp5E96OiHTzgDmB3eZur9EugCzNnQ9iWO9tvy5K
	5OqUsGWQRtmDiNjUfdti65xIUL4iOq9hAMsA8EfsHwJPz7pP0vT5Oq2pmX2Bd9Q82tQlQloW6gv
	tNTYwdjEZzrJbwLdDyrx4CK11VU6hox7BpV0kAOz0XwTwMDtsvPPCF0LRPLOqjoi5fO6NnmLarg
	TUycUCI6rkT25AdW/i8CJ6NWb8bhUVkNx0wGE+cylggrEgsv862SEBly+dKHYjhxespeFH/rPcM
	5Jeo=
X-Received: by 2002:a17:907:e0cd:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c564b36dd04mr27977166b.17.1797289754403;
        Mon, 14 Dec 2026 15:09:14 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565104b417sm4381266b.20.2026.12.14.15.09.13
        for <linux-riscv@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:09:13 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso79223a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:09:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8y0TyIIMUSfmA7tnTwf1KZa46q15PESAUM9NFyLLsyo5GfCYkwrq3hYuL8W2E1wBp/DdNJ2bW8KzIow==@lists.infradead.org
X-Received: by 2002:a05:6402:c742:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6c7c5fdb4c5mr292523a12.5.1797289753457; Mon, 14 Dec 2026
 15:09:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
In-Reply-To: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:08:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Gm-Features: Aa3M54rrlXzloHepkaK1TiTCyOO6FWyUhzuCTx_wc7LfB3WdzqoVKydby9lXH1k
Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150917_482411_87A252A1 
X-CRM114-Status: GOOD (  22.58  )
X-Spam-Score: -2.0 (--)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAxNCBEZWMgMjAyNiBhdCAxNDo0NSwgQ2hyaXN0aWFuIEJyYXVuZXIgPGJyYXVuZXJA
a2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBHcmVhdCwgaWYgeW91J3JlIGRvaW5nIHRoaXMgSSdtIGFs
bCBoZXJlIGZvciBpdC4KClNvIHRoZSBmaXJzdCBwcm90b3R5cGUgd2FzIGEgZmFpcmx5IHNpbXBs
ZSBweXRob24gc2NyaXB0IHRoYXQgc2NhbnMKdGhlIHdob2xlIGtlcm5lbCBmcm9tIHRoZSBnaXQg
dHJlZSAtIHNvIHlvdSBjYW4gc2NhbiBkaWZmZXJlbnQKdmVyc2lvbnMgd2l0aG91dCBjaGVja2lu
ZyB0aGluZ3Mgb3V0IC0gYW5kIGNhY2hlcyB0aGluZ3MgYnkgZ2l0IGJsb2IKSUQgc28gdGhhdCBp
dCBkb2Vzbid0IGhhdmUgdG8gcmUtZG8gYWxsIHRoZSB3b3JrIGV2ZXJ5IHRpbWUuCgpJdCB0YWtl
cyB1bmRlciBhIG1pbnV0ZSB0byBzY2FuIHRoZSB3aG9sZSB0cmVlIChvaywgbXkgZ2l0IHRyZWUg
aXMKYWx3YXlzIGluIG1lbW9yeSwgc28gbm8gSU8pIHRvIGdlbmVyYXRlIHRoZSBjc2NvcGUtbGlr
ZSBsaXN0IG9mIGNhbGxzLAphbmQgdGhlbiBhIGZldyBtaW51dGVzIHRvIGFuYWx5emUgaXQuIFBh
cnQgb2YgdGhhdCBpcyBzY2FubmluZyBjYW4gYmUKZG9uZSBpbiBwYXJhbGxlbCwgdGhlIGFuYWx5
c2lzIGlzIHNpbmdsZS10aHJlYWRlZC4KCkl0IHRvb2sgeW91ciBrbm93biBidWdzIHRoYXQgeW91
IGhhZCBtZW50aW9uZWQsIGFuZCB2ZXJpZmllZCB0aGF0IHRoZQp0b29sIGZvdW5kIHRoZSBidWcg
YmVmb3JlIHRoZSBjb21taXQsIGFuZCBkaWRuJ3QgbWFyayBpdCBhZnRlcndhcmRzLgoKSXQgZm9s
bG93cyB0aGUga25vd24gb3BlcmF0aW9uIHN0cnVjdHVyZXMsIGFuZCBhbHNvIGtub3dzIGFib3V0
IHRoZQpzcGVjaWFsIHNlcV9vcGVyYXRpb25zIHJ1bGVzLgoKTGV0IG15IHRyeSB0byBtYWtlIGl0
IGEgYml0IG1vcmUgZ2VuZXJpYyAtIHJpZ2h0IG5vdyBpdCB3YXMgKm9ubHkqCmxvb2tpbmcgZm9y
IHRoYXQgbmFtZXNwYWNlX3NlbSAtPiB1c2VyIGFjY2VzcyBwYXR0ZXJuLiBBbmQgYXMgeW91CmFs
cmVhZHkgdGhvdWdodCwgaXQgZGlkbid0IGZpbmQgYW55IHJlbWFpbmluZyBvbmVzLCBhdCBsZWFz
dCB3aXRoIHRoZQpub3JtYWwgY2FsbCBzZXF1ZW5jZSBydWxlcy4KCihOb3RlOiB0aGF0IHRvb2wg
ZG9lcyBub3QgZmluZCBzdHJhbmdlciBwYXR0ZXJucyBsaWtlIHRoZSBvbmVzIHdlIGhhdmUKd2hl
cmUgd2UgZG8gdG9rZW4gcGFzdGluZyB0byBnZW5lcmF0ZSB0aGUgZnVuY3Rpb24gbmFtZXMgLSB0
aGluZ3MgdGhhdAp0cmFjaW5nIGFuZCBicGYgZXRjIGRvLCBmb3IgZXhhbXBsZSkKCkJ1dCBJIGFs
cmVhZHkgbWFkZSBpdCBmaW5kIGEgZmV3IG90aGVyIGdsb2JhbCBsb2Nrcywgbm90YWJseSBSVE5M
OgoKIC0gZ2V0c29ja29wdChJUF9NU0ZJTFRFUiAvIE1DQVNUX01TRklMVEVSKTogZG9faXBfZ2V0
c29ja29wdCgpIHRha2VzCnJ0bmxfbG9jaygpIGFuZCB0aGVuIGRvZXMgY29weV9mcm9tX3NvY2tw
dHIoKS9jb3B5X3RvX3NvY2twdHIoKSBvbiB0aGUKdXNlciBidWZmZXIuIFRoaXMgZGF0ZXMgZnJv
bSA4N2U5ZjAzMTU5NTIgKDIwMTUsIGEgZml4IGZvciBhCmxvY2stb3JkZXIgZGVhZGxvY2spLiBJ
UHY2J3MgTUNBU1RfTVNGSUxURVIgdGFrZXMgb25seSB0aGUgc29ja2V0CmxvY2suCgogLSBpb2N0
bChTSU9DR0lGQ09ORik6IGRldl9pZmNvbmYoKSDihpIgcnRubF9uZXRfbG9jaygpICh3aGljaCBp
cwpydG5sX2xvY2soKSBwbHVzIGEgcGVyLW5ldG5zIGxvY2spIOKGkiBpbmV0X2dpZmNvbmYoKSBk
b2VzIGEKY29weV90b191c2VyIHBlciBhZGRyZXNzLgoKIC0gaW9jdGwoU0lPQ0dJRkJSLCBCUkNU
TF9HRVRfQlJJREdFUyk6IGJyX2lvY3RsX3N0dWIoKSB0YWtlcwpydG5sX2xvY2soKSwgdGhlbiBj
b3BpZXMgdGhlIGFyZ3VtZW50cyBpbiBhbmQgdGhlIGluZGV4IGxpc3Qgb3V0LgpUaGVyZSdzIG5v
IGNhcGFiaWxpdHkgY2hlY2ssIGFuZCB0aGUgYnJpZGdlIG1vZHVsZSBpcyBhdXRvbG9hZGVkLgoK
IC0gV2l0aCBuc19jYXBhYmxlKENBUF9ORVRfQURNSU4pOiB0aGUgU0lPQ0FERFJUIGRldmljZS1u
YW1lIGNvcHkgYW5kCnRoZSBldGh0b29sIHNldHRlcnMuIFRoZSBjYXBhYmlsaXR5IGlzIHBlci1u
YW1lc3BhY2UsIGJ1dCBSVE5MIGlzCnN0aWxsIGdsb2JhbC4KClNvIGhvbmVzdGx5LCBJIHRoaW5r
IHRoYXQgdG9vbCBpcyAqYWxyZWFkeSogYmV0dGVyIHRoYW4gaGFja2luZyB1cApzb21lIHJhbmRv
bSBsb2NrZGVwIHRlc3QgYW5kIHRoZW4gcnVubmluZyB0aGluZ3MgdG8gdHJ5IHRvIGZpbmQgdGhl
bS4KSXQgZm91bmQgZXhhY3RseSB0aGUga2luZHMgb2YgdGhpbmdzIEkgbWVudGlvbmVkOiByYW5k
b20gaW9jdGwgY2FsbHMKKG9yIGdldHNvY2tvcHQpIHRoYXQgbWF5IG9yIG1heSBub3QgYmUgdGhp
bmdzIHRoYXQgdGhlbiBnZXQgcnVuIGluCnRlc3RpbmcuCgpUaGlzIGlzIHdoeSBJIGxpa2UgYSBz
dGF0aWMgYXBwcm9hY2g6IGl0IG1heSBtaXNzIGNhbGwgc2VxdWVuY2VzIHRoYXQKaXQgZG9lc24n
dCB1bmRzZXJzdGFuZCB3aGVuIHRoZSBjb2RlIGlzIHdyaXR0ZW4gdG8gYmUgdG9vIGdyb3R0eSwg
YnV0CmZvciB0aGUga2luZHMgb2YgdGhpbmdzIGl0IGZpbmRzIGl0IGRvZXNuJ3QgcmVxdWlyZSB5
b3UgdG8ga25vdyB0byBydW4KdGhlbS4KCkxvb2sgd2hhdCBpdCBhbHNvIHBvaW50cyBvdXQgYmFz
ZWQgb24gcmVhZGluZyB5b3VyIG5vdGVzOgoKIC0gZXhlY191cGRhdGVfbG9jazogcHJvY19uc19y
ZWFkbGluaygpIGNvcGllcyB0aGUgbmFtZSBvdXQgd2l0aApyZWFkbGlua19jb3B5KCkgd2hpbGUg
aG9sZGluZyB0aGUgdGFyZ2V0J3MgZXhlY191cGRhdGVfbG9jay4gbmFtZVtdIGlzCmFscmVhZHkg
YSBzdGFjayBidWZmZXIsIHNvIHRoZSBmaXggaXMgdG8gbW92ZSBvbmUgbGluZSBhZnRlcgp1cF9y
ZWFkKCkuIENocmlzdGlhbidzIHBsYW5uZWQgbG9ja2RlcCBtYXJraW5nIG9mIHRoaXMgbG9jayB3
b3VsZApzcGxhdCBoZXJlIGZpcnN0LCBzbyBoZSBzaG91bGQga25vdy4KCiAtIGNyZWRfZ3VhcmRf
bXV0ZXgsIGEgcmVncmVzc2lvbiBmcm9tIHRoaXMgeWVhcjogNGE5YjE2NTQxYWQzICgibHNtOgpo
b2xkIGNyZWRfZ3VhcmRfbXV0ZXggZm9yIGxzbV9zZXRfc2VsZl9hdHRyKCkiLCBNYXkgMjAyNiwg
Q2Mgc3RhYmxlKQp3cmFwcyBzZWN1cml0eV9zZXRzZWxmYXR0cigpIGluIHRoZSBtdXRleCAianVz
dCBhcwpwcm9jX3BpZF9hdHRyX3dyaXRlKCkgYWxyZWFkeSBkb2VzIi4gQnV0IHNlY3VyaXR5X3Nl
dHNlbGZhdHRyKCkgZG9lcwptZW1kdXBfdXNlcigpIGludGVybmFsbHksIHdoaWxlIHByb2NfcGlk
X2F0dHJfd3JpdGUoKSBjb3BpZXMgYmVmb3JlCnRha2luZyB0aGUgbXV0ZXguIFNvIHRoZSBsb2Nr
aW5nIHdhcyBjb3BpZWQgYnV0IG5vdCB0aGUgb3JkZXIuIFRoaXMgaXMKZXhhY3RseSB0aGUgInBl
b3BsZSBrZWVwIHJlaW50cm9kdWNpbmcgdGhlc2UiIHByb2JsZW0uCgpMZXQgbWUgc2VlIGlmIEkg
Y2FuIG1ha2UgaXQgc29tZXRoaW5nIHRoYXQgd291bGQgYmUgdXNhYmxlIGluIGdlbmVyYWwuCgog
ICAgICAgICAgICAgICBMaW51cwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yaXNjdgo=
