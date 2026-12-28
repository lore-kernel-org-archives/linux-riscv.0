Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1790606A6A1
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Sul6B5F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FS0cGpkL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cRK2JmIDkid/Azk96klg2EajfIJ1/gfA6jd+ll8cQW0=; b=3Sul6B5Fwy73wcZrdWnvvs/d3S
	guCYdoEWMiSsAGy8/1RGA0CQrExuapsdl92PCMm92onEv4Whw6rLtl2aTnodty/ddnvwn9sP/+0p3
	zjnCaJnNo00yGcCAVsrjKVHKK33LOmS1GBG8n+gHyQy/PJMHAUCP0IrBl7E9cQ3fPlRNiKUysgdb2
	ESHpjpLfwP28oGWwNfU+56MQgaFY5aQEiE2W5rRAYJCTRWSMGh3i0of5+dboDolvxoeteZt7TLPMh
	9z+GNQQMVj7EMpcAJu0S6OHpaJLUxrBGExe0jGcnAQA9mo88b9i1nCUxxUKdwcHkbRRLQsHL7HSf+
	zbgz3l6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC7t-00000002Txj-3ca4;
	Mon, 28 Dec 2026 14:55:05 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC7r-00000002Twf-2h0B
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:55:05 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2064932a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469702; x=1799074502; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=FS0cGpkLpMGDnYv23KLpssJdYgqmxGnJE24QMFnP+SykAeBzbe+ptWXlKazMsFn17i
         +8BzK3OEV+3/lvtJZ8NvaIUOxm+nh9Q3f1j2TI23vtR01C6XN0quJWu8hSXVT+PyWihP
         WugMjAsRXLPHqJz0FT3aYbDF/Oj/k0K3lMVvfn/FNhByC7dkRaD9zrJGSGZS8PGK7g+O
         iIeN4ulec3btEFBk10VvMOaa/LxpyIFrDve+TY4R6HvIhuMtjRQwtxgxENB/ZkWnapin
         LWTC8jIRDohWJ/xnOAqpbUlJQ6Ia7U0q8BQq5anaQz6CdR1/R9dbmYePCUasbBsZQ+0n
         Uc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469702; x=1799074502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=t4jnLhMNj+Tx2d8qN++JPZM6F259LF3u44ZB1LesZXzXyo8eYckjUatoLvs0TybR56
         41fxxJ1QYmgf2K0Kf31nMlp/RQdh3aEPvXF7154yP7jnUNV2qlPI8SWC/YsZvcZCHvM0
         MYiLos7B7rrd2Rm36cjNvF+1U5Dxk2Tmn5Pp+OsQtZ1eULnSHrCbywhS8qr1tSmrPVkg
         bDJPkDvPtbGEQzN/1KJF2ORUGUjSwWksQ9yXAtet2IEYyfepxF7ykWTAp43vVyEPGAIz
         aCN0h3wBzb7bRf/aS0JVh25N4lxm7UnvNDBrquKhDLiFkN51mVBdscKBrY23o9fQjQ1I
         0spg==
X-Forwarded-Encrypted: i=1; AL+hErGWrtemXk7tmljEzgiZEiMkLMgQH5RjZvHq7urOjMhmP/h6kv6BG1NNFY3J+PsDyu/dEE1wy7AKn1QrNw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJ3jniQ7sfuYiH/OOVBfIFTuIlxefQuO/cPICU/dLuwA9chOFM
	C2p63iATHw6ipDfGFo0//CKNiFHu34NzEZD/2lo1mnnO+WfULYlmftv6
X-Gm-Gg: AZFdTZfk0utT5m5p2HVJ4+6xHFnBml8YDvYm2DTvOQaCOxybZsqYZN055qsxVlGUhQt
	MIfl8Yreh15xzLwnq1GLbiNEyOKvUiuNYV5l8+lBYrPQgz7BflseBizibXjuZQq1gxgIz+MWChj
	49wYHZqXkm9cvyDmSD4pp1EUR75+lJV++XhoX1VU9MS/4RfA6Hncn3AuCaJCFvnQCtPBUvo+wx4
	oWhn8fia/bDw/n1sM04zR7Ic75XeZQU3zc11z24+ys73huhOePD7fRBND3jO777nmXgGA24aDBM
	HnHbHIW85fqGTJ/v/4/te71lBYVVv34fcpp7+L5sabVnSXpqGXf8qtsKiScTdXjdPvdIhp/0oZ0
	OxXd7uIJ+kCwwzEi2O7bzVMKKLN2i/77BQ3pWsV9K9nFFQoZ1GsAunBdO5klspt9HyFZfEcYIz9
	/HnZpeNFE/gg5nbztD1lpPEV7z5olJQLb1awYclfQ1fQEdaXbFhFt4k05ASlJXHCbfqFTpFndAF
	IZ5dIt82E/e7bHZPgXM+LjLO0anPeIrarGLAJvEm+kpSkAM4D3kvkppJGMoQRE/5QgQ3wMnVMBM
	PgUfSibzaYh24lUtcMNCsk7U/U3Hnh8J7sGj2oqvBK77pEUdwhS1B2w4/cqpRj9glnVtjvQ=
X-Received: by 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr15435150a91.15.1798469702458;
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Mon, 28 Dec 2026 22:54:32 +0800
Message-ID: <20261228145434.47765-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_065503_697813_45F09F11 
X-CRM114-Status: GOOD (  12.11  )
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
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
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
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 83 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..17eeeb125136
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,83 @@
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
+  interrupts:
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
+  - interrupts
+  - clocks
+  - clock-names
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
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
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
