Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1107460A5BE5
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mYtji7KH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbkF+Ngt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=jJWIu6dO7bWtwD4kp5MZUFzoli25RSDTl/rCfd8bgA0=; b=mYtji7KHNxv7o6vWvk0mNmg7EJ
	Q7kBEv6ZLXoCJcLCKiIRyHeyPH0374l5JFsjNEnjktTIQtN5My/FrZ8kGOVf19cCKGNqTHChbC/3v
	CA0xqCbKEk0O1w53VucbIXbgJfKv3csxkbuhlPZXO/7Rwp0l+/sl/DCFiduamPyTAYjnlVK9nGe29
	s23U+kBn6k7n+N+9yaYybepcfJ3+HxTqTPb1KvArB+G8gAjDCMipyD362/swR3DN3gFGJ8Y+s+2kN
	46S6SR89nAQ7CZuU+x9uUvFXAWmk69hOgfHYRuDnvSuyPyhyeDFKQWRV+tDiqWoNaiO0c81U5I6T5
	GrgoVtsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoZ-00000008XJN-2X0v;
	Mon, 14 Dec 2026 18:30:23 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAoV-00000008XGy-3Fvt
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:21 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-574f8578e48so4558489b6e.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273018; x=1797877818; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=GbkF+NgtOGJiWbpE2YynoEjlR3QqkGB14omcapJZyeCdXm+qoAeob3z65Lz1846bA2
         lVby7kgaq8Qv2RigLPjLgeoso0oNfzbqcI2/aOdM8WgE0lu7AhlyYwZjzR2qWyPUjv6L
         j5banWMZ7JjHnbEG2WereZA/vtCPfj6Ww7Ywntviaqfj/g71zONb/IpRlhkC/r3oI34X
         DxsgOHz8pUnQ0jEl2nS7Ml9SFZAqnM+BnoW5kVbq2mXwXHI+2YmlARF0LGDxDv0lG/xd
         dqAOnzyFSeQjmO5pEAeV9r8vArMWCAXaRGyIfp1Lgd+V9eVA3Bz4Pzv4FFvFxrEtIuq8
         7roA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273018; x=1797877818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IhzTdnCx6vpJ9cf1CEZGLGTw8MZ77Od0FeFkCJFe4E=;
        b=Gr+t+inH/RJdveMbk/BARh976jfpoDTat8sGxuRSYkHPGn0JTjP1jF7PoNaW2QbsNo
         BW+50bdaX9ed1ufXtIrJ71PYP/4cd6BOWCGQoIWyeJ1FwZCrIp9maMtgwq3lGpPmpmU2
         v6IKCCHF4sbsez3i8EIg8rKrcNKNMf7HmYRVPMfShu/zG1kKritrTQAqk1fDCw4KH/O3
         KYyE093jg25JLAMCVoAwJjYBAa2WQRGVi3VfdXYIM5ndvrHsI8VYay0L9L13Tganc2JJ
         9BgVjY0KaGfrVM8LaWMXv8WxlyzhYnIlAc3GQ5DghqxSB79+WyZ45f25oKouwJzIAwmx
         esgg==
X-Forwarded-Encrypted: i=1; AL+hErEr/8jkm5lZYk9E2ts74FWUHYqZcD9fybyjNtHDRVDbOyNvlD/gyxqPeedHh9Z+t5GQ6ESFlpMWoCt6Zw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8x94VEA7ajZ34Ew7GggKlt9qKUS9YWqgmO/pY7bQtuKBiW8BpY
	+DYJ2659hoNoKn+/pIcKM8SVBX2XzdGXaNf9LRKVQc80wGCfMZW7qX7kdBfwqQoeKjUMRkQHTZq
	Ij3/MrJYS1C6qnw==
X-Received: from iobgl19.prod.google.com ([2002:a05:6602:4f13:b0:9ea:45a0:994])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:859c:10b0:71d:88e8:ca27 with SMTP id 006d021491bc7-71d88e8d393mr48162eaf.81.1797273017959;
 Mon, 14 Dec 2026 10:30:17 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:20 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-2-dmatlack@google.com>
Subject: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_103019_820987_6D53FD45 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
This patch is also included in the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports to register
their file handlers when built as modules. It can be dropped from
whichever series is merged second.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@google.com/

 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
