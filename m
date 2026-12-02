Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9EB606A329
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J090Ar9s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB2I4cBD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=itCi4zh+wujC2aOrT8sMysw7+QEpUV/2Vqrb7+dDpDs=; b=J090Ar9sZaRAFeYK1HdhlBcOjW
	hS2B32mwaVaE6Jjrf7t4cOfaufy7jUG4aPISkU1yR9B/DmWBGrnMYBQNBQpscWaZfGZOJQQc8Q2pI
	bhU9uYWnLL1NcEs2sY/l0/+AvoT1r3n0HJUfCRp6+SRyvN+9nfuR4Cmv5ZFOixetnwFFp84xUD853
	UhlplB1/1k4LYKPG3NHlLdkFZWQhqsspfh7Soy3XC5cXfW3Gr7WzSZQzAaWAca0DwY3oGnBxsgsaU
	waLUcCCo3KUDwBz/XGONMAVmqGsSVpUuvur4bgf9W9j0f0GyxBPzMiVujjUKscQJV6+YI1f6IzwaQ
	r7Seg2+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgaJ-0000000Ap41-2CGt;
	Wed, 02 Dec 2026 09:25:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgaI-0000000Ap3u-16n6
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 09:25:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00682406E9;
	Wed,  2 Dec 2026 09:25:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7881F0092A;
	Wed,  2 Dec 2026 09:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203504;
	bh=HiyUafWQR78G1ho0PlisDRj3QbZiRTwZIYM69YSeo5k=;
	h=From:Date:Subject:To:Cc;
	b=MB2I4cBDT5kBuQnP6Ec79cknfQJ0RY1OuxQHzhbiyYQ621uVBtQmXjig8smXprNfh
	 x6tq+0XC0zFM8gtl+cGxLj3MdXpinlavSLl1BfHBUz3j4PzeBOfsj8REv1BwtI1lKQ
	 +woRVUG0wW33uwHII77wDGhDFRkaxCsi2JG5w47F3vzQZYRILScLm09B1nDrqASPPk
	 Hi+ofM3mOEOk/Iw1mdjpxbl70WsGiw5xXSQpi2XT9n4irVn/HXkIdMVC/YuS7wtNk8
	 6ixmRAoY6ybbK4ZWNfVt/r88uhkMeimOYl400DHUrKedrMafOwbYzOKweD2tC+7yUc
	 KUl9REpfgLhQw==
From: Yixun Lan <dlan@kernel.org>
Date: Wed, 02 Dec 2026 09:24:57 +0000
Subject: [PATCH] pmdomain: spacemit: Suppress driver bind interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQrCMBBA4auEWTsw+UGIV5EutBl1jKYlaUUIu
 btpXX6L9yoUzsIFTqpC5o8UmVKHPigYH5d0Z5TQDYbMUWtLSA6jxfmNa3pJiuic9Z6D0UQOejV
 nvsl3P56Hv8t6ffK4bBto7QfDl5EzcwAAAA==
X-Change-ID: 20261130-04-k3-pm-unlink-44399ed21004
To: Ulf Hansson <ulfh@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376; i=dlan@kernel.org;
 h=from:subject:message-id; bh=n1Ta7rhEPxwL52IRxqz88G+usM+hD3vfzNidq3ScGP8=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrD+Pr5a6WS0nMcYWILNIGjqmjS4g43wAQzY0aJ
 qPtpWsBMHOJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw/j6xsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2s7w/9GGCjSQhkLZ+DS6d5k1cgiD7kn/L61eX95j24DgHqsfoEq0NqbdEaZ
 2+snG1Esq2fCJH7zeNzZrKo71ENtRfpXZB4IBoTL5zWk/xgx5U9CHch7sGCRutkwJX2qENSDVi7
 OZXet5GlB5mp7Hr0vOju0fSDxUtu4/EDsbyZET3hajZbkniz5bqfwnfrzIrRlWkUa20oWELTyrh
 2jM6QE0Y1UBneIAe7j5Lem0Oa1923amcazaD4RiD9VqmYGCvv00DSPTD7MCRzZn1BoZPzljn5Cp
 Xz9E5uD1z9y18DT4GkdWKP59749GnKbW+TBpyXierDf12zycozClfyUCZ1ZElok27oFDzuwMboq
 sA5LjhHdXtWx6259RlL+e839GVlEheRAR+8qdIu95DTL2cZP/9udM1JduGsr3fwnx88tMwqgDOY
 IW0c0eEHRdMvb5FxpiqLQTcfQxDdkNv88P8vrIYmxRTSW65rIVlSrRi77vajHoANticdXhcdvaZ
 onDWgVtyOxv6fPWtkw9EqR1TZwVy6zOCEWNfOOsNcCgQ13fzbPjalKUXi06Cc49W/RRUQ3aHiwU
 hjE9f1dmehfThE/kjGEbLsCvH5J+/+R7UDxJBqKawsKR52AEkxE/nsFgZg8heVhSyebJqWmsSWp
 V5Zu+/PMuKkhlznpcLt4w4yZFB2Az0=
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disable the unbind/bind interface for SpacemiT pmdomain driver, so
the sysfs interface of
 /sys/bus/auxiliary/drivers/spacemit_pm_domains/{bind,unbind}
will not be exposed to user space. It will avoid a kernel oops when
access pm_genpd_summary later if device detached.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Per discussion in this thread[1], Suggested by maintainer to 
disable the bind interface.

Link: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org [1]
---
 drivers/pmdomain/spacemit/spacemit-pm-domains.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pmdomain/spacemit/spacemit-pm-domains.c b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
index 9d77d3f4c182..8f3f9027b0df 100644
--- a/drivers/pmdomain/spacemit/spacemit-pm-domains.c
+++ b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
@@ -415,6 +415,9 @@ static struct auxiliary_driver spacemit_pm_domain_driver = {
 	.probe          = spacemit_pm_domain_probe,
 	.remove         = spacemit_pm_domain_remove,
 	.id_table       = spacemit_pm_domain_ids,
+	.driver		= {
+		.suppress_bind_attrs = true,
+	}
 };
 module_auxiliary_driver(spacemit_pm_domain_driver);
 

---
base-commit: 6d18e4c50cb03b45cd36e7dd837a503088a102d4
change-id: 20261130-04-k3-pm-unlink-44399ed21004

Best regards,
--  
Yixun Lan <dlan@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
