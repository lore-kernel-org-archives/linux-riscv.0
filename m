Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEF8606A327
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rWDpINZ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o3rcsP+5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O/0FWBeU3o1+Uoik5a0CYqSrF96sTNOCetmzjE9KgS0=; b=rWDpINZ1qaHXqe83MLcEUAjWJw
	XCmngvyqJ+JsoU+rQ8nW+2tQtx4JpVOQUbzRYABLyrdhZSyrQCOIXNHtylDqzaaB3pIXPOqA8wXwF
	V7xecLUEIKglbKIvYdclrpXDLIiQzPUqm+rgLSl5af0VAUgkmSekCxALtLynlEeThp/s8l+wmm9ka
	vQTj0zTdVO5wevvMnVG+HTZGd17sqb56zY3VUwna+PR/gEbHeegi8xBwm6oebTGsFXngn1cAmXqkV
	nToHLWWn87Y/61MXOrWKDmRrM3EYU7SF7H+rMHBZhhk/eXlwKgQyZiipMkFnHBBcKn3fv4CJHU5xL
	6G2Q1vtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYn7Y-0000000C8iy-1Bt9;
	Wed, 02 Dec 2026 16:23:52 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYn7U-0000000C8h4-35Tp
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 16:23:50 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c51d016c75dso896901566b.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 08:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228625; cv=none;
        d=google.com; s=arc-20260327;
        b=PUYpQAs4SZfNIEDzqfhVyYdGhsrxlK2wIM3q1SkuFSuaeZBAbjp2Zu7H6wjMwfKiUF
         FCdes5oTwNDJ4NfibDx7103lK21q3XUOpgob7W8+gYssuJRe5ANq25WFFU3SPKkKYSry
         0nqs7uvZEp3elPsj06adPNfDbVsHonQ/9wIDvzQf51SVVHnW0qmuEgJWavfNNbkSXwif
         XD6YymvAHFEeQj4se6XvPcM1HSdY7TRmN8iSwDs1/iNNOWdV9MahvVnBHd2Whts5ls5E
         jgkKxu/UafIXVf8oqlAPNWCk11C6w4uvSuahbKcTWU1FOmg27AIrQSujvYFBsSXOutFL
         9nBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        fh=PqSAKWGqDplWx6+yV+M7eKNp7CpWX+zd7jTuC7zOvAM=;
        b=Ny4fwkP8xfXQDSpym84jLMCQEOWXk4F+dQnNDECdEled8fWsKOcX5qSKv0TdSDpkBR
         PSBX+HZ/kFVFClilSlkcI8GpKum9B1maTnf2ov1fQOO2vnqNy5OhIZ7Lg4otBlxzFHt6
         kcce21kGcjUxrtueUwx2DyXibcE9VOoLWrpeRMZDvjxO2xlaJCOIOKFLTPGMOX4d85bt
         EdCRowwdWY4IEZrEvHpUGSW63c9aEaoFcg6psOon4kdDH6XNjqnlLwpa4qFthsEXKQ3V
         btrJoj85/hDmahhnYPTGYjWdXTU1Toi9nS30Tog8HKIqxMEYIgzMxFHZhSOzdL8W3GWQ
         WoDg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228625; x=1796833425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=o3rcsP+5HVayLMp1WlTsKhnhb8N/8HMtbGEd4cVgOgxKwOQFBc8QUvFxa5yG8F1azH
         x4Qg0kBnh22ai4pVTfJ5jhh2PM3+Ljf4kPtiyju9Y3XTqna7QnbrJBf/BNuDALy/KTEt
         Ylz/lTSl1o1muQNPJc0UAtSkIwJRQO9fzyPTI/OBRPXfRxxSVdUyQjESjHnsVYxRTRaH
         JIdbsdQQDtmllCoyeyvyM8n5b4LeGYjXVr01EFS51W/qg+6SF5wFxLe84zRE/x8GCrPS
         OJw+6gZDdzvSLtepnBnS9P30cdn+khDpwus2r1cvCBvaoDXBjs2FoJ6vf6gJ5XkFTE82
         pELw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228625; x=1796833425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=U8WhVMVVYfLQxrZTCfC8UzuKbFdBLTRKWgBnjQRRlcFulngyHyfwOloaB/rcnO47OU
         zmM+8KJnhMv7MJm8v3lD8mQkW3/iu6VCTdIq5DQO64snu++kA0NZBFoI4SLfLO8j21+H
         mw9/1RcO/Vgb1MBsorTX2lXki1zPxqoTUqy0L2kzS54iSvA8kkrEcMueTCG/b7pOpJZM
         6J6hVRXKRooW1P1n/NVsfNIvaxmyhekS1JhagwEE8QFjpFEXBrapPNh6dbcU7LVl3fun
         Dx62pzsn5Cej4TbAWjG4aUJ/qJdDAZZzOb/GKvu3q7Cxlj4xIiofl/9JRxOFI5j9Ipxt
         ftow==
