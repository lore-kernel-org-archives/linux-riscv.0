Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9719C606A32C
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ik4LsBOt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4CYkNqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=amQoQtPyJPSAApqm1+xP5pBUP5mrD4ocVL1g8zKjzlU=; b=Ik4LsBOt8olGX/0b9kUjUlJr2m
	Z6xcm2Ga14UbQbtuJiOA9hBv+2AlfT9W/psMtA+Fqr82gw6nBZhfujyvT/irdRCrxk+YFRf0cxotQ
	kAovE6KU2/mujq0DZnjqnQ6DCZoPSxACJ9PfXgNm+Txh5JUwAxzzONukmoQgRDpChlsn09F/mSHMI
	G6eFbhp8GxWWHLG0Dz8iVlt/yjAl1zwRlVZ2zKFBiV1Kd1aVPR+myYPvZizqe+GTrl4WeF6BtlGfn
	qMjcTiFPmsD881QZHmIcAo6oj4nbwfyhmql4ou+pkC94/pyG8xIRUTErBE+GP7aW+SrCh7wh3fA89
	b5s/kIqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9S0-00000008Joc-3xfS;
	Mon, 14 Dec 2026 17:03:00 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Rw-00000008Jo1-3GAE
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 17:02:59 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1907878eec.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267776; x=1797872576; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=L4CYkNqi1Kygys7XaNCQLQGWYKE6n2js+6ScfdeWwZKsJbEFiePkX+ZCJRRPtu3V4U
         BY6O37Nb61QY32yfupYpvBt71uU6QrIUu0Eq9knLGLqgP0gjBThjq1Ux6zbis8HYffC5
         fSe+V/sqcctcn5Ns3WuVKLdjF1Kq51EPNXgwU5drrIlp6y5jioZN+Ta9uhddEYN/CHCn
         BUS2j7+LMPTwbs94tnyFbk5IlPDQK7FaXVh84HHiNIEHhTZ/NLIa6oc904UzXxaf55+m
         T5vqQ53QgGOtCYWZ4uvEoiBaZIF/g9IZ+9fc81d7IRWTkJ984/rh2pXiYH9IGvpBhN1y
         G7Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267776; x=1797872576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=rNwJEPoaX8uuHbUlc+NuT6GKDtMizOq/90GTm7wb8eo1J0anABAdWtG+EEQkKpIX6K
         Jf8PoDSrPAuCq/+Twdknw8Z9lf9dTSQz1yfooU10KHKjIkyKejPUnQhsPnfaE866fKtC
         M6gxPVFaHwOCwAeGpjQjx3V2lcNctP4inhV01uLwqf0zJvbQ5fJzHziQ/34mbg6CiUSu
         e1oyqdxKTC6YdY7HsGS/isYWERlIV6rPXrVDmyaNyzHWXiADTMDeHabt9SqyVpZwQ+37
         yMf/yz3+150Kvu3KL9M9mfpiRbu6pKu86yEIZPxI0qH5obVIeaND4qRq2ZDDEZnmcNIq
         ItOA==
X-Gm-Message-State: APuU4Z+2ZdRjdI6FAw9X7UsERr3Os5A1KsQTyc/oxY+uZRZGqUZSfGow
	0HPrb2336HdNgKbl3uiCIu1Tz+ChY+jZbo/1gMIjyu+wdOK2eWrnxXHan4XvYO57
X-Gm-Gg: AZFdTZcbZBrgF2VBDbKJb0BQiQgSm9+ITe6x4Y5fJ8MW8p8oXQtC4rvPBj01sazJxa0
	BsoM//kDgXqTVkgSgqXRdrao1jRE+e9xS41lHGu8tWOhA17LvVf7q8bH5H0G9iIbM8zLL9tPqMz
	ixXTOvhDYg38gY9/a4CBQ8mkiYkcCgThQXIYTHDEmzanLTUQl2vcrRSDIzBOqmQY7cX4TMc2B8d
	dsAFH03d66DqYdNiBFP1NJAZdFQGYMv5M1/U9gbdu56yEMFKi6ShjlgraM95TV0N+JzyThEJV0u
	VAIBXPpjC3vocrsWOEbQId9nnfHQ6DgELOlabQTtHg5mHtBRCGQ1Gh2MULsFe9Fv7sKLs79Hdje
	Eb3lDPqNMaLilQ45ZfXH3iKCcM3JVz+FihjHuTBUxHwUdFE5Pny3IuOoTXnvkj8k1RSaSg0J5Rk
	IcVFRtsGEp6LC4vWZbYz7gVafeJxFmwHebJV62DxeGOu5k1EebvFEz4i3vSVxYcsFzW3BS2qMJw
	6mUzCc6Rqs1D898Bkzjz3pCbON1inb9Y0rhv69tkXTo6IEkHu4DPNv6QvN0e8t3bf00tEHZYBSA
	fHeo+sq8WMTKUNzs8FGgjps=
