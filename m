Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0B3606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 05:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBd/LDz/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/G0rsqC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1UjER2p3Pmv1BdSXPU81A2iQc9KS53gj4Kd0kNLL1FU=; b=zBd/LDz/y1FDFQC6qcJQ4ah19w
	yLvrnijlnvKsYTgxIk5VQqK0Xf9ylPb2/mvuqto7q2KnO3ns3jPVGsAxiekGfyDw5Uoz1UWpDoSXW
	WynNtmOoDrPY7zI/yC6cBeV0XxJktMSlglHBtCb8/9PqENstnqfMdno4lGZ1NEoyThAyLbbwUydMX
	kGpqt0apsqePTkqvKFZF7U5NKc/JK3gRWU37u0vFawtFu5MEBGt2f30wru4444QnLMBiR1y8ijMyd
	mH70OaAXYjeuBU9DojSGuoIP8LXKdMoqaTuMYwWEols/XVDK9Z7PswoaaufJk/sKU6ze35QFZY/ye
	13tf9SfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQvL-00000001G8B-0fz4;
	Fri, 18 Dec 2026 05:54:35 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQvE-00000001G6M-0rXd
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 05:54:32 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f048bc09d7so45105ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 21:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573267; x=1798178067; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=L/G0rsqCtB7UkSnaIu7Uyucn+wMbe2LJvJU1bjyOmj/uFwqywqLuhysjdpF3S2nE5T
         8/h+7dOgKKMj8pfAIsWxAab3JcACkcYiSjFBgSaeiuTr6YSkUmtLCsqWesv2bymqa8xy
         99OErIvLOSETJCAoMhRQVLXg8mCqDx/nQl6DxecsPEqOP0sKPherf/VJHktIuUEs06Og
         heDryytOC96YM1rFPpzepO0YkPOgaMSo5Xh2dlRDGRewuEx+clI5sxYZ6M/z+RTZy9YT
         UzaHBYmF5IO7rXwGqSIbBPbXR0m9C1mNiahqLLbRdsl8NDyqTEoIQ3+ucgrlVmes2hrV
         MnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573267; x=1798178067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=Rn+9ySK+TFAoYXJKigqviemsua8ArgDqDGbKZyhx1oFBrcjMxDUYAGvpl3qkAVBpDx
         Ju+hs0RiYRFmOgUAR2Ai9ZOwecgaSr+1NfH1dJ2u+3f/mqsWsHrc1J95YjJJEVipeHG5
         5qvYBin77C0AHx383OpoaRnIzkm+eZZQ1vvIxw+jzqgvThWQrCOp9LIJx7P9WdQtRXMw
         cvXHwB4N7Bjap0SXvFYpLRe0USwGGfh4//PjERqIF3s6O8wdp0Eqrr6XVzrgBoA9BeHy
         gqfqbzF4YiX8NOamiGfaqWp5sBQq0IKb0otz2xDGr/L50sCNDqi1Uh6d8m4Ffw9YEtcC
         T8DA==
X-Forwarded-Encrypted: i=1; AL+hErGgQ0fcT2x933QOYnrUdgOEB0fycx0pK9j4iJldr5bPjC9mo8bFKJB8q4qmydC4bNquzhVWXHAyRG4uug==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9eKB7LWygQtQRazQx/mGXP1brUNDdtZ+T+5L4L8SyFAWtG2a/
	wQED9FbmRrIIzx2k+c0tXXoJE0I9B84NefLPSCOxON+FS8r6MmX2YzohiR8qf/hxSA==
X-Gm-Gg: AZFdTZcz2QcEn5Lcuv4XULa04urvkwo2C8YOK2D2f+KCPujVwQchGOpeGX6QcO/zsFF
	6CZ+eg2e+Omg/PYESURm0xzw0tH0svJZSHKD/lm+0r6FweZNHZQDRjmv5Zeax/WRqKwqI+MBaEX
	1ARg6YQXxRMI6UI/+JpJHrQoa0gdN/DIjtLeGZv6ebS98wOnhBacmk5MEJvjbEhwPcDmyf26mSS
	6odd1OgdK4Ck6t7cH9AGq0CqacP1d2yVfCRv6svthZxrhTaiWXMGvMqKlZir0ww/UMcXZpoqvAf
	ftTDT9SRHwDMjmTrz79w7ZBaZAwxn+AAOwdg84ZKtX+p+Nfzgjw7cYs5ZEhMfFESZQxMLy39HS3
	FyKhoRgcijsINjGQUDIAAeStwgJJQpTlGz8xAFm/ndOe1OsaOj7Pp8CUo9JLFRW7F0BYuH+vEt/
	ekktm6MwiBiLv39INE+RfNRaDBEIgtcdsqT3QamvcVrdMFlGH8Kv0nHOYLv8VX3UEI4SfBrCt6L
	xyXXOCl5QSYHPcpY+Is8K68lSUqhLieJTYmZEo+k+CLPbPK6WPNLIMf1m+PpTeV9/eLKZxxLrVb
	1z8VP+5xubFwusW8S4xSEq8OjcRwzpORx2+A7/vzBq+hTtbxkczYWqfyUI4zarNAueUIx21dDtD
	6b7XYvXzqq10y
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr1980525ad.13.1797573266831;
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm90515155ad.9.2026.12.17.21.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Date: Fri, 18 Dec 2026 05:54:18 +0000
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
Subject: Re: [PATCH v2 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
Message-ID: <ayTKiqFnLVqoKygA@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-7-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-7-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_215431_573562_01BD13E9 
X-CRM114-Status: GOOD (  12.71  )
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

On Mon, Dec 14, 2026 at 06:29:25PM +0000, David Matlack wrote:
> Allow a test to be described by a <test>.vmtest.sh file, which
> vmtest.sh sources. A test definition can set the test binary to run and
> the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
> a host-side check to run after the test passes in the VM. vmtest.sh
> writes the arguments to /test_args in the initrds, and init passes them
> to the test binary in both stages.
> 
> This lets tests that need more than the default VM, e.g. a specific PCI
> topology, keep their setup out of vmtest.sh. Test definitions can also
> live in subdirectories, e.g. "vmtest.sh -T pci/root_port".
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