X-Forwarded-Encrypted: i=1; AL+hErESGNly9BqzB8NK0HLTWXAd1wesEX1DejEfpTahRVuLrqBYUO0taHzlXzkuj6vQO2U4FVfdRvbZIpeQNw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+V9MMen8Tkks1J4uHlOyfmS4wmM2rmzBgMKFOJbVod/QumGwZI
	nYiF34sJOJnLkHESxEIHDPW42y0MbWWHwUP8Xd14dtfmTo1+NVWHYYwofxxmWgtUk0huPstdHjo
	n7okn16L+FeksbLEZuSOvNfNbD7JNwm8uiQPqvDxT
X-Gm-Gg: AZFdTZfRedypM9/ku3/aH/yUIvIISR0iRwmIKyHFu9llajUuihiFgVsscbJDBA0TP6a
	WFKTU+1X3IrLS6LvqXMuBoWLB5TngiW/gp4F2FnIhVXIMU3bKDidPfmYQ5x1B6a1WMb05r5F1V2
	a6ZSH+uo2CfPqcy3CCJFhc8qqt/sutip1KQWudbBF6dljKIbuHxWE7tKdJcuuOA9b230JhrhTBB
	LR17mKDlegeE9m244aRlQ78HT48LWpLpDPsfI4RAhr2pc5FUehpMvycuTbuwAic+bd3RKByW/Mu
	GezNOrjIiUhgaF+TzMaKIxxziGgbAKdQkxLnfgJpe3odPfMroctiSyEcjaQcEW8A15fKkvM+pmD
	/rdPOoNaYXG+Mtilvv3xC8fnqVdkJxyArhOf3B7LKHMc1hy5sfzcfJouw31xm8LqqNsR3CzD/R3
	AMCpp8rjRsOZxEjHbFOlkBPIku6+LtYTIJoMbKHBdcnB9/cHdrdDb8wF9nLXMcvZzNovf7ThOIb
	1+sg4zw
X-Received: by 2002:a17:906:1d47:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c513a84df53mr1996816966b.11.1796228624521; Wed, 02 Dec 2026
 08:23:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org> <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
 <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
