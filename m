Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004547;
	b=yoMIBzfP+SWeQhtzgPqeE0Hu+wDkhX64Tc73ZXB9QRIa0EnO7padih511px8fUKrpwjt
	 cETf0X5bO5qQ3omUwDGWz5bLD394BdFxcyqKQXPUZO6oauBirV4tQO9mcNoZPXNyyBCo5
	 atSF2W6jNg7LcxXtCCdFDOPBrJfTTHsVnsH8E150cPCXpukFWw/QW3JE90Q/TY15C6LXU
	 eeM9EApGYg7JQU6VAn5BkllpWASJqOv6DPQmAYJ14LKni4X0wKRynCE1/cCfG8+pRnDqy
	 VzRc5Abg22iTyRnzL6w9t8ABjbNraMqCaTIHw6kdGYzksmx47ZFjzF5vm8aSFy1jsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
	b=yG0Q6UEUQv50wuYwp6mMydIfHj4salHWJDAZcSFiWiHIQBVecnNAZKmpG00EKl/JTvPZ
	 3vGJH6aRQyVZqahZwHnGJVGY0SUH6kSGc3P635zvt2FLhbC4g02e83lKTZQVZWPRJ/3WO
	 a6F3Pohz6O7k9x2WaAHeJsjCxC+j1KrViPk5LzMZ9dZSQMn352vXY713bRMVoiX/Sa1dn
	 L4s0U/0JnO5nHDwgToNVLEabRCObKzzJUjRqZb79VECkRsnKo66We9ldEdWnxLo9I34ly
	 dTMUYtTJ9uMeT3QKVRlosO6Jwl+Iys8YdmGeCHrXJZd9L3GfQ0VDQXKSH6fmGwj4R5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMwNvN7h;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933A3606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMwNvN7h
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so1967441eec.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 07:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004546; x=1797609346; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
        b=lMwNvN7hhcI69BpyM70B5CjRnzqp3KCe6cLsD96cUo5jTjiAkAjgGkTBcDSGfrpXTt
         E2hJ+uWwYn1vWFz9fd4Pr6gep4L5SQCuiq3FMTKCKOxEy49FdOiAQeYm23tPGVOc2THX
         KoxB36IgMGfhYmzaYendLgtzpMd+WkPiGkT8qqdwy7uxKXzpNE9XmlHTRIUM4H5PiDJn
         dTCOm1WJMCIuPEWEi6I1cR+SbI7YUt7EhfFjFzFmXMxykJfKQl/KYEjR6c8XoVsHCMsE
         eYnEGDiezqkKLF/8rvGy/jhD8Z3EBHgR/O1qx6YfiIPvrLBcGT0YfONNUKO2ESfCewLP
         huEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004546; x=1797609346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
        b=jJVAht+kAH+ZaWbCv2Eb+WA+mpPBMbL742/EArXVyAqaXUTIaX6PVcGUFuejtNhl3q
         XoIv0wMowUrbbq+3/xzlV4YkhpayrzJLRlq+oCgnDembbbvEKQascvVoUMpxdnRwpZGV
         Vk206qPxOU/nEpfB4be+1STXcqQKNgNpLh51ZxuLkhgm3YrYocI4Z7qI/3g8L+oFPdE1
         HLse4e3thy7G5IsNC9JaTbRH359Uw3x3FGi1ThczvtlkPZEVYdrEdpZZWqFkMmnFeVqC
         pe0/z8rHSaZJQpGOBtW4g07z1bXyDs/ArDJ+Z3Jr5eWnNfldi+5KKFMiXGt4gGpuHy+Z
         g/oA==
X-Forwarded-Encrypted: i=1; AL+hErEHsDNz6oVugxyidGtSHNGTOr/lKfavJ2XA6wTNbZKR/+kF07Jzgb4EH4Zy7GL8FzthArA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZbjUP4xt86JSFWh5t69IKS6AteOBjJPnUeJhxlIlJSEKS2+kJ
	c/Ft0Ww7fgDuExtINzBLH2jJA35n+DqT2T5t1QQ0sioN0oR0CgGU53yn
