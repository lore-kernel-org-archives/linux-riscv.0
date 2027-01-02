Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2E9606A31F
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 08:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nSnwLX+4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YyeaePOW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QSwAgIqVQbREtXmUW8JYLKiE6+58Wc5mjwvul1nZ/JI=; b=nSnwLX+4+HzO4R93g7saT+9zAO
	8efX6ZhDQVEP0YGp2rQwIl1cMr+JQWHxAmU5Pl3AW4BzxXefVRCjYxsRMXQMniqPfj+QBH7eiMtJf
	E1QcPQkUxYeXAVFRiYTUyCI8lMRkcA94ViCFh3phVkTGLSyyQDJlIWj+7CUftTRvlQ2LAR1LJ6XLA
	J03ta6+nM6IXvoxXOKr24nkjy/1T7cKZcHF4/QP42aqmJsbbMLXT4W7EWq6XlMYcT2CtlhU8NCREz
	hcLdvVG4NNujF0oPcJNZImeZN1EIgMkKJuaqqxdqwdsmmKUes2RM0yOotxZ8vNvZ4/6ZUJYhAMeaw
	+SK7IbhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjuXs-00000002Fm1-0iCQ;
	Sat, 02 Jan 2027 08:33:00 +0000
Received: from smtpbgsg1.qq.com ([54.254.200.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjuXo-00000002FlC-0BJF
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 08:32:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798878728;
	bh=UFKqP9R4M1CdFTu9QpPs5crxIshGb6Hx0wdLKW/wmqI=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=YyeaePOWdOdfw1CKJOnfL5MiLHVkN5uh2a9nkbtmZSlyoZv6M+oVQlLI0ij9zow2X
	 KYqbff2Wd8PVz0IbBMI7S3xf2KVz+yzE95fzgjn5lelfC4d4LsP9EF3H2ZKNA0z84o
	 zIQlEYs+GDlH0NCoIXu69fttPU2aCmraWzspZUmY=
X-QQ-mid: zesmtpgz3t1798878721t2b6c7d98
X-QQ-Originating-IP: jtJH0RDpRHkh6cW2Gqt1KWmr/Ge7av0RSxByd1xin/E=
Received: from LT-PANJUNZHONG.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 02 Jan 2027 16:31:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18250804215448002171
EX-QQ-RecipientCnt: 15
From: Junzhong Pan <panjunzhong@linux.spacemit.com>
Date: Sat, 02 Jan 2027 16:31:59 +0800
Subject: [PATCH v7] dt-bindings: usb: ci-hdrc-usb2: add spacemit,k1-usb2
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270102-b4-spacemit-k1-usb2-v7-1-f9ff536be813@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIAP61OGsC/33OTW7DIBAF4KtErEsEA5iZrHqPqgvMT4Pa2JFJr
 FSR714SqU0Wpss3mvnmXVmJU46F7TZXNsU5lzwONdiXDfN7N3xEnkPNDAR0AiXwXvNydD4e8ol
 /Sn4uPXCyLiQPqIJBVi+PU0z5clff3mve53Iap+/7k1nepv97s+SCJ0CfgKIB6F+/8nC+bH8Xt
 348sBs8wwMjgesY3DBhlYaUnDCyiaknDOw6pirmoxVkkDqhqInpP0wKQeuYrhgEwmgU6ECuiZk
 HJmWjmamYAa8QyHvXtZt1z1ijWVcx7ciFgBot4Cq2LMsPx8QwaEACAAA=
X-Change-ID: 20260812-b4-spacemit-k1-usb2-97adfc283d58
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>, 
 Peng Fan <peng.fan@nxp.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev, 
 linux-riscv@lists.infradead.org, 
 Junzhong Pan <panjunzhong@linux.spacemit.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798878720; l=4047;
 i=panjunzhong@linux.spacemit.com; s=20260306; h=from:subject:message-id;
 bh=c+BOjCdTPJDRk92mbVmG0twmATESR/SRvviJyBEqOfA=;
 b=Jw/DIo5Mcl7PCblDn8qlP0i2iHFEKrPfrndxV1TfQD3Coa3cTsXO1nRdDAxrxrFcgWeSatx3S
 LIRRBa4dJR5BF3ObbqL1RkSRhY35yiEuZeSbxM0lbWql7wpqGXgfeyE
X-Developer-Key: i=panjunzhong@linux.spacemit.com; a=ed25519;
 pk=bY08BOg2T9H93/jG8fEE/tVmdXoQQMp9M2rtzPFoyJg=
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NnJXkLMqCgkX/TA6nxc6UV9vGisyf6rROUeUy46SSIoeXrnmpcJOKF3m
	0yCAA2vYjjiIP7jCf6kANJsGJHyH1jZ/zK00UepD2wjBdcZYn8k3g8R4cp7otjG1l1pxZCZ
	8coRCmrY/lfQu1QmvCgmMO+juTWGeaEGO4xpsg9QGf8cIuCYsl1rTZZ4wURtnrLQPhKPIzt
	281/hPMN2SqLmb21fkMobnnKoyazHg/Bm1y8dIPidzM5KoEeJC0BoojSeJM8A5PoIc03I64
	unXv7hbGY9FGGuojWpxGaYPh59Gs1O9PK8Ri3xtAeS43hJOlA6tF6biOyjTj3zTeFy+nCXO
	Kz5qi9HTfDkVmdVUNm4ekwCb1YDAXdbMMcr+Vcmrb4JXtC/nuwKCQwJSIA+Ri/vPY7ZaZzs
	k2bGnlRUy6TENlaGtHIsixT+jnYNoxeUnkrJjZ7UVK+c/XxQ3eRW8IzTIYFweMqw9Rwr8NV
	PqMt+vs0GgAzrA9eQdSNodtGpJYr0biAEmA+pDXBRmrUWzARD+Fs8JNzAujEgg/81CsZ2wr
	2oG2E+FFkZeLNoVdAEjImgjHDr8BmJkc877zCC27crx0HSPOFwoFhRw5+mTXmKKTmqwCfHv
	VPvQ9D8T6ys/yIJRNT52Db16sDcLXXRInsjSsNWUcotWBBpHwKVR2gjaeeL/aN1Frf2PA1v
	0FFH30RWOsko1mFi+D4lq4w2trqfhB+esQBy5hwQd8Z/qouATVRmpXl4zxF5JfpSQJ9Uot9
	LIMtsBkcOj2porITNcxyhcdGnMiaqjuDBQIxc7GLt5RmYn3ZhTnUKsfgy617H7s+4VAZsRr
	ZuJWX7Z3Jzn68wH0QgoUMRN41Zge1s/x0a0jBreNcqBK/wyV974lFX9nhcg/ye/r8H0ZvWo
	9+qsut7m2Uor0lSnPWfa5DNqPobIDoifueU7yEapVZyzV/heW2TaVeq2khSYGlKn1RLTO7v
	q88JBm0N3g7d7OdgYkkXkEWWJlPh53hmnk/vM54YAXzEg0Dsg4+SnkSkS93vK5CeBudP/Mi
	Ah0UWesK7zUp+rtWkDoftaoxRaV0qJVRH/EGWAP9xvxyxzTyve5qh5Vj/h8tsXfJTi2eqBY
	JQAZC97iMvFTJFZ2G1ZXJTpgT30WdCGmcE80yQPodEq7n8CB2wNHeiuQAFkmMNo5lIvMarX
	wntorB5/pPKrLrw8rPUvnPNdEQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_003256_920261_F0CA357B 
X-CRM114-Status: GOOD (  14.68  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-23.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB2.0 controller on the SpacemiT K1 SoC is dual-role capable but
has no internal OTG registers, this requires flags which disable
related features set in platform data. Add a compatible string to match
the platform data.

Chipidea USB2 Controller on SpacemiT K1 requires 1 clock and 1 reset to
work, add constraints for it.

Signed-off-by: Junzhong Pan <panjunzhong@linux.spacemit.com>
---
The SpacemiT K1 SoC has two USB2.0 controllers, one has Dual-Role
support, but the hardware has no internal OTG registers, the other is
Host only. These controllers are compatible with Chipidea USB2 driver
with some flags set and reset control support.

This series is based on 7.4.

The driver patches have already been merged into the usb-next branch of
Greg's usb tree (https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git),
so this revision only contains the dt-binding.
---
Changes in v7:
- rebase on 7.4
- drop the driver patches which are merged into the usb-next branch
  of Greg's usb tree
- dt-bindings: add the clock-names constraint and drop the redundant resets
  minItems for spacemit,k1-usb2
- drop the tags from the binding patch, the binding has changed since they
  were given
- Link to v6: https://lore.kernel.org/r/20261119-b4-spacemit-k1-usb2-v6-0-4a9add848728@linux.spacemit.com

Changes in v6:
- split the devicetree and defconfig patches out into separate series
- rebase on 7.4-rc3 to pick up the devm_kmalloc_obj() treewide, which avoids
  a conflict in ci_hdrc_usb2.c
- Link to v5: https://lore.kernel.org/r/20261117-b4-spacemit-k1-usb2-v5-0-52c3829cca69@linux.spacemit.com

Changes in v5:
- rebase on 7.4-rc1
- drop the ci_hdrc_usb2_priv struct as sashiko suggested
- Link to v4: https://lore.kernel.org/r/20261009-b4-spacemit-k1-usb2-v4-0-2d98e5324d9a@linux.spacemit.com

Changes in v4:
- drop irrelevant Tested-by tags collected by b4
- collect Reviewd-by from Yixun
- Link to v3: https://lore.kernel.org/r/20260927-b4-spacemit-k1-usb2-v3-0-ce7095896039@linux.spacemit.com

Changes in v3:
- collect tags
- merge the two dt-binding commits
- use local variables when acquiring devm managed clock/reset
- drop manual clk_disable_unprepare() from the remove path
- enable related drivers as modules in defconfig
- Link to v2: https://lore.kernel.org/r/20260908-b4-spacemit-k1-usb2-v2-0-f07342ffa051@linux.spacemit.com

Changes in v2:
- rebase on 7.3-rc1 and collect tags
- reorder the usbphy and usb nodes in k1-bananapi-f3
- add constraint for spacemit,k1-usb2 in dt-binding
- add OrangePi RV2 device-tree change
- use devm_clk_get_optional_enabled() for driver according to sashiko's advice
- Link to v1: https://lore.kernel.org/r/20260812-b4-spacemit-k1-usb2-v1-0-f28cf29e522b@linux.spacemit.com
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 620b564914d4..31e570ca2000 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -25,6 +25,7 @@ properties:
           - nvidia,tegra124-udc
           - nxp,s32g2-usb
           - qcom,ci-hdrc
+          - spacemit,k1-usb2
       - items:
           - enum:
               - nvidia,tegra114-ehci
@@ -113,6 +114,20 @@ allOf:
           maxItems: 2
         clock-names:
           maxItems: 2
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: spacemit,k1-usb2
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - clocks
+        - resets
 
 unevaluatedProperties: false
 

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20260812-b4-spacemit-k1-usb2-97adfc283d58

Best regards,
-- 
Junzhong Pan <panjunzhong@linux.spacemit.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