In-Reply-To: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:23:07 -0500
X-Gm-Features: Aa3M54rEzvucN-exrgwhQS48oEb8NB6TYWHteVRBx0lM_B4ZxbNrnUKuFgGcF1w
Message-ID: <CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4-AcysFkw@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_082348_806380_68C6CFC4 
X-CRM114-Status: GOOD (  29.75  )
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

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMTowNuKAr0FNIENocmlzdG9waGUgTGVyb3kgKENTIEdS
T1VQKQo8Y2hsZXJveUBrZXJuZWwub3JnPiB3cm90ZToKPiBMZSAwMi8xMi8yMDI2IMOgIDE2OjI0
LCBEYXZlIEhhbnNlbiBhIMOpY3JpdCA6Cj4gPiBPbiAxMi8yLzI2IDA3OjA0LCBDaHJpc3RvcGhl
IExlcm95IChDUyBHUk9VUCkgd3JvdGU6Cj4gPj4gQWxzbyBhYm91dCB0aGUgbWFza2VkIHVzZXIg
YWNjZXNzIHBhdGgsIHRoZSBwcmluY2lwbGUgb2YgdGhhdCBwYXRoIGlzIHRvCj4gPj4gYmUgYnJh
bmNoLWxlc3MsIHRoZSB3aG9sZSBwdXJwb3NlIHdhcyB0aGUgcmVtb3ZlIHRoZSB0ZXN0L2JyYW5j
aCBmcm9tCj4gPj4gYWNjZXNzX29rKCkuIFdpdGggeW91ciBuZXcgY2hlY2sgaXQgaXMgbm90IGFu
eW1vcmUgYnJhbmNoLWxlc3MKPiA+Cj4gPiBCcmFuY2hlcyB0aGVtc2VsdmVzIGFyZSBPSy4gVGhl
IHByb2JsZW0gYnJhbmNoZXMgYXJlIGFyb3VuZCBhY2Nlc3MKPiA+IGNoZWNrcyBiZWNhdXNlIHRo
ZXkgcG90ZW50aWFsbHkgYWxsb3cgdHJhbnNpZW50IGV4ZWN1dGlvbiBwYXRocyB0byBza2lwCj4g
PiB0aGUgY2hlY2tpbmcuCj4gPgo+ID4gSW4gdGhpcyBjYXNlLCB0aGUgbmV3IGNoZWNrIGZvcmNl
cyBhIHJldHVybiBiZWZvcmUgYW55IGFjY2Vzc2VzIGhhcHBlbgo+ID4gb3IgYW55IGJvdW5kcyBj
aGVja3MgYXJlIGRvbmUuIElmIHRoZSBuZXcgY2hlY2sgd2FzIGluY29ycmVjdGx5Cj4gPiBzcGVj
dWxhdGVkLCB3ZSdkIGp1c3QgaGF2ZSB0cmFuc2llbnQgZXhlY3V0aW9uIGRvaW5nIHdoYXQgdGhl
Cj4gPiAqYXJjaGl0ZWN0dXJhbCogcGF0aCBpcyBhbGxvd2VkIHRvIGRvIHRvZGF5Lgo+ID4KPiA+
IEkgX3RoaW5rXyB0aGF0J3MgT0ssIGF0IGxlYXN0IGZyb20gYSBzcGVjdHJlIHYxIHBlcnNwZWN0
aXZlLiBCdXQgaXQKPiA+IGNvdWxkIGRlZmluaXRlbHkgdXNlIHNvbWUgbW9yZSBleWViYWxscyBv
biBpdC4KPgo+IFRoYW5rcyBmb3IgdGhlIGV4cGxhbmF0aW9uLgoKSGkgQ2hyaXN0b3BoZSwgRGF2
ZSwKClRoYW5rcyBmb3IgdGFraW5nIGEgbG9vayEgKEkgZGlkbid0IGtub3cgdGhhdCB0aGUgbWFz
a2VkIGFjY2VzcwpmdW5jdGlvbnMgd2VyZSBpbnRlbmRlZCB0byBhdm9pZCBzcGVjdHJlIGlzc3Vl
cy4uLiBpbnRlcmVzdGluZy4pCgpJIGFtIGhhcHB5IHRvIGdvIGJhY2sgdG8gaG93IHYxIHdhcyBk
b2luZyBpdCwgcHV0dGluZyB0aGUgY2hlY2tzIGluCnRoZSByb3V0aW5lcyB0aGF0IGFjdHVhbGx5
IGRvIGNvcHlpbmcgKGFuZCBhbHJlYWR5IGhhdmUgYnJhbmNoZXMpLiB2MQphbHNvIGFkZGVkIHRo
ZSBjaGVjayBpbiBfX3Njb3BlZF91c2VyX2FjY2Vzc19iZWdpbigpOyBJIHdvbid0IGFkZCB0aGF0
Cm9uZSBiYWNrLgoKSSBjb3VsZCBwdXQgdGhlIHVhY2Nlc3Nfb2soKSBjaGVjayBiZWhpbmQgYSBL
Y29uZmlnICh0aGF0IHBlcmhhcHMKZGVwZW5kcyBvbiBDT05GSUdfREVCVUdfVk0/KS4gV2hhdCBk
byB5b3UgdGhpbms/Cgo+ID4KPiA+IEkgZG8gYWdyZWUgd2l0aCB5b3UgYWJvdXQgdGhlIGNvZGUg
c2l6ZSBjb25jZXJucy4KPiA+Cj4KPiBCZWhpbmQgdGhlIGNvZGUgc2l6ZSwgbXkgd29ycnkgaXMg
dGhhdCBmb3IgYSBzaW1wbGUgZ2V0X3VzZXIoKSB3aXRoIGlzCj4gbW9yZSBvciBsZXNzIGEgc2lt
cGxlIG1lbW9yeSByZWFkLCB3ZSBlbmQgdXAgd2l0aCAzIG1lbW9yeSByZWFkcyBiZWNhdXNlCj4g
d2UgZmlyc3QgbmVlZCB0byByZWFkIHBhY2EtPl9fY3VycmVudCwgdGhlbiBwYWNhLT5fX2N1cnJl
bnQtPm1tCgpGb3Igd2hhdCBpdCdzIHdvcnRoLCBJIGRpZCBzb21lIHRleHQgc2l6ZSBtZWFzdXJl
bWVudHMuIDopIEZyb20gdGhlCihxdWl0ZSBsb25nKSBjb3ZlciBsZXR0ZXI6CgogICBXaXRoIGRl
ZmNvbmZpZyArIEtWTSwgcGF0Y2hlcyAxMC0xMiBncm93IHZtbGludXggYnkgKzExLDcwMiBCICgr
MC4wMjclKQogICBvbiB4ODZfNjQgYW5kICs2NSw0MjggQiAoKzAuMTUlKSBvbiBhcm02NC4gdjEn
cyBsYXN0IHBhdGNoLCB3aGljaCBtb3ZlZAogICBoZSB3YXJuaW5nIG91dCBvZiBsaW5lLCBpcyBk
cm9wcGVkOiBpdCB3b3VsZCBzYXZlIH4yNSBLQiBvZiBfX2J1Z190YWJsZQogICBvbiBhcm02NCAo
YnV0IGFkZCB+NCBLQiBvZiB0ZXh0LCBhbmQgfjMgS0Igb3ZlcmFsbCBvbiB4ODZfNjQpLCBhdCB0
aGUKICAgY29zdCBvZiB3YXJuaW5nIG9ubHkgb25jZSBzeXN0ZW0td2lkZSwgYW5kIG9mIGZ1enpl
cnMgbGlrZSBzeXprYWxsZXIKICAgcmVwb3J0aW5nIGV2ZXJ5IHN1Y2ggYnVnIGFzIGEgd2Fybmlu
ZyBpbiB0aGUgc2FtZSBoZWxwZXIsIGluc3RlYWQgb2YKICAgaW4gaXRzIGNhbGxlci4KCkkgZGlk
IHNvbWUgbWVhc3VyZW1lbnRzIG9mIHYxWzFdIGFzIHdlbGwuCgogICAgICAgICAgICAgICAgICAg
ICAgICBpbmxpbmUgV0FSTl9PTl9PTkNFKCkgICAgb3V0LW9mLWxpbmUgd2FybmluZwogICAgeDg2
XzY0IHRvdGFsICAgICAgICs1LDg4NCBCICgrMC4wMTQlKSAgICAgICArOSw3MTQgQiAoKzAuMDIz
JSkKICAgIGFybTY0ICB0b3RhbCAgICAgICs0MCw5NDggQiAoKzAuMTAlKSAgICAgICArMjQsNjA5
IEIgKCswLjA2JSkKCkkgd2FzIHF1aXRlIHN1cnByaXNlZCB0aGF0IHYyJ3MgdGV4dCBzaXplIGlu
Y3JlYXNlIHdhc24ndCAqdGhhdCogbXVjaAptb3JlIHRoYW4gdjEncy4gSSdtIHByb2JhYmx5IGdv
aW5nIHRvIGdvIGJhY2sgdG8gdjEncyBhcHByb2FjaCBnaXZlbgp0aGUgZmVlZGJhY2sgSSd2ZSBy
ZWNlaXZlZCBzbyBmYXIsIHNvIGlmIHYxJ3MgbWVhc3VyZW1lbnRzIGFyZSBhbHNvCmNvbmNlcm5p
bmcsIGxldCBtZSBrbm93LgoKPiBPdGhlciBwb2ludCwgaXMgY3VycmVudC0+bW0gPT0gTlVMTCB0
aGUgb25seSBwcm9ibGVtYXRpYyBzaXR1YXRpb24gPyBObwo+IHJpc2sgdG8gaGF2ZSAtPm1tIG5v
dCBOVUxMIHlldCBub3QgdGhlIHJpZ2h0IG9uZSA/IElzbid0IGl0IHRoaXMgdGhhdAo+IGhhZCB0
byBiZSBmaXhlZCBieSBjb21taXQgMjUyMDY5NGU2MDQ4ICgiS1ZNOiBSZWplY3QgdXNlciBhY2Nl
c3NlcyB0bwo+IGd1ZXN0IG1lbW9yeSBpZiBjdXJyZW50LT5tbSAhPSBrdm0tPm1tIikgPwoKVGhh
dCdzIHJpZ2h0LCBjdXJyZW50LT5tbSA9PSBOVUxMIG5vdCB0aGUgb25seSBwcm9ibGVtYXRpYyBz
aXR1YXRpb247CmN1cnJlbnQtPm1tIGNhbiBqdXN0IGJlIHdyb25nLiBJIGRvbid0IHRoaW5rIHRo
ZXJlJ3MgYSBnb29kIHdheSB0bwpjaGVjayB0aGF0IGdlbmVyaWNhbGx5LiBJbiB0aGUgS1ZNIGNh
c2UsIHRoZSBjdXJyZW50LT5tbSA9PSBOVUxMIGNoZWNrCndvdWxkIGhhdmUgZm91bmQgdGhlIGJ1
ZywgZXZlbiB0aG91Z2ggaXQgd2FzICphbHNvKiBwb3NzaWJsZSB0aGF0CmN1cnJlbnQtPm1tIGNv
dWxkIGJlIG5vbi1OVUxMIGFuZCB3cm9uZy4KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bGwvMjAyNjEwMjYyMTUyMjYuMzcxMzk0MS0xMS1qdGhvdWdodG9uQGdvb2dsZS5jb20vCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
