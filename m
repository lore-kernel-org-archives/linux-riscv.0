Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80A7606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GczR4OHt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Y2TxFbIY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7u82FwwxRQM1cpNr1U2HRzURPb2Cc0s72IMEaK7ZLlU=; b=GczR4OHtYZ79LjKZbnquwDnyZ4
	9o6FDSt4fQm+ed4P3WVFEZ3Rjg+wFv0RHCnf6LpUaT71ibkm3UAfkgrtJi/L5jF7IH0fCBJKkocNs
	utMFZPL9G3D6tCh9kSOM7Gmf/4sa5o+SA6jl9mpWtrwy9JIYRP42Vz18o+C3JuSOptN189td6DAl2
	XK+hPWfIMiixV1gk/7jkQOBwfpt9ucpLZpfdoQZ96ro8zLJ85v3Iaw6UobeU5oSRftufW3YA0JBa6
	FjBJgCeLaM7fptn9jXqe8Lbp2gmiiboDgwlhsZOFMN8zeuJAjRoZ8mJbzTF50HEZzkQJ6KQB7BInV
	rueNcZwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe3a-00000001x8E-0RVp;
	Sun, 29 Nov 2026 12:31:02 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe3U-00000001x7L-3KGs
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:31:00 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-492690dd5daso7351114f8f.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955455; cv=none;
        d=google.com; s=arc-20260327;
        b=jTEtH5OtGysqa7OvCxd7pT/JpgOHAukUSfZCxhWrfcIbGxr3AChvx42ROCpdN4lslY
         fmESUIpHPCLlJbJdW+MKmVB2avulQfTdgrHf3KlNfdbfRJnwtgdE/1Pxq4JnJN06kdU5
         UuNt1Us2S5t87E4V1Paj6UwwpM+NB/qIODcj3z/M8xb9oV+q2oQQiV/Xt+6fU1bRb7/X
         K/NGpU/Rjsrw15ZWuCY1IelF2bnqVVUv9+lkqnmh+UVF/0axM/Bceg2AwvMSerODcuwu
         mn0vxQZd/LtBzlkMeQh1kG9M4mBob1K/lfNAzCm5lXEQ79ZiRcyXSxkS1GBM0IUc5MAY
         DLKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        fh=H0gFtPeDXwFpTvXtDoyqBnAa6OSTIBubNBQ1TWx7BBE=;
        b=XtkJkwKfSAqTI63fDQLWoctZDb2bx6GpR+Q/CA6Oel8+oFe4e17zMiqubL4GR/ArxJ
         ZyXqYsUSzwXvfEDpUXT3GB6X/yDMeg7kuwkhCQcJBt04uGWHHbThtvwHmocVblSP9KaC
         lnxWUm8cb8pV6tZQTSPnfOJIVk8geuR8aomoHQW7JY5CBwjxz3gQaXZ6l6kd5FkfLIBp
         HzxvCaAs7dOmGIBETXL/rBbIpxge5GJgMR/o3oaJUHvv5KZlJUfkYrCT/X/7CC5J9DFA
         p3cFCMOQqiF5GTIl+ctu74dAiKLc+bemiPEz0xBryL4IZI+LUzmr2RQarY2bc78ZmIBW
         V9/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795955455; x=1796560255; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=Y2TxFbIYwWw4O4yuFej2FEorbMJQNFo/kASs/S5B77Ayr9DGSI8RtYRd3ve14eXJOi
         ThNsH+33WSYr1K2PHXxK2p6vceQBg4ooYYmBha9J/cjNsLoz51wEH/H15O5ZwdE899a1
         /qfX7OSOMKYZGLvvdsIkMuIGwRNeO9iyexRMdj4w7bl7oomlrzqrDfUMxmqgs8Mp/Vz5
         oKQRjpQ4IyusTf6Yc0773HIuzOPhmdVBcV+AHy9C01dd40UvFbKH7ZtKZaImk2tpx5mq
         qYR3rDPTAD6WZpC+8+Mh5g9cMrO6VoRI+b4EhRhb9A901HQerEqo+yomPgsEjN/FXdow
         73uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955455; x=1796560255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=u6Lq9UQCm1IT/9k2eOUVs5QfdujPg76FncM6cd3AovkW3zzzZ17tU58cCZaafCoSi8
         Di2JzkfLzSy9DKVK3uIdkinctaDlBPunC1WMKJXiHBhrwxDhIR5Z1cNwysUM35brB2cm
         gZRVZ4wcnIcwpzW7h4BZ3tYDDGRXES/+gRZml1B5X6AyyVKFGY+p31k/nX4gJUjHEZ8k
         HjyjbHN58Zn3XCTcGF4EoVwHRPIpAEp/RweL5z9RfqKBgkIWmVvaTMnPHh0U0yAnO700
         CR+vmkgIK0x+7e6IVbvZXwJdAo7GDwW4jrj592Ikc8ls1QZXFTGGjdTzrILNVpfBuZzW
         IaFQ==
