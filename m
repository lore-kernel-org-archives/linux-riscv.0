Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B88606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 19:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IP3VoL1o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hI+N7NId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2hKY9ktWVXV78S8+gjqNXfr96guZGTi5IDZg9LB9KKs=; b=IP3VoL1olbPAmRmTQRmd6UXFRC
	4iTjKA8MC2BUyF9aNU5a30Xj6cl7likU2GAgbJDWn1mjUemPOGUbD6dA37Gj9wagdmwElPyDffwBh
	iKIPLmeU04RpfeuKsKGGpSB3nYB+WTjzhIYpEIHeVQaXAh4XbUWO55TaYbjaPBoDzfCAIfN7z65wH
	T3foQlG4Q+aNHCL5W/Z4aWzngRTRFE6ApihkMsOKsrGGcf1NC/mt6w4nxoP6aJ6xC2CpNh/fBKkhS
	nHmNb+ZovyAvim4ZZf5ZaCj49sJMueSTMuLH0mnfHkR9rsLt/SdrEEU5MrfmqDQJiebEiIqEcHlIr
	EsVzh1FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMta-0000000D26V-2Zzt;
	Wed, 09 Dec 2026 19:00:06 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMtX-0000000D25u-3uyT
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 19:00:05 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796842775; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aUJK42Aaxl7zrBDABDV0OUDlA7y5RoqaXxENY4s58JN/9L9DkOExB97mZodBBhkki5iQWvXveSwAseIgzCBpnlYS6n9WPlICmckAe08tg/hZ3pRieHaykML6IWAenMpCIsN9Dr7c+qFL9pxnTiI5wuvRmfCms6/gn1jSaC8v8es=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796842775; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=H1sidIIm88EDvHWMpK5OHYbjJHTczqQbUTJByoydel0=; 
	b=MmHcFRlhAk1iGOaZybwpno0DAHgqeZXxLZ6qbDazb6cG4uA1kljLUyV//mVJ47SHiQrZCM7ygIb+Poh/ThRzXWKgBvLLgncaNLYVR6DqDRkuOQUGv0O1BFnqXCBqMj5RL1TxiTACgsALh3Qy1YNPJkf76QFLb9XbGeYa62x2hSM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=hI+N7NIdKcwGE1JejdlsunT3EB10lEKSFtG6CbesSkt0WabJ7TEq4UZkZXdySIusin/h4DsSL2GtR0K1WCwcsokZNVqa6W2QIEYd0rN4DE4nIZl5AsLZFg1dhMYBrwOJNU95/qfpX6WpDKQIv7CXOjcKUC5jNl4kJHsdZalgG4A=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=H1sidIIm88EDvHWMpK5OHYbjJHTczqQbUTJByoydel0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796842774051783.3235393752756;
	Wed, 9 Dec 2026 10:59:34 -0800 (PST)
