Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EDC606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 27 Dec 2026 12:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oFEFPSxl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zs2mhre9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PMV5Y0ZtNPHZNE6GRm/N8sBLeo50TFUCO+qsteMyAXw=; b=oFEFPSxl95jieee7/LYYQHUdR4
	vZA88nWayA8j5vg6ntHpcUmUbQeS4v26YKYjAkXOWMr1Chz6U9+1FImyy+LZkh/D8YxXJfRdvLH/h
	qXtJmZP7hoO1tY5pSC6qEfCjxWhVlsfohU5rlIkLSyku/YXaJvb9hLJKKx5xFuvfTG6y6z3StT6uJ
	dRdC6F/WXkaXK9LziFFXkYF/wLhBVw0DTYOjpUv2efVnXGrKCgUjIitKA6krp/H7JvjMozcxSPpxE
	GTkd0ztqqeVWf3QSxbS8mGe6NFKjDnFrE9VbG0K8j9+J1Y4n5iZbvRp6Q9gnhF5Slj5+1l6TprwV/
	3+UKkjFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnQS-00000000ed7-0LSl;
	Sun, 27 Dec 2026 12:32:36 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnQP-00000000ecP-2rTM
	for linux-riscv@lists.infradead.org;
	Sun, 27 Dec 2026 12:32:35 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so49604f8f.3
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 04:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374751; x=1798979551; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
        b=Zs2mhre97E9r9v7U3YgfQwFMbrO3qNf3brTA/QLynoc7m94Bbx2YwkMysOSvfUylBQ
         9lP225AR0eQNeZymoYH0mjQCq1rNNJ1euiQ4HHA9Cw1J0+iFbvUhqP+GbWFMujECh3mN
         GMTtzL9pj/6hEGE8RmmHBRSMkIAt0w+SSbZcscOoAU5mu/cpfWPkoe83PQd0qA934KJJ
         8Mu3BJcUrvN0LlE7IgFIQ+yorbDqxn+up/8GUcTB3dIyIHQDjFtY0rrn21qM74TwAlop
         CRgsqN/c6vq9Xvh1RfyTNjiIGNRBqxIuMPjPrxUVSrFdbQ4WeKDqm2QSyHgDuCYovN+R
         eGQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374751; x=1798979551;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AE6sRlh0TNZlPGrh/6apkU++uuRW+dWb4kcAMC/Zgo=;
        b=lbIFBEPv8jNvYPbulXfUUUpWHxSIN1Phbw+OxG144q5/BkWwsIZduKYO9slEZABio+
         1/3hZC0Rl1VN6jFupuWEX4mlSp0R1J/f9NlXT/AglfJ/R1B73cQgd3Eiq6k88ghR1Zdr
         a9Gb3XrILrVqwZsnZBjDF5H7G2EhFD+RFiODJkmhjMpwVX8PlqWRp4sV8/Ny+d9GzjjA
         xn0C3c8ipOONY+6+mNlGnW7G1z1Z0oFT+80uL0kSCQU9D0HKbiG3oNmfO8LXgDRU1t3X
         ya/BvCyFGV9Ad+2d5YhrsS9hSKnCRKc8MObFru7ltfMvFI+asugXnEZME4VaTrfwYiOG
         OM3Q==
X-Forwarded-Encrypted: i=1; AL+hErFNF0AB3+3e4+IaT8V4PL0M7RbGdMp8KyxYSLOWZY3K2xisFhQVOyHBw4wq8g5RojavD+nphpLx+mbJiQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGefu9/MI76EM41uGFaJ0WooljNLlMxgIF5F9Q8hTuNbW3ErFPp
	+Yrf1kjy18GjkkA7ezo4kck/Uador4HGt7ZBnC/7bV6HrGhPMCJdVTbE
X-Gm-Gg: AZFdTZdBkJ5yYS1JCr02QSnegYi4CQN1QT2Sr+8uuuxdHJ3ZQm6Q/5/ClN2tgS5LBJS
	yQP2iuEVgVYbh4o+/H3Fhwep7IE4Zo26x0w3e4mbsOdwSwS6hOFCasOZRcyddtU6M6IxRWWKtcD
	h8bCTVvAMQcZkc787s0UL+IVWpvtdZyKd5narPDQZAnp2Siu8lZQk3sjGCy3+OT8u+lsJZ0EtyA
	8u1ogU0SCJjQ754ceJiLNB7pGP2Rv9KjmqxxM7c54pKgnj4SIc3vGX2hGjuwI4RdGAFOi7kRDJZ
	PePNE28oIK9vyhMI2qfVhQVAxc3M8ZJAYAgKThTBCn+lnLnIPF5qE7NdpHMRvDlgF4XbJPUhmAn
	ms5h2Q7OEKjp3cijm6bh8kYyS1B/wi9nzdYQd4Ml2Ib7816u+/CszyN0J4kUHLHDBRc65SlQWbX
	2puQy3sQztaJo231/2IcbKcodHwQ0H0P6LCMl7LPhd9/dhQ/pcsPEAt+yaMhtWLsUulUDHtpxvE
	Buu23tpaVi9HbMlyxSXtfVDT0K77ICmjr/8/T90T85tw4LrvjY6O7Uh/ZIWRW6zAzbIPZChVmJZ
	StrQ4eSw8SfusuvrXi9+J97xcqbUN9/D9PGB/AE+79eDYPJEYPP4ec7YIVieavFsp4HSvi6MphW
	1FnREaO5arobsRdp9lcZ2I4jvG1ARUO0J
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr273750055e9.1.1798374751207;
        Sun, 27 Dec 2026 04:32:31 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm448082705e9.10.2026.12.27.04.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:32:30 -0800 (PST)
