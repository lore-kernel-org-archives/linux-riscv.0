Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AD2606A321
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 23:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MItQoJuA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjTS6jjm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C1/P1uXUB4XIHYnHe2i0F0SzfGn/iTbibXxLuyvUKPo=; b=MItQoJuAe1pvIpysNkBl2ECIHK
	AqqCqbOArQaXkc9kFZwBzUm8nRkjYapE01Uhi8PxW+Z2c9C+UUP/hz5ToNjl8nRdiXSy9pQDFeh6h
	I+QpYNAUuLlgWpla/YarRfDb007lKaxN3GQk2QErF6sn1l8O2VACZVbnoEZkLijTdzCtUKehx79sS
	4Zqtx7+vR12Mt49DNGPoq7jtmxPOvangnNdTsScHXzQ3DJdNgPfEhVWbavGBWKHxToPTaD2uXG3wW
	J3HnHUi0o39MF/sHwf8SLIfzXJBKI3bd04aXDFwcsVm9eNApLElkqsO+DI/9+HvIlp98Kf9fz1iV2
	Up6NpW6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQp-0000000Bs28-3xbP;
	Tue, 15 Dec 2026 23:59:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQo-0000000Bs1r-1CJW
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 23:59:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F474415C8;
	Tue, 15 Dec 2026 23:59:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0261F00936;
	Tue, 15 Dec 2026 23:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379181;
	bh=o7alN0IxsuuY988OpzarXv8z1FbsqmxfMmeXxruy/O8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZjTS6jjmcwZehK/RgnFfog731+BAxHKRcvJRoV8oE8wYt4YrH0qoENEYMUZczfroq
	 A0Io9sopzWGrwtCa6h47HlHIHc5JmTfS5cYhehCdYf8ecKjHMWsWAMKpUuzauljgXL
	 aOUKo4R84JgwnHdcvl0iXg9Qd/ximVc7jkEGQafWMSWgfvUElk8CXG840qtHzuqcl3
	 ATXTY3Ioyp+q+Vf8crlMynEtspH+ItZJcNSTuRPh/WEdHsP3nN1AfE3Lcg2fFjR4S8
	 METlndM1yRcRyyQXaOJaQHQp5zKmEmAT3IQV1by2m1WAoRIppxDpVWUo4UpUDGaCKh
	 iYhG5MC37zOxQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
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
In-Reply-To: <20261214182938.3188494-2-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-2-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917280.3358903.16972352049890677986.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=312; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ASWbGWTTYdL03ubBMp2buvaP48Dp9c8QHzlE+zAdwac=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRpAZZLVi8BWV3OmsFGy6uI1VrnSCWxlLFim
 +kuHGpYACGJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUaQAKCRC7dyhM23N6
 3pi0D/9v8Tdy7FMOpudCYwRGx1DMBLJjWb9To4chB7gnF/Wc9P5u3AGSTOJJCgR3meef4clAyWB
 z6cw2cE927c5TSfFHx14BDS8cI9mrL3GBc5Elg6kNo5wUuu7cCzMXj/jzVpHKMCcU80G6xUpOA0
 VmMNOcnr2xXz4hxkrWmlt3vKwmRecVdgN5xkaQhN7MOjjE5GCdctXjINlBCwG3GVkFr6q2LPQaZ
 dm+UEALkeAMmPT9cOIwOvG2vCVGlhJFMDJy6HLXYdDu2OreMnCgCkVIsn6Wl9AYsHEhckUSWDyD
 xsVbK1MVl2IcsJprjDYsrOTtsZwrxToN+lUJjjLm38Qddbakl2eR8lJiJORjyUqxR+khbQys/s5
 NijOKp8B9HQyQmiofMJnA7tsF0yRxuMY/oSzNtt7Z/c3XgGXWep6q9hcX8hcnjjqy0W58uw/J8r
 eHoqX1COecbOO9jAVJja68CMu3zc1DJYrng5RAQwNbMLBkq01KpmbXcwcXBTLfMKjkL6RJ8ZzHR
 6ZbMLpaQPVK8Oy76vTojZ70SRAuVxj2L9rv2uofqwO+sxCN4zc68S6bXauygGVAUzGLsqll3Xf/
 Kd4d78CDig9a0MLGJUA3ZQHzXNf5A8emeGPFDR3UlbZ49F4Myj0T8aFN8uqDhqMeB5MMugmN7Sb
 q631D/scqjuyDPQ==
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

On Mon, 14 Dec 2026 18:29:20 +0000, David Matlack <dmatlack@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so that drivers built as modules
> can register Live Update file handlers.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