X-Forwarded-Encrypted: i=1; AL+hErEkfymPQ5N7/kHl7UovSsVGfLElnUgRB8+fyCOwx4iUo/x26eLcffRYF6n2Ql4I/1nXdFhqYJbD7c8/Ug==@lists.infradead.org
X-Gm-Message-State: APuU4Z8EkQdNvNYoSsTV23Bnnn7mCVsSHooR9Ix+IS1Skf9tTSX4AXhr
	/g03IN22fGnZJZEx7P1Bhzam4pGODdfaZ53bDurhFWviMBg6SSjwMQA8gmCJtTbqONEMa4BgWsL
	0kk7+PVN2W6eYoE+8xXgBYSa4N7NRKazwTgag2RfDjg==
X-Gm-Gg: AZFdTZdirqQZJvb8NI3jHNRVzVc1SWQlX2T3kJvl/UIGg+FcwLxuHjgmdmtVL8W12gh
	z/w7u3M6/gZuJXHqEU1HVf036UOT/HYK7FRed2xKEi6SErAiz0+n9fD3OrZ20Idkia6RqlQr67x
	f35MipQpdT8dRIemEmDgBa3Ooqss6Wl4wj0OgPFqJUTnRsjlkIXLq5dyXX1fW6u+qobWgGZDQS6
	UADtt+fYG+ks3i3ZvPGm4M3zpJ7wE70ti13sDXCMVzCmap8HZ4+iZal7UBWY8xBN5q/vwyVu0ig
	zZwuR0An70+HIdZi74AjBeV7YnsrnbNjp5lKYVNe0qeI0/igKk+A5m30sZGDwl/cfpBh7bWCPRb
	SVYNZZnZdzaySFm1Ua5DRGRhw4TR/2QtEPn+W4G2D4AedcTJMtOGcnHq6XFzGhxbaWjhUkHZIRn
	I5CDdb5aeObUbFc/vqvLDmbD4Z7Tk/FYRntZa+PZfhXNB2dUVy7C3E4A==
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id
 ffacd0b85a97d-4ad0d65aed2mr56907660f8f.51.1795955454750; Sun, 29 Nov 2026
 04:30:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121173526.892344-1-den@valinux.co.jp>
