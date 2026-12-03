Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D0B606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RWNeNzb+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8fTmxEM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aF9fsFsAADQ6DWEUMurGi63v5rSi7xe3a6fqxF1HM18=; b=RWNeNzb+j9y53WOdO2HKhnNG0Z
	q8jegggZPpsTArlik5JaN52eT4VN0Jyc8POlAMhwjjq7It36ySNhfgm88mmTc8mL0RUQdnvjjzMFF
	JPRYUjkaPoKk5i7H748VpWWvsBOiLs2fwSBUCRjH+nE9rOWwwNNnInWi8SDQZIruaEzpSACCb+idP
	pSmjrDT09p2GP1vu+8INkTlSzS92w/wMmaLRGMOb2w4oY1069TIscdMO21682UH12aFpfX9Hprs3M
	L9Y52mUX7VvCHQlRXRD0T10aOZubLPJHLkqiaOQsX0o4td1HqYTUheHnE/6MOhn85Ulh75MoLiWlS
	4T7ZjA7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxcv-0000000DOYv-3mjy;
	Thu, 03 Dec 2026 03:36:57 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxcp-0000000DOYE-3WAC
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:36:56 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cd69954c755so10053977a12.3
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 19:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269011; x=1796873811; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
        b=F8fTmxEMMuCe7yQzItOx9jewXI8Q1rEHbWPcgiWUZnr0xnGX2dhCMgmRTK6sGPAkC4
         BcO4hTfiCEkd9ZtVre6NpvKbiAHLSDRzlroY2vlw0eszgRA26nxfUJCuqtEsvkq9s+Ly
         NjGq0keac5bQm+gvE7wEnxwgP9r81aJFsCWwJYKLh9sZNYZ9W9wFtnXVYDd3QWFgkch5
         MVNm+oqzTzORlCouhE/8ynsn91cxRaV+wax+U5afkteYd/7qTfGSS9I7eYPVlwEvegGQ
         LcObDbkDZgFzFl63ojFM2I5aXOFDD5QhpuAiBgqbD/z4B/5G1LEp5r6eCtN2nZywZYKe
         fH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269011; x=1796873811;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
        b=fjWSr0hdIBk7qpoeNi8AnhBLiaiT19L8Bqx//AkwKgpP2scEQAsZ08KQTgu5D7C1mB
         lMRs0k8nuH5RY3Tv7weqe8igdgPz7ktTIFD9oIYAvM8awi/cw+DIiXVYOSBPlLNefYAF
         OfHo+vxN0B2ySO/lddM6/gmu7rIs4SxEv4fAAEejPAsqIZ3a72F3iY3A0vqHKoTks1u6
         Cv4qByjYd2z3Ba4GG7vxJteSq79v49vPriqwHZ54Ymjzj0C3uPjIE+/hp6K3CQOVW3Sw
         vFCNgpvgGqFT1yZ0q1sKuFso3al7uPzQJZTvrBxPFVPaIdnQ3YCIrU3NA5ubKd0Ian6q
         YMxQ==
X-Forwarded-Encrypted: i=1; AL+hErGbQv+RpZxBsAL0JRDSniOvT8jTdxCibyaOT9YfH1rgUTrWvf1ZR10N1hjQeUc1OLs/uINwI6wj/Ol6eg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8UANkxYlrwTRPn6WHMQw4c/n3SS5H+WR6BJJjki+XPtIIqViQh
	BxwfSNMpJyQdxVHv9IqABbgpkbL5lhlHA2OrMHtdJRQRRzZQgMdfhYN6
X-Gm-Gg: AZFdTZctMcXHqeg+nRpIU0t7AS2Hv1Lf/f9HltEbbv95IWn8ksWVBUKKPl76gKLUWz6
	XiOtdOvtl5L3X18Pm3yEisIT8lgqF9QJSLn0yHH0447eB12p8RvzzUCh47nV3aLXae+SDfcs1ke
	PFh4MD8RQ1pKUZZxHr0CGMh3v3xah30TmzkV59WKmcvDrYCpa1E0gpV4yP0tJjjIOygxSUso5KW
	7G8C9H9MXhKNeCYg7RJbfYL0he1GGszDFbKLmQVSMbiR45qsDH4a9cTQcQ9T4T8uKhzOcW4YiAQ
	/+wH7Q5lA4hiBJ9wyIRXMyJrF92yMnjpiPKhPqLvS/dgLomLRkizwf31Hc2I5F0aXBKznfKHJdT
	dk18UJrnVCi3dUXNoUxWGpVUeEZxaQ9wFP5FLV8Ii0KMB5ZeulAdwuiNUXz73/BXEucQC8SN/ZU
	TcRVqiwGJQzFOmgVT0YrWtijmGdeZx3XpJPeYLN8lTQhaP4Yw8aj3C/1fyLxdZam99WgiNiTCOh
	Zf/igqo9gSaHTfltp3W6XY+Izzj3JHdOK/7sHfIMszgQ95ot2Lq1slMwGBem24K8kCKRo6LAMAm
	E0Rc/P2jJ9NaFcrsfa2Y3GqigFlSI8mIh9JFnroUsgDv
