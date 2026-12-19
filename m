Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D6A606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 10:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZekhoPeN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFLDz/wO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+X/CwjKH01eClqaxRcXVKhx1Lv4QrJyDdJHgTbxR7bI=; b=ZekhoPeNfb9p2JZvkEVWWPjF8t
	TMTj3FVCVyqCTvs8ZxNl3o0vWifc22mjqGa8P4YJdzdTmjmPOfWL9EyaGBuJG1L5Oyj43+ugkXU9y
	zAKkYzY+5gBsW0+makoIu80uKizVZ3eQPfxLYy8kyLSheA42+uk023DsJ+nrSmwxK20OAD+63excj
	5FGQ72LDUU0wl2ig112mUg5PuflI2X04cnwN1LZR7fep1qxfC6alicE5mF87uoYTNcHrduNqzOQac
	eLN4CCYbD04OnkneD9SRU9/DkuSqnQDOmJoSfeJD5upjlICsPL+NRcvz0z+dFlZulHZd2f8YWKtpZ
	cD7q8TEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerh4-00000004aj6-3bbx;
	Sat, 19 Dec 2026 10:29:38 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerh0-00000004ahe-2SPh
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 10:29:36 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1192299a12.0
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 02:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676173; cv=none;
        d=google.com; s=arc-20260327;
        b=NXkqH23ThXoahPE2Xl5Ez4ORPfhSRcouDRyjlzda3eT93Qb+QAYrhWHZlGCJh8g/mU
         8QCzqKR0YMbMAuJhO/6IZaUha5+lCxbptyByRgVZih/U5v2RC6AXCL6s2oKl4V4Uts9p
         jLardd8gPDMO+vUjKdVkvruTOE6W0hzZWhcfVAy53a0pUJ+uzAViT/lu2AfKEIRDjVzU
         z0T81AZc02cQY594q3ORSRiz/B6Xvx5CmVoIpoDlyV5WaiWgGCqMjFQ6Y9YqisThFCNB
         iEBwfdXQgjZj4zqEetwkNmsiOQYMdNe+s8JNRCKG+l16NY9+loFGIhyUho6MUpqU6bBx
         HTXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        fh=4cHJsBh5752mbZe4A5oLLvJ2PbYjfnpzGwNzSZ+nQbw=;
        b=WJ1PD1n0EueuD8ONxrNgBkRowHjmGlLKCKDwHk/xOZfhrVyDfi8H07fxs8wjGVtsNo
         p1ilZ303rNyhJi8CqsQrxBXxyoYDT+7Z7o4ECE8GUgrWxxJSuBVBxUzBjFBDh/ZcAYhk
         pECCp6/cmE07GoPkKUg/EQCNX1H+1YtanS/KBeA70HZU3qZFM959UofJWN+C8oocMw7p
         vo/Ll8Yn+UKhiM7sntAjzaG7SzU/uQlagM8lpIwdQJeGQaRHc5vL7pgWL2U6w1qCahtz
         fMxbZO5IywdsOo36756PplT+u2KbV8hrBO7SgGUtpKmax9D5oj4p68ZenZoX0nHXOzz7
         bMIQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676173; x=1798280973; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=GFLDz/wOpyrxAHBnDChsiqINQyWXoFk5kuZuBSoo2OhdAe0fxhRWMRAZ8bbd6gMReh
         rEl9q/SWq5bdRex9mDOr9SNmZOdUCt7GivIM/l0nOYXOoi/3/ZRnA4h+iaxGBtEnIV5l
         0FMjLNSSOtzVxdcljbRNHk5ZYm50UL+RuEh4Hz/flWIWWJ/gPkvQ/mdmaCu39c/m1Zjp
         wpR465jqI7fYDwuMiSnEcU7L9QqoANE80OY2/+988ezMzqlgEltoL3U9sOaRzZ2S9trs
         yx0GW4Tm6lsLNGrrkUrF9eGbaz3zTDxoSv4miLH4Sz4/7DFCFb2hj6k9242fQC5c9pe3
         uvgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676173; x=1798280973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=DiPmuMnxjTT2Pf+zdbYCsR6Mpal5ZRV1MaajpyB6mxD7Zu3ESzQqJ60KFDoQHukEKY
         rELiJ+EHHGatl9R0xIsh05zv2tZCdIVoBBiuIa0zMLhMs9ihVGXL3fayNZOLpm6Zieti
         no3SiO02v4giZpcA0kk1HntyS3LtuZuKtDmy0tpSZltMoMRVlHYkqeAxcHF1YJM0zWq3
         Pp3i6WLdc+FAVFGUrFzPt0O+m6MLsUYiLSpBb4UikZ47YJ1O7HwaoszLw6G2nVzMw8Oe
         24Z7166apJDXhoL20vhbbNpf5ImkUTwYAJripW9ug80hVs8yAKmyU78HdsVdjf7i90Xb
         cN7A==
