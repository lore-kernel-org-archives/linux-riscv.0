Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBB0606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 12:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSnW99wU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxCmG3kj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=52W3ZHkjGXNy129qmHPDUb6yG5UVfRPu2+qCXogqQyA=; b=bSnW99wUJ28lwNbwhlmYF03mW2
	6jj+GHDBlI1vkxsHnygYsLhPdD3sIJBYCmq5CEdoSEuIzFQgt5aUnZjdZBDW1KA8xadXCFP9+Ehd1
	GVs1F63t9SHQrrs3tm9JINBX6gxTeXusQTi1B+6paLi857nUjvDllx6tM62Da9BT6r2uxiXnuPuv4
	M1NPIm43cWICsawmY46khOdAuXUqcyFfFmprbKvE6xT2ItacxWLXUdxgRVTtRSeyK7LGcdbE2Z2zp
	yc3R+IZR0JKgzLnx/pJrxUt1oFXZdkFe2qIJtKtK4zUG3wI9DKUxpEUxRx0RqssWFCsBJYoSnsfWo
	zQGVXKIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghrQ-0000000F2MI-3XE8;
	Thu, 24 Dec 2026 12:23:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghrP-0000000F2MC-1CoD
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 12:23:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id A8BF540581;
	Thu, 24 Dec 2026 12:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0992B1F000DA;
	Thu, 24 Dec 2026 12:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115034;
	bh=6O8rdKJf3LCvSAbJTYAt9lfc7HvT3fvlI020awCrSAM=;
	h=From:To:Cc:Subject:Date;
	b=cxCmG3kjttE1IvHDiJBMcVu1dRWs+ecA3nN7tv75AxDWXZWvUbIY+hc4yisKOX2DM
	 7pmssRvNA5YFs1lmY16kgOaD7zfaB3rU2e2mV2EDQNXqolKQrqS2kA9btVXy67bIk5
	 QD+TnGKZTtN7tOuC7Q/eD2IfX/BdgwdrC+2q2dvTfGZal4VKWWnlW5ZC6qnyvtESzh
	 buXxvwo+u/IOuf+4ihMQetk+qlUVDtPBks/B5ctdE5yQ5bhueOeohjsLZL2dUIKp+d
	 In5i6moZm5w64uDdmaZZ/kV+ALhlZXevm565qe5Gcf4ASTuOUKsZmMrIDPYm0Stwab
	 xgChhuHwIejIg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH v4 00/10] tpm: vtpm_proxy: Wait for responses on proxy_dev->wq
Date: Thu, 24 Dec 2026 14:23:29 +0200
Message-ID: <20261224122339.2024392-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OVERVIEW
========

The first part contains only fixes to functional and performance
regressions. The second part demonstrated one possible solution for
initializing tpm_vtpm_proxy at boot time.

While developing a RISC-V SoC, which at FPGA preproduction phase,a TPM can
run sometimes in machine mode, hosted by OpenSBI. Firmware uses then the
Physical Memory Protection (PMP) registers to keep kernel away from
accessing the TPM's private memory.

BREAKDOWN
=========

  01    Use atomic bit operations on proxy_dev->state.
  02-04 Allow retries after -EFAULT, honor O_NONBLOCK in read() and
        report EPOLLOUT only while waiting for a response.
  05-06 Cancel pending proxy_dev->work on close and queue it only after
        copy_to_user() succeeds in vtpmx_ioc_new_dev().
  07    Wait for a response on proxy_dev->wq instead of polling.
  08-10 Register tpm0 before ima_init() on x86-64 (RFC).

CHANGES
=======

v4:
- Drop v3 patch 08. Using WQ_UNBOUND for tpm-vtpm did not reduce the
  median time to start eight vTPMs concurrently.
- Add RFC patches 08-10 to test IMA with a vTPM before mounting the
  root device.

v3:
- Retain the dedicated tpm-vtpm workqueue. As Sashiko pointed out,
  registrations waiting for userspace could exhaust the active slots on
  system_dfl_long_wq and stall unrelated work. Use alloc_workqueue()
  with WQ_UNBOUND so that registrations queued on the same CPU can run
  concurrently.

v2:
- Report EPOLLWRNORM alongside EPOLLOUT and wake pollers waiting only
  for POLLWRNORM when read() consumes a request.
- Return EPOLLERR alongside EPOLLHUP so that select() with only writefds
  set does not block indefinitely if tpm_chip_register() fails.
- Use wait_event_idle_timeout() so that khungtaskd does not report the
  sender as hung while waiting for a response. TPM2_CreatePrimary can
  take up to 300 seconds.

VERSIONS
========

[v3] https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
[v2] https://lore.kernel.org/r/20261220164551.1836126-1-jarkko@kernel.org/
[v1] https://lore.kernel.org/r/20261220155457.1497298-1-jarkko@kernel.org/

Cc: linux-doc@vger.kernel.org
Cc: linux-efi@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: x86@kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>

Jarkko Sakkinen (10):
  tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
  tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
  tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
  tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
  tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
  tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
  tpm: vtpm_proxy: Wait for the response in vtpm_proxy_tpm_op_send()
  efi/libstub: Install the LINUX_EFI_VTPM_GUID configuration table
  x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
  tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()

 Documentation/admin-guide/efi-stub.rst        |  29 +-
 arch/x86/platform/efi/efi.c                   |  64 +++
 drivers/char/tpm/Kconfig                      |  14 +
 drivers/char/tpm/tpm_vtpm_proxy.c             | 414 +++++++++++-------
 .../firmware/efi/libstub/efi-stub-helper.c    |  16 +
 drivers/firmware/efi/libstub/efistub.h        |   8 +
 drivers/firmware/efi/libstub/file.c           |  78 +++-
 drivers/firmware/efi/libstub/x86-stub.c       |  15 +
 include/linux/efi.h                           |  16 +
 9 files changed, 483 insertions(+), 171 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