X-Received: by 2002:a05:6a21:a8f:b0:3c3:6f6c:aa21 with SMTP id adf61e73a8af0-4014b65c64bmr42843166637.11.1796269010741;
        Wed, 02 Dec 2026 19:36:50 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:36:50 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on boards
Date: Thu,  3 Dec 2026 11:36:18 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Change-ID: 20261122-fix-bpf3-eeprom-51ba6e0f110a
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=4272; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=oVqx0l/uoa2GbTA3toQIpb3YQQn04OHar4yETbas96I=; b=dxhvcrfdNCKFRZWosGKu9+Q/rBI+/3hhtxHCvHBzwk8ql1Tu+n0VJl3ns8EYhgjSBa1fQ8dnp 6yBZ4e+K/QPDWDQ5PJjYhaeILO8Fhf6mNVkg2o3nLgXqf3YXKUCrS8L
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193652_017286_1E9DB9B8 
X-CRM114-Status: GOOD (  16.05  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EEPROM page sizes on several k1 boards do not match the populated
parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
use the Giantec GT24C02B with an 8-byte write page, but their device
tree nodes declare pagesize = <16>.

The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
corrupted write leaves both Ethernet ports without a MAC address, which
is how this was found. Problem logs in u-boot are as following:

```
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 18
TLV Name             Code Len Value
==================== ==== === =====
Base MAC Address     0x24   6 FE:FE:FE:90:1E:F0
MAC Addresses        0x2A   2 2
CRC-32               0xFE   4 0xDC3129B4
Checksum is valid.
=> tlv_eeprom set 0x21 "k1-x_deb1"
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 29
TLV Name             Code Len Value
==================== ==== === =====
Base MAC Address     0x24   6 FE:FE:FE:90:1E:F0
MAC Addresses        0x2A   2 2
Product Name         0x21   9 k1-x_deb1
CRC-32               0xFE   4 0x14813093
Checksum is valid.
=> tlv_eeprom write
Programming passed.
=> tlv_eeprom read
EEPROM data loaded from device to memory.
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 6
TLV Name             Code Len Value
==================== ==== === =====
CRC-32               0xFE   4 0xD4431C18
Checksum is valid.
```

After executing the `tlv_eeprom write` command to write data to
the EEPROM, a subsequent `tlv_eeprom read` operation which should
have retrieved "Product Name k1-x_deb1" along with other data.
But it failed to load anything because previous write was broken.
With pagesize = <8>, "tlv_eeprom write" through u-boot's i2c_eeprom
driver and the following readback succeed.

Tested on a Banana Pi BPI-F3. The BPI-CM6 page sizes were confirmed and
corrected by Junhui Liu. Correct the page size per board, one patch
per board dts, and the stable tree can pick the fixes independently.
So that's rather a quite big change, I didn't pick rb tags from
Aurelien Jarno Troy Mitchell and Anand Moon. If you don't any problems
with this version, maintainers, can you please add tags when committing.

---
Changes in v2:
- Split the fixes per board dts.
- Drop the BPI-CM6 IO change; only the CM6 core board's eeprom@50 is
  changed. The IO board's eeprom@54 stays 24c08 with pagesize = <16>.
- Add change to R2S board, since the EEPROM model was mentioned
  in a previous commit message.
- Link to v1: https://patch.msgid.link/20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com

To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Aurelien Jarno <aurelien@aurel32.net>
To: Vivian Wang <wangruikang@iscas.ac.cn>
To: Michael Opdenacker <michael.opdenacker@rootcommit.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
To: Chukun Pan <amadeus@jmu.edu.cn>
To: Anand Moon <linux.amoon@gmail.com>
To: Andre Heider <a.heider@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev

---
Zixian Zeng (4):
      riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
      riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size

 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts   | 2 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts  | 2 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261122-fix-bpf3-eeprom-51ba6e0f110a

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
