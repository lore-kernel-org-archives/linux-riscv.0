Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC15606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3SIRc4On;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAk6/+DV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G/mWt8Rum0wGqjKWtc6UZJ+DfQcFVPRU3o6emlI7s7o=; b=3SIRc4OnhB6YWgXFLKkIU4njBI
	oqvG8ceVD66gkrScm9NAea2ZRjsJlH6PZAwNsGgJmFI5r0sSnc9k5PLw/vYtIdAuWclbHdhGaohT3
	vj0Dmq4Lfs5+ceHta4PnNf676eirLTuTrDefuExZ0OJTR1mWkYLTBb0kJQ0Zv/r4Qpgg0GerxzOOK
	4wuvqGOBmK4UBrWhenYPF9b82oXt7qkexsq1fNYfV/uDE/EcQWVlPTa+SGD6ye8t/VgIjn5wlCBMO
	aqsont2MIYPx+kXZYd7oTkfF0kFAQMIDONKpJqOMGz3mgcnntaKhAX2bplVrmbMBTE6oD1aoz4YIP
	FEThfb7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7g-00000006z0X-463y;
	Tue, 01 Dec 2026 08:22:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7g-00000006yzv-0Vmj
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:22:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA9ED4526B;
	Tue,  1 Dec 2026 08:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431941F00933;
	Tue,  1 Dec 2026 08:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113319;
	bh=A40sJbv0qLk9VI+EEOQj3hQU//aui37Bb1hInZiQOS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oAk6/+DV7qbBeOKRe75CYbUAKljXET3SDcvemVJH5p6xJSvyuKK3vouiUGoMj+X8X
	 H97dyh0dGN6mTFoOwSFwJIpFvPmFrSnfvyh/uy6/a+IEfEkr64hLetfIut9eSwSc9/
	 i0rJa9j7XGItCzjNjmvh6vSRLhEbqupjdgsomhbFYS9lWb/4XCzI0h49k/z2n/GONu
	 /AmpUr49SyUHnmFSQ2PA3JN1addWFJuxSxqq8UNztCeLGCfrzFkvgI268q+o9rw1oG
	 pSCtqBoUDRJRsJh3wruIFfsybySO/w3ms5LvRwrA4xkn1noI9w6x7VLPS0mwdzp8MU
	 Etbm/d59SkCFg==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:56 +0000
Subject: [PATCH v2 4/8] mmc: sdhci-of-k1: Improve power control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-4-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1065; i=dlan@kernel.org;
 h=from:subject:message-id; bh=giUGHCnlwbheW9WnO6er+l5ezdEg2whvHDz4VtxdarA=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN+sBXwh63zh2SWhD+sD4QXJfeZYJCynaoYe
 wRyOC/M0AWJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DfhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2OEBAAhaL8A1SBdEVs6cVm0oh+BuANCsNDKKqXNoH4tvkDjP14U765DcFoI
 8z0bJW3IskvwYceLHcETxa83OU0ZQ6VKDL3hnzN4uwOZorZ895qw0ayx7NprZM9l15Gd8en1yCT
 u4/LCSG/a51hXE6XEFQDJuVxWnF+ShuZNv5D/KlVK0KMZCI1CsvBRmf6QEiOCVJxZjSvjcsD4OL
 tVzfXlG5TOepoC3PuXO/y5fgwn0t4x288UbbJXRhjZxWVfDJS6+hKRCl0orHfw2NzFCdwYGTAQz
 MlN6aQfE2n1XBWwnHZ6ntNpQkiO1Iw9Q97BpxNkk2LobwmYT3EEqdZIO+sX+B6EmUC29dm1hQBu
 Sqbki8ElJ3aG2xxl4Y4cpwgjmfRWkVyO5fu3v+XN6vskSbTBoyd15UsPpUAD6TXz6jjjqWSNyyy
 WIJ3POOdxE78Ft9MSQiXE1J0IVQDkDhOWnJxVNNsaHGOI5QHjwaz0DcgpR92OWIDuKqisbHkYuJ
 5dqFvMx4x0zURewmdFm45ce/TfaYBmQw1RUqD8KmutQIMfWOYMGx+kktAD0+ZacHTA5zX9qYpux
 770ooulwOvWjH8q1mkifYHfznvvKBz/i5c47GNXSSMhBETVLUIPrj0+PiHLY5opqLa7QnWrpImU
 F/l9K5k+JBLiqlChON4oheZ7aqkDOk=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>, linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Yixun Lan <dlan@kernel.org>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Long Wan <long.wan@linux.spacemit.com>

The default sdhci_set_power() skips the SD bus voltage select field
entirely when a vmmc regulator is present, leaving SD Bus Power in off
state of the power control register. To fix this, configure the bus
voltage explicitly.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 9baa82ced321..ce0c58e0b3c2 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -512,6 +512,7 @@ static const struct sdhci_ops spacemit_sdhci_ops = {
 	.reset			= spacemit_sdhci_reset,
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_clock		= spacemit_sdhci_set_clock,
+	.set_power		= sdhci_set_power_and_bus_voltage,
 	.set_uhs_signaling	= spacemit_sdhci_set_uhs_signaling,
 	.platform_execute_tuning = spacemit_sdhci_execute_tuning,
 };

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
