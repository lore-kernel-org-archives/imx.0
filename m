Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511872;
	b=NDS0d6tQ0vKNTFVZXGpMEKX3UFZZp1f+g/pUIPIV9wL8I2N6lTCUWesr9rs8LHYeH91d
	 mmIv2oXXP0j8rXXwpHR73mksNPCx9Sz+l+mMlahrP/Qki50Q7qmQMI3Z+TQSE2XaOmjb/
	 xE3QXTO+HXHi/w2IuTKON9R3ZJ9I0kD4FJXV/GwN9K+Eo3Ec7FQ5qOxVrs6GPUXNd9CiR
	 /DDfK4sbO33GhX6jBaS456Zdq7CKSBgUYB6dJlfn0PnKb26uvhiDrTvpod6+eD5RoGro7
	 3acMr71Bc19AkskKtvcCQgGLpnIz6YdUhpUa05xZuERb6TBUT6m0pGR2YlemldNbxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
	b=vGFm/PBsjIiPo67Xy0wyawYjLBT0XbCCtbQ483LJgT4PDJNYVBdpPVW07T91q67HQs0d
	 fOyi9CwUi0EN9X7RmxYcHfYRKeNx1pkHbL/abKWxe1hbO1atLAPyPUHckCmTitXS3VKuc
	 Be5vCTzQGaaAXxNsxJgbzVRKaWpZ+WTTfSrcYj3nKS1dSj6lYPQeOQw1RjXsJhvc5Jxyp
	 bf3DTGdXJq9m8wyfwCam+aWzCmgFo+m/AluE/GPEZV4fdyzhIsZu4qiSQMEUi2aolouG+
	 3sfeut6qpxSUVN1mylbzX018oLB4NgSN896beI7Qr8pTTLv4Trsd9ZwN6FsKfyexdjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4w9RzHy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC5C606A6A1
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC5C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4w9RzHy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so393857f8f.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511870; x=1798116670; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
        b=H4w9RzHyOPKQPLCi4h8+43X2gwv+O2BscUpl495WQR1KmgR/6u63VKpxR9dvdijlPo
         xc/wAAl6/V2ZfYD0WqDqVanVuZsa8lu5OSZPvEq7CbddvzMqYstDq5CTIikTuGOHvl6A
         2Ll5v6U9YOFio/tayDBjO0wUTL58xdbjiyiYTqDYaOeAYLxKgwViH+W8uTgaGtveQA+f
         p0qqwdx7+T6Rxuy8f6dFIucE/tmfnPZSP1MzqxIRj4Ce6d9bktyQrxveC7kKDQ6kILqE
         MiLS212wKd6SdHjuW/2v0KIpsQRDto2oeYzHchMVFc+ilZpx28AcdIPGqjntY7wEbF7l
         +z+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511870; x=1798116670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
        b=bqsSXvVqxc/ns18Ix0vMwLGWqmE0f9KX7ORz+J9aI6nusLeqzY3oTg553mWCdYsj0g
         koRajMnuamUOUeYKXPH4tcXIpQFYxpxBIfKU1YzmWjIMnMAOem/aIXICjA188xenSYsi
         AyehG8COs0KL9n33gYeeL0cna7vKcWTKSFzQLs17KCjWvEfxkqntEG7ciqmFoMjWKAct
         kvW2vxsQ/INSU+Ievxx0sWnLvU7k7mL4j8Upn/vvNJWORNf1A97yuZ5m4kI6dhN1Wrra
         P16HhsEHQyDfAg6emdIgORIq2o85FpJhZedsfZqTZWUdegP9YHrKe/EIpUtLk2nSYDwO
         8WvQ==
X-Forwarded-Encrypted: i=1; AL+hErEcSZFg9b+Puj/ffuzojQGEhcCcdsWtOlBI8ZfCojbtfdUrs7V0Oky5ena3Tc9ATHmoIiI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEYRk7UQf8Do0RFuIUtZvOxDgiZLafxjCTM6k4nKqvNJjtm4hKm
	ePyBhSLTBMzfnbOvjpr96u0R7AA3dYFexsi78XlciHwTRrj3fnaig4zZ
