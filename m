Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6792606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QZvfAa7C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=nNZ5OnAH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=plAb8g0G618EatZBK3KcfK0nmaUDYjyUiwLbDyS3QeI=; b=QZvfAa7CPL149O912MeTqilvQf
	GMiZCtIbX187iGDhsDLztMZ29WZWAIociBSOrIZoT3/Gix5K0zUuTGWIQ5uh+tWymnfYvo5LWkNtA
	qrruNcRzAC1histzWYGIsU0dq8XcZMAdiXV+g2RCzFU/OhMII4Ni3hO95cI7N4n+HvtqCFkLeQQEQ
	SZ/md3075RjkUcuLldEOSsmY/Azx7qVbC80rwfZr1mS7CERSLqPElTh+vkkBEkYKYM12GnL0Bzj2L
	usK1jpyLSX1xKs//riVU/zSSRFc5gzccsjVZXmXJsxDkXTm4QWYXpqZ9jRnj8WU6aIHv90CaY+RRp
	w5GBCuOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUk8-00000009PCz-15vB;
	Tue, 01 Dec 2026 20:46:28 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xR4kc-00000006Ctd-3yIx;
	Wed, 11 Nov 2026 09:36:20 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jPdgh3Bhbz8Xrrc;
	Wed, 11 Nov 2026 17:36:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1794389776;
	bh=nISwyAkGwW+5KPZlR7klQihrMRsBcil/fLEMXbhFKD4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=nNZ5OnAHag8nUux3OqaAPxF0FgodwUuM+fXu930K4eh65z/WUE57yeP1m/sPkaZI+
	 hphq+2+TWAyEnjdQlpV96pK2XZlRu6UO/aIJxlHHcPSuvJSg2xcC8NqFOTXDvI/bwp
	 wKck/wb6/7RQ7DWuiIHzFiGExKfkTwIs9UuLhHl3Emgpx8VwT26cMWHmg1IXAbATZ8
	 y2/8E2NNu7H9SJpzFQCoPWqN1LISATzo+UHKh/rBf5eSuXgYVGU089eGR86FzF3+mw
	 1nLyfdFAsSm29v5qCOE52czapW95/Psbeq3fOE8xVt+yO9ckpZZdIEKSPsaVNMoH7p
	 RetWLGHWc1yMg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6AB9a7km008108;
	Wed, 11 Nov 2026 17:36:07 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 11 Nov 2026 17:36:10 +0800 (CST)
X-Zmail-TransId: 2afb6af4370a4f9-e655d
X-Mailer: Zmail v1.0
Message-ID: <20261111173610100jiAz_Z1qb0aBv45pMvy3c@zte.com.cn>
In-Reply-To: <b8b3dd8e-7d66-4d8f-87f8-c88148334ebf@sirena.org.uk>
References: 20261110233450305Smji446Uhvoxa7r8SHEgl@zte.com.cn,b8b3dd8e-7d66-4d8f-87f8-c88148334ebf@sirena.org.uk
Date: Wed, 11 Nov 2026 17:36:10 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <broonie@kernel.org>
Cc: <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>, <pjw@kernel.org>,
        <samuel.holland@sifive.com>, <william.zhang@broadcom.com>,
        <kursad.oney@broadcom.com>, <jonas.gorski@gmail.com>,
        <bcm-kernel-feedback-list@broadcom.com>, <anand.gore@broadcom.com>,
        <florian.fainelli@broadcom.com>, <rafal@milecki.pl>,
        <linux-arm-kernel@lists.infradead.org>, <sven@kernel.org>,
        <j@jannau.net>, <neal@gompa.dev>, <asahi@lists.linux.dev>,
        <ryan.wanner@microchip.com>, <nicolas.ferre@microchip.com>,
        <alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAwLzVdIHNwaTogZml4IGRpdmlzaW9uIGJ5IHplcm8gd2l0aCBhIHplcm8gdHJhbnNmZXIgc3BlZWQ=?=
X-MAIL: mse-fl2.zte.com.cn 6AB9a7km008108
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 11 Nov 2026 17:36:16 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6AF43710.000/4jPdgh3Bhbz8Xrrc
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261111_013619_167417_2C2070C6 
X-CRM114-Status: UNSURE (   4.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
X-Mailman-Approved-At: Tue, 01 Dec 2026 12:46:00 -0800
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KT24gVHVlLCBOb3YgMTAsIDIwMjYgYXQgMDQ6MTQ6MjFQ
TSArMDAwMCwgTWFyayBCcm93biB3cm90ZToKPiBPaCwgSSBzZWUgeW91IGFsc28gc2VudCB0aG9z
ZSB2MiBwYXRjaGVzIGFzIHBhcnQgb2YgdGhlIHNlcmllcyBhcwo+IG5vcm1hbC4KClllcyAtLSB0
aGUgdHdvIHN0YW5kYWxvbmUgbWFpbHMgZnJvbSAyMjo1NyB3ZXJlIGEgbWlzdGFrZSBhbmQgYXJl
CnN1cGVyc2VkZWQuICB2MiBvbmx5IGNoYW5nZXMgMS81IChzaWZpdmUpIGFuZCA1LzUgKGF0bWVs
KTsgMi814oCTNC81IGFyZQp1bmNoYW5nZWQuICBXYWl0aW5nIG9uIHlvdXIgcmV2aWV3LgoKVGhh
bmtzLApTaGFvCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgt
cmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
