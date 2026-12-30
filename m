Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667586;
	b=Kc1ucLmuM8x/qf3LaAQU44MY2I6as8GGrl8CgRjIkEO2ppZLbu+2V9DlkIf6/jvOV02q
	 WpRlNELCfYMVxBKS3qUZvrJGEU/vbTxWDPW28lj9NQtUDifGC7W3akae7RmKY8va2rFrM
	 HHguQSl5mW+3r/KwD9t87WlsUR8W3JgvJdVhKdswLBUXySBCZALvDfSleiS/QvRdvbK00
	 Jt0B8BGY9SBazQ3MDi9hT2AOv5b+JA6oI9Fb3DKoz84eSZGKjPOmC3ZFI6Sd2YnLrlnzv
	 gn+wSswozJQMhU2T1mjB1YfgdUcDQafUHvLBtGbEXFEeR7lGn+dZ64f5Ien61hQzv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667586;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=vSp+eQco5LJRA3tY4uy5KQ1g1XXo4MbYSiA6E7CJX60=;
	b=cI9hoIB8GPsY9/wVul9mMy1lSZ4SvOll447RWXIz9Cen03U3x0M43uiMn1gD9wXy7zyf
	 B9HDZMK/m4m4pthwxe73AOy+hWgDk0Oe2gSZzWvjFzZbfmHBJLr5X17aPHAlOhXkfGRyv
	 W11g3rNsPC0iMYgu7lc4pdQLKiCDwZue6f+84Khl3jL/M+fvnDzfZtfObbQbcNZdnT0vR
	 Lk8KqKPFPVg/8gKhOraNaQB+sgNjiZ4jXOj5Gm8WpsgLOvaK5QGNFJrO581QKEjTQtNbc
	 lZnx6mjNHNHAsgieqJwh3ta7si9np5Vt14NuP4FCFAiQQiznydKzZVyC4NyImKNvDiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NqWvUnZv;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC19C606A683
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 21:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC19C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NqWvUnZv
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 94F04102E0A;
	Wed, 30 Dec 2026 22:52:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798667579; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=vSp+eQco5LJRA3tY4uy5KQ1g1XXo4MbYSiA6E7CJX60=;
	b=NqWvUnZvTqNCtiagXuT4lKSvDghO2dufWMG/mEPdQTEUH/EiCarO0uXSnCyY4ASZCyCA0x
	psAWwvUx8h8JmOF0NHAq8P3Z6rpudX2OVutEe7mJt7s30zxfTdqQHfEN8fh0efiTLL2zLz
	CToEYJBBk0rdV6e2EqVPOP4W3iaiqFyAn0GJASE6BgG4IKJ2DplbrDlLJcotyACLt3gcU9
	3NotHGCDcSqEwQn/c4gIqJKf3jiFX5V4P1ToYwQFCz1S1aFIL0qaZ2vX+qc+iaMl8qMjNZ
	jtwMbAPJTXjSFMncM3SD1B9PwP8i3p5FTHkXCXLpjiwby1yxHj6lrxrjSNq+3A==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH v2] arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4 EvalBoard
Date: Wed, 30 Dec 2026 22:52:33 +0100
Message-ID: <20261230215257.351743-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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
X-Last-TLS-Session-Version: TLSv1.3

The pinctrl-names of the /led node contain superfluous "extended" entry,
even though there is only one pinctrl-N property in the node. Drop the
superfluous "extended" entry from pinctrl-names and update board DTs.

Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
---
V2: Update board DTs as well
---
 .../arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 2 +-
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts     | 2 +-
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index d420ab398b22e..5cb7f0af29c17 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -61,7 +61,7 @@ button-3 {
 	ifm_led: led {
 		compatible = "gpio-leds";
 		pinctrl-0 = <&pinctrl_gpio_led>;
-		pinctrl-names = "default", "extended";
+		pinctrl-names = "default";
 
 		led-0 {
 			function = LED_FUNCTION_STATUS;
diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts
index 363f487f8c845..5373d1767b1e6 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v1.dts
@@ -19,7 +19,7 @@ &cfg_eeprom {
 };
 
 &ifm_led {
-	pinctrl-1 = <&pinctrl_gpio_led_v1>;
+	pinctrl-0 = <&pinctrl_gpio_led>, <&pinctrl_gpio_led_v1>;
 
 	led-2 {
 		function = LED_FUNCTION_STATUS;
diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index 0fcffd168f6ac..d17a6911090e9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -27,7 +27,7 @@ &cfg_eeprom {
 };
 
 &ifm_led {
-	pinctrl-1 = <&pinctrl_gpio_led_v2>;
+	pinctrl-0 = <&pinctrl_gpio_led>, <&pinctrl_gpio_led_v2>;
 
 	rgb_0: rgb-led-red {
 		color = <LED_COLOR_ID_RED>;
-- 
2.53.0

