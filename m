Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B499660A3813
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 19:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ztTkJ8Yl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I6TuN/SF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=otsmlEEywT6hwTWdQ92ovrO5pFLth/Iuw9QRLDiVuDg=; b=ztTkJ8YliQ0ft46mvSSiWmivV+
	Nsc6OaPoLt/EiXucwmdyX6EfxGFqfJhohIrPsEtn0HT6HnCN6U9bl48CJ2Wm7DHbLPPisBVM79GaI
	O8ruZq9un/56vZ0xSPgtO5/BXGpCNd9aTodsNxRC0BinYL+3HOliXNzS78DV8i+f/1QxLzk4ZOIMA
	GHLAYz/s9Yfb+pTv9EsMUCnv1S0az6vpRwgLadVyVb79TXV45SzK7WvoDPSSvvqFXf9IK14BTjskt
	9o/66BPtg2gcaPPeygR7LC2KsxKDmdlGe1Ecp2Veb24w2ag2rDnLlfCHMpv5m4RW+m+i9CcsPqgdC
	2Fgx/XkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeH6X-00000000Ewp-0k2u;
	Thu, 17 Dec 2026 19:25:29 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeH6U-00000000Ew4-046H
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 19:25:27 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f429e7f22eso6705ad.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 11:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535524; x=1798140324; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=I6TuN/SFsBLkzqVfYPEbXjJgjDPqy8hvKylOnPmiLC5HqVlrFwKVA7nSUNNyxPu2ME
         gmCfT9yGZihjswTLpo2CYVB7D7j4LyrGsM8WM7Ud//lc7vIRSW8D+JJMUS6730qrP9dc
         JRrCldvROvQsHzWpHvIG1fE59wjPVD7jp+pJRtO7DCjhOUCD/FJW7ffyX3kEhxQvMogN
         spl8UGJaHMFDyVHd1EwpMnF1/jGPUQXMLtM42edC66PVATjnKEzY9AIN4flkEYop9nvX
         /sOBaSvRMUqbFZJ6kZeRmdSnQaFfFn2RQC8Vuv63p+i8bqsv1by3kA8Wa1PxL0JtD0pW
         DhDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535524; x=1798140324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=2bsG7ax/g4r/oij36hIPuh6I53Bl45iKQDM+jTvxvdYPt5pczoS7n8zp1mHxLCCbAU
         5wgbw/exNGUFZLHMyR3m2w/Vij1f9ua5DqtPwy9/NW0g337kUAIvwQmDgTqeJowjUHr7
         jEqhlrh+wDlOBs9tP69Tg2s3ANfj0akliahApDvfwy6Ez2HhWUxHwRzbtPXBjfwMmJ1s
         W17H2+gibIe3eJc2ouSY+qBMgKVW95PACWWMTpHz51OMetyoCl+JpMgy7HpfO7hWhKMO
         wSobE+W9QtkIem8bmAQWawIvGWWX4xG96Meg0ZjpdydLF37/oVnJHu6nV7MdnuHuFYa3
         6eFg==
X-Forwarded-Encrypted: i=1; AL+hErH13zC+n7cRwrBqlhI+zFPoSbUdqYWtKhU4C9DEmvQvklJoHo+jjyxmDTE+tlyWWhwRSZiUsBRjZgyE0A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFaVMTw4mEDrWjHx8BlVA0lHUrroWf+XX28JXi2mrclR4SztEz/
	zFR1hbXXOV+bd+EbYjyW+xkhleKYS4g3gXMQMXjko9VXq5Xno+gSoAiD8T2T/DSOMg==
X-Gm-Gg: AZFdTZc7PCU/hYw4QG3TVmj+KNn8XLG4TfDwRA/bAyuP80cKdorn31IOLaZFFP2yUkc
	gStDPssTLlc3rQYaANxQbwbYk/IVlrNgEhsEvcGBzq5pIGmoW6axhsYfdDyyV4ePZ+Swn6y1d+A
	Wvd+EW7ERl7jjVoVk+Z3bqXAsU5sgwP9as2HTa0TVRH8RlYbXLj4pxm4iZqyoV2b7WzobXA1Qi9
	wAC1RQnvK2Ei3z2prM8wi7sa6ZHUqT4CYVRpwkkgNAXvAQBCVyixs9hNLhD3/sF6RmI1EMTRp6l
	TCQuxk7mONADxMwyRndC0GvC2F/6e4rVRZyRGfhSrABd2aipWJ4KG8EhpW0NId4lRCTpq8EbcBI
	fLHF2/6zcFjt+VV2HJLwJARsONx8mHMIyq2S+DB4BxcXGOxwzT90XYIof26SyUQFqyf66NyNumM
	q+egDNXDLtmikEX+asWnMzJq2nWGZxy9L9pUrIlZMkapgxyvaOPEXbjZXE9ViV/Vlv3gZnoQ8A0
	/BGtfDr+lsJUc80mmJdNCNCkob2aN3ZKbZerLhq2TjEyuN3MlsUpB77c2hQ0tYU2d5BcjvhI6Yr
	KsUSk1DyLzpv5inqm3oOVwBhlpdFSwRXPS6OkZ+Ev/jF7kreCHldWsdonUB2dVY1M7HbJ5ztfM2
	tZqjSEYaXl+am
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr559555ad.13.1797535523556;
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm6831275ad.22.2026.12.17.11.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Date: Thu, 17 Dec 2026 19:25:14 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
Message-ID: <ayQ3GvUiv0i6tGy4@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-3-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-3-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_112526_058923_67288AC4 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:29:21PM +0000, David Matlack wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
