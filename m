Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9E2606A320
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZjImOhl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnPBTNC9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AOFcJKT4y5GCzwPZt+1CLfjx08f6RGNo1OscUlBWE2c=; b=RZjImOhlCv5q19UvE0OpYbnE7g
	wL4LhYU6rQ/6rxn4hb30qAdpFS4jfwoDOtrJyT/A3VhmVwI6VuLRL2zP4Rz0B58wvD58FfzEKPiia
	spsyFkGmAESc3lI6ZBL86DVOtxB+7OC3vyjjW+D9JoFftqP+RS+4tC84/i2ku3NFWcWPZFW+ePYFy
	uYBmIgTORZ598aYkKdvJ4rnTkoRFs0cRD3t0KP/oGNX6OHNRNxn0bXk4DnWgOQ5MyLqnBxKYfXXuv
	AlXs0lzFVaGDMUNIoMLnSR46XmvZAU1DIiIOYZEnx/1d1A9KLS9Yhtqoq21yx5SLAJd79hFOgANCP
	S522TKyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghvM-0000000F4fv-1YVR;
	Thu, 24 Dec 2026 12:28:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghvL-0000000F4fY-097T
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:27:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 68B2E61130;
	Thu, 24 Dec 2026 12:27:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8FF491F000D9;
	Thu, 24 Dec 2026 12:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115278;
	bh=3UZ82aDg9cnABDF6sQG6NUAt085RAUE5nz7W56CU1Aw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UnPBTNC9FfNTacIN++dzqorBv3HumyLgIcawnUM7uIY+fIQhJrc+hx780w36tQthG
	 ioq0ka4UmBktHDFC5hskmPvPSvvQDMsW34T3Y6aFCQiolyiEt0+SBOGm4QZi4rkuDk
	 4RVCahdwOR22IJtZiaSVX9BD1CiO06Lnq2nFXExtni0pBU0uatlyCjsrMbNlcWWa+d
	 fhSP1M+xjExf7fcCgNmkV8nDEzYOMmJLfE9gFXNorFQBVmP16wco0hKXkGD5roMNU/
	 +6veOWH0GTjM2vZENow4iHcYIRv1Qp1q8LdFSCUoEDUuoEiUL5rhg4Sux/LCoicLIC
	 tWczSqagkbCWw==
Date: Thu, 24 Dec 2026 14:27:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>, linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: Re: [PATCH v4 00/10] tpm: vtpm_proxy: vTPM proxy driver refurbishment
Message-ID: <ay0PyrDg-mtS-eJM@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 02:24:50PM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> The first part contains only fixes to functional and performance
> regressions. The second part demonstrated one possible solution for
> initializing tpm_vtpm_proxy at boot time.
> 
> While developing a RISC-V SoC, which at FPGA preproduction phase,a TPM can
> run sometimes in machine mode, hosted by OpenSBI. Firmware uses then the
> Physical Memory Protection (PMP) registers to keep kernel away from
> accessing the TPM's private memory.

Sorry for the extra noise. My laptop battery literally died in the
middle of git send-email.

Br, Jarkko


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
