Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511862;
	b=E54BmCXAV8TwqaSbWo5vV7IQ9HBZQNBRmtuac35maEkcGxMLMxBcp6fZR70tnCCohstM
	 Y0QUp0rHvz+kGZHkuxLIiPL9WDV46zZ6GsLXu/jNBUr4WAOecBKLVueV/QMSQl2ejHAlc
	 LCKBTn4LxeRNNvy6GcVTIuHpbHm6KMfJINzmVqVxItF/uvOQSu3prfzm9TTJK8Kwq4WIs
	 2gQVJ0hd2ZZ/Pj1Ql0guyM2rKKq4quf1DQxpmJXkFyzo/b2Zmkyn4bTt7dsVndXn02e59
	 w/6U5CPnFL3rKBZXTOjXRG7uweRss4ajJNV2sW1qzEXGRsOdMRL8ksDk+/mxbJLcO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
	b=QI0MRCViZY2ZN264SRpJ5KU8pvHQHgxfuvVyGwhAlKQmsmifefJhVG8IE99Mu/Z2zgQN
	 iq7o74P1QTCiAoHp1PrBFn1IMVbJg7ZZCKnSEUJw3GO2x7FeAbuMb7TmPl+SKS5yyg/CB
	 ULt5tsMaz0IrrXjYMOUqsBmdV950NUA4siEqlzNi6WmtizNmeJSfmeHTOAew4oiTD24Ol
	 5iVaPs/73WQHnFF5S1v/o/Yj3XIl4BNZjG5rLL5V5muo6PO8ovebsRiibB2Vq/m+i9tLW
	 CbOskWmJ51OmlI8KJf1S0P8Fv5/Q6mozu+P4QU3zH7bnRXmSqN18WaivYFxtvZt6qcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQOCAMn8;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5C6606A688
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5C6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQOCAMn8
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so569325f8f.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511860; x=1798116660; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
        b=xQOCAMn8OztDM3ko3sBPnOwEMlRLj743hfBYH47J0xQ3Pq4b80Bg0jKaISApkk/CJT
         K/ufOaCFaU8laQJYk0mQqgBx4VSnWr1ZZwUhV5j7qGoCBpGL1B/L6v87Qvppny6iL1Kj
         cMCCBIzCjIB7fyRRfVjw/WF5be/xbA7e0Z38Y11nLoTOnCpYC0VuTpwuxWDsreJcvXsV
         oO9qoFvN+uJhr8fVu2iTUn9s41KS5O252EWn9nCLmuNhLHESfJ6RX8rZ6edo7uQ0xeKa
         poY3EIsPGad7Xd+Q0MGGLZ8om7y1Kp+CRIgXDKn2X4muvW7xd1yEdKNDSc0j6GC4pdqS
         oB9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511860; x=1798116660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
        b=zG3djFiyu6wSVBbfD8uTCxSLh7zwOR5GjndeIYxzPiyEyfRIShJwXGlR/f5C9dR2ZZ
         jRTxaI44mWwuo9NwcibFGO4SUNXcnmHNhXzgETd8KmGW73woIsLolVlECSDNR5s9HUSv
         /DFykISndVN0YfxpRshcmQEARjXOgDzGj4Z0+53QOfJmxtfLJ7THL2JflVDif9TpPE5g
         r3ysckyYCGCiUWwOTs1inE5P2sJWVY3Pw3ZOWgnRCOoyc+i3134600u+3fqDy7wx2J3f
         b3Ll7VJjmsdFOBRx7hHImTE5zchmPDfjdNISF3Sy/nAj0yyrR1j9L4Pyx5gWesUNFpsh
         2a6Q==
X-Forwarded-Encrypted: i=1; AL+hErGL6isRhkc8F+F2qq8c6gm/lY90ORfxHFF9zwgf3oIo++Mfb+w/idRR/2OhTXtcq7zBLTk=@lists.linux.dev
X-Gm-Message-State: AB4q+uF1ctKkrdcyGWYL7IiCnqzfMgkdJE/vMni5dY88x2dSnubvlNXw
	/nmpqjzngb6P6q4ketYhLjiw7ay/A0s3t9Rly7mk9rPbovduxuCuqBG4
