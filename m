Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964878;
	b=SsU5f3923S7o0Yc9e3Evyent9mFi/I0c6FaHCmmFVRM9EDR8qbfQ+yY+G1zhIpYSSCcG
	 Proy+Qxykc6SEJdL75NpvKAaKv1c+g2D6fnKV2ej58G0PFw3gsRKq2YfIJ+2t/krnHV2J
	 73ciFXmjMFbPMnMkh/qY2KqNdZPDyKZIS4TzcNtQTnKzeO5018ouyzxuuxOkdoY2vQCZh
	 gW3VW/qA+ZBH4ZUu7waIk+ySHaJmG8kvUZaDRIqoJEBua/A2MLAbxSWMIE5bMDCxyVSSF
	 L9gNt7r6mJ5VQlbfDV4Cy1KY8/DrL2Ha8elzKRehQyH61lPBcw6N8OJIdM89viL3low==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
	b=xtrUI5iN2oaRMWc9WcrUg0Dzc9WPQJgDPtmyHP6mNKZ52qxGcejBgyNBR9dLh3c5UxtH
	 5LBxNVsVN9aQMbDfklNaHpcGzT1BODidQREiGtbhH/ELZSsET2vNtMoBPmpiJVw/dABeP
	 X5N2DszL3Z9wC5MKkuz3bt/shd4spRVQstLzgKzZ+XfXRpfDnijKEvQTPmVGLgIdowu0J
	 TfsIEB+pa+PxMhL+YYOP3MW0TJdORYLoegUeitsH2igWrkaIvo1YmpHmFrAZl3JyuAF2O
	 jjfREsVmXoyjMvPoY09DmAamS3CXbXwZVPoAAyfpuHo2QXb+Q0M7GBNd0sOcnk5UoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=E1CKO86E;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C6A606A325
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 15:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=E1CKO86E
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so64108385e9.0
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 07:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1795964876; x=1796569676; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=E1CKO86EU/j0tyf6u+HnGnVCZO0omiLiwAFH1cAmLZ4GKw53gP3uCreoXcIeSilCJZ
         yBFMZrjRuLcu87cq+cdiwAG/BtJ2GSAeFOoa3JIrrhgP3p9pnJELvtHc2UJaxSb4/ZUq
         GpIp+TriwmZT/caDXh6TqvPrV0CKeRUaXN5As=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964876; x=1796569676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=ecRXK7qI8qH1QJ01hZU1+1N4a/bEM2R8CeCr8I7NiSnzjagGBEY8cM/VFHw3K4QwUC
         h2GlUrifqCGAUpKrSER7EOBVwcTJLSXIT9XsCxFtgWtfa6HhkpiE8f5US3UtHhuv0TvY
         skTlzgvCIxZmf97pMLxy/4VDwxzxhibEFrk0GKzO511DY+oHrtVVCUYVethDMC1k9OWT
         TDqwFqHsCGped/BAintzlneTXhZbjpXwbX93gseW/NHJAZK5Kdtn2kYeIuEp1m+2MBoO
         M5nnWl0fARk6DtcUc07yJy/TYhKnK5M+LkRAsPVoHrzk10g73GaYFciLKcOCTaGB9pR1
         ioXQ==
X-Forwarded-Encrypted: i=1; AL+hErHXLeJ2AzM9o7PW9LW2KpZ0biYe1tgda3B6oMKVHrrNLYO2302uzHZnWuL7gCZjsuVf+jE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/rO1Ndn4Dkv/0KpLaJpD/kX522WzygKcKwpsRTFp+bNDQhbTtt
	qHJoPe+4pHaGfz+3K3unLCG1SINqFRNZVAQHIy+Qp8W74Frv+khzxcgkj4R146dazNw=
X-Gm-Gg: AZFdTZcm824ECZW9jNxqRhoEJppxPyJ8+OgJVNrDZTNTXzT/jd8uwqHeHVFmX2SIl5t
	+kVtLLP/wRVNJ83xwZwXUA1UWd0ieNnhqvGvqaxFDu62AmwPM9kCdlHO1RSiT95IiQfabWWzWIk
	lElv3N4xIFW68Z2xjEV3/gaqfQhpKbhBtkdIUx3CzpqaYpf+IMYdogGjqLVX9KtRmCUX57AI+NP
	dZhLR8XGKlKk0Kx6Qvl4XBEEkIvijyCurAjpNIa0hsaPB4n4HQfG3GFW5GDI6PoKfXcdbLiKDa1
	2tHHfXeWbxy6Bu4iflAuOUDgLiVT+yLe03ip90JmOenqd972HPSeC3ofA4jEPTk5NaNllVKkCDP
	VpdCqZAo4ln2pPNQOhD022zCBAYDvs/e6OcV6qsVCNyrIrULnwaDXmjQxsSF6CMGjmg/qPbNi62
	i29aebRKvJ0J3NXv1a/UObU/0vfFIv4bv5yjAcGWOZ3RGRl4iu+mS2VNa4smiKU6K0WC6R3WKwg
	J+zKdxEQKZS8+/27AFAqC3O8fmogqlRO8obqKpB3DYrPTViBpix/8aBhU8nF+lqa2dVa01g1KlF
	aJSMIzEYg+UJB51xOkOcVuZEpXd2O/rZvHZdHLMcH6sqsLGLYHLhyOxFAVAIbYco664qJmPfi9L
	+It//z5PzILP09ftdkbEUZnHKEk4PvvHz7npHn+m5yYB3wQgwuoxCniZUUGB4XHzL1RDh0MXCHC
	40usIsyyDtp7WHObgqvjGyyYvUFA==
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr604494975e9.24.1795964876150;
        Sun, 29 Nov 2026 07:07:56 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm878325255e9.7.2026.11.29.07.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:07:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