X-Gm-Gg: AZFdTZfNBP+rEXhJ5Nwa1G8aoHklOVml0EAsSyjyyBEdG6Htg/4rhVXvjOnXHoJEuXX
	V1r4FpY1lA0YsrBcP8ekOk5FvfAI2rNZJPRFyyOVUk8RhbIiIFYG3t6lU99aqTw46hsFy7LLAD3
	Jc9ju9tTGZTJFgarZG+Ga6Yl5kFec+S5hVZQNRYLgk9xS9+Vn+ksr/3qV41k+p3nKC2+84NSLx7
	GmeYuFszPR7XE3DLbheSZQ5KDGkVwa7A4V2AoxUM7TjfYu6Qoe48YFx/K7B1Y8bH9xv67Qlxi6O
	BiNHMyek0EJ9tndPt3kaj1a2tXA7SbL8RFnnMLNL88nkjgLsBv5tA5KDAHNf28iFmdE43I8zZeJ
	D+4gqcVXEMsppc9BR2Yn/2ObqXCK3nv1W5CcLbXUzTVGaVwIpFxZ5kw90dIfB8vIo2xXdymTboR
	20buYtLXQGUMr1+73yhb+JDehaX9wCNEF/x45/85j/001ocjXwYYldsDdHyd1wW27oerK805Cnm
	Etk2hDRa0SUDNsHdi+ytIGovXImLmiUwRa9n/qBIrUeRb9toZmMbzxJmsWGnaO/vImmTk3AboSO
	/GpLHl5qeCtoBnfgP+fFAZNhDlOPIFklAbUjyhRUxmbRJue1XoG2WJhx+Xwss3cCKGXvNkuWrUE
	Nt8hwDWu0Cwo1b4lXKrIwH4wOe1YEu+ageRX2hxtSOmM1cz0nw7uzmMFnkmAjcHFKSSulg2r7YW
	gODhNskfu4mzg=
X-Received: by 2002:a5d:5958:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4ec1da7ebdbmr2512719f8f.49.1797511870422;
        Thu, 17 Dec 2026 04:51:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:10 -0800 (PST)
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
Subject: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:07 +0100
Message-ID: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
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

Move the panel and its timings out of the Concerto carrier file
so both carriers can share the LVDS description. Use PWM1 for the
backlight on VAR-6ULCustomBoard and keep PWM4 on Concerto.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split LVDS support out of the initial DART-6UL patches. Add the
   panel include to the i.MX6UL and i.MX6ULL boards here.

v4->v5:
 - Share the panel timings with Concerto and use PWM1 for the DART
   backlight. Omit the display on i.MX6ULZ.

 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  1 +
 .../nxp/imx/imx6ul-var-dart-lvds-panel.dtsi   | 30 +++++++++++++++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 23 --------------
 .../nxp/imx/imx6ul-var-som-lvds-panel.dtsi    | 24 +++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  1 +
 5 files changed, 56 insertions(+), 23 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
index caf401ece8f7..6c87e3ad8c94 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -9,6 +9,7 @@
 #include "imx6ul-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi
new file mode 100644
index 000000000000..75af399a35ab
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * LVDS panel backlight wiring for DART-6UL on VAR-6ULCustomBoard.
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-lvds-panel.dtsi"
+
+&lcd_backlight {
+	pwms = <&pwm1 0 20000 0>;
+};
+
+&pwm1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_pwm1>;
+	status = "okay";
+};
+
+&pwm4 {
+	status = "disabled";
+};
+
+&iomuxc {
+	pinctrl_pwm1: pwm1-grp {
+		fsl,pins = <
+			MX6UL_PAD_LCD_DATA00__PWM1_OUT		0x110b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 8cc345ea1a4e..5abb620801ee 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -45,29 +45,6 @@ led-0 {
 			linux,default-trigger = "heartbeat";
 		};
 	};
-
-	lvds_panel: lvds-panel {
-		compatible = "sgd,gktw70sdae4se", "panel-lvds";
-		data-mapping = "jeida-18";
-		width-mm = <153>;
-		height-mm = <86>;
-
-		panel-timing {
-			clock-frequency = <35000000>;
-			hactive = <800>;
-			vactive = <480>;
-			hback-porch = <40>;
-			hfront-porch = <40>;
-			vback-porch = <29>;
-			vfront-porch = <13>;
-			hsync-len = <48>;
-			vsync-len = <3>;
-			hsync-active = <0>;
-			vsync-active = <0>;
-			de-active = <1>;
-			pixelclk-active = <0>;
-		};
-	};
 };
 
 &can1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
index 996b37d35d6e..f2ce219d9f3f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -41,6 +42,29 @@ lvds_enc_out: endpoint {
 			};
 		};
 	};
+
+	lvds_panel: lvds-panel {
+		compatible = "sgd,gktw70sdae4se", "panel-lvds";
+		data-mapping = "jeida-18";
+		width-mm = <153>;
+		height-mm = <86>;
+
+		panel-timing {
+			clock-frequency = <35000000>;
+			hactive = <800>;
+			vactive = <480>;
+			hback-porch = <40>;
+			hfront-porch = <40>;
+			vback-porch = <29>;
+			vfront-porch = <13>;
+			hsync-len = <48>;
+			vsync-len = <3>;
+			hsync-active = <0>;
+			vsync-active = <0>;
+			de-active = <1>;
+			pixelclk-active = <0>;
+		};
+	};
 };
 
 &iomuxc {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
index 58019e185887..aa0a7eade4da 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -9,6 +9,7 @@
 #include "imx6ull-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-- 
2.47.3

