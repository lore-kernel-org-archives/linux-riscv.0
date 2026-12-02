Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AC6606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 14:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAJ+Q/+0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=H+URMdqG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=umqlzuw9XpIW9Wql28mngO7EB9A3X2JhqYDdLHfHnJE=; b=fAJ+Q/+0P7sgI6yExkiqxKPcJd
	f1eA4T7nMQ6fZcrIE4dQ2eXNUubRczLBc1yjCJk/yDpdFZ8wg7hbmam0mrY7cg9EGTaaqjuXgOnkM
	T9GZ2qNoc9cW02+fP/10o9gbfYF7L4416mRNTB2a88akWU6vREJeeFQAtcC+eG3ngDWl9vyf/nJEM
	RtZvbgoMIjfYMQXI/H/qQ0sKneemRjyC1iGusf1zdZxkcJDK2Brm/o+dauCcn0nI49NQ/5qRWZLjM
	mAEeN2ccsWqtJsy21qQ2LfmBvFkUDFAewaogYTeZVAShNM+3E5NdOmd4buAPGRoeI9je6cj15nl3x
	HTkDu0Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlS7-0000000BmJy-3GiB;
	Wed, 02 Dec 2026 14:36:59 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlS3-0000000BmID-3BMA
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 14:36:58 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso125424845e9.3
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=JAed0sI6srFpnCiINnkCTrxOnSiYHuSByuS3LVgRt3nV49xPE9j9/XuEnPr2D7ISHX
         VFC6e2eYWsWvKj61UJIKpjlV2Hg4R0Kk6+UBJe7dLSeIZTpWX8QPIltSbardI3Y66xK5
         lvT7snDjP0X7jnlKIp6/DE87IOG7fa/Tj/Lrf5f/PT7rtHJczlqiE2kKukxeja1P3fZY
         VW3tmtecseK16YjILzkfD8u9qx/aO6CUKgJpqXdKazku3W7E6BKUAULLmcG40do+UwCX
         iva2rdiOZFUj/mWYpschRqbhkNL/dJcDsQdNy1kvLmg5QTh6eL4eDhRcDplgJPFG9wBe
         9VSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=wuKz9VZ1sqfCjwusurlA9c/QXBwZ/qY8HSGv3Vbmgck=;
        b=beFvZdqdmQZgrC7tdEAQxhIqeNran32lzQokr3LpUuYBLF/llcZ0bPalEim7nv6xpg
         O4bbaLghzoXqvcXhBHUFvDnvnHXnyQXrBxujucSnOF/APWaZBdc3G0ZCyNvnh3za+oOH
         wXCuDTECsRT094V47uMUdlqXaLxJpjD9mVRKGFPPKxySgqKSdjztUleX8fouyRcI8yNJ
         w2+n22btGTEVNZTzIoaLcr/EBSftLCK5C3gv17xJd8cKNRyDmiH44tDVGQ1JytgBqO3I
         pynos6ferE82Z8zPRacRR8vQFIztAwaHxTkfR0kAMtMNVEEyq0rOchV8IlAz31ob9CT/
         F8mQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=H+URMdqGyr0d0mW+yhny0WFU7vCK8KFhzSdBHnze54XbleKutv/BLld8H9vxw5JM8B
         Bm4AImUy8afqaek1hhmG87h3h1RJaxtesMCgpuT9YBeonW5xSyNmANlIacsQmujYSnnh
         C4nTDERDhU3b/vTJ41zsZBIIRVcmKpNdClT3pqvEgjDHzfTtvuJBy367feXpLoqKnx71
         TIX8BaDt5emwKl8HnUNyqdRH7Mum9GzI8rxDdXXSoZFOOvd7q2ItnPtEOHAkmRX4dB9V
         usbKSZcAajMpgo+1guEYTi39Z5TE+qsfMKdKJ8oL2sJDr4Jk9BIAuHIltyOPoe7n5K4B
         ezZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=hJHxyyws4lhlB1felCzFUQMjI7ZDGxwJ5nSxPNSZn8I7y5TuZYLa2qjdxR8GmlVDLY
         pSBIukUTwgE/Vq8PfYwidZh32YnOx3Z+eB21PL3j4vhlyaJa7LEHzR/ks1Zj6MmucWUL
         Wcq+ksDgraZ41PPgHrk5XoNth6smJXn3AZ3VYPFsYdDQ6Cfd2Ta+LTMMY1V5vqFqoNmC
         E80Omd+mT1DRnB2Z7h0LTguRlttThQcklj/U8FHNXWPliBIrNx9ArQKrVGEToHAjQ/GR
         aia4ZIwKSSiOjZ6cRHYBpQGiOwV86+CtdV0tMQv+p26sjESvTaweiyi2jfb6/oOpWmr/
         p3+w==