X-Gm-Gg: AZFdTZffokLQ3lTY1ejQLUMERlzE6Fqg2be8V94H2mnLKhN4KtZRoAXEAFaqAxOtM/b
	lvhwkofUC6ejBv+B71Mq1WSRTFx/M3CbSP+59Ilc2llW9WJOGd9IESv5rq2QPjWbuY6UdjUyPCr
	IdfdvJNGF9qpRJVmyY/jY3+uAeQ94rL3JPLkzFscWBtGDd0fjsXyEjYXjJmjFlvUIlMhkrGmDHS
	d1AhLZPMNS0j5yzcLXzQHak/Zaxz74ohKkaMfLbvLcxJBb2pMsT9NK5g+LNYkA6/vNE2W0cxS0d
	Dg32AIvlSlzMb4i0TxRuEddGywLLRtx89oIID/1/W7PFzVDEFTpAb+1oSIYqw8VpGNSr2/fU8fR
	g9daueH8Etu4nY1k0eOnUTn0Om1J05rSWcAJXKPXiq89H9sYQ7W5C/hp6hcAnLmLWmW4b//Hkx+
	tuJzAMFqOVIgpNCrChT/cuTY8CpLzDYksdH9p/rpLvy72S5beSgadYq9QL1aQETBFrS5CBu5jW2
	3bNINt85PKhP5NQU+erEYM2IW1LltF6D6tX/kpZE/UuRB8Kl43YYjfGjD5PE+JCsAY+9fcydibU
	Vj+OQMW1sIAVZ/TMrFJiTL0FGgUJxfPZPY3zhzXiNPyATEy/HnY1EyhBZIT696gylRKASl9FXWt
	uNCz2aihEEVZu9+A4jppF9yY=
X-Received: by 2002:a05:7300:2148:b0:381:9593:9984 with SMTP id 5a478bee46e88-389e3660ef3mr3245730eec.37.1797004545513;
        Fri, 11 Dec 2026 07:55:45 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d7c5sm8985608eec.8.2026.12.11.07.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:55:44 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
Date: Fri, 11 Dec 2026 12:55:35 -0300
Message-ID: <20261211155536.916824-1-festevam@gmail.com>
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

The Nitrogen6 Lite, Nitrogen6X and SABRE Lite describe an MDIO PHY
without a unit address or reg property, which causes dt-schema
warnings:

mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property

The PHY samples its address straps at reset, and the jack LED wiring
can affect the address. The mainline U-Boot v2026.10 nitrogen6x board
code has a probe mask for addresses 4 through 7:

https://github.com/u-boot/u-boot/blob/v2026.10/board/boundary/nitrogen6x/nitrogen6x.c#L287-L294

Describe the candidate addresses in a shared include and retain the
RGMII skew settings at each address. Omit phy-handle so FEC can attach
to the PHY found on the bus.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../dts/nxp/imx/imx6qdl-boundary-fec.dtsi     | 87 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi   | 23 +----
 .../dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi    | 23 +----
 .../boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi  | 23 +----
 .../boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi   | 23 +----
 5 files changed, 91 insertions(+), 88 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi
new file mode 100644
index 000000000000..a3e1394b9cc9
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0 OR X11
+/*
+ * Copyright 2013, 2015 Boundary Devices, Inc.
+ * Copyright 2011 Freescale Semiconductor, Inc.
+ * Copyright 2011 Linaro Ltd.
+ */
+
+&fec {
+	mdio {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/*
+		 * The PHY samples address straps at reset. The Ethernet jack
+		 * LED wiring can change the resulting address. Exactly one of
+		 * these addresses is populated, so FEC selects the PHY found
+		 * on the bus without a phy-handle.
+		 */
+		ethernet-phy@4 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <4>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@5 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <5>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@6 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <6>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@7 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <7>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
index cebfd622df68..409fc889fbcd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
@@ -4,6 +4,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -181,34 +182,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
index f8a7218b13ef..5cdca81b8773 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
@@ -4,6 +4,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -322,34 +323,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
index 9fe52e0ca7aa..9de171a2cede 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
@@ -6,6 +6,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -255,34 +256,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..d7c2785ba9b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/media/video-interfaces.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -283,30 +284,8 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio3 23 GPIO_ACTIVE_LOW>;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
-- 
2.43.0

