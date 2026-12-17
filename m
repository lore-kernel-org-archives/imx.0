Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511879;
	b=ax/kOGalQzFj9VCpCexwG3S6kQNQxgP99otJscmSBtXI4ES+SHWtiRfDBZ0W+VEC8fFw
	 VxrE4bTruDnZC2h2fY88j+/LELukgN/kRMdj9jnRQdYtWsZnNwAYadaS2x/8gqWJEq8bd
	 LRyFGnpGSaP95qc1GcPpGbRReL42ZiB/lASzr1Uq8bR7ZxL3cwHPVtpZp8qErgHSDZYbu
	 0vFhOlagKlpFvoHIXnvylSv32pphapDPWptPgrfN9wfkcuxNy+g/aAoqJl3JZ2nnvfa69
	 fM+7YRLGlef+sVtyIx3XPjIm0SmZrgSHC2D8ggbB5wtWlfZBh/mHndAYJvT5OFaYnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
	b=vQO6hC94nxn2lC6t+FppmC21p6TJeq80v5KGWtnTESt1a2X55puh+a8bbgtDXXl80R58
	 Aa/zLyuzkZldvVfbOQPC8NGEk78EBZRx9WZTZKW6xRAU6BzDOBfJyrzADmTEHKukjqKPW
	 gjalUMBoB1bklRgWVrux+AQZdjBmdDQmHilW3wTOVzkUQ6JWdakh2QcaT6+6EtciJJPlh
	 MzixYlfCz2HSfe9YWR145AK+p4KIl6jqhJWvliVwxjaqOz5WriWUZx4jff/pRXOZxTEw1
	 Z3AJirTooIRPPAU9xXpj/FTFgdQc9DgZ4Y6+upJmbD4sKpjFOo1NAMYHypDFH6SDELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+fB2FNm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D74606A33D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D74606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+fB2FNm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso81989f8f.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511877; x=1798116677; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
        b=T+fB2FNmAEiorLGAg2bcAyZhTElN8Tra/3hK+W6cZMq5YYddIWJ9S+qVS5UgJVnCFn
         KKXAf3F5E7FIgY/x+wrTLB6TxU0HzT/o2YmnO+Wh+I7NoJxCYlDaYdVUCItB3nEUMFiP
         DPJCIIFjHF2dEE4XIvqFSdhvXDAqoMFUyDlL4JHZwoaG8QpHy50hjTTWBYWeoKHTiAhc
         x/waWZMsGm6itq7Pjx7yYhTtifilWeDaJRthjdd4sz0JrxFYS8QxfwXl5FlcVNam0pky
         L6nX8h3UZpzULSvOk/2mFvwRv/SnAkknNclVCvgwJx6LFE9xNpZye8DI8P284H3GpbDJ
         lvdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511877; x=1798116677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
        b=HIIWN/h8pCGs+6E7h1wPjScmA/2CkkqZFjpQm4rkGf+7XjQVtozr8FNV7E2dD3Mf8d
         ozgfH2NuBbzy9Nag0D9/zUkM4o76Mz6Hl+8xSZi/uvyLBggHJwEU9J0jfjg2LvOooot2
         ipVtvnl/Wl+/D5upMMzZwM/I+Q2g14mf8SJSpz8aGPFAacK1F6w95jJrcSNsW/SNBgPF
         BXxICc6LAjAzNliE1+O5walCFfTVWSuF8rkHLx5niplvoFUj8Tb6I89NBqBeVnhCuh1n
         7FFXCYyh6oW4GmN7EdpyGoe3xjnKnm/MTBNBwtHe4iSiLloL8C0TwU+nYtW8ykEs+Bhm
         i9yg==
X-Forwarded-Encrypted: i=1; AL+hErH1F99m/jFbv3yVhVvK46dUP3LFEaOlShFK6g4oaopm4ROkLfL32sPSH7VYFJVCN3sauWU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqNO6mj78dJJv54P+ehyJ+mO5YjgMmB+RbsTPTi/vQ/Tzon0wA
	DhkfnbD4LxGsqm/RZrY+iJ5hL9fok6A2yGqipxq8fXOxADX4lGSqcGoC
