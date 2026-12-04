Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32111606A332
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ia7tpxCB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqaMMLW5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0FToDJGhKJziGETbE1C9L60Xlc5i2JA5HMjcdj9IWIk=; b=ia7tpxCBPBOyZEQ7hEYB8q0TfI
	lw5PmwgtwKWwIfwEo6OTC17QdQu+y/BFr7B0Fwca7VWh9/3MtsXped2mfndLYrpgvdYb90UVKsgAQ
	S8Xcqu9HBSztsdy5dKkVVdKjoZXUOXndM9dCe1I/lG95tLjV+6ia9AIj1jZP9TBdvXoRM6BqIpQbM
	8xAcYo7qK5UI2inoH559AaGN/+K/iCMPJgpGQEkUIxby/5jZHMroCbtvUc3grbMd1KquQSdQGSaDh
	80hAxwjPOBh+OKzp5fl3PJVGHfpViv/c/a2swrCuzuX/zGo5itch6nbGBC5RjcvK9V4enIj3Lt8vL
	AUKFxuYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUCV-00000000Z25-0b4x;
	Fri, 04 Dec 2026 14:23:51 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUCF-00000000Ywh-32Oc
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 14:23:43 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so448493b3a.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394215; x=1796999015; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=dqaMMLW5ZECUODY6YPALjjWGAAfGkTGcv8hUyt5o7hw4kpE5KjsumvaIWqESHERUtY
         gJKGq7hTqssu00nZfMon1e0bkuLe/Cw+uGPTePUz4wVdW/CRrfRJMJZ9WHV8u4qWOSTJ
         3QfrwqoVO28lesgr9y8oX9W8r5BnWnx7AeT8bgU4j0pBo87HJGyMtH6aT9/JFPYVOVJ7
         VMwd2FO5nlsMdr8mjc86mGuacjNxTCY2j+ZSZTyxWWsCtfvGn/L1e4BCJUBUbYmckp/i
         5IrP1D7sXIGZ90n+jZLJMzrMBoJxzPn5kioPwZFHT78dvH6Yu6yz5DkAJrvgqkAk0vQ3
         zuug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394215; x=1796999015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=g3INBaZgTLVv4Cm0Q58ji40gZqaHAVOtJVPSzhuU/6i0uq4WC0m+KJZ4fC8BXZihhi
         OrCVx2Je5qoac7JKGdEFBZJ9QlbmdOEIYvMUyX4zAz3k8W/ez6d00BlagC81ag7Qb49g
         fxC9SH9MTht7ivpD7C18W+aIRafnsHQaOj15p1d/vs47bCzovc5sm7BZylGzFH4s62iX
         icjrDHGhKrnxC/a3QzK6LOoYESOmIy0iQpBN56MERpPty+S3nr0kFEqlZkgPJTPxeYWv
         HWtO4yix7Ei8NRkiFcmn3J6ebeQsIDkTXYCbCogJomVAr2UWAzjRG+3u07qHtgN5lb3K
         1ztg==
X-Forwarded-Encrypted: i=1; AL+hErGDEyjBR9hCy6OGwgzNTVF8xeYPUKCCJh+8TynfV6lPsChTmeNVV9mh003OMBDqx7ijgGFb0/tDBnZEQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHAhi86ZY0gqbSUKRAP1cMu0a24fW26oZ/I2WblWNT9lnZFNtiU
	HA02CbaXa9mSnfuKCZFncUocCQgR42NK3NPtHN9C2hjHZ1qRl/0+kbh4
X-Gm-Gg: AZFdTZeMNTH+OeBxJdvOGJ0BLIV2UxFeIun8mRFPK26Y1I3LqWeLF3pfcdqWIvhYNub
	ULeR3rw6dKn2KkewbFom8M9oXvYz9KtrpM4dy2cFI1F16QxYJNRX0lOELHbrW/o5AR8G+SH34MM
	ZqLW/cw3PMZPiv0WcJoHufahsXvqHGderluw5BMwo579TYo6VcOVAHBlpVTzcLJKnyEQnagBk5L
	PYbnhkNsxiUYs5iRqph6Zul5B6DXG/MagPJn2AYLs9KQxF/P1Qvy+P/a1pWRtq5jtFjVW7d9Cn8
	LQ4tnpvJWAxwPOABet6tl8+6TGOqjurgv2JHKZvTx/f1pACTsQkebN7YejTR6ZWtz0pWLBiSP9D
	UFcCTG9q7Ps1Hrwi5ionM3PaDtByt6b35BchAGwRG5iuRRJjjxgmC4yOtNSij/ht6TlvA1fMTLp
	Y7va7+QbBaIHK6geNQh7/Ec7w9EiOUT3b+x2NM04dpy/wtiVn09rWtF/bjx+CKVC1socfwA8OFx
	WQ21E1JSxGbMULDPMt+m+05PBYqnujiF4k8ogqetn/4iV+s4QcXZjM0fluhJJYBEaFav3TA6/KB
	iA4cirQDSfQ8VUppOVFlPMcYaMp0KWQuEenb6l3mLwFhTSMMiDot
X-Received: by 2002:a17:90b:528a:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b5e0604fd2mr1879034a91.26.1796394214872;
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Fri,  4 Dec 2026 22:23:10 +0800
Message-ID: <20261204142313.137015-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_062342_298241_1E4DA137 
X-CRM114-Status: GOOD (  12.70  )
X-Spam-Score: 2.8 (++)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 82 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 87 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..9eb72512bdd6
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,82 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        interrupts = <61>;
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
