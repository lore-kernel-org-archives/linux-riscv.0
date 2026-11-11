Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D552606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TCa3zI6N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=eAoBbMAS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SVokd1sxOp+k4jQESQpLZY+2D7uLDMfdNjv8E7IMq6U=; b=TCa3zI6NDt5a3I43+koqk56qdk
	gqiPzuq+NvNfVZ+PwYQu+/kHgwMhGvm5D3ur/29DFGl2M0Pd0Sul8m4sbMSxrAnAnZ23mKUHOT0gs
	q/fLZYiPsU+hhVUXycck4KzD4gzvvWEZwjg3KFnyWcCApI69HCU+y97WrkYHw6Gtw697++f1V1rXM
	hGOLl80a5FqUiqw4R1HmMW3Y7aWnvZzUUyeTIt1egTjKBnf08+qB5pPI1kygNEodZRkdFX1UZJ4gy
	MTDeOzj57aTfi39EFcewcx9ixardj7ORLxUpoDRHg5Yg6G5R0XFTa8S22RQPgqCxwfiJ0ERqzBrGs
	zi9xMXvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUk5-00000009P9A-44p7;
	Tue, 01 Dec 2026 20:46:26 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xR4kC-00000006Cnc-1kcN
	for linux-riscv@lists.infradead.org;
	Wed, 11 Nov 2026 09:35:54 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jPdg56bjMz57DCp;
	Wed, 11 Nov 2026 17:35:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1794389745;
	bh=w3j3cNawfjDJRW8+MRWQVmp7Yo3Fv/Bg3hClJLQO6Vk=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=eAoBbMAS0GmGVj5klJ1an/hw/rSboMqaDHoarmeuBnn2fNWppu23QDNfsThL/U9op
	 8h4L2nFNCMUGW0x1pF2KTTD5vwSAxlagXoz6qk9No1tmHri30XrBaxMSf2zX6Em2GL
	 CafLmxgASwNFyyCohtju9mpotlRmMsDA7MuAUfvtmbRHYtzieNba+ULjgg66avmVy2
	 f28I9yTGF23osyj8NjfX/hrUyvVNg74s8vztQ7IEXlkGps3gzFSxD1/sYcMJJ+sEWr
	 sno6G6P0UAwNfR/q8FXlImsW3f2fs5wxSMnQjQLbc2aE3yA2pTy0M1kh0Ht/HreEu1
	 umExu+btjsoGQ==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6AB9Zavn046750;
	Wed, 11 Nov 2026 17:35:36 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 11 Nov 2026 17:35:38 +0800 (CST)
X-Zmail-TransId: 2af96af436ea81e-e0888
X-Mailer: Zmail v1.0
Message-ID: <20261111173538744olygdw1tI0iforgdR1O_1@zte.com.cn>
In-Reply-To: <b3828c22-e7ea-4858-96b3-51ecdfee3a89@sirena.org.uk>
References: 20261110225741763HzyrdGiR7ZOAU1NiFmCCZ@zte.com.cn,b3828c22-e7ea-4858-96b3-51ecdfee3a89@sirena.org.uk
Date: Wed, 11 Nov 2026 17:35:38 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <broonie@kernel.org>
Cc: <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>, <pjw@kernel.org>,
        <samuel.holland@sifive.com>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2Ml0gc3BpOiBzaWZpdmU6IGNsYW1wIHRoZSBjbG9jayBkaXZpZGVyIHRvIHRoZSByZWdpc3RlciByYW5nZQ==?=
X-MAIL: mse-fl1.zte.com.cn 6AB9Zavn046750
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 11 Nov 2026 17:35:46 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6AF436F1.002/4jPdg56bjMz57DCp
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261111_013552_923782_50F9CFE0 
X-CRM114-Status: UNSURE (   4.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------------------------------------------------------------------------
On Tue, Nov 10, 2026 at 04:04:06PM +0000, Mark Brown wrote:
> you've resent two of them as independent patches ... I'd discarded the
> old version waiting for the new one.

Sorry for the confusion -- my mistake.  The full [PATCH v2 0/5] series
was posted at 23:34 +0800 on 11-10 (UTC 15:34) and supersedes the two
standalone mails; I see you already found it.  No v3 planned.

Thanks,
Shao
--------------------------------------------------------------------------------

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
