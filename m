Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327FB606BA3D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 23:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WO5jv3dm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYTH+IMd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uf0CdlOwSpcIzsSlq5pa41cIvP6mesXNF+SyJIVa5Vk=; b=WO5jv3dmr5jBUPE1G7q+iiWhFk
	8K6WrimO68OOLP29OLOSS7IKWurCz22eB9j67nTARztNo2BCN514rh15I7l+TZXKYqkXHB4tT6iJG
	OC31xdlv/qLiugKZMJWrXpQ/QXvYEL/MtGnJeziK3MbXdVbMWdO6YmuPiYJPelVtPmoye3nFIAjc+
	MBjBFXg7dlDXyOxbj0K4JJM+144C/KS7hVZWaTTj7lV6o70blZ/hG2FK9C+S9rPPSvReprlRPX5we
	uzZGtI+r/OGQ0BGxrvHmV9uH7ctDilsRsPw+VTWFQ4O0XZszUg98sp1G+ZJP5zjvxlHEcqiUlSiwn
	QptBUWCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcpn-00000001kvm-2LAX;
	Fri, 04 Dec 2026 23:36:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcph-00000001kuP-2OYC
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 23:36:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BDB5961915;
	Fri,  4 Dec 2026 23:36:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8A51F00AD1;
	Fri,  4 Dec 2026 23:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427412;
	bh=Xz9L1LB+B2nQTOtrBga3kKDHa9aga/ycIpgzvzg+HRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYTH+IMdFXq9Sp8S6NQAXQrbdcFfys4Nf5xKIvyXxnHOtkH74+weC9OjS1TeI9/pa
	 NQ6mvUY6qJFqe5g0xK8/HvXgTDgUpzR+8ZnbCS9tmdQ5aYsN5jpYxhcqf0kAIAlubC
	 O2VIuAlinszTlZ2+eqpkECYNUS9xpVxne6a2RRsWS7Vk59kzuT611iPeScpKpOoCWX
	 n0c2VUBYAXs5j2YJUuKsygyLz8sPhtSfOJiS5yEA1KErA6qHXtyFLXVfxNtHLKO1vL
	 CEluOG531uFDB39JdCYNWtI9GTMIyV0ocRbtP0DndnyirmbR5kUIstGXZsZ8i0tjnh
	 5b7i72jf2BPwA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Mark cti_riscv device as failed
Date: Fri,  4 Dec 2026 17:36:11 -0600
Message-ID: <179642739263.1649732.10497047821449734737.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-disable_riscv_cti_for_shikra-v1-1-d7cc81f901e0@oss.qualcomm.com>
References: <20261116-disable_riscv_cti_for_shikra-v1-1-d7cc81f901e0@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 16 Nov 2026 19:03:01 +0800, Jie Gan wrote:
> The cti_riscv device is suspected to have a clock vote issue on the
> KVM enabled path, which causes the device to crash during bootup. Mark
> the node with status = "fail" for now to avoid the crash.

Applied, thanks!

[1/1] arm64: dts: qcom: shikra: Mark cti_riscv device as failed
      commit: 06ffb122c821264bd6f130a92955358edcc70a67

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