X-Gm-Gg: AZFdTZdre8R/gXivizWUd/sQ7sWv+NSnQ6hlU3DbFc3f23gMDKr37MCbQiHekBVgDwU
	WanOckpNDGxIjVxnFFtNYntip2b+znWShV9cYTuQ4y/L2dk9wodDeJPn21WoCRRiXPseuD9zmWF
	FbcCtXoVgm3tv1xNGLXvXhzqNpZyeykb/uSfsiy0brmXj19OZTcutR4cPgY47JD4ZuIPRIhhRsV
	u08SJ3sb44biA3t8o74614qCqim0W12liYQ0oL7tXWyANGSqn76ULp5KJ59Xt/wzEFROh9uxDXn
	friQrXUQ2kyQn9JWdEl0RVYrR9d9R5t9at1JpVTGguv6qOHdGuVyXB+H3Ya+etlHEur0jDUI6Zc
	SdtIxYH4NQ0UpBkjgpPJ9l0zDmp7L5/oj/8gt8kKGVwvR9xlXX1OigbBpZRSHrsry4D9lDwe6D2
	y+xEGJLcZfgJbpIDDdeey8oEFFjcxPQ2OybkJX9iJqFQuEMLIWW6vUgDqKOJKkLOBQx45t1DA35
	9zWW1MdNe3ZONQ5kYeoOqmq3WumjR7TY8Rr8GfPloHKomyKW1/vmYJmur01dQbT4+2lhkJRI7PB
	sAfqhP6QlUEvr7HbO+J5Vt2oS2le3LvqB04+28t6ELBMu71SRa271TMS8aFSuy6oFlxQK3eO6cr
	4tJv6103h/okecU416IqTaN0lIYJSOguGJPn3PFksjdpY2KEMYzdDG8ZfQAt+J0y4Fju/pqx9RT
	E74K2LD+QomyBrMi+H1Af+WnjSKeLJek1rtw==
X-Received: by 2002:a05:6000:29d8:b0:4e2:cf03:59a with SMTP id ffacd0b85a97d-4ec1e800a1dmr2146768f8f.47.1797511860364;
        Thu, 17 Dec 2026 04:51:00 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:59 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 05/19] ARM: dts: imx6ull: Fix SNVS pin muxing on Variscite Concerto
Date: Thu, 17 Dec 2026 13:50:01 +0100
Message-ID: <577d77ba78e95df5f03880c7a3f9f730b41a21d3.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Stefano Radaelli <stefano.r@variscite.com>

The Concerto carrier uses TAMPER5 for the ENET2 PHY reset and
TAMPER8 for the wakeup key. The shared pin groups use the i.MX6UL
pad offsets and the main IOMUX controller on both SoCs.

Move these groups into SoC-specific carrier files so i.MX6ULL
uses the SNVS controller and the corresponding pad offsets.

Fixes: 19435b532a13 ("ARM: dts: imx6ul-var-som-concerto: Factor out common parts for all CPU variants")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Fix the Concerto SNVS pins separately from the other carrier
   changes. Update the existing boards in the same patch.

v4->v5:
 - Move the Concerto SNVS pins into SoC-specific carrier files.

 .../imx/imx6ul-var-som-concerto-board.dtsi    | 24 +++++++++++++++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   |  7 +-----
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     |  7 +-----
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 24 +++++++++++++++++++
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  2 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  2 +-
 8 files changed, 54 insertions(+), 16 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..b9d9acaca247
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6UL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&iomuxc {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index e5637310ba63..8cc345ea1a4e 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include <dt-bindings/leds/common.h>
@@ -109,12 +110,6 @@ MX6UL_PAD_NAND_CE1_B__GPIO4_IO14	0x17059
 		>;
 	};
 
-	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
-		>;
-	};
-
 	pinctrl_gpio_leds: gpio-ledsgrp {
 		fsl,pins = <
 			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 725f34d6b7ee..7d0cdc863ab0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ul-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index c249e15772b8..7b36035b0eda 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -10,7 +10,7 @@
 /dts-v1/;
 
 #include "imx6ul-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-audio.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..f0ed71798617 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -64,12 +65,6 @@ MX6UL_PAD_ENET2_TX_CLK__ENET2_REF_CLK2	0x4001b031
 		>;
 	};
 
-	pinctrl_enet2_gpio: enet2-gpiogrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0 /* fec2 reset */
-		>;
-	};
-
 	pinctrl_enet2_mdio: enet2-mdiogrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO06__ENET2_MDIO	0x1b0b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..609670c03a63
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 1b7c1a3383ee..9423868d1eab 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ull-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 9c9d16eb1a11..fef072fbec94 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ull-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-audio.dtsi"
-- 
2.47.3

