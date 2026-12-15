Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A161606A321
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GKayecq3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxuvEdK2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JVoeBs9lvG4mENtQRysi8aDEmFaMWgEuY8+4I6loUD0=; b=GKayecq3qHRHeEPDkd+0lJjQuG
	OxD+6okfZNkM5lb0TJqsmHjfz8GRsudkBhG4+5AzvH5vqo+79cWzYpsAu2KkiXhyboU2NeHmJzlp4
	W9uRtzxC6XjyvTYExAJUBUY9CrlmJIXJm8OYa42/jy7ZPekPCuqyy2/bqqZVuI3Rn98TDF3klll11
	esY4lloNKNx+E5uY2EjUUeos5pDbAfi+2yerhblOHHKTvlnujsJy3Glrs8nmRettK330/l/4s7COE
	erQP1F5p9j3V7/AZRW/C41TsMvkmOWVhBtQ1m9CGFThnOMtYBoySjnOwrM7zR7fCHe2EF10EuD1J6
	o2qGd02Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQx-0000000Bs4H-1h3S;
	Tue, 15 Dec 2026 23:59:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQt-0000000Bs2t-3qzH
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 23:59:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29BCF6257F;
	Tue, 15 Dec 2026 23:59:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C081F01564;
	Tue, 15 Dec 2026 23:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379186;
	bh=vqnJ560tfDZWpg9ZE1YUnQS6gFrydU0b2u58dcLHoyY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QxuvEdK2HYbcKyqBbq3iXDNSvQZXM6C/WmArgcw9s5fkjJ1sEUTeTD4UGwMhrRZ9O
	 BuZo5o9Bl8Hhs+8m9ZHtswKcQYNM5j4qpwvoqTAev5jHkU9vj2ikC+GchUU9WBihe/
	 mWpIlESjj1IwktGLwgY3QGrHv4aQhRUU+r7ZAvWM2gQ82WSUUiJMpRMur/xrbjHHi2
	 x1O0DkROjQwykp82CBrWilp25gEz9dyLDVRNDr3wq1PKzeB2DEwRzXqvy33cG5zcmg
	 1L7Ix2DXZqoLqSxqoTKFp3HEgZerkCr+D1avhrfsST9qJGOWVEKJPxLrNd/pRmmUMj
	 HHdtdaTC6pFhg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules
 in vmtest.sh
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
 liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Jordan Richards <jordanrichards@google.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <tatashin@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917283.3358903.1998699569059842648.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=623; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=pSYTrxtv1HokuDrymNVkMKJq5SwzHPyAOIv+mxWx6S0=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRqOR79TQckNzVE2N5e9yOgo6pc731bQReys
 0YhXPSmYeGJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUagAKCRC7dyhM23N6
 3ro/EACnioUxbFSdlK94w+VCEbKix82dS/2x23wNImhLs8MBB1DnJo24RKVm/Sq5gEMb2Mlfm1G
 x+ebpWlqU+3HfKEo7QHGCXVOnEMwG/UdIr6P052HXon0MMUWi9sVui3w6ufimP7Dw0968yWF18N
 YUmvaif00Z4AS5iSt4uGtOaG6lklNyglpAGv8hcWzln/CrV9VnuFK3j5yTve2HtgmAd5GSYy0Ql
 SWZcIe77H6n3SautY7p8b8g351vaeSbVGH0ulf8YLFlPNX8tkfz1t3bd09fEqhTms2+zdiHsBI2
 yiTxgF3vWxRAQbnwZI5ZVgYRoRZgbHT3/wMFWWsdce5dVQt5E17evrZhWgOHw9u5Y8I+40UydEJ
 lIGsIyItjEwwito4XkDZp4BDVKC0EHrRmug1wk02jZqzOUxyqhJYnv/P8ZDjytG5Wo1a2Z5EvOy
 SqEkT7XngyfhWGvy+IvUq2moHSv0KA4dAJEisMpECerzJC3c2MAUBCpUx8P4ZRUSZl2qqRR0cR1
 pLms95hzFeAFrHNievQ4Xx1ssOZLF8aKIT65dX/RDAH1mNUGkbJXuDhPIkFmuvWN8bK2cn55wh9
 ehVCFoVkqhlLxFmCaCVsYuNcUZKDhlMIxp95HyDVnNeGStGxStU+SKpzVJQeLynGiky8deWErgS
 Pbiq5WN/X5zLo1A==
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 18:29:26 +0000, David Matlack <dmatlack@google.com> wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
