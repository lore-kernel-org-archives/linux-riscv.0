Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A423B606A32C
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qwyC+MsC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtxprrps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C6Bu85kTzS3pKrIDHGSuCZESkddZR40pyhZ5wQjBcb8=; b=qwyC+MsCiNWlKGtkm6O2zcDNwq
	3lDkRYiS9uNW3+Y2NiK2fxs8LBPgBh68jzTYsXYdKOgc+of+XxqC01O31Td6+ACFjMMi3EmaV2jsw
	6r50xx6Hn2NuOMrt5f7n2W8fHzkXiDPlN2Jo22G6lfV0CVXy9MP2ep+C4fvkpFhR8tDZ7amJPXh4h
	LWnxwjnra4a8WoNkp3XSe4PpcTsKr8M/eqTYs00KIj0I6AYbVGUJv92cpjSAIuVTVtBXG3Y9RDhwI
	vlEHnvXLYltFwx0oEG15rbSk/eZAiSD/05F0gIEtF+0KdOylDrPZcLqvY17zLssyxuMUKk2B8fMr3
	ghAM6QQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoOd-0000000CQU9-3ELd;
	Wed, 02 Dec 2026 17:45:35 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoOa-0000000CQSw-0Z2P
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 17:45:34 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso136138425e9.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233530; x=1796838330; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=rtxprrpsowg7hFeXLgPAv4BlKyfCZIrISHguC7aL84Eodcc6hX1bTEDNitBkUdqTke
         VEjOfLu7NcuSm5yxdTofqPlV8gCAdHLlORZ1JVIzLuoBkGbqyH9rg5LQQGec+lSkHnwB
         aH4HjWCICiGYHEWtySRbGphOWrS7LuUgWtOX4zforFz6O2795YiKRzqnAu3tgAx/3hry
         u597Xu+Syi4s9K4EKc/WhCIY1/UklSX4KNOj/+kOOS2JEHGA/ltRytsSi/0XEK6qPzyW
         e+W6XSgbD1jdZtl5TsjJU3Bk+iBzR02C0xMJVd2cS/Q5E+h8OSuJDBIm3n+rp1t//0+g
         UuzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233530; x=1796838330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=A13Dk7qi6c+7U6nIOpDg9Tv1nYohxjhzimiJmMbviVCbzF3B/VjBEjnFNW3G+kMnuT
         GVDhXuCiw+Ji050NGKG/PynPb558qeSSt2aGFY6ktA7mAqSqljFwTj8GRv8fO+24AKn4
         Fv6hARhwyiwoxtmcroW41duxKFz2gPTGgls3GZqwLLOnjBjn9Dmbz0PYEga9WwXA0nkU
         T0w7oSlKEAcNm50YquglsWKD69YT/Od1fGgs2x51U/eYRtKTkRi/O0T6ktjZmRcnWe/c
         CEfBZoVDmr4cYkFR5wRzpdrgLaxjWJ4FMXGdteeQgjxztLAmNeNIA7VYXm9+qd9RhX0V
         8ohw==
X-Forwarded-Encrypted: i=1; AL+hErFYHWz4rpHtM2j5nZatb28+2XMD4TZkAs/Hz7N8ctMsC8rLP8JkToUf76o1eZbcc5rA7nQCDVJQ1KQ/zQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8vvmkLmoJN+GsU6bVvLZSJOknt6itv9yU9ClrcDHTtkK4GFgUT
	+makenod1f+bmP0azMGldINLDR4m1tGgsES5pfRtdGPYKPHdMFUMqLSx
X-Gm-Gg: AZFdTZd47cJc28m0SbSb5J/qW62kTj/MvsZCP9g0XCS29QgJL5jrIkzZwsrqNyd++BT
	UE1+dYDoSfbzLGu1Pc0goKetJJ3VJ+7rP4s35li8PSlE3YzKHlPiEjdbYL0QzIo/sVsW5zSGjQ4
	wEyKwDX//2hD0SMC5Xqd2KyKGEsIVqVnhlVcjzue+hjy8YEFI6b5LNd9ldStxWJa9e1GRAFgkcD
	U7UvT1EdYcFpAOk0W6Pju0rlrNtC1ccSuIp9OdEK23gYM6OD6Q5PMsNPXGhZaJG8U/VOfCi85aF
	c+lncxvlMaQ7mXzTW0kLawNkuaoRDC75EHtbpHnfmQb5I2iH056561y9I2icBU+xUeaogYjMOk0
	Y8hh1NUP+a3JDzDPU66k19/l3K4+h+Tllr+n7PAsgl/yhjuo19SjdBhR0U8QPFdYRyyJx30Igtg
	yc7hDS5OsDZqriRHHYKKZfFn/vyWQDWTnAI5gTR6a3DbhtHBJ3c3hP9UzZ7mlEBDOlgc4ZjHZhQ
	+R7rTYeEY8UsZXZmexyCTZfrWGvLSK9L6k4X0PsMhSnMspfgVaIfDMa5LKSmZ5h4TzCJxIrZpfH
	3qIPWMEcs4ESI6o2NKDcJvDcY/y2zStkiKlqkdl/grtiU850epcMUNntKPcBYOHC
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr841005575e9.31.1796233530119;
        Wed, 02 Dec 2026 09:45:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c82sm4056485e9.1.2026.12.02.09.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:45:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
Message-ID: <20261202174528.6b8c9ee5@pumpkin>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-13-jthoughton@google.com>
	<aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_094532_201708_33D845D6 
X-CRM114-Status: GOOD (  24.22  )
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

