Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493EF606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FQhyCc+1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=AAtjyVSJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VuC3qqcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=q/7ZNCZ2YSd4yyMdK5HuaXqdQ2xMD6lo+R1i2iE86eA=; b=FQhyCc+10xAenExhWfrSu5EwOA
	PxSLy/r16eHSAHgnCI9TnqBYhmPzUnOkQhYuTVKqD0YGQUTsqljtssNnwMUSn8fuGas1z1xBeBj5T
	NESTi0SltOTn/vcRl3r/LvAqERzHExF61DJqTHlZoTn/M9DUAsyIBg1pksNaQeu8G/cyCpYtNlxJf
	mY1aBq7KUJRfX1RsloWf70Mvm5vI0tMTJoI+OSJzeV9aHM1n6Hrj9ViqZey7X8UXrmsIKdII5EY9e
	lFw7fnz2BQclVfqMiK47lchIZI3sn66JGX2lQG+14J6TWkqx5/NKAJQIvF9K8kboP2hXNsX9vmY9P
	0loXsCPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAov-00000008Xs0-3UNA;
	Mon, 14 Dec 2026 18:30:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAop-00000008Xf4-34Ua
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 18:30:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=; b=AAtjyVSJKv/TArAyqYWoTlD+Eb
	Gc279+zVXd3WpjoApw9qShiY4llUWIorI28mP8Yo/JZmrvC9xYQNulC81XNdliu4k7OV/42L2bQcY
	EhOTF7yaZU1E+d4PKEH1aYPIyg250Y6WTvywtafMGTX5+bbWi6avEccgU9vzb3p2v3xBrplBcMdbI
	SWhYyJuY4zuWud3eYGoGqCVbiOlA6nj86n0V/CX8CmEsUuKVOenywb4NXgmO1BAZJlAHbOLABm/Bd
	aDlXRk2Gz7Np/g99OfbU94jfDlCELYIP8SJBWrfJEFI4RT4vywvDkzlaT9NsagofoUcc4RuNDQzll
	HNM34e9g==;
Received: from mail-ot1-x347.google.com ([2607:f8b0:4864:20::347])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAom-00000004weL-3mOK
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:30:38 +0000
Received: by mail-ot1-x347.google.com with SMTP id 46e09a7af769-851f720d7afso2737247a34.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273035; x=1797877835; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=VuC3qqcUN8CG3EvaIM8bmGceSzgvNheESZrKE8gB2Ujvidipfqx/hXR8lQ0HmW+HJm
         2gE1yNQNvmTLvg/vc6DF2NgFmIFsKoiReBb/fDxzeDA/MF0j2DjwoFAGlGQ5HXpmtlMq
         BCWvXsyUaAIabLkYAoEZe9FrNpHHAGTi7i4BGmwzM+LNj3bHB9fombbTgcwvUN3wegBX
         fEYDpw7LF5mGRxb2wdfgt8f24dLoMG+W4SkEviZTjzxGDO5PBJPEyNPa37esuPR4QJ8s
         +5xthBsqcmmG5HL/EhxyIrUTJPTHzD2U29j3KwYIThNb6LyRZc2MAlgm9YNqOLoS/Xu1
         93dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273035; x=1797877835;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwhJkkKNbOn/qqiUty2627OX9mFhl+hyeHjowq8WyTo=;
        b=hbGyIwleqoxf/Fsp8L0O7O6RIse/LRZpI8Dfg041JntWbjoUM1sRzDZsWNWoGDXIhT
         Vm599MA23POtpkG6kZsOSy+0IC7j+Er7ha/Dua0wJBRnWfeH0//yeiVH5M2uPGBa4OkN
         xFw1AQV93UeLHcDHZqYtW8sP5wvfjVMmm8AMTHVksqguWK6eb0kBhW7u+hiASkONVKR2
         +GNoJY55gACLDsy7a7AQohqkmXcUcycdO2NIA93pl9dKKygdSzpfs3Zzkpal8KapVACq
         isvILMHzY1DnKNb76omvh1W20Ep7iw9vx5GOC+UCcSZ3wsXRha1Lm2j/yVNjnBKGvEK3
         DoBQ==
X-Forwarded-Encrypted: i=1; AL+hErGzC2l4O+2xWBPkx08FOFJ9vyZ0w0lC6kAY8af/PjqbtJshQCF6EcqWhappDPTYI4rHhrx3F6zOJYsFQA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/JRaGGTUelN90QVNaxvJDpQqbyWEpojASyxjkOvN3qRU/sHRTG
	EQGhLbvEzzXPuaAp5boYVuTpTTs1qzlvW9G3Vt3MOFGTT2lP48qbt3D3wj/TLGcG35GgUdb7XLh
	RdZWq7kYRJrJVEw==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81e:b0:71b:80a3:1060 with SMTP id 006d021491bc7-71c625019b6mr6798305eaf.80.1797273034624;
 Mon, 14 Dec 2026 10:30:34 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:34 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-16-dmatlack@google.com>
Subject: [PATCH v2 15/18] selftests/liveupdate: pci: Test bus numbers with pci=assign-busses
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
X-CRM114-CacheID: sfid-20261214_183036_993880_200EA065 
X-CRM114-Status: GOOD (  12.78  )
X-Spam-Score: -7.6 (-------)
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

Add a PCI Live Update test that boots the next kernel with
pci=assign-busses, which makes x86 assign all bus numbers itself rather
than keep the ones it finds. The next kernel must still keep the bus
numbers of the bridges above a preserved endpoint, which the test
checks with the switch topology.

pci=assign-busses only exists on x86. On arm64 and riscv64, the generic
host bridge driver used by QEMU's virt machine reassigns all bus numbers
anyway, so every test there already covers this, and the test is
skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/assign_busses.vmtest.sh       | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
new file mode 100644
index 000000000000..773e7a87ce54
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to assign all bus numbers itself, which it must not do for
+# bridges above a preserved endpoint.
+#
+# On arm64 and riscv64, the generic host bridge driver used by QEMU's virt
+# machine reassigns all bus numbers anyway, so every test there covers this.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+if [[ "$arch" != "x86" ]]; then
+	skip "pci=assign-busses is only supported on x86"
+fi
+
+pci_vmtest_preserve_below_switch
+TEST_CMDLINE_STAGE2="pci=assign-busses"
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