X-Gm-Gg: AZFdTZeGeFk1x9+hzxk/KbXIlGPMGA6eP+mW5UrZZ93WQ1dE3ia0xJbE9vJmReBJHDq
	RSMKrkYuwuGdLXBT4rLneHQLhw+ns+nMkC7b7UqAg6gPfCTSel3b52TzzZ+CNkXwA3vueHS2LP4
	uw4BX0JbG47Rk4HpWauFEoINSBFDuKAIJz/iFzKxPGMMI6fJo2CT9m5nhnzfEsTfgezlHE/Z3hE
	SqeV0r53XCNmqbSGCLeYTpLA+ron8Rtn084SolZyfmPTW3pCaCBp9aln/NdadT30pEC5JqLxnjj
	mSXlfASWewseeSZ9Y7Mu8FUOwJaJnHu6Z759mOaHHg0aiAkipr/wifgzxkmE7GYrj27kRoG+dFh
	FFvBNxC13ylv4jVKpq661N7qjqV2SaO4hFvfI4jV/9RkVa39rlpBgsmF/4N/GY0z8jY9xjwbASw
	ApBWBNZXfZTdMlbziGFh7DlDo3YIIt0ojuuOMBsb6hJWYPKUjwd52LetREh6jsS4qOyCmdl7UFU
	0rcYDjVDBJQQQ5ftzY1QDt+v/3lHmgVXFrzqGXyb8U6IwR2glUHkap8bZb2jfQBdxmQQCWXOqrV
	X0wh3y5Wjazvt04lN08RC4ycebMOETsxzZvvt+lNUcQ2BmD6n+LME9PDiioR0UAH5/maLzPCXIF
	XCNORrV341HLr+aG2xFZ6UHguXB/9UKHqk4DdYrtA6MRvINuphzZeLVgNzOyo3G3eM/ZnE2jZ9S
	9gcg8iKVQs5gs=
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr990113f8f.23.1797511877068;
        Thu, 17 Dec 2026 04:51:17 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:16 -0800 (PST)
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
Subject: [PATCH v7 15/19] ARM: dts: imx6ul: Update the existing Variscite Concerto boards
Date: Thu, 17 Dec 2026 13:50:11 +0100
Message-ID: <9342660d999301b27c8c36c4cb9c44c2b39c2892.1797508448.git.stefano.r@variscite.com>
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

Add GPIO bus recovery on I2C1 and describe the touchscreen on
the Concerto carrier. Move UART5 into the i.MX6UL and i.MX6ULL
carrier files so the common file can also be used on i.MX6ULZ,
which lacks UART5.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Move the SNVS pin changes and the switch to SoC-specific carrier
   files to the earlier fix. Keep the UART5, I2C and touchscreen
   changes here.

v5->v6:
 - Move the SoC-specific carrier files to the module patches.

v4->v5:
 - Reuse the existing Concerto common file and add I2C1 bus recovery
   and the external touchscreen.

v2->v3:
 - Use a falling-edge interrupt for the touchscreen.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  7 ----
 .../imx/imx6ul-var-som-concerto-board.dtsi    | 14 +++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 41 +++++++++++++++----
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  4 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  4 +-
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 14 +++++++
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  4 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  4 +-
 8 files changed, 68 insertions(+), 24 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 48660fa34647..91c376d983d0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -64,13 +64,6 @@ &i2c2 {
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
index b9d9acaca247..b44093b393c0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
@@ -9,6 +9,14 @@
 
 #include "imx6ul-var-som-concerto-common.dtsi"
 
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet2_gpio: enet2-gpiogrp {
 		fsl,pins = <
@@ -16,6 +24,12 @@ MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
 		>;
 	};
 
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
 	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
 		fsl,pins = <
 			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 5abb620801ee..cdd5be9738a8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -55,10 +55,27 @@ &can1 {
 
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
@@ -93,6 +110,20 @@ MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
 		>;
 	};
 
+	pinctrl_i2c1: i2c1grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c1_gpio: i2c1-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__GPIO4_IO18	0x1b0b0
+			MX6UL_PAD_CSI_MCLK__GPIO4_IO17		0x1b0b0
+		>;
+	};
+
 	pinctrl_rtc: rtcgrp {
 		fsl,pins = <
 			MX6UL_PAD_JTAG_MOD__GPIO1_IO10		0x1b0b0 /* RTC alarm IRQ */
@@ -151,14 +182,6 @@ &uart1 {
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
index caac6c58e2ad..10ffdb3989f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index 98cd3895b20c..158d6fab44b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -11,11 +11,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6UL CPU)";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
index 609670c03a63..38845763ebd1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -9,6 +9,14 @@
 
 #include "imx6ul-var-som-concerto-common.dtsi"
 
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet2_gpio: enet2-gpiogrp {
 		fsl,pins = <
@@ -16,6 +24,12 @@ MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
 		>;
 	};
 
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
 	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 22a3232074ef..825553f297e4 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 82d4c5f1f213..c943133abc93 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6ULL CPU)";
-- 
2.47.3