T24gV2VkLCAyIERlYyAyMDI2IDE3OjEwOjM4ICswMTAwCiJDaHJpc3RvcGhlIExlcm95IChDUyBH
Uk9VUCkiIDxjaGxlcm95QGtlcm5lbC5vcmc+IHdyb3RlOgoKPiBMZSAwMi8xMi8yMDI2IMOgIDAz
OjM5LCBKYW1lcyBIb3VnaHRvbiBhIMOpY3JpdMKgOgo+ID4gX19jb3B5X3tmcm9tLHRvfV91c2Vy
KCkgYW5kIF9fY29weV97ZnJvbSx0b31fdXNlcl9pbmF0b21pYygpIGRvbid0IGNhbGwKPiA+IGFj
Y2Vzc19vaygpOiB0aGV5IHJlbHkgb24gdGhlIGNhbGxlciBoYXZpbmcgY2FsbGVkIGl0IGVhcmxp
ZXIuIFRoYXQKPiA+IGVhcmxpZXIgY2hlY2sgbWF5IGhhdmUgaGFwcGVuZWQgaW4gYSBkaWZmZXJl
bnQgY29udGV4dCwgZS5nLiBLVk0gY2hlY2tzCj4gPiBhIGd1ZXN0J3MgbWVtb3J5IHNsb3RzIHdo
ZW4gdGhleSBhcmUgc2V0IHVwLCBhbmQgdGhlbiBhY2Nlc3NlcyB0aGVtCj4gPiB0aHJvdWdoIF9f
Y29weV97ZnJvbSx0b31fdXNlcigpIGZyb20gd2hpY2hldmVyIHRhc2sgaGFwcGVucyB0byBydW4g
dGhlCj4gPiB2Q1BVLCBvciB0byB0ZWFyIGRvd24gdGhlIFZNLiBTbyB0aGUgY2hlY2sgaW4gYWNj
ZXNzX29rKCkgZG9lc24ndCBjb3Zlcgo+ID4gdGhlc2UgYWNjZXNzZXMuCj4gPiAKPiA+IEFkZCB1
YWNjZXNzX3Nob3VsZF9mYWlsKCksIHdoaWNoIGNvbWJpbmVzIHRoZSBOVUxMIGN1cnJlbnQtPm1t
IGNoZWNrCj4gPiB3aXRoIHRoZSBleGlzdGluZyBzaG91bGRfZmFpbF91c2VyY29weSgpIGZhdWx0
IGluamVjdGlvbiwgYW5kIHVzZSBpdCBpbgo+ID4gcGxhY2Ugb2Ygc2hvdWxkX2ZhaWxfdXNlcmNv
cHkoKSBpbiBfX2NvcHlfe2Zyb20sdG99X3VzZXIoKSBhbmQKPiA+IF9fY29weV90b191c2VyX2lu
YXRvbWljKCkuIF9fY29weV9mcm9tX3VzZXJfaW5hdG9taWMoKSBuZXZlciBjYWxsZWQKPiA+IHNo
b3VsZF9mYWlsX3VzZXJjb3B5KCksIHNvIG9ubHkgYWRkIHRoZSBOVUxMIG1tIGNoZWNrIHRoZXJl
LCByYXRoZXIgdGhhbgo+ID4gc3RhcnQgaW5qZWN0aW5nIGZhaWx1cmVzIHRoYXQgc29tZSBvZiBp
dHMgY2FsbGVycyBkb24ndCBleHBlY3QsIGUuZy4KPiA+IF9fd3BfcGFnZV9jb3B5X3VzZXIoKSB3
YXJucyBpZiB0aGUgY29weSBmYWlscyB0d2ljZS4KPiA+ICAgCj4gCj4gSW5zdGVhZCwgc2hvdWxk
bid0IHdlIHRyeSB0byBnZXQgcmlkIG9mIHRoaXMgdW5jaGVja2VkIHVzZXIgYWNjZXNzZXMgCj4g
Y29tcGxldGVseSA/IExpbnVzIHN0YXJ0ZWQgYWxyZWFkeSB0byB0cnkgYW5kIGdldCByaWQgb2Yg
X19nZXRfdXNlcigpIAo+IGFuZCBfX3B1dF91c2VyKCkgY29tcGxldGVseS4gU2hvdWxkbid0IHdl
IGNvbnRpbnVlIGluIHRoYXQgZGlyZWN0aW9uID8KClRoYXQgYW5kIHRoZSBhYnVzZSBvZiB0aG9z
ZSBmdW5jdGlvbnMgZm9yIGFjY2Vzc2VzIHRvICdkb2RneScgcG9pbnRlcnMKdG8ga2VybmVsIG1l
bW9yeS4KSSB0aGluayBicGYgZG9lcyBzb21lLCBpZiB0aGUgcG9pbnRlcnMgYXJlIGRvZGd5IHRo
ZW4gd2hhdCB5b3UgcmVhZCBpcwpnYXJiYWdlIGFuZCBJTUhPIHlvdSBzaG91bGRuJ3QgYmUgZG9p
bmcgaXQuCkkgdGhpbmsgdGhlIHByb2JsZW0gaXMgdGhhdCBpdCBhbGxvd3MgYXJiaXRyYXJ5IGNv
ZGUgYmUgYWRkZWQgYXQgcmFuZG9tCnBsYWNlcyBpbiB0aGUga2VybmVsIC0gd2hlcmUgbm90aGlu
ZyBoYXMgY2hlY2tlZCB0aGF0IHRoZSB0eXBlcyBtYXRjaAphdCBhbGwuCgpEYXZpZAoKPiAKPiBD
aHJpc3RvcGhlCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
aXNjdgo=