X-Forwarded-Encrypted: i=1; AL+hErEAq93n6d508fPAAKutIlP4VHiUxQdb6ObkN/KZ/XTd4SbtSp8eMJxiSVK5eymTsm+cfFEPzs7a0Mzjeg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8+4CF+Uo6pMLRGfk5f+XPRPZOPBAVrCofJlxRbka/Cq8LGDto/
	+8InzZY1UBUNa8e4Nrv58hGSsXPjo6ooL+0N+5wAW1f3DhgC/gJbUZzA3COuOUe5WCPqg5vAjVU
	s4JtuaaNOrIHS07z9/8W4bcnCgwAy96O16L9IqQxMNQ==
X-Gm-Gg: AZFdTZdvehnd7EwNxRZNckAt87XPXEYNMnifCuPIWZyIVYlOl642s+iUYgbrPaCYmu0
	FmnOkvv7+KhLGQvzms/xlpHqyhtUw4l1t3oOyKnXrqEd7cBTbPGhXKYW7CPI8qsIDMUF8YgXcK9
	5DkaQV7XyjPohW8Esvg0U4aIjNvLgpV2CBJgAXvL2507JaCQxFILRORlfTiCP4Lq2A6F4xBZZAw
	9ffeU0f0WlDLMLaN+Tcsy/5sOnIPtxWsau2wpV/qOInLYYztRwByJWQwAi3pYJKRbzyfQaqpBTv
	KKboxnYDnV/Ye3WerPmlfRuxved79X90hpqp/i4ziII3jB8UWUMg15QAkmgud//UrVGPjjlsN8G
	HUCeRZ9oB49/m1ZYtjC+gbs0uD9ocusdggNz0cXN5C06L73abzHZDXC6DuyOcUZbMI8VHq9pGDz
	y9hDuE3JPleAB5FvZW10DpUqjV9OGaQG9qzmemO+CjBShJOWwrHmPV2Q==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063655_820208_85E120C4 