In-Reply-To: <20261121173526.892344-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 18:00:43 +0530
X-Gm-Features: Aa3M54pJgJKRDM9QPYfjpCs-TbMMafWoGr_zMDxDfkslpjtv-ui2bnVyZOVpMlo
Message-ID: <CAAhSdy3kp3x7qcXkF48DXT7s8EKrEybEEcSpGqvqDjoTrbMuxg@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] RISC-V: KVM: Lessen steal time update overhead
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Bingyu Xian <shanbeeyoo@gmail.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_043056_848571_8AF7A3EA 
X-CRM114-Status: GOOD (  17.90  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgMTE6MDXigK9QTSBLb2ljaGlybyBEZW4gPGRlbkB2YWxp
bnV4LmNvLmpwPiB3cm90ZToKPgo+IEhpLAo+Cj4gRm9yIGd1ZXN0cyB0aGF0IHJlZ2lzdGVyIGFu
IFNCSSBTVEEgc2hhcmVkLW1lbW9yeSBhcmVhLCB0aGlzIHNtYWxsIHBhdGNoCj4gc2V0IHJlZHVj
ZXMgdXBkYXRlIG92ZXJoZWFkIGJ5IGJhdGNoaW5nIHVzZXIgYWNjZXNzZXMgYW5kIGFsc28gc2tp
cHBpbmcKPiB1cGRhdGVzIHdoZW4gcnVuX2RlbGF5IGlzIHVuY2hhbmdlZC4KPgo+IFRlc3RlZCBv
biBTcGFjZW1pVCBLMzoKPiBUaGUgYmVuY2htYXJrIHVzZXMgS1ZNIHNlbGZ0ZXN0IGhlbHBlcnMu
IFRoZSBndWVzdCByZWdpc3RlcnMgaXRzIFNUQQo+IHNoYXJlZCBtZW1vcnkgYW5kIGNhbGxzIEdV
RVNUX1VDQUxMX05PTkUoKSBpbiBhIGxvb3AuIFRoZSB2Q1BVIHRocmVhZCBpcwo+IHBpbm5lZCB0
byBvbmUgaG9zdCBDUFUgYW5kIHJlLWVudGVycyBLVk1fUlVOIGFmdGVyIGVhY2ggZXhpdC4KPgo+
IFRoZSB0YWJsZSBzaG93cyB0aGUgbWVkaWFuIHZDUFUgdGhyZWFkIENQVSB0aW1lIHBlciByb3Vu
ZCB0cmlwIChmcm9tCj4gaG9zdCB1c2Vyc3BhY2UgdG8gdGhlIGd1ZXN0IGFuZCBiYWNrKSwgbWVh
c3VyZWQgd2l0aAo+IENMT0NLX1RIUkVBRF9DUFVUSU1FX0lELiBFYWNoIGNhc2UgaGFzIGZpdmUg
cnVucyBvZiAxLDAwMCwwMDAKPiBpdGVyYXRpb25zLCBwcmVjZWRlZCBieSAxMCwwMDAgd2FybS11
cCBpdGVyYXRpb25zIHBlciBydW4uCj4gQmVsb3csICJjb250ZW5kZWQiIGFkZHMgYSBidXN5IGxv
b3Agb24gdGhhdCBDUFUuCj4KPiAgICAgICAgICAgICAgICAgQmVmb3JlICAgICAgQWZ0ZXIKPiAg
IC0tLS0tLS0tLS0tLSAgLS0tLS0tLS0tLSAgLS0tLS0tLS0tLS0tLS0tLS0tLQo+ICAgdW5jb250
ZW5kZWQgICAyOTAwLjAxIG5zICAyNjY5LjU5IG5zICgtNy45NSUpCj4gICBjb250ZW5kZWQgICAg
IDI4NzYuNDIgbnMgIDI2NzAuMDEgbnMgKC03LjE4JSkKPgo+IEJhc2VkIG9mZiBvZiByaXNjdl9r
dm1fbmV4dCwgY29tbWl0IGU5YmY0OWJiYzQyMiAoIlJJU0MtVjogS1ZNOiBGaXgKPiBHLXN0YWdl
IHBhZ2UgdGFibGUgbWVtb3J5IGxlYWsgb24gVk0gZGVzdHJveSIpCj4KPiBCZXN0IHJlZ2FyZHMs
Cj4gS29pY2hpcm8gRGVuCj4gLS0tCj4gdjEtPnYyIGNoYW5nZXM6Cj4gICAtIEFkZHJlc3MgQW5k
cmV3J3MgZmVlZGJhY2suIFNlZSB0aGUgaW5kaXZpZHVhbCBwYXRjaGVzIGZvciBkZXRhaWxzLgo+
ICAgLSBSZXJ1biB0aGUgYmVuY2htYXJrIG9uIFNwYWNlbWlUIEszIGFuZCB1cGRhdGUgdGhlIHJl
c3VsdHMuCj4gICAtIEFkZCBBbmRyZXcncyBSZXZpZXdlZC1ieSB0byBwYXRjaCAzLgo+Cj4gdjE6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjExMTgwNjIyNDIuMjkxNDM4NS0xLWRlbkB2
YWxpbnV4LmNvLmpwLwo+Cj4KPiBLb2ljaGlybyBEZW4gKDMpOgo+ICAgUklTQy1WOiBLVk06IE9y
ZGVyIHdyaXRlcyB0byB0aGUgU0JJIFNUQSBzaGFyZWQgc3RydWN0dXJlCj4gICBSSVNDLVY6IEtW
TTogQmF0Y2ggdXNlciBhY2Nlc3NlcyB3aGVuIHVwZGF0aW5nIHN0ZWFsIHRpbWUKPiAgIFJJU0Mt
VjogS1ZNOiBTa2lwIHN0ZWFsLXRpbWUgdXBkYXRlcyB3aGVuIHJ1bl9kZWxheSBpcyB1bmNoYW5n
ZWQKPgo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3NiaV9zdGEuYyB8IDY4ICsrKysrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCsp
LCAyOSBkZWxldGlvbnMoLSkKPgo+Cj4gYmFzZS1jb21taXQ6IGU5YmY0OWJiYzQyMjcwNDg2ODVj
NzhmOTdlMTQ0Njg0NTc2MGRmNGYKPiAtLQo+IDIuNTQuMAo+CgpRdWV1ZWQgdGhpcyBzZXJpZXMg
Zm9yIExpbnV4LTcuNQoKVGhhbmtzLApBbnVwCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXJpc2N2Cg==
