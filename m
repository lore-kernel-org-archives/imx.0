Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667980;
	b=JJNFTGArYOIps9BBXgH+0ZJu4X5dOnsvhcwUcvAo6HSFJsH8k+YRtTlkV35FzYMkm/Mq
	 2TqaEWf74W8yX80rWiQizAYCKg25non36zlFwhk+mT/YfLBvPDzQ2eU2lFaBchDPlmqEw
	 4lZfj2DPNNetN4+OdJnCpheMcVp8PYkleHW4yoCrCzzHs+hjfmuu8Dy3HQca7jLMOQDvT
	 IB/GWlXP5mga/6grjyVJbY5JNOTTk+iVY7upAP9/lRnIdOyLGwLWH1GBlmpqHwwHM0N1c
	 G1EXWfGXdfFMeTqq7tx6bTvNmAUOR7RvT5BJsxKrW8n5KNR/eddYMoMyKIR6wUEZg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
	b=tYFBEIlWqtMUoHE+51sRps3NK0XCnNqNsoCNifmPjgGkL2SlOg+3Hj69quD8zZLWps2l
	 d2aR31iVjH1/2vnPsdt0WHIjAyUvz0y/K4MNhD/joi/RX5aJRbWY80Lm1hWXNAmXRNpZN
	 plJXEjuBVYf2vHg+gzO9jfRply7iZiEsVjSXKdmOINWohN/SuFR88cZsWO7a6qmjv0dY1
	 3c0RYcTC1h3vPHexHGjcAbOOPmb4Nrhag2Y/Swkvdp3ceBsC0UxcH5IeL1+9MR6/RPYJu
	 Wdy0UbppbY2byfRBm6DCvuJJ3HsFJNH55jk9SZ3zYeHfY/dXO+BkL3YIFyNKYCv7Q4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laFdK5Ck;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEDC60A263C
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEDC60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laFdK5Ck
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24943765e9.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667975; x=1797272775; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
        b=laFdK5Ck1gan902Hm4JaFK7hTt16J5ufeGQMSBWDRwsSstQ3X+reiVNCg1vgl4M3rB
         oMIwAGzAIjhkX7+757cpYz8SywTWrY0mPvPrLeP0tNqp99FtOXwV+ns3NXQHsU5CNZF7
         8iikxrLxJZUQmjsl/LbqlIuH1wG8odp2pKuKjjhJdTO/Z/zGQQcXnt+whxddTSz1fmTr
         lPt2k5YL0rdQMB+HHOQPGPHS0O87AQiFXxE5ByUiCHvHoP7Rj3dOuxavN73KGxKEU8tB
         5aey0k/loSAIO7nFLbbz6XZ30vqckFTYM85I0BOnklZs+Fe2ie6wUw3o9t4LQlUQDNaV
         KKQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667975; x=1797272775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
        b=wB/RiPWjcC2tlH3MMRN/m6fh3Oy1X/YYoG7o4BJ58zZ5i0RrZMojsp+MZPIqljeARM
         hBWtP+/7qs+jYk1LD437wdJ5HHby3Jxt7VN//A5aNu8kOmaxR0ehDjKMIyN425pAZZ0P
         keck7UZ9mdI2f7u/m1lJuZL418B2xO5XZI32qlMXqkZVCQ6jDtVd0gzITmsPhl6/rYyK
         OTFVTMxRd8pZs7zBSr2wkRoHRmOLVExtmxtfD8TkWx0wKqa0AiQRQN4itctPUSXlO6zF
         gpuu+R2eW5re91TgTOBkN0zFWB23389KRkCuUsaAleDxpyPjH/Lu768dWeyTvBg7puuo
         vc2Q==
X-Forwarded-Encrypted: i=1; AL+hErGBe9EbINrIahW1IqaFsZlZ4k6SBvypPn6ldbDMG59GHepMe34dzd1CC87H8A5PWhjH1xM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Up115WKt25AzEqWSNxRjklWv1Ie/eYgZv/JkO/TsYNjScJWX9
	iCl3C0rpB8kgRC1646K4u7+z0eR+9fDz4SJFuf8yK0r5jt4gbYfev5EkK7DpvCjn
X-Gm-Gg: AZFdTZfCldFzfR5/YHZ+5vh+08bxgkv4h36rY/UikR/rZSU6MFsW4xdrHj83X0rgfb0
	GFfBsRKZ5W3utd5LCWft3cv0qNC5TRRIExtwkhCfpo/iOYDnrk/ZL9opLwuZBZxWnZOmClOQoDT
	qKV1sr1ocNW4iAyEruOEEnTYEfi2P9rIGfce0mJVPenoW3FiwcI9FN9uF8BLE7c+syumto/jQO+
	LaYBwR0vjnxy9Xf0L873XXZ791o4zNbnhy6pt28J9Ybg40CZsR+qa9UbfzWo47j23XELgqKlI+J
	nCl5WsiLZJ35NBKysKnTMs7i+hxuc6UlcttVuhrlkn98EFHv2NdkQL9xwgQq+ba8sZnC80muzeP
	NJ3YjwzfQiC0rlqjzNU99pYJKYJvYQtgz6/YGJMuKTVS5mAOw+Xz+pg8rMZwKqoEo+LQg0iQNjT
	/gK3cDBCII3nNCDyXlO6S0veYF+FsbpQUxr6Vt7VuS+lyz3NZSgnEmvPJyX/kAQxM7enbWZksCV
	VpYzTp8JLLDQAWvAwRLinE4BIqeLJILdispgsSPq0TgoDhtWPM6kvqINAXBVruDo3lHRHp7QGgj
	l3y1Cs2vw90waJjCg9W0zgQM9RKvgliqR3rAEr4DRD9MFt8LfxrLnQrOHTzX5pxBceRuey+4JCb
	HySy2D71iiIUDHGhoUIaZVEaf61H3qIUAjDfif8uufjVUbhSa/IaqVmAfbvX2lv+v4FVFHPbEpo
	Yz