X-Forwarded-Encrypted: i=1; AL+hErHUusYGRvAZkdoLj6uIIstClGJK7i96hlaQ+rsej0N9up6PxG7uIynVP8bIyxoajHqHMpQt5GTaohs0Jw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHpmRdiTnzXrOq72lYzUv8GWYNy2zfecSEtdLh52qdvFizQq+ED
	agbyYvvy/L7XIs7nDa9LygTkfMh1te0MLL94nE3SkC9//tsLH0Ku8DegJ0xlWDTEzxhdE8VUnAa
	ocIV/avjAeko1BxzpB30ptdxMfmyaJpE=
X-Gm-Gg: AZFdTZfihy1l4MglYnZDf+S/08fMV13nWq9CVe/p2bDDq+HPHgLkWKKgwKPTI6ffQFC
	pNOu0H1TtSKBQUyXdKDZiEy4HwiMvzk/iwMHwp0y3rNQJjba6qz1hI26n5844HaFmRQAbA4OerM
	8I41ygOs7IW16smt41/ybg2XuugQMZvhA9DxHFLBKGaaCcfTTBdjNcaKd/zakbGjRj/AtEHtYAS
	0PeF7fcmwEzTQih5XUCa3uB+1zAP6Amua9W4dq5YY2SoOvP4kJdd805AiGwVKATvng2JumGR77h
	pLW3AHjSfle+9MIc6Z/OiJCpGlFrbwiBNanL+n5hzdPt6JgQxe5AOb/T/9+NmIpO/Nlw3mSZ2XG
	5ZGah6HZVInqrAWza95EAEPpQpyNL09dkaPAw70iFyIO08B0E5RMWgsPhpKFg7YfkuCLZ4l6OL/
	pnVV0CPqdBxXcHHPjiSHjNdTxkZRyKOlrsgRPHYTi54QR/p03gHmXvN2ZW1QDorFDUxTyROh7xw
	g==
X-Received: by 2002:a05:6a21:e097:b0:3e2:9187:4679 with SMTP id
 adf61e73a8af0-42cb748d869mr1282296637.53.1797676173263; Sat, 19 Dec 2026
 02:29:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
