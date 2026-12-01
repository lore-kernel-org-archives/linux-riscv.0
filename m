Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0662C606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ngBRoJIA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0SUvLLL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kPa78ivhf3dQ9L4K9lk4iSMezzp7GnUjgPRrk3t0P+0=; b=ngBRoJIAnpHh9p69rnbB35hKFQ
	WasAviawl1GasL5Wv0Hgg3n2JfUN4oJ5Pq7Fk123AvV10vageLIV3hUjIEtD+rgeMLTZ8VQGg8Wjy
	rz456ke2O1eQMy3DYY5vhWamP+NY90aejkVWMS+nVbvA08z/Cp0Ris7TO5FIOFEPo8iMRnKe6QARJ
	RNSoeQP8ztOmxgx0l9NMJSXGCWoPrAXMqqFEU2aPNNpN6jHVTQ+sHa3r3pJe7ssK/7ZgCKgTvFOMt
	ui4YdTlxL3OykZx3grRy1hWPusgAU9GGNDJ6RaO0nKlJb2mlYwinr1jnfajalkOO7avmi2ZqQi7cc
	rElD8g6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR1O-00000008mMj-2rEA;
	Tue, 01 Dec 2026 16:48:02 +0000
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR1J-00000008mLK-3m98
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 16:48:01 +0000
Received: by mail-lf1-x129.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so1117591e87.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 08:47:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143676; cv=none;
        d=google.com; s=arc-20260327;
        b=S0nHzZ6+zvb1Dv0m0WR+yT/i6Se1U0k4L6v+GB4eqVkIlv8p/jZ+JNcqqr2II8pHat
         weTK1CifRhWbdfXpOMGwDYWwg8WReZg/ODwRcSlUvDvCuzPh2BDdMJmxyym4o15Bgkmy
         4NVRDOjVSlRlj2QWTz8ADs+d8cKKEVMLZZQfwUF4NaaMJczCx5fEV95jXL9ZhaGzEaOO
         XMJL1GHEYuNVnZgczI+9p93OfbOLP5KJQmUVR/AI9nPfJF/g9+xYGY5r2fkqkCCF5Ogq
         ltjrFIcIAqHkmVZDsnriuUwfCtLyvDmaNaMYGXYReltfcVW3KDqjXuNBwtWKATYxmtwv
         MMgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        fh=7mcFGljqoeorimwgqBSxTmLmu1YRKG8VMV47UNc27To=;
        b=d1QHKgsSCQldz8KGa5MNMnWQZHZ5JV4PFV38PCBCSCyCydOoKULf2lEOb2/JIolZuP
         0EcjXa25pO0eUtO5DH1jIjxOSHv942GbOSQxKoa8nJmzgNlMFPnXHPc1c2i/uZvJQ37x
         MHtXft/O7ztBdDEFJzjMpE+dFhH4An+XHBuzkNdBGKEfXmZl7MjM6cs4EUFeeQwpmx53
         yE2Rrr+AY8GVgIY4ezdGS0yC98anKi+nGAPAlmeuQLkxhli5Vmks6qb6lX40/HJlgYS9
         /2Rn0Wywp1+R5i2PUvmoul3oMi+RM5XJCu77EIZ0v9X89T46djU5llLiSZWZ1faPY68Y
         jvMA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143676; x=1796748476; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        b=I0SUvLLLSe+cNO3a2oq4W4rws7U6PriOIETN0h2TWO+vhflQEnB68buHuAPiCrPoSz
         b8jLzK64MwkoSA8+V6yxl8uYSaY7NDUL4e2xMql4pPmsgdzJkATqWoLkDnHTrKoX7U2n
         J1wzDKC1EIkFCiWTTiwC2DOzIcNz9kmb+NjnrnEb6pZHvNuE8+65FKlhKM4YR8KpfWYj
         Hat6JcLnHV4AqQYXQNAS3/1Om06qXCWA0yX1sV7dcoGCdggINBIUaD7jod+Z4HRPignB
         jhp6KWpkYNu/cIV4bu5kIU6tqTSUux1KdDVvY1sBcHDIMdPG9ZB9ty6nSB6M+RSGH4Qw
         bWzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143676; x=1796748476;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckFOfiq2r3Wf68T8DvPVqXGZmc8fN7V7M+2hm+YwJYE=;
        b=xpYe8X0jZXYwHa0txreSlHyKzuGVAbWKY00KbWMf/KE8020yzPlnx1T1DHTjQlnkom
         bg39b2jHyg0BhVIGf6nVqb3QTCjvsYTSgiTxbxINla4oC2bjtxbgFnMbntAdCfHufRN/
         CyRf0GUA77/sew18cvJc8v7bgI5tpcCVd9OEE5i1I6oLwapV4hl7rpoFL5eq1mOPFu8t
         HPP8ZpDl+dklQu1QmWK1+uKmnmC+gSsQuhykaVUkHaOJH5KyfWezLlrl06BEbh4l0KEU
         9e4qS+FA2J6P/hgr5y4sJkN0HfCnv59JuIM+S/FX076R2TTEYfLROmi/KpXBROYN7bj0
         qEkA==
