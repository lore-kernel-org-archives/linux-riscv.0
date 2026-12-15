Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B3E606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 23:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M8tTFurg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Q1miBX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XM7z4ZerZlZd7aRN9Zdcv5V+kcSGBpjuqD5PcuC2pXI=; b=M8tTFurggD1o463/CY/H8BVGUc
	RsPDwSR9TDlmXBDPkUm88Y+r183WDOpXPskpFKXED+WrqFWPheuKuTQpwcb9cJP7102kqn37zCOXo
	ub5TY8LTc4unZqo1pbkKBDSdqjD8PPM6hzyqZPo+CZSSGPcqnqdSXXGT50P43o5zC7RaRd+afKEoE
	icZf1byaxCsU7kYGDYIrNJws9WM+cd5aOMNqLiTfWhK5EIJ5hzSpgaQFG+h7XyoAdYJUlWwV0+pWS
	U1IWXQBm7ZvIuHzvtyZzCYhpG6TtT5EF4exEdwdXup3mIeuUId6EKqiQxj1C9vOj+po8xB9OH2Cl8
	dnTWGoxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQt-0000000Bs2p-0gS8;
	Tue, 15 Dec 2026 23:59:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQr-0000000Bs2P-1poK
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 23:59:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 330FF415C8;
	Tue, 15 Dec 2026 23:59:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F99A1F0156A;
	Tue, 15 Dec 2026 23:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379185;
	bh=GZjXk5zjwQ4LgqI1jdD8bFfMnIpwYW3OH5xTXEqsWEo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=B6Q1miBXVKXZ9lKV/BZ42H4hqPBQi7vBrR3kDEZR0J7o44ZUXWh0zE1d3erYzrkGy
	 2vbN+cxiYxj6JsajI4MOuJ7cHqtfcpGGwyCrlGXJzF/LXhuBUUeYQDcKZcWe2XsQFs
	 +trPbgg5b4UUSc+kZEkBAOYBKDOgROu1MgHQH9rFcs41XMQlSvXi2l0bQVEGlWI55A
	 ZY+srVILWYmfE9vXEZ97aLhfn1HXNeQbWmMWwZ1Ea0hslPK6n8QJvwYF1jyN0RtiHU
	 Kh1jlMz65P4gtYdGMaLz59YuvmFWpadk2tpujvVy4Geg625qEZua5UE7dbeYWHq+OO
	 ot6OVcX069RlA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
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
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917281.3358903.8788876371144027571.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=UbuXMle5/W/4hlPaiGSb0nt8CV1F4EqO7YEkH3BwGYg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRq85sJTF/7KhtULhyQkxh4oARKR+AYqGNOv
 sN5Bm/zOzCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUagAKCRC7dyhM23N6
 3ii+D/9wdk7K8WddecnYJNyNQYcBWOannS9tykNKLRUVrjcfo8zEG/elvAhM9Gi7OMZ/APdKgm+
 IKiCmP0wgZfFG5UDRk7amT9kx0NkOtdt37s7BdDCcJLjlj/1PtPPADY3anqdND7VR0KFvudbiSs
 M1JtwrFOuVaswqwtFfA86ocx2WMJffL898+8kJqcyraDPR4rhcNyXbExu3IyhVJhwaDK29GOQ26
 Um87eMu387EeV6Jhk88C2ShtDaSCYLlMe5hX584HulQ0Z2HqrShquxvtnvn+sTUsymqaSvk1kC4
 yg378lV0dYfEJrF0CgSQfbJqTbcPxJCJZTN28LCT5fsVcqg8MYjlKCjjIuScSIJbI3t2g4i3TTd
 UjcQsAWeqg+sfN994Wl4X/8/jeiT++T0moA04EJzMnWgqaWi+SNL4VIQ5BUeiHg52RE/ZEoAL2T
 yor21n08Y95AgaSZSiFU8KQOQ2xpcAjxEPhOFB3zfGb+plQx90EWBQtX7A4Z/6stFWRPfPfTyDI
 YDAl5jr1DEHRi198Jm+Hj8JxZ2vVjf1L56kT9L9lmm6bymvtRB/5hD2n5O6ghOrS/BQAzxU7/s9
 UcalyOl24epHXExPtK0anx14oFPloHYd4q9ApLjVxxOQche8TX4Pve0arVXgZi+MHznXBJgzL+Q
 i8hP6IManXZFCYw==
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

On Mon, 14 Dec 2026 18:29:24 +0000, David Matlack <dmatlack@google.com> wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
