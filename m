Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5099B606A682
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxtnqMfI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=nXvlW6IB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pf3cBZBJ5/P6P+y/Uqc5eWcVyvbMC69nRj6RCiZP3gg=; b=oxtnqMfIrmqzfEbSV1XshAWuE9
	iBd7jYRndlGSFh0hIafLlvU6j56lysM4U5grRjNWaidcHPP6AoBgndTkrMN610tr/3UGLTOW+GOGH
	DxYg/UR4gA+sFQAlyoPJjycvCQkUJuWFJw1FNkDpsI/RQ8bO6OVQosKVFy8DHUMLO/bUQtPpbvWLy
	E7V0sL2X0TVYDpmrkfWyN4tWMgG1zAoNgz8o9NHfrkKZzVkW8rBuFX6CLRb8NMjpXQolGWRChlCMZ
	/8FiVMbyNoD40rs6ns6U63uOQ5S+yytlSjuvMgxgJms5xIgLMT7aYK7bXiupaEPktAzFpvjhzPtsT
	5B7ovM+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjG-00000004mLL-3zQW;
	Tue, 29 Dec 2026 23:35:43 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYe1q-0000000AQax-364T
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 06:41:26 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfSp14wYVz5BNRx;
	Wed, 02 Dec 2026 14:41:13 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796193673;
	bh=Nk2BotYOcJMCg5b89y5G9XJ4yfq5/EZ7KTqIucs36NU=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=nXvlW6IBsXM9Mk3sZWZ552Q1bxX8LypWAkrNwfXlOQBWDtQv0QoGPoP45gw8gSPf7
	 0a6V8DTXRmvLXSfoP5HohcICHAD7OD18reti1nA4Nw5CrRPU+9L5v6y/NtK981enkQ
	 kG4MdO8W81zRqHVA3uxaXXW4TpYgSld5OQI7XCQ65QJfXqUVYEWRz7WXHJvJ8P0MNc
	 Aemx4TNbUp+mWq3fU4FcTQZlKXB7xHWJJJeL+GHttkSrNhcd+7sE2kHUK6CNIEF88J
	 j7V3Ybm+MFs/oW+rFINH/Sb+faMvwGoXfB+6zJb26R/nzhXV3ewLDU7xGkWmVgHGlC
	 +daLvcmDBh+bw==
Received: from szxlzmapp04.zte.com.cn ([10.5.231.166])
	by mse-fl1.zte.com.cn with SMTP id 6B26f2B0088756;
	Wed, 2 Dec 2026 14:41:02 +0800 (+08)
	(envelope-from lv.yating@zte.com.cn)
Received: from mapi (szxlzmapp03[null])
	by mapi (Zmail) with MAPI id mid16;
	Wed, 2 Dec 2026 14:41:04 +0800 (CST)
X-Zmail-TransId: 2b056b0fbd8071d-81516
X-Mailer: Zmail v1.0
Message-ID: <20261202144104862oYZpnUM23F5vsEV9JvTNb@zte.com.cn>
In-Reply-To: <32cb9e2e-2d26-b219-62b5-d2121b0c3fb3@kernel.org>
References: 20261120145117988UPrFJYA461pgTds3xOCwH@zte.com.cn,20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn,32cb9e2e-2d26-b219-62b5-d2121b0c3fb3@kernel.org
Date: Wed, 2 Dec 2026 14:41:04 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <lv.yating@zte.com.cn>
To: <pjw@kernel.org>
Cc: <conor@kernel.org>, <pjw@kernel.org>, <palmer@dabbelt.com>,
        <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <corbet@lwn.net>,
        <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <liu.qingtao2@zte.com.cn>, <he.yilin@zte.com.cn>,
        <ye.zhihao1@zte.com.cn>, <zhang.cheng35@zte.com.cn>,
        <hu.shengming@zte.com.cn>, <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAyLzJdIHJpc2N2OiBod3Byb2JlOiBBZGQgTGVhcFJpc2UgdmVuZG9yIGV4dGVuc2lvbj8gZnJhbWV3b3JrIHN1cHBvcnQ=?=
X-MAIL: mse-fl1.zte.com.cn 6B26f2B0088756
X-TLS: YES
X-ENVELOPE-SENDER: lv.yating@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 02 Dec 2026 14:41:13 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0FBD89.000/4jfSp14wYVz5BNRx
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_224123_309820_F7CCC06A 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:31:00AM +0800, Paul Walmsley wrote:

> On Sat, 21 Nov 2026, lv.yating@zte.com.cn wrote:
> 
> > Thanks for the clear explanation.  I'll drop patch 2 due to lack of
> > real use case for the extension framework.
> > 
> > May I ask whether patch 1 (LEAPRISE_VENDOR_ID) can still be
> > considered on its own? 
> 
> Seems like we might as well wait until something actually uses it?
> 
> 
> - Paul

Thanks, fair point. One last question: could it still be accepted as a 
vendor ID entry in vendorid_list.h, given the JEDEC assignment is 
official and the encoding is verified? If you still prefer to wait for an 
actual user, I'll drop it and resubmit with the consumer.

Best regards,
- Lv Yating

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
