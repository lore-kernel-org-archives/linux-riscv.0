Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E5D606A334
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 06:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Klzv+zK3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IlNzpVUc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lQ59MZVWN8cM3wKTO/N1gQ4J9KguMBJWmUByLTJETw8=; b=Klzv+zK3idIXRmQfaG3sI7lkRz
	bz+zs/plOXIBmQBx8/frjfYPIXNggEbyldAUkrvGffoWk0ayF/lA0U0QCZq3mKHetRkDja5dqlNWU
	Q2U/PKT7O6lSHUptmXImGICAff9NgTO0+xkp/Hrc2+4N4nCKOgNvX5/cF4/LdEYpWoYRV8bxRUyzn
	ZmmZjIPLKTLgGgWXgVrG7T9n71nM2ACl0HqgMGpKphY+Hq5DxrDPBtZooOohHcd+v5gtfvnNn8jD0
	vvRG/32EEz6k8wMcohb5Io9IrnmGTn1h09FoJpiED6Tz2hHe7tzrIsK22kBFrstN6lMdLhFLad1l0
	pQNId2yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpS-00000001O0F-3tBs;
	Fri, 18 Dec 2026 06:52:48 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpC-00000001NvN-2Jpi
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 06:52:25 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so39335ad.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 22:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576737; x=1798181537; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=IlNzpVUcfkMczrmycLcB9Rap6mXvzq7ItmJ1veA3R+aFuF/nxv7RXf8KSa8seHfow7
         n4/5fnCmjAGXP61MwTnXpTaYnY3MDLHcy7K/Q6949xMdQoVHhnc5blCuxQ34R5erHMDi
         XQG6HV9M5GYiktHqADTP8KRM5BCAYfkOcnQb7yRVs6YWQu7VT3xGNXBnHvvJ+izzut9Y
         zEXjdpBKO+q8bfjkXJtA3GZpYKxW3rUOmW727ZIruHl+Tp0vltRFVSdZQAIXQc6zCENZ
         7dm6YsFTl0q02+j3P62CEXzJfFWVlVLyAT/3MYm8F0c7xJ7QP2haVNRyYaRCc7uxy5aP
         07zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576737; x=1798181537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=lGv2OTqvpvbDa+AYww7Zb1DUsCGG3YCWbyKC28MwpEqmsDK86qxf6ingpIRdsCAkYW
         EDwF9J2xBcr5sLupqDyE7bO/gEnUZL8J8hpOHrhYWlf2Ou1SGLIiWeaS4Na63Bspx8LD
         HHGmp2xmRXVgz++n6WX1HlUAoM9B0Spu624AXurpLAw1IWS8UYMpW/AnDEE7vzCK5sFv
         F7EiGgxVlECBlMJTdNFmgboAQKJXpAKBKQjS08v/x7AXyT12NpSROIthITi2/j8pigtJ
         9k4ep9YqdpDoeilZh9Ou9ODg67aLdbkL9lhxEG+C1PeevpZ23Wb7ABaJO8EjFPhMGt2o
         6C5g==
X-Forwarded-Encrypted: i=1; AL+hErGceU/SVouX2KoopRruGH2Wg4odPKUQXKM0RHsXUmeGyyXIAIFSXJ1l/rU5H6BSpg9DOIhACnRtaInyAA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGoZcGDepezWzrgWOlLU93CtwzogMn3YJhqmGWFsohjVg9ZFvWR
	48SMsZ1rcjL1bTf4PAquljlIGMAbXXeVLolutDGq5NFUT0k/6/m4G1elN/qjkC1aeQ==
X-Gm-Gg: AZFdTZeYDPaexmOAvU5B64q/awcKP3tpXETs5A15cm3nPBP/KCoJhuihqKZrAX9l4ce
	6gsSiMFck9qPRBMijXh4xnm9DE1ay24lqbli/yoI4OReLCHVewjO/JyIwmKM5+pCMOkyuEDmLHz
	G4kgeySW2n568lMtdZOFM7J+52NYYgznu9xJ4mu1I7ocRXA8bgJ0BN+/o7+q1TqbaqsVARQ+AUz
	7APNb1xManWErJH1X0fysuFlE6QlEWlYXJMuTktjD41RIZYZWLy5ZJIbWho7vnDop2r3Ebu3UA/
	YCilQ2Gp+5pyNBcJIjPm4mOmMdQ2/NVT6hqNHfBPOoXHbKnhKRB/TDeoycCAjqgXsGS/BzN13sY
	E8MDp8BqZmybfkGA5M4DsO6ZXnw2IZ8CQFTs2YS8p1dOkOmmyRzfkERo1HwIzIf7Of3FluvBjyb
	El2lah6InZf6N2QjEmhH0O5pChTzSNBFH5y7RWXLyaZW/XQ7FYYmf9z6MgZVHsPiS0o37vqGU5L
	m4tKbntQff0tB9HPA7dyZwvPuVDdjrKpBTYEe0b74RyTYjPNtmC22sRkHD8ljjIAn+6bUxklBxr
	aNg3mgR/f3R3/VmPd0xLJaTPuFldyS7nVeYJL9tF2F0zfY9vlxX3oHU4tdpO4fTl/xoMfuLmTGr
	1N3znuaCQgVj2
X-Received: by 2002:a17:903:196b:b0:2f1:b8a0:2230 with SMTP id d9443c01a7336-2f56d023e1emr891455ad.28.1797576736918;
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm90527455ad.66.2026.12.17.22.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Date: Fri, 18 Dec 2026 06:52:07 +0000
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
Subject: Re: [PATCH v2 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
Message-ID: <ayTYF9vwUoVnH6BV@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-10-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-10-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225224_103361_6FB9E7AF 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:29:28PM +0000, David Matlack wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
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