X-CRM114-Status: GOOD (  18.68  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxMDozOOKAr1BNIFllb3JldW0gWXVuIDx5ZW9yZXVtLnl1
bkBhcm0uY29tPiB3cm90ZToKPgo+IFRoZSBiZWhhdmlvdXIgb2YgcFhkcF9nZXQoKSB3aWxsIGNo
YW5nZSB3aXRoIGdlbmVyaWMgY29tcGlsZS10aW1lIGZvbGRlZAo+IHBhZ2UgdGFibGVzLiBUbyBw
cmVwYXJlIGZvciB0aGF0LCByZXdvcmsgZ2V0X2h2YV9tYXBwaW5nX3NpemUoKSB0byBhdm9pZAo+
IHBhc3NpbmcgdGhlIGFkZHJlc3Mgb2YgYSBzdGFjayBjb3B5IG9mIGEgcFhkIHRvIHBYZF9vZmZz
ZXQoKSwgc28gdGhhdAo+IHRoZSBmb2xkZWQgZW50cmllcycgdmFsdWUgaXMgaWdub3JlZC4KPgo+
IFJlcGxhY2UgdGhlc2UgdXNlcyBvZiBzdGFjay1iYXNlZCBwWGQgdmFsdWVzIHdpdGggcFhkX29m
ZnNldF9sb2NrbGVzcygpLgo+IFRoZXJlIHNob3VsZCBiZSBubyBmdW5jdGlvbmFsIGNoYW5nZS4K
Pgo+IExpbms6IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMDAxOWQ2NzUtY2UzZC00
YTVjLTg5ZWQtZjEyNmM0NTE0NWM5QGtlcm5lbC5vcmcvCj4gVGVzdGVkLWJ5OiBNdWhhbW1hZCBV
c2FtYSBBbmp1bSA8dXNhbWEuYW5qdW1AYXJtLmNvbT4KPiBSZXZpZXdlZC1ieTogRGF2aWQgSGls
ZGVuYnJhbmQgKEFybSkgPGRhdmlkQGtlcm5lbC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogWWVvcmV1
bSBZdW4gPHllb3JldW0ueXVuQGFybS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0
ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpSZWdhcmRzLApBbnVwCgo+IC0tLQo+ICBhcmNoL3Jp
c2N2L2t2bS9tbXUuYyB8IDIwICsrKysrKysrKysrKy0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2Vk
LCAxMiBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2FyY2gv
cmlzY3Yva3ZtL21tdS5jIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiBpbmRleCA3MzhkOWVlMWVh
YzlkLi41ZDUyMjVmMDA2ZWU1IDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4g
KysrIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiBAQCAtNDUwLDEwICs0NTAsMTAgQEAgc3RhdGlj
IGludCBnZXRfaHZhX21hcHBpbmdfc2l6ZShzdHJ1Y3Qga3ZtICprdm0sCj4gIHsKPiAgICAgICAg
IGludCBzaXplID0gUEFHRV9TSVpFOwo+ICAgICAgICAgdW5zaWduZWQgbG9uZyBmbGFnczsKPiAt
ICAgICAgIHBnZF90IHBnZDsKPiAtICAgICAgIHA0ZF90IHA0ZDsKPiAtICAgICAgIHB1ZF90IHB1
ZDsKPiAtICAgICAgIHBtZF90IHBtZDsKPiArICAgICAgIHBnZF90ICpwZ2RwLCBwZ2Q7Cj4gKyAg
ICAgICBwNGRfdCAqcDRkcCwgcDRkOwo+ICsgICAgICAgcHVkX3QgKnB1ZHAsIHB1ZDsKPiArICAg
ICAgIHBtZF90ICpwbWRwLCBwbWQ7Cj4KPiAgICAgICAgIC8qCj4gICAgICAgICAgKiBEaXNhYmxl
IElSUXMgdG8gcHJldmVudCBjb25jdXJyZW50IHRlYXIgZG93biBvZiBob3N0IHBhZ2UgdGFibGVz
LAo+IEBAIC00NjksMTUgKzQ2OSwxOCBAQCBzdGF0aWMgaW50IGdldF9odmFfbWFwcGluZ19zaXpl
KHN0cnVjdCBrdm0gKmt2bSwKPiAgICAgICAgICAqIHZhbHVlKSBhbmQgdGhlbiBwKmRfb2Zmc2V0
KCkgd2Fsa3MgaW50byB0aGUgdGFyZ2V0IGh1Z2UgcGFnZSBpbnN0ZWFkCj4gICAgICAgICAgKiBv
ZiB0aGUgb2xkIHBhZ2UgdGFibGUgKHNlZXMgdGhlIG5ldyB2YWx1ZSkuCj4gICAgICAgICAgKi8K
PiAtICAgICAgIHBnZCA9IHBnZHBfZ2V0KHBnZF9vZmZzZXQoa3ZtLT5tbSwgaHZhKSk7Cj4gKyAg
ICAgICBwZ2RwID0gcGdkX29mZnNldChrdm0tPm1tLCBodmEpOwo+ICsgICAgICAgcGdkID0gcGdk
cF9nZXQocGdkcCk7Cj4gICAgICAgICBpZiAocGdkX25vbmUocGdkKSkKPiAgICAgICAgICAgICAg
ICAgZ290byBvdXQ7Cj4KPiAtICAgICAgIHA0ZCA9IHA0ZHBfZ2V0KHA0ZF9vZmZzZXQoJnBnZCwg
aHZhKSk7Cj4gKyAgICAgICBwNGRwID0gcDRkX29mZnNldF9sb2NrbGVzcyhwZ2RwLCBwZ2QsIGh2
YSk7Cj4gKyAgICAgICBwNGQgPSBwNGRwX2dldChwNGRwKTsKPiAgICAgICAgIGlmIChwNGRfbm9u
ZShwNGQpIHx8ICFwNGRfcHJlc2VudChwNGQpKQo+ICAgICAgICAgICAgICAgICBnb3RvIG91dDsK
Pgo+IC0gICAgICAgcHVkID0gcHVkcF9nZXQocHVkX29mZnNldCgmcDRkLCBodmEpKTsKPiArICAg
ICAgIHB1ZHAgPSBwdWRfb2Zmc2V0X2xvY2tsZXNzKHA0ZHAsIHA0ZCwgaHZhKTsKPiArICAgICAg
IHB1ZCA9IHB1ZHBfZ2V0KHB1ZHApOwo+ICAgICAgICAgaWYgKHB1ZF9ub25lKHB1ZCkgfHwgIXB1
ZF9wcmVzZW50KHB1ZCkpCj4gICAgICAgICAgICAgICAgIGdvdG8gb3V0Owo+Cj4gQEAgLTQ4Niw3
ICs0ODksOCBAQCBzdGF0aWMgaW50IGdldF9odmFfbWFwcGluZ19zaXplKHN0cnVjdCBrdm0gKmt2
bSwKPiAgICAgICAgICAgICAgICAgZ290byBvdXQ7Cj4gICAgICAgICB9Cj4KPiAtICAgICAgIHBt
ZCA9IHBtZHBfZ2V0KHBtZF9vZmZzZXQoJnB1ZCwgaHZhKSk7Cj4gKyAgICAgICBwbWRwID0gcG1k
X29mZnNldF9sb2NrbGVzcyhwdWRwLCBwdWQsIGh2YSk7Cj4gKyAgICAgICBwbWQgPSBwbWRwX2dl
dChwbWRwKTsKPiAgICAgICAgIGlmIChwbWRfbm9uZShwbWQpIHx8ICFwbWRfcHJlc2VudChwbWQp
KQo+ICAgICAgICAgICAgICAgICBnb3RvIG91dDsKPgo+Cj4gLS0KPiAyLjQzLjAKPgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFp
bGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