Date: Sun, 27 Dec 2026 12:32:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: tan.hu@zte.com.cn
Cc: guoren@kernel.org, alex@ghiti.fr, aou@eecs.berkeley.edu,
 cuiyunhui@bytedance.com, dai.hualiang@zte.com.cn, he.yilin@zte.com.cn,
 iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn,
 joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn,
 liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com,
 pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn,
 tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org,
 wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn,
 yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn,
 zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn,
 zong.li@sifive.com
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit
 registers
Message-ID: <20261227123228.03335e23@pumpkin>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
	<20261226083806.1182153-1-tan.hu@zte.com.cn>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_043233_731113_384BD97A 
X-CRM114-Status: GOOD (  12.22  )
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
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCAyNiBEZWMgMjAyNiAxNjozNzoyMSArMDgwMAp0YW4uaHVAenRlLmNvbS5jbiB3cm90
ZToKCj4gVGhlcmVmb3JlLCBmcm9tIGEgY29tcGF0aWJpbGl0eSBwZXJzcGVjdGl2ZSwgSSB0aGlu
ayB0aGF0IG9uIGEgNjQtYml0IGhhcnQsIHRoZSBkcml2ZXIgc2hvdWxkIAo+IGFjY2VzcyByZWdp
c3RlcnMgdXNpbmcgOC1ieXRlIGFjY2Vzc2VzIGJ5IGRlZmF1bHQgdG8gYXZvaWQgcmVseWluZyBv
biB0aGUgY29ycmVjdG5lc3Mgb2YgdGhlIAo+IGhhcmR3YXJl4oCZcyBzZW1hbnRpY3MgZm9yIHR3
byA0LWJ5dGUgYWNjZXNzZXMuCgpJIGRvbid0IHRoaW5rIHRoZXJlIHdpbGwgYmUgdmVyeSBtdWNo
IGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgaGFyZHdhcmUgc3BsaXR0aW5nCmEgNjQtYml0IGFjY2Vz
cyBpbnRvIHR3byAzMi1iaXQgb25lcyBhbmQgdGhlIHNvZnR3YXJlIGdlbmVyYXRpbmcgc3VjaCBh
Y2Nlc3NlcwppbiB0aGUgZmlyc3QgcGxhY2UuCgpCdXQgSSBkb24ndCByZW1lbWJlciBhbnl0aGlu
ZyBpbiB0aGlzIHRocmVhZCB0aGF0IHNheXMgdGhhdCB0aGUgaGFyZHdhcmUKZG9lc24ndCBoYXZl
IHRvIHN1cHBvcnQgNjQtYml0IGFjY2Vzc2VzLgpUaGF0IGRvZXNuJ3QgbWVhbiB0aGVyZSBhcmVu
J3QgYnJva2VuIGltcGxlbWVudGF0aW9ucy4uLgpTbyBhbHdheXMgdXNpbmcgNjQtYml0IGFjY2Vz
c2VzIGlzIHByb2JhYmx5IGJlc3QuClRoZXkgYXJlIGxpa2VseSB0byBiZSBjb25zaWRlcmFibHkg
ZmFzdGVyIHRoYW4gZG9pbmcgdHdvIDMyLWJpdCBhY2Nlc3NlcwppbiBzb2Z0d2FyZSBmb3IgYWxs
IHNvcnRzIG9mIHJlYXNvbnMuCllvdSBhbHNvIGRvbid0IGhhdmUgdG8gd29ycnkgYWJvdXQgdGhl
IGNwdSBjaGFuZ2luZyB0aGUgb3JkZXIgb2YgdGhlIHR3bwozMi1iaXQgYWNjZXNzZXMgKHdoaWNo
IHRoZSBjcHUgbWF5IGJlIGFsbG93ZWQgdG8gZG8pLgoKSSdkIGltYWdpbmUgdGhhdCBhIG1vc3Qg
b2YgdGhlIHdyaXRlIGFjY2Vzc2VzIGFyZSBhY3R1YWxseSBkb25lIHVuZGVyIGEgZHJpdmVyCmxv
Y2sgYW5kIHdoZW4gY29kZSBsb2dpYyBzdG9wcyB0aGUgdmFsdWUgb2YgdGhlIHBoeXNpY2FsIHJl
Z2lzdGVyIG1hdHRlcmluZy4KCkknZCBndWVzcyB0aGUgbWFpbiBpc3N1ZSBpcyByZWFkaW5nIGNv
dW50ZXJzIHdoZXJlIHRoZXJlIG1pZ2h0IGJlIGEgY2FycnkKaW50byB0aGUgaGlnaCAzMi1iaXRz
IGJldHdlZW4gdGhlIHR3byByZWFkcy4KVGhlcmUgYXJlIGFsbCBzb3J0cyBvZiBzY2hlbWVzIGZv
ciBnZXR0aW5nIGEgdmFsdWUgZm9yIHRoZSBjb3VudGVyIHRoYXQKaGFwcGVuZWQgYmV0d2VlbiB3
aGVuIHlvdSBzdGFydGVkIHJlYWRpbmcgaXQgYW5kIHdoZW4geW91IGZpbmlzaC4KSWYgdGhlIGhh
cmR3YXJlIHNwbGl0cyB0aGUgNjQtYml0IGN5Y2xlIHlvdSBjYW4gYXNzdW1lIHRoYXQgaWYgdGhl
IGxvdwozMi1iaXRzIGFyZSBsYXJnZXIgdGhhbiBzb21lIHZhbHVlICh3aGljaCBtaWdodCBiZSAw
KSB0aGUgdmFsdWUgaXMgY29ycmVjdC4KCkRhdmlkCgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcmlzY3YK
