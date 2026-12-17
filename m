Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E9C606A32E
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 10:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y/517e2Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=GFHEFwCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lBPnuat3Xtq7F2qmhFQmMxC+DbTReGt5Fkpo+8VYc9o=; b=y/517e2QSUeMuqKFP6GVkUL5HT
	Bhg5SQmFtJZz5V1r+FMaKkYdvxAOu+27cmVAp8UxZGYgRu7aG3jaIehPx+yx7UYqTzofFK5nEzrGb
	Vxmo2rrT21Lu3Thkct28tjT3PSd+xpGpwG22FGEBIQAQdgv+M+mfWWQaGVItIkjeaRaUdRa2NcW3n
	esp2RqE2CTCbArdSijW5yekIAH2Zkw4dHei8zKeedAhqitxYPZc0ghU1BZsga8AJoERbLa1oJuf1V
	rw3yAgJmdddSNe/oe2BPw3cBnDLUjLc+RZmyNA0PGCaN6HiBSOZXquarUwOKXj2lSKyidrO1EPK0X
	QFLg8n3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8YH-0000000GOrd-2DHp;
	Thu, 17 Dec 2026 10:17:33 +0000
Received: from smtpbgjp3.qq.com ([54.92.39.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8YD-0000000GOnn-3mG6
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 10:17:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1797502597;
	bh=Vx/687+ddza6xx8YWazrYTtsItHYtpke8CmRfnA4AOI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=GFHEFwCsxi84O9oR7DT8uZMfWl462lWR1LUPZV7YO/75Fdex9aQZfmP0uVfAaOulf
	 BdR1IrfG9VlwxZziJA0d30SHLSjBl309lPqXa6pIe2qv2los/v0Ig9utOAzNllWr56
	 QPjvtDfTlYGdWdrYT5N2/0xZczQGKdsA55XSvyWM=
X-QQ-mid: esmtpgz14t1797502589t94c673e5
X-QQ-Originating-IP: eRTCE7qA7LkPFsm3zhN1rspBUfDg9qAvkQHcphXx5VY=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 18:16:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10438083604493038623
EX-QQ-RecipientCnt: 31
From: Gou Min <goumin@linux.spacemit.com>
To: Krishnamoorthi M <krishnamoorthi.m@amd.com>,
	Greg KH <gregkh@linuxfoundation.org>,
	Mark Brown <broonie@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Gou Min <goumin@linux.spacemit.com>,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	spacemit@lists.linux.dev,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor@kernel.org>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	YC Hsieh <yc_hsieh@aspeedtech.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Akshata MukundShetty <akshata.mukundshetty@amd.com>,
	Maciej Lawniczak <maciej.lawniczak@intel.com>,
	Wang Yang <yang.wang@deepcomputing.io>,
	Yixun Lan <dlan@kernel.org>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [RFC PATCH 0/4] espi: introduce eSPI bus framework
Date: Thu, 17 Dec 2026 18:16:25 +0800
Message-ID: <E70E1778B3DBAA62+20261217101625.2492362-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fc08b0f9-feba-4635-b029-f1d865f0112d@amd.com>
References: <20260804115259.4065638-1-krishnamoorthi.m@amd.com> <9FBAA501C911673B+20261209141920.770591-1-goumin@linux.spacemit.com> <fc08b0f9-feba-4635-b029-f1d865f0112d@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MfScvG0jKq/APLs74ldEMOqasX1lKtSwm4oerEd+V/S1ABW26AYATCsE
	4TjLooLkXXgdQgN3l64YebozZksKHZj5b47W5IvYqRdVT0+5piCsQgZGKrAK0E8Ecet7lrt
	HNotO5RDm10aEN9efFX/7LPHdeA8cHeRrcUcARo1NAK+Es5KknIxRohwoMiZZ1V8LUW7v0u
	7y1bovu0WIghB5iFTPxW22QIx5Dw6uwultlUXaw8ELJZX5edE327DVOimWWaDaccZgdInSf
	4HCorpcLMv/69bgY/b9dvpLjo6fFgqsrd0RG1rJCmlbVpDerbPa4X0AYWa+1XGIf5PNiY4m
	pAGEHL/tAl98HjubiyMgn9DWhk9VF/S6PCZ7314XQul8xYJxfqWwG8w5jkjOQvlubQRpV+S
	3CrFwzYrD0DORoMSM5u3m9W9JiVT0MGfU/XwFZC7TiIX0TWmkIVRef7kiv1SGdNdUJGTqUX
	cObDLjj890Pk3v0eKkxnVVjLm9dZVPkuY24sAeusSTulLMYzurF7INfC0VAGlisYi5XbpMR
	rg0mOq9+bDE4OEeGBi7y3WiyEb83a9SIaqdmZcl7BTYI2AlRawOLG7ZpFzH31JFJViMd7mN
	6gKbnJDyp7e+Kv0GX1CgtoZe5L3PhZgGmkcOKJyo01wegmMjadfWbUAZHqtyPsI5650PLNJ
	hfyLjn68/4RZBuucsE5V25Qw/cSC962APmuy2YkCVOb1d+2ixiHvksHLrpU3h/lUJsvKTSQ
	RG5K2WzH3yEnOhdc462bXYC75twu2k6ZTlyC7ofbJaCrXalQiwR2CZb+tyCaqfEOHlAkmYa
	iN3LUpzHqBYcZNF7dDCFucjdCeFxnBC/jujfTIwRo4lca4LUXejZmwi5H0n62IAWIidlTV2
	gibs8+1xuj8KawpHaz6uQbjTGkFkUPjbm+VsjL7zqt6ev7Un24vhiUAta15htQUNH2b/kUs
	kw0f0uaG+d3eAewA52hz4+Z3oMFxxs1Jqkjw1IeVpWiEbKSUb1fpv3CqocbfY3wkOnHiFcS
	tK039TQ9mm4IADV4bO+u6ECkJG49FZ3XHvFSMwUO/mNzJ/Y3UVC/DkueSJPlpgxvRklXOeA
	osKUtt1BW5SpXruFu3DFpk=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_021730_586340_DCB3E72A 
X-CRM114-Status: UNSURE (   7.47  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krishna,

On Thu, Dec 17, 2026 at 02:58:45PM +0530, M, Krishnamoorthi wrote:
> Yes. RFC v2 will be posted shortly and I will Cc you. It reworks the
> series based on the v1 feedback: a per-Chip Select# target with one
> device per channel, a per-channel tx() boundary with channel semantics
> in the core, and a direct ->event() callback in place of the notifier
> chain. Collaborating on top of v2 for window accessor APIs would be very
> welcome.

Sounds good, thanks for the update. Looking forward to RFC v2. Once it
is posted, I will review and test it on SpacemiT K3 and help follow up
on the window accessor APIs on top of v2.

Best regards,
Gou Min

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