Date: Sun, 29 Nov 2026 16:07:36 +0100
Message-ID: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

Add boot phase properties to the resources needed during the boot
process.

The i.Core MX8M Plus SoM and the C.TOUCH 2.0 carrier board need UART,
watchdog, PMIC, GPIO and boot device access.

Tested on i.Core MX8M Plus FE C.TOUCH 2.0 with U-Boot v2027.01-rc3.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
Based on imx/dt64, which includes the board device tree files.

 .../dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi     | 11 +++++++++++
 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi | 10 ++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
index 5338aeb6ec92..5e96159cbd16 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
@@ -40,6 +40,7 @@ reg_usdhc2_vmmc: regulator-usdhc2 {
 		regulator-max-microvolt = <3300000>;
 		gpio = <&gpio2 19 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
+		bootph-pre-ram;
 	};
 };
 
@@ -49,6 +50,10 @@ &flexcan2 {
 	status = "okay";
 };
 
+&gpio2 {
+	bootph-pre-ram;
+};
+
 &i2c2 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
@@ -71,6 +76,7 @@ &pwm2 {
 &uart2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_uart2>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -109,6 +115,7 @@ &usdhc2 {
 	cd-gpios = <&gpio2 12 GPIO_ACTIVE_LOW>;
 	bus-width = <4>;
 	vmmc-supply = <&reg_usdhc2_vmmc>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -137,6 +144,7 @@ pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_RESET_B__GPIO2_IO19	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_uart2: uart2grp {
@@ -144,6 +152,7 @@ pinctrl_uart2: uart2grp {
 			MX8MP_IOMUXC_UART2_RXD__UART2_DCE_RX	0x40
 			MX8MP_IOMUXC_UART2_TXD__UART2_DCE_TX	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2: usdhc2grp {
@@ -156,11 +165,13 @@ MX8MP_IOMUXC_SD2_DATA2__USDHC2_DATA2	0x1d0
 			MX8MP_IOMUXC_SD2_DATA3__USDHC2_DATA3	0x1d0
 			MX8MP_IOMUXC_GPIO1_IO04__USDHC2_VSELECT	0xc0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2_gpio: usdhc2gpiogrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_CD_B__GPIO2_IO12	0x1c4
 		>;
+		bootph-pre-ram;
 	};
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
index 33066247cd2c..6cc02780a0c3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
@@ -29,6 +29,7 @@ &i2c1 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	bootph-pre-ram;
 	status = "okay";
 
 	pca9450: pmic@25 {
@@ -38,8 +39,11 @@ pca9450: pmic@25 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pinctrl_pmic>;
 		reg = <0x25>;
+		bootph-pre-ram;
 
 		regulators {
+			bootph-pre-ram;
+
 			buck1: BUCK1 {
 				regulator-always-on;
 				regulator-boot-on;
@@ -119,6 +123,7 @@ &usdhc3 {
 	pinctrl-0 = <&pinctrl_usdhc3>;
 	pinctrl-1 = <&pinctrl_usdhc3_100mhz>;
 	pinctrl-2 = <&pinctrl_usdhc3_200mhz>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -126,6 +131,7 @@ &wdog1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_wdog>;
 	fsl,ext-reset-output;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -135,12 +141,14 @@ pinctrl_i2c1: i2c1grp {
 			MX8MP_IOMUXC_I2C1_SCL__I2C1_SCL		0x400001c3
 			MX8MP_IOMUXC_I2C1_SDA__I2C1_SDA		0x400001c3
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_pmic: pmicgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_NAND_CE0_B__GPIO3_IO01	0x1c0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3: usdhc3grp {
@@ -157,6 +165,7 @@ MX8MP_IOMUXC_NAND_CE3_B__USDHC3_DATA6	0x1d0
 			MX8MP_IOMUXC_NAND_CLE__USDHC3_DATA7	0x1d0
 			MX8MP_IOMUXC_NAND_CE1_B__USDHC3_STROBE	0x190
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3_100mhz: usdhc3-100mhzgrp {
@@ -195,5 +204,6 @@ pinctrl_wdog: wdoggrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_GPIO1_IO02__WDOG1_WDOG_B	0xc6
 		>;
+		bootph-pre-ram;
 	};
 };
---
base-commit: 8cfe8506008e75f27c7299715bf3ab75732ee18c
branch: engicam-imx8mp-icore-bootph

-- 
2.43.0