X-Received: by 2002:a05:7300:f10a:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-389fc803ae9mr7401655eec.1.1797267775247;
        Mon, 14 Dec 2026 09:02:55 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:02:54 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] riscv: release shadow stack on failed fork
Date: Mon, 14 Dec 2026 14:02:48 -0300
Message-ID: <20261214170250.341275-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090256_833478_41B712B5 
X-CRM114-Status: UNSURE (   7.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UklTQy1WIGhhbGYgb2YgdjMuIFRoZSBhcm02NCBoYWxmIGxhbmRlZCAoMDc4ZTEyMmYzYmYwKS4g
Q2F0YWxpbiBzYWlkCnRoaXMgcGFydCBzaG91bGQgZ28gdGhyb3VnaCB0aGUgcmlzY3YgdHJlZS4K
CmNvcHlfdGhyZWFkKCkgbWFwcyBhIENMT05FX1ZNIHNoYWRvdyBzdGFjay4gQSBsYXRlciBmYWls
dXJlIGNhbGxzCmV4aXRfdGhyZWFkKCksIHdoaWNoIHJpc2N2IGRvZXMgbm90IGltcGxlbWVudCwg
c28gdGhlIFZNQSBzdGF5cyBpbiB0aGUKcGFyZW50J3MgbW0uIFRoZSBhcmdzLT5mbiBwYXRoIChp
b191cmluZywgdmhvc3QpIGluaGVyaXRzIHRoYXQgYmFzZQphbmQgdm1fbXVubWFwKClzIHRoZSBw
YXJlbnQncyBzaGFkb3cgc3RhY2sgb24gd29ya2VyIGV4aXQuCgpab25nIExpIHNlbnQgdGhlIHdv
cmtlciBoYWxmIGFuZCBkcm9wcGVkIGl0IGluIGZhdm9yIG9mIHRoaXMgc2VyaWVzLgpUaGUgb25s
eSBkaWZmZXJlbmNlIGlzIHNldF9hY3RpdmVfc2hzdGsocCwgMCkuIHNoc3RrX3JlbGVhc2UoKSB1
bm1hcHMKZnJvbSB0aGUgYmFzZSwgc28gYSB6ZXJvIGJhc2UgaXMgZW5vdWdoLgoKdjM6IGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJpc2N2LzIwMjYxMDI4MTU0MzE1LjEyNzI3MDUtMS1p
dmFucndjbTI1QGdtYWlsLmNvbS8KCkl2w6FuIEV6ZXF1aWVsIFJvZHJpZ3VleiAoMik6CiAgcmlz
Y3Yvc2hzdGs6IHJlbGVhc2Ugc2hhZG93IHN0YWNrIG9uIGZhaWxlZCBmb3JrCiAgc2VsZnRlc3Rz
L3Jpc2N2OiBzaGFkb3cgc3RhY2sgbXVzdCBub3QgbGVhayBvbiBhIGZhaWxlZCBjbG9uZTMKCiBh
cmNoL3Jpc2N2L0tjb25maWcgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDEgKwogYXJj
aC9yaXNjdi9rZXJuZWwvcHJvY2Vzcy5jICAgICAgICAgICAgICAgICAgIHwgICA5ICsKIHRvb2xz
L3Rlc3Rpbmcvc2VsZnRlc3RzL3Jpc2N2L2NmaS9NYWtlZmlsZSAgICB8ICAgNSArLQogLi4uL3Nl
bGZ0ZXN0cy9yaXNjdi9jZmkvc2hzdGstY2xvbmUtcGlkZmQuYyAgIHwgMTczICsrKysrKysrKysr
KysrKysrKwogNCBmaWxlcyBjaGFuZ2VkLCAxODcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigt
KQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3Jpc2N2L2NmaS9z
aHN0ay1jbG9uZS1waWRmZC5jCgotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJp
c2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yaXNjdgo=