X-Received: by 2002:a05:600c:541:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc0450d9a2mr29321745e9.13.1796667975160;
        Mon, 07 Dec 2026 10:26:15 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:14 -0800 (PST)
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
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 09/13] ARM: dts: imx6ul: Update the existing Variscite Concerto boards
Date: Mon,  7 Dec 2026 19:25:52 +0100
Message-ID: <91a222193ae0d46381db7007a0513c50835eec8f.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

Use the SoC-specific carrier includes on the four existing boards.
Move the UART5 and SNVS pin definitions out of the shared carrier
files and add the I2C1 GPIO recovery and touchscreen description.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Limit this patch to the shared Concerto wiring and the conversion
   of the four existing board DTS files. Move the SoC-specific
   Concerto wrappers to patches 6-8 and the Symphony descriptions
   to the patches that add the Symphony boards.

v4->v5:
 - Extend imx6ul-var-som-concerto-common.dtsi instead of replacing it,
   and switch the four existing Concerto boards to SoC-specific wrappers
   in the same patch as the UART5 and SNVS pin-group moves.
 - Move I2C1 pinctrl into the Concerto common file and add GPIO bus
   recovery and the external touchscreen there.
 - Reuse imx6ul-var-som-lvds-panel.dtsi, moving the panel node and its
   unchanged timings into it. Keep the existing display graph and add
   a DART wrapper for the PWM1 backlight. Omit display files on ULZ.
 - Describe Symphony's FEC1 MDIO bus in its carrier file, independently
   of the Concerto Ethernet option files.

v2->v3:
 - Put the Symphony Type-C interrupt pinctrl under the correct IOMUX
   controller for each SoC variant.
 - Specify falling-edge triggers for the Type-C controller and
   touchscreens, and disable the actual i.MX6ULZ Concerto backlight.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  7 ---
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 44 +++++++++++++------
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  4 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  6 +--
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     |  7 +--
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  4 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  6 +--
 7 files changed, 42 insertions(+), 36 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 0a1a23bca0c7..d2a9877344ce 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -69,13 +69,6 @@ &i2c2 {
 };
 
 &iomuxc {
-	pinctrl_i2c1: i2c1grp {
-		fsl,pins = <
-			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
-			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
-		>;
-	};
-
 	pinctrl_i2c2: i2c2-grp {
 		fsl,pins = <
 			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 80824f84d6ae..cdd5be9738a8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include <dt-bindings/leds/common.h>
@@ -54,10 +55,27 @@ &can1 {
 
 &i2c1 {
 	clock-frequency = <100000>;
-	pinctrl-names = "default";
+	pinctrl-names = "default", "gpio";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	pinctrl-1 = <&pinctrl_i2c1_gpio>;
+	scl-gpios = <&gpio4 18 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio4 17 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
 	status = "okay";
 
+	touchscreen@38 {
+		compatible = "edt,edt-ft5406";
+		reg = <0x38>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_ft5x06_ts_gpio>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <9 IRQ_TYPE_EDGE_FALLING>;
+		touchscreen-size-x = <800>;
+		touchscreen-size-y = <480>;
+		touchscreen-inverted-x;
+		touchscreen-inverted-y;
+		wakeup-source;
+	};
+
 	rtc@68 {
 		/*
 		 * To actually use this interrupt
@@ -86,15 +104,23 @@ MX6UL_PAD_NAND_CE1_B__GPIO4_IO14	0x17059
 		>;
 	};
 
-	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+	pinctrl_gpio_leds: gpio-ledsgrp {
 		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
 		>;
 	};
 
-	pinctrl_gpio_leds: gpio-ledsgrp {
+	pinctrl_i2c1: i2c1grp {
 		fsl,pins = <
-			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
+			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c1_gpio: i2c1-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__GPIO4_IO18	0x1b0b0
+			MX6UL_PAD_CSI_MCLK__GPIO4_IO17		0x1b0b0
 		>;
 	};
 
@@ -156,14 +182,6 @@ &uart1 {
 	status = "okay";
 };
 
-/* ttymxc4 UART */
-&uart5 {
-	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_uart5>;
-	uart-has-rtscts;
-	status = "okay";
-};
-
 &usbotg1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_usb_otg1_id>;
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index bd39138b67dd..10ffdb3989f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index 82920ebd812b..158d6fab44b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -11,11 +11,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
-#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
+#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6UL CPU)";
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 2a3c75ce8dfa..825553f297e4 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 3a527e7de682..c943133abc93 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
-#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
+#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6ULL CPU)";
-- 
2.47.3