X-Forwarded-Encrypted: i=1; AL+hErFieP2ZUvc22pUgL79nU6YdruedBR1/VdUHSrtCV9BL+zGKVNjl8poqUO4+tAwsrwIjvdTFYlapHpaMcw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+qE8+oHyGmwte2zb36ZK/17t7KpSGGJNhfAcsJUiYaTafYvCVc
	6i3CCqylFb8DGeK9DcqpoV1YgWvhypIZB/4fAhiwRXIrOueYP+staROacdh8eelhwmsErmvXAZJ
	v08zbJ2nM5ebrq4ViecXr/20qoGgHGy0=
X-Gm-Gg: AZFdTZep/M9VYlao8PAcaTiyYqCRcfhBfz71Wtlv08oxxM4Lk9JZyN3HzAVX2AsgOxs
	A5AcQiQoJ49PQsuTtMclsCoYaBVk2ncF9LljcvEfF0Di0lRKVMVQ2bkM8kb/0ahohF0hD/Wlha7
	vF0qDF+qOZtWFx4tY8G9k4S52ZFN1H2PfqMl8A3eva/ku3dnForah0hUsvg0JhhRLb13QN4ruGw
	bjVsWT2Aj6PwaSMslR5d6kwC82ftJtpOltcpAZ5SJEMwxVdhQ08YwkgcBl4hZ9kVRuf0cYRs8so
	Renk5IssoTwlzcE2NDBSCWVroEngFAR6CEaJblBeYIQBG861f1EH1uMHJFZQaZyJafGI581DBWN
	YyUj2nczBNykQsLnqiiHeoiJAdRNHuL1Pjg+iQaBQEA/hzQGLCiG+iVZ2SiJhIMcfj8qLSLMq/w
	G0AS0+wMprK2Hdk+9pwNKFJ2bvrrE2w+W9H9ddUGfqk50WpOEhhxig3DJbpUMXKaPkeTji6Redi
	C5iJ/UQbpT4gqPbcm5RprwucvoFgwq9DCK+WdF7+vy846+RtkEKdXvhkAUcynUqPYqSO4th
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr14521695e87.2.1796143675505; Tue, 01 Dec 2026
 08:47:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org> <20261118224826.2491684-2-tomo@flapping.org>
 <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com> <20261201.082537.1734709958249065100.tomo@flapping.org>
In-Reply-To: <20261201.082537.1734709958249065100.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:47:44 +0100
X-Gm-Features: Aa3M54qoTjOmt-UAvF7YkM0aRGp4e20ZKRAmI50X1ziQ6X8mIlRX-YwyZkjKmYQ
Message-ID: <CANiq72no0asnodyCpN=xTFACiT1DDZzO4VvuYZJYfU0+45h3dA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and div64_u64_round_up()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	fujita.tomonori@gmail.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_084758_417344_7A649E8A 
X-CRM114-Status: UNSURE (   6.33  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxMjoyNeKAr0FNIEZVSklUQSBUb21vbm9yaSA8dG9tb0Bm
bGFwcGluZy5vcmc+IHdyb3RlOgo+Cj4gUmlnaHQsIGl0IGlzIGludGVuZGVkLiBGZWVsIGZyZWUg
dG8gcmV3b3JkIHRoZSBjb21taXQgbWVzc2FnZSB3aGVuCj4gYXBwbHlpbmcuCgpUaGFua3MgZm9y
IHRoZSBxdWljayBjb25maXJtYXRpb24sIFRvbW8gLS0gSSBrZXB0IGl0IGFzLWlzLgoKQ2hlZXJz
LApNaWd1ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
