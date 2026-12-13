Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79AF606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kuZnXlMG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc95C4fz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XfF8dnhkOxALOacQJYWNTgllvcbkQUf45FGfszg8KWQ=; b=kuZnXlMGemIxqNdlIHwvmcr4yy
	mfQroq8BQPHlCf+w9dNw9k1cjXszcUB1zSYoQybiRL9f06scIZw76/jgGCRIqlHeG/+nR+PG7As85
	ffnHWyDlAb1Smo9DtAcSqBlz0Pnk4w+RtChvCA9v+w1XmYyb7TOX5Vsm4g+j342oIS17Pgb0K/Crz
	+p8mlBaAOMk0e/Xou+oBHL/BlGxBoWCBM2LMXTBDw/Vs4o17IzdSy4oCExASXc0+AbHauGWQOtXhx
	aEd+FaXA59gYRUwY0t5L4DvdDWQDmrJG6P1Hk7Tszpy/voDW1IbMNrn/7vHdVduj7aUR9JtrUCp57
	AHRs0U8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0H-00000005Wed-0HB9;
	Sun, 13 Dec 2026 18:08:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzk-00000005Voa-2zAT;
	Sun, 13 Dec 2026 18:08:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC5A461F13;
	Sun, 13 Dec 2026 18:08:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3402A1F00936;
	Sun, 13 Dec 2026 18:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185303;
	bh=tWKhlMcn0WeiGye7kp7xKvVlMihVX2c7Y/BUOx7WEJw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Mc95C4fz/xJfVoqQxc46q2Nz7uGwWDbArw1osOXSSbue5L1WvcPeEqYleR/iTjTlI
	 LomLRUFG4jJ+d3zsTqM7luRAVnLnd/mZOccZpl7i/VlKfq2MQkpA9QMELXPhYam9wg
	 +462NezEIizdk9SUr5MnzYIWSbwtdfEX0d1Cmx3qfQ9pKbSNHnLIaobTqcOb+ppLio
	 1oFF5RM6ENsNS1tg7IranuCmJbxajRIp7eqwCzsEmwFn2dT0Go3YHOGEABUh22k0jP
	 KCG7axSN1PZotpAv9zCwa3ma1Vpg8z41OSR44hZSCdqK+4tSM+MZFcRXIM/HCzDoom
	 sQYiTywreLgCQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-10-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-10-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527477.320979.5511363096538140929.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=478; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Ig9ZMnMRlgxkrxDsPEgYQ+TUNey3c+ToYbdYgIzRIb8=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGse3wHIEjxkFwNvRo5sJAJtOXNinkQJUR/LL0Bssw5Xm1PBR
 4kCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrHt8BAAoJELt3KEzbc3rezmoP/0K/
 RCxUwQ3SFfQQ+Lyaf5n4GYPRLFBIgIG6qA3laAceZPuAYdjlZUACZJy9Ry5P/ZmF0AjIW2pPllI
 rnN7sxtu5Ovljvor8IBaWqtVQbFBX0DEWR1EJBsdg/4vp3HvOA31N6BhqWuiBW8o5NieK/iLpVD
 0VcrhqWvO5XlOJ9NlemYkYUc7x5J3DqTqaZCnQ5yssj9sBFZ9ssxcebXM0WRGZfCyB1iNfDZMiL
 D+5jQWUWpkXdM8XCIwCNGYdg62TBFpxOI9DYq3xjfrko3QanF/8YYqgGybwWgqz3qvsgAAPLSuU
 z/oc9Wl4EPlR8gSsET/BY7799Q/ZFxl5tpE+fgMzwMyrPEM+Ik2vv3BSOMTBplBoxl+8KOi1nY1
 lExdyJCK6EysHwRym2z1uPFPlRrXw5GGyQVLtVKNwRUzRE9IW25pYvWalyRPPapTRjTj4Q/9HRg
 7XAcpotW4vapazbn4WT7Ao9Rb79RYfTpD8za1O/Vr4fLNHFgB7ewqqLqCJ2+cEq2/gfoCghChA7
 rFDlJPAELQmh0xVYbLEjShrkT5bvRXYuMAde/7UaubqGauTequonB50tdaUWIEJAFFes9Zh1aUw
 WUY50OToLR/fHa2JTXu9x9St5JJNO/uYYdrxFyYw/kMzkLTzh4YcG2Poga7m4uHDqTM5XVP+uRF
 MxKJr
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:46 +0000, David Matlack <dmatlack@google.com> wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
