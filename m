Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D887606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EWrOJG0R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=PB2z9M43
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O2nU5+agN807jitVWHlz3XGI2OrlA9tgiSpQrYku9M4=; b=EWrOJG0Rs+D2S0gt++TCGCxoDb
	RgJmlflUjPw6/WYc6xGv5RRP9aWFj0fJU06/FCk8H/ye+kCMEmEwmiB04Vx94VMAom1LdCzzgzJqU
	4aYczazeXXNn5Ggl/sV2VuchsEfDQ/9yqyNcTTo8TmjpmCm836hu+T2VAgjjOybkQ6me1gcUa5v7l
	kFpBOdSTEqwlUAvsVFtddHmb21iXM22akEjpr6QeZnBTsPqI9wpW+AJ1I7okIPa5KzPZQBGMw1HkW
	JlpTGCGZBWAYNU1Wt8uA6xBZfFZX650CUbE89w0bqTGTHLeJ8aUE4ofM6Fi3eBcLLHB/Rpy6gThJt
	rhO1BnRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUjt-00000009OqS-0bCz;
	Tue, 01 Dec 2026 20:46:13 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xQcbH-00000002Il9-11v9
	for linux-riscv@lists.infradead.org;
	Tue, 10 Nov 2026 03:32:49 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jNsfb25lkz5HKfr;
	Tue, 10 Nov 2026 11:32:39 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1794281559;
	bh=tfgADndfGoUNK2Ro5HGDGrNmlb6U9tBz0qPeA6uhP0s=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=PB2z9M43gVirgpU42kVqKjEdL2C8uUXfYGr+bTJFRucc1mzJFnd7QkwrWo8UnEQkJ
	 JBaVxnweLDK1eVBetyN8mtK2cONtYwq+KCt7PC8lvbwB/9epCmms+7cOBx0mIrCAdK
	 eFWqVwvsXkzwW1FlS/7OhF+xi7m6QmdUwbiKQ38KOyToHpYWVWfXl/21u5n4jNKptg
	 4XPYfMXkSasnZa3Leq61YaiqQ+pbkNj8gjXSV/0vKRprRxoyGtMMdcB3RIJZsx89Hk
	 6tJyyAe4xGqd2c5NbO3aEd9QmRJRt7sZoXBm6eDwLy5jNcieucsFc7u8I2Eg1P2YCD
	 21ZjSOMO0Fkag==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6AA3Waw1025458;
	Tue, 10 Nov 2026 11:32:36 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 10 Nov 2026 11:32:37 +0800 (CST)
X-Zmail-TransId: 2afb6af29055dbe-e081f
X-Mailer: Zmail v1.0
Message-ID: <20261110113237323lKLmgDYxxItDh5XxXWnRP@zte.com.cn>
In-Reply-To: <179425602306.3711751.12136281369535948110.b4-review@b4>
References: 20261106234751020Egf42VCVVlsSC_Msov4HO@zte.com.cn,20261106234756882V9wUQNCEZAYUGTAbexMSL@zte.com.cn,179425602306.3711751.12136281369535948110.b4-review@b4
Date: Tue, 10 Nov 2026 11:32:37 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <broonie@kernel.org>
Cc: <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>, <pjw@kernel.org>,
        <samuel.holland@sifive.com>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAxLzVdIHNwaTogc2lmaXZlOiBmaXggZGl2aXNpb24gYnkgemVybyBpbiBjbG9jayBkaXZpc29yIGNhbGN1bGF0aW9u?=
X-MAIL: mse-fl2.zte.com.cn 6AA3Waw1025458
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 10 Nov 2026 11:32:39 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6AF29057.000/4jNsfb25lkz5HKfr
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261109_193247_586165_AAE2483F 
X-CRM114-Status: UNSURE (   8.50  )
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

On Mon, Nov 09, 2026 at 08:27:03PM +0000, Mark Brown wrote:
> If we did genuinely end up with a speed of 1Hz this results in only
> dividing by 2, and we then truncate this to 12 bits to fit in the
> register which feels a bit risky.  We should probably handle the
> overflow if the result doesn't fit in the mask.

Agreed.  v2 drops the 1Hz substitution: when t->speed_hz is zero the
maximum SCKDIV value is programmed directly, and a valid speed whose
divider would exceed the mask is clamped to that same value instead of
masking a truncated result.  The normal path is unchanged.

Thanks,
Shao Mingyin

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
