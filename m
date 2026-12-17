Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C7A606A692
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 19:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XisDyuz0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L+f83C4I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lqEPEm6IBJD1ZHcWlNuMvIF5jNem83rWGk0X6SaII9c=; b=XisDyuz0oenM6+tbkBdRbcCsvm
	f6hHwd0UJdoYpA78I9WbEe6oxTwLzALWm3dXlptRgIPUihHw5ud2+HABAWjwPlqTWoKhSV3+6iE+h
	e776kP9b7MbJfHN5h/6gy8xoHuH3mtCKUV6EZIh5VtSIgfLSC+Fr5wpOs1Pn++yUPqmgTIuDsq9CK
	NqxrmUvqHUuotTwlJIEJHFF2Rp+5nVkCwkCaF1rVSvqVgeiPhomqrhbLb2DPJETTd0Dn5WprybHIX
	eOUMffm6Vl69CQffzXbSiuRmkiFBpiJZZeQyZJF4ru8WnWf5yBHdUgQ1PNLDzkTHPAW+PqbbRh67z
	CcjKHQqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeH7f-00000000FAe-1Zmd;
	Thu, 17 Dec 2026 19:26:39 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeH7Y-00000000F8p-42KU
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 19:26:36 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f146d5607aso18435ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 11:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535592; x=1798140392; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=L+f83C4IyLWzvrXRVayD74Ntp95fe16lF9+uh/NDmKV8PvOFitOTb1B8wOfDCseF8M
         e5WBfnxPlNOCc72/N111R6SXXwK43r0oQIksbWRmh/s+9y2f0rEn9XYNIzK5p8Uz/VM6
         fzCzpi8rnZ2BiMLiKZPP3VuY3MMOnDXmWAocPY9LKOQOmEg393nwwY1KIYo//LO8AE1f
         tBa82Av38xfU/Vi7QMnd8pQRPorYzISSDvzGtSQIFKepkqTuhC2orQlUjApykLA5xx0s
         EUMLn5OTnjGP+p0/pOthP327+/sobr/YSzNQK3/YzJiBcJViCCrlbW97vSPobht+eqlr
         kpAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535592; x=1798140392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=AAueljx4EhfLdUImskMW2UQAMkFeuoo7kXYYhMApuMsyNnal5Si7h2lY8dzUCC7s47
         hP86yIvfdc8IO/A4cFyqK4dmsg4psS2zR9bzLD/BA6Ig/qWmdmaikDVQnV7PXyZ3wOXz
         gOAl1TkuRS25F6ufJEtPjGGrnhCVzjBYc7r5VBSD9ZTwIFfwqEybyDHTVoUvMaaU+fMd
         zTHvAuF1uI54RK8z3pE/GDW9/Wneg4q+4iAeIUqA7Cipu01oTVOvNuYWVm8oAUvmUDiT
         dTAaKxoOphvsQ0TkpjqqtYVfpIS0osGvKiBZ/th2Cr+NHsLc33hwJY8rUwrkt+sV1ZJF
         8//Q==
X-Forwarded-Encrypted: i=1; AL+hErFRlD+xYpT71E50TV9ZETBOFElAcB95HKHKkg0SDC2lozmMBWekFx8NCYFqV7+VTDAtrnhm+gUZqyUcig==@lists.infradead.org
X-Gm-Message-State: AB4q+uECP51W3OtD1308Exz74KNaNt6vUAl+/y5Btbs1CZbJiHT38MGC
	fU6966bAdg7E2aA5Xagl6lv6hPA55mCE4/v9cV749hTqWrqBp8MtiBm14Lnbxj5ZhA==
X-Gm-Gg: AZFdTZc2Dro+IADdKurzCnyJhJNrYGsDzF7++0SJXvrRJRGGt9AC4P3aq2jRIvyfCKD
	Puw38pJUYCEWoc+Py25TXWP1FLqT823iZm4955+YpohMJbeJm6saf5bfDZPcT1hLk0hAq6QmOVf
	bFUtkloJsWVMP76WRSfzAQmVnHhIFVsYUotvwl2hIcAU7tkQw6WgL6xzZlcfROw0wtr+eyg+yTp
	98Jlv7mlj89ZE7fKcLmEAey23w4GbwXAm7CfzhCc6Wb7DTlUt8lJemkhlu87/vXT4gXhj7ibBm2
	qSA8OvDMWyFpdIDFZ7VyfZnkASg4xpj1nzEFATRdToY6UkSZJ88cVqUM4iH9/iOZnUutkBQehOj
	w0F3NDBSVRnJglEXCRCTmbuxsneHaLTlaPgB+ZtK8a5NvhEZaRAJi4xjXhO5D9e7JEPd7FC9MuD
	2M7Z3ltwo3tnybGusjZuA0jnNAMz3RLHk8FtXmDuZiGUWELLG16ndEisFrENS2yZNY3gPe72n5K
	hrljVITpRPbRRMZ+vdcxg7nFTKJ8GvEiazHtqalTHxbk7Wfh83jq7ImRrbRyllWonvOh84PgnxB
	dIPkTyZNFn3vcbuVVkhcYtAgcdVRQTYVuS2tY35zkrTXyXY17zCppM0Hx0UbVU164AV34RgGDYj
	hrTBWZWX/3IlGrw==
X-Received: by 2002:a17:903:32c5:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56723de63mr523525ad.18.1797535591389;
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm17413905a91.5.2026.12.17.11.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Date: Thu, 17 Dec 2026 19:26:22 +0000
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
Subject: Re: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
Message-ID: <ayQ3XpRDQaapCKli@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-4-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-4-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_112635_264257_062C9952 
X-CRM114-Status: GOOD (  12.31  )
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

On Mon, Dec 14, 2026 at 06:29:22PM +0000, David Matlack wrote:
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
> 
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O= or OUTPUT=. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