In-Reply-To: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
From: Seke Kazuru <kazuruuni@gmail.com>
Date: Sat, 19 Dec 2026 12:28:57 +0200
X-Gm-Features: Aa3M54pAY61HigwpMaPzlyTs49CNynu-t6nJfulZxa4Oq83logubArKo4gkt3KA
Message-ID: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Rob Herring <robh@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_022934_811123_FEB09834 
X-CRM114-Status: GOOD (  25.28  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUm9iLAoKVGhhbmtzIGZvciB0aGUgcmVwbHkuCgpOby4gSSBkbyBub3Qga25vdyBvZiBwcm9k
dWN0aW9uIHVzZXJzLCBhbmQgSSBtaXNzZWQgdGhhdCBwYXJ0IG9mIHRoZQpyZXZpZXcuIENvdWxk
IHlvdSBwb2ludCBtZSB0byBpdD8KCldoYXQgSSB3b3VsZCBzdGlsbCByYWlzZSBpcyB0aGF0IHRo
ZSBmYWlsdXJlIGlzIHNpbGVudC4gVGhlIG5ldyBrZXJuZWwKZmluZHMgbGludXgsa2hvLWZkdCwg
ZG9lcyBub3QgZmluZCB0aGUgcmFuZ2UsIGFuZCByZXR1cm5zIGZyb20KZWFybHlfaW5pdF9kdF9j
aGVja19raG8oKSB3aXRoIG5vIG1lc3NhZ2UsIHNvIHRoZSBwcmVzZXJ2ZWQgc3RhdGUgaXMKZ29u
ZSBhbmQgbm90aGluZyBpbiB0aGUgbG9nIHNheXMgd2h5LiBXaGVuIHRoZSBLSE8gY29tcGF0aWJs
ZSBzdHJpbmdzCmRpZmZlciwgS0hPIGRvZXMgc2F5IHNvICgiaGFuZG92ZXIgRkRUIC4uLiBpcyBp
bmNvbXBhdGlibGUiKSBhbmQKZGlzYWJsZXMgcmV2aXZhbC4KCklmIGNvbXBhdGliaWxpdHkgaXMg
bm90IHdhbnRlZCwgd291bGQgYSB2MiB0aGF0IGtlZXBzIHRoZSBuZXcgbmFtZSBhbmQKb25seSBh
ZGRzIGEgcHJfd2FybigpIGZvciBsaW51eCxraG8tZmR0IHdpdGhvdXQgbGludXgsa2hvLWJvb3Rt
ZW0gYmUKYWNjZXB0YWJsZT8KClRoYW5rcywKU2VrZQoKT24gVGh1LCBEZWMgMTcsIDIwMjYgYXQg
NTowMuKAr1BNIFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gT24gV2Vk
LCBEZWMgMTYsIDIwMjYgYXQgNDoyMuKAr0FNIFNla2UgS2F6dXJ1IDxrYXp1cnV1bmlAZ21haWwu
Y29tPiB3cm90ZToKPiA+Cj4gPiBDb21taXQgOGViZDJlYjg3ZjUwICgia2hvOiByZW5hbWUgS0hP
IHNjcmF0Y2ggdG8gS0hPIGJvb3RtZW0iKSBhbHNvCj4gPiByZW5hbWVkIHRoZSAvY2hvc2VuIHBy
b3BlcnR5IHRoYXQgY2FycmllcyB0aGUgS0hPIGJvb3QgbWVtb3J5IHJhbmdlLAo+ID4gZnJvbSAi
bGludXgsa2hvLXNjcmF0Y2giIHRvICJsaW51eCxraG8tYm9vdG1lbSIuIFRoZSB3cml0ZXIKPiA+
IChkcml2ZXJzL29mL2tleGVjLmMpIGFuZCB0aGUgcmVhZGVyIChkcml2ZXJzL29mL2ZkdC5jKSB3
ZXJlIGNoYW5nZWQKPiA+IHRvZ2V0aGVyLCBzbyBhIGtlcm5lbCBvbmx5IGZpbmRzIHRoZSByYW5n
ZSB3aGVuIHRoZSBwcmV2aW91cyBrZXJuZWwKPiA+IHVzZXMgdGhlIHNhbWUgbmFtZS4KPiA+Cj4g
PiBUaGUgcHJvcGVydHkgaXMgcGFydCBvZiB0aGUgaGFuZG92ZXIgYmV0d2VlbiB0d28gZGlmZmVy
ZW50IGtlcm5lbHMuCj4gPiBBIHY3LjMga2VybmVsIHdyaXRlcyAibGludXgsa2hvLXNjcmF0Y2gi
LiB2Ny40LXJjNyBsb29rcyBvbmx5IGZvcgo+ID4gImxpbnV4LGtoby1ib290bWVtIiwgZG9lcyBu
b3QgZmluZCBpdCwgYW5kIGVhcmx5X2luaXRfZHRfY2hlY2tfa2hvKCkKPiA+IHJldHVybnMgd2l0
aG91dCBjYWxsaW5nIGtob19wb3B1bGF0ZSgpLiBUaGUgbmV3IGtlcm5lbCB0aGVuIGJvb3RzIGFz
Cj4gPiBpZiBmcm9tIGEgY29sZCBib290LCBhbmQgdGhlIHByZXNlcnZlZCBzdGF0ZSBpcyBsb3N0
IHdpdGhvdXQgYQo+ID4gbWVzc2FnZS4gQSBrZXhlYyBmcm9tIHY3LjQtcmM3IGJhY2sgdG8gdjcu
MyBmYWlscyBpbiB0aGUgc2FtZSB3YXkuCj4gPiBUaGUgS0hPIGFuZCBMVU8gY29tcGF0aWJsZSBz
dHJpbmdzIGFyZSBlcXVhbCBpbiBib3RoIGtlcm5lbHMsIHNvCj4gPiBub3RoaW5nIHJlZnVzZXMg
dGhlIHBhaXIuIHg4NiBpcyBub3QgYWZmZWN0ZWQsIHNpbmNlIGl0IHBhc3NlcyB0aGUKPiA+IHJh
bmdlIGluIHNldHVwX2RhdGEuCj4gPgo+ID4gVGhlIC9jaG9zZW4gYmluZGluZyBpbiBkdC1zY2hl
bWEgZG9jdW1lbnRzICJsaW51eCxraG8tc2NyYXRjaCIsIGFuZAo+ID4gbm8gcmVsZWFzZWQga2Vy
bmVsIHdyaXRlcyAibGludXgsa2hvLWJvb3RtZW0iLiBSZXN0b3JlIHRoZSBvbGQgbmFtZSBpbgo+
ID4gYm90aCBwbGFjZXMsIHdpdGggYSBjb21tZW50IHNvIHRoYXQgdGhlIG5hbWUgaXMgbm90IGNo
YW5nZWQgYWdhaW4uIFRoZQo+ID4gcmVzdCBvZiB0aGUgcmVuYW1lIHN0YXlzLgo+ID4KPiA+IFRl
c3RlZCBvbiBRRU1VIGFybTY0ICh2aXJ0KSB3aXRoIHRoZSBsaXZldXBkYXRlIHNlbGZ0ZXN0Cj4g
PiBsdW9fa2V4ZWNfc2ltcGxlOiB3aXRoIHRoaXMgcGF0Y2ggdGhlIHByZXNlcnZlZCBzZXNzaW9u
IGlzIHJldHJpZXZlZAo+ID4gYWZ0ZXIgYSBrZXhlYyBmcm9tIHY3LjMuOCBpbnRvIHY3LjQtcmM3
IGFuZCBiYWNrOyB3aXRob3V0IGl0LCBuZWl0aGVyCj4gPiBkaXJlY3Rpb24gcmV0cmlldmVzIGl0
Lgo+ID4KPiA+IFRoZSBmYXVsdCB3YXMgZm91bmQgd2l0aCBhIGNyb3NzLXZlcnNpb24gbGl2ZSB1
cGRhdGUgdGVzdCBoYXJuZXNzCj4gPiB3cml0dGVuIGZvciBhbiBvbmdvaW5nIHN0dWR5LiBUaGUg
aGFybmVzcywgdGhpcyBwYXRjaCBhbmQgaXRzCj4gPiBjaGFuZ2Vsb2cgd2VyZSBwcmVwYXJlZCB3
aXRoIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQgKENsYXVkZSBDb2RlLAo+ID4gQW50aHJvcGljKSBh
bmQgcmV2aWV3ZWQgYnkgdGhlIHN1Ym1pdHRlci4KPgo+IFRoZSBpbmNvbXBhdGliaWxpdHkgd2Fz
IGRpc2N1c3NlZCBkdXJpbmcgcmV2aWV3IG9mIHRoZSByZW5hbWUgYW5kIGl0Cj4gd2FzIGEgY29u
c2Npb3VzIGRlY2lzaW9uIHRoYXQgY29tcGF0aWJpbGl0eSB3YXMgbm90IG5lZWRlZC4gQXJlIHlv
dQo+IHNheWluZyB0aGF0IHdhcyB3cm9uZyBhbmQgdGhlcmUncyByZWFsIHVzZXJzIGluIHByb2R1
Y3Rpb24/Cj4KPiBSb2IKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cmlzY3YK
