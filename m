Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91B5606A68E
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QFsycQHR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=0zu4JQ+l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tfF38n/As7m/umW5Wld7XyZxBjSpnlt1JxCqabOvJxg=; b=QFsycQHRMNBkeNt2NnQxeZc2mo
	U9seTm75WodSYQjpK9tQGtgGAJaysGPu8xfC6kawRAT+Rm7WMRrDC/lHiC6yjZCjEUw8oXUvOqzz7
	Y6UCuYwUerNG5akwo/pe5PglBbgb6d1NbOdMZwWjC9IXksnyvkFj4tTagadNj3Z+FSjEod8JLiZSD
	CzQ8Aohhk45mQjjRoYw0B7tdIWTd4f95fOnGtBhy9tyDJLX2RfO7fohwZZMQPKqmNC3jqNKGkmM+y
	qqEdVasGl0Idlv4ir93QyxEg+wa4hbpLytAKYvolA23W6/nhayEmNcsi1MP7g4M4vHcFrQcH3tuas
	NOuyvllg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3CV-0000000512Q-3ytN;
	Mon, 30 Nov 2026 15:21:55 +0000
Received: from mail-out.m-online.net ([212.18.0.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3CQ-0000000510r-3wXp
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 15:21:54 +0000
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRX1h4Fz1r86p;
	Mon, 30 Nov 2026 16:21:44 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=IzAp3Akg+hGkapcpaqUvrcAL5X6X2Xq+R3Uq/aJpono=;
        c=relaxed/relaxed; d=muenchen-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1796052104; v=1;
        b=0zu4JQ+l+IH5P7lZ3ci2olIg170Ui19DGGCj9tP2FXUOWp4HoKv64lcklsKgGfT3
         nGgPzCQJNZU/7DMQVJmqtjrpwGe/pwnQXpwalT5F1NnZCZ9lwYNjV3ILinsSXqmX
         /3jcatl3isw3rjARx7DerBAMHhyMr+Ls8TiDfMVVD1Ym4n1UhBBHPaOBZU85QMWS
         DvbTsQVSeA1/7QoWdByioTNZpiMy3YYi6VIG4fnFgZDk5/EFPlZhpvvpVS4Q/gkP
         Vu/BLF98qKTx7xw5JjC1b1ZujjFGX5eWD29lM24Wao4L1aPz9YpVaBmU+XnE+PyR
         2J6YN7qtO4XIcsOkodFPMQ==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRV5v11z1r86Q;
	Mon, 30 Nov 2026 16:21:42 +0100 (CET)
X-Auth-Info: D4MEIjDlkrlFSdwtY27N+kcPC2ppGrpyT0M3hRPLAR2/zRg0C2Hgmj5Akw+yA7Zo
Received: from wiesel.intern (ppp-212-114-182-19.dynamic.mnet-online.de [212.114.182.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jdSRT04v7z1qqlS;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
Received: from murmel.intern (unknown [IPv6:fdea:9b79:8984:1:bc7f:36b8:d897:ad34])
	by wiesel.intern (Postfix) with ESMTP id 80BB779A06DD;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
From: Thomas Gerner <thomas.gerner@muenchen-mail.de>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
Date: Mon, 30 Nov 2026 16:20:50 +0100
Message-ID: <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_072151_572042_03388766 
X-CRM114-Status: GOOD (  13.67  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bluetooth module of the Ampak AP6203BM is identified by the btbcm
driver as BCM4362A2.

Without this patch the hci driver prints this message:

Bluetooth: hci0: unexpected cc 0x204b length: 1 < 3
Bluetooth: hci0: Opcode 0x204b failed: -38

To getbluetooth working it is necessary to disable reading of LE tx
power on the BeagleV-Ahead board similar as for several other devices.

Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
---
Changes in v3:
 - As suggested by Drew Fustini use of_machine_compatible_match() for testing

No changes in v2

 drivers/bluetooth/btbcm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/bluetooth/btbcm.c b/drivers/bluetooth/btbcm.c
index 065536d4ec76..e58a14184038 100644
--- a/drivers/bluetooth/btbcm.c
+++ b/drivers/bluetooth/btbcm.c
@@ -438,6 +438,11 @@ static const struct dmi_system_id disable_broken_read_transmit_power[] = {
 	{ }
 };
 
+static const char *const board_broken_read_transmit_power[] = {
+	"beagle,beaglev-ahead",
+	NULL
+};
+
 static int btbcm_read_info(struct hci_dev *hdev)
 {
 	struct sk_buff *skb;
@@ -469,6 +474,10 @@ static int btbcm_print_controller_features(struct hci_dev *hdev)
 	if (dmi_first_match(disable_broken_read_transmit_power))
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_READ_TRANSMIT_POWER);
 
+	/* and for boards with broken Read LE Min/Max TX Power */
+	if (of_machine_compatible_match(board_broken_read_transmit_power))
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_READ_TRANSMIT_POWER);
+
 	return 0;
 }
 
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