From: Daniel Almeida <daniel.almeida@collabora.com>
Date: Wed, 09 Dec 2026 15:58:45 -0300
Subject: [PATCH v7 1/5] rust: clk: use 'kernel vertical style' for imports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-clk-type-state-v7-1-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_110004_001163_4BF06F31 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29udmVydCBhbGwgaW1wb3J0cyB0byB1c2UgdGhlIG5ldyBpbXBvcnQgc3R5bGUuIFRoaXMgd2ls
bCBtYWtlIGl0IGVhc2llcgp0byBsYW5kIG5ldyBjaGFuZ2VzIGluIHRoZSBmdXR1cmUuIERyb3Ag
dGhlIGBSZXN1bHRgIGltcG9ydCwgd2hpY2ggdGhlCnByZWx1ZGUgYWxyZWFkeSBwcm92aWRlcy4K
Ck5vIGNoYW5nZSBvZiBmdW5jdGlvbmFsaXR5IGltcGxpZWQuCgpMaW5rOiBodHRwczovL2RvY3Mu
a2VybmVsLm9yZy9ydXN0L2NvZGluZy1ndWlkZWxpbmVzLmh0bWwjaW1wb3J0cwpSZXZpZXdlZC1i
eTogQWxleGFuZHJlIENvdXJib3QgPGFjb3VyYm90QG52aWRpYS5jb20+ClJldmlld2VkLWJ5OiBP
bnVyIMOWemthbiA8d29ya0BvbnVyb3prYW4uZGV2PgpSZXZpZXdlZC1ieTogQWxpY2UgUnlobCA8
YWxpY2VyeWhsQGdvb2dsZS5jb20+CkFja2VkLWJ5OiBEYW5pbG8gS3J1bW1yaWNoIDxkYWtyQGtl
cm5lbC5vcmc+ClNpZ25lZC1vZmYtYnk6IERhbmllbCBBbG1laWRhIDxkYW5pZWwuYWxtZWlkYUBj
b2xsYWJvcmEuY29tPgotLS0KIHJ1c3Qva2VybmVsL2Nsay5ycyB8IDI0ICsrKysrKysrKysrKysr
KysrLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvcnVzdC9rZXJuZWwvY2xrLnJzIGIvcnVzdC9rZXJuZWwvY2xrLnJz
CmluZGV4IGYwNGY1YzRhMDNkNi4uYzczZmU3YzU3MjUxIDEwMDY0NAotLS0gYS9ydXN0L2tlcm5l
bC9jbGsucnMKKysrIGIvcnVzdC9rZXJuZWwvY2xrLnJzCkBAIC05NiwxMSArOTYsMTcgQEAgbW9k
IGNvbW1vbl9jbGsgewogICAgIHVzZSBzdXBlcjo6SGVydHo7CiAgICAgdXNlIGNyYXRlOjp7CiAg
ICAgICAgIGRldmljZTo6RGV2aWNlLAotICAgICAgICBlcnJvcjo6e2Zyb21fZXJyX3B0ciwgdG9f
cmVzdWx0LCBSZXN1bHR9LAotICAgICAgICBwcmVsdWRlOjoqLAorICAgICAgICBlcnJvcjo6ewor
ICAgICAgICAgICAgZnJvbV9lcnJfcHRyLAorICAgICAgICAgICAgdG9fcmVzdWx0LCAvLworICAg
ICAgICB9LAorICAgICAgICBwcmVsdWRlOjoqLCAvLwogICAgIH07CiAKLSAgICB1c2UgY29yZTo6
e29wczo6RGVyZWYsIHB0cn07CisgICAgdXNlIGNvcmU6OnsKKyAgICAgICAgb3BzOjpEZXJlZiwK
KyAgICAgICAgcHRyLCAvLworICAgIH07CiAKICAgICAvLy8gQSByZWZlcmVuY2UtY291bnRlZCBj
bG9jay4KICAgICAvLy8KQEAgLTExOSw5ICsxMjUsMTEgQEAgbW9kIGNvbW1vbl9jbGsgewogICAg
IC8vLyBUaGUgZm9sbG93aW5nIGV4YW1wbGUgZGVtb25zdHJhdGVzIGhvdyB0byBvYnRhaW4gYW5k
IGNvbmZpZ3VyZSBhIGNsb2NrIGZvciBhIGRldmljZS4KICAgICAvLy8KICAgICAvLy8gYGBgCi0g
ICAgLy8vIHVzZSBrZXJuZWw6OmNsazo6e0NsaywgSGVydHp9OworICAgIC8vLyB1c2Uga2VybmVs
OjpjbGs6OnsKKyAgICAvLy8gICAgIENsaywKKyAgICAvLy8gICAgIEhlcnR6LAorICAgIC8vLyB9
OwogICAgIC8vLyB1c2Uga2VybmVsOjpkZXZpY2U6OkRldmljZTsKLSAgICAvLy8gdXNlIGtlcm5l
bDo6ZXJyb3I6OlJlc3VsdDsKICAgICAvLy8KICAgICAvLy8gZm4gY29uZmlndXJlX2NsayhkZXY6
ICZEZXZpY2UpIC0+IFJlc3VsdCB7CiAgICAgLy8vICAgICBsZXQgY2xrID0gQ2xrOjpnZXQoZGV2
LCBTb21lKGMiYXBiX2NsayIpKT87CkBAIC0yOTMsOSArMzAxLDExIEBAIGZuIGRyb3AoJm11dCBz
ZWxmKSB7CiAgICAgLy8vIGRldmljZS4gVGhlIGNvZGUgZnVuY3Rpb25zIGNvcnJlY3RseSB3aGV0
aGVyIG9yIG5vdCB0aGUgY2xvY2sgaXMgYXZhaWxhYmxlLgogICAgIC8vLwogICAgIC8vLyBgYGAK
LSAgICAvLy8gdXNlIGtlcm5lbDo6Y2xrOjp7T3B0aW9uYWxDbGssIEhlcnR6fTsKKyAgICAvLy8g
dXNlIGtlcm5lbDo6Y2xrOjp7CisgICAgLy8vICAgICBIZXJ0eiwKKyAgICAvLy8gICAgIE9wdGlv
bmFsQ2xrLAorICAgIC8vLyB9OwogICAgIC8vLyB1c2Uga2VybmVsOjpkZXZpY2U6OkRldmljZTsK
LSAgICAvLy8gdXNlIGtlcm5lbDo6ZXJyb3I6OlJlc3VsdDsKICAgICAvLy8KICAgICAvLy8gZm4g
Y29uZmlndXJlX2NsayhkZXY6ICZEZXZpY2UpIC0+IFJlc3VsdCB7CiAgICAgLy8vICAgICBsZXQg
Y2xrID0gT3B0aW9uYWxDbGs6OmdldChkZXYsIFNvbWUoYyJhcGJfY2xrIikpPzsKCi0tIAoyLjU2
LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
