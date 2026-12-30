Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667969;
	b=wPSmKxYRdrDPGOcSjtl4lIPlm3JkB5+2YNaAmt6rntO9bXemYYbqKdab9vmjnHzkCr/W
	 dPa1DTuwWkoUO0IcbFhPZSYy/VDJAOOqBgQMCsx5q488Hj24rEWI16nLdptO2EMMDYa1Y
	 bjqG83zNSzd69gQPbSqHDJ12p+cs6NZwr8Jj6+Q1YVkspG22Fv2GLkQCcdJ945qMPLX8I
	 vk+BoU5xBjobV70Esm3193ORaGaR0g24lyDvlDkz7RVN8o0UhNU10FWnrr6w7tYQIA7im
	 RWIHTGPOnzHgiPoojivgjN6bO3rZ+u27m6u1Y1GeX+f1NVdiSjrq7sGa0hHg1xI41sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667969;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=nCpl8eWjKHO8ehSXchufJWCx/rRJ4zazh02YcxC0Snw=;
	b=uiv2JJXeRpLKxbHNGS/5DMRaYGl3kVEFPeVQyNcTAqNMzkwaDgYbDi9Envi9Prpo/kNN
	 hET2FtWoSwwFSqYslMq7L3TAckH8zSx9/075dUM/3o3vNXC3nf6onvfyPo881Yn3eKwqa
	 8xduPePaGRUu2J3kmw2lewzjZwhsKuLBCO+yp+uCUMt4I7aNw0SmonU6m8uqEdkam05fn
	 6Pqfa/TnEZIiPpAA0k53LIhQ2Rj9GoTHuELzifZ5HNZ+KAAjtWquPzE56l10YH8Ix38tZ
	 HSZoRxUF+X4w88uLpNS8cX4D43Owq8YJdpCnCk5/3eW99JpmiW9DTafeJn6DAepi1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hKBvGFFK;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8F6606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 21:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hKBvGFFK
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 658C610B4D3;
	Wed, 30 Dec 2026 22:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798667962; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=nCpl8eWjKHO8ehSXchufJWCx/rRJ4zazh02YcxC0Snw=;
	b=hKBvGFFKmuftLz956Y5KD7lreY5Tc+7OG3qhOyCEO4su2hAwquWUzikeaIZQvijGxFtoA3
	tuXc+MOB8hNhOkRjHz6KQNLaSDKWAv3wuHACCpqgjqZ1R1bbetPVh6JDA6mnyJxWGr/DB6
	f8N1Igzmbw9JOoQXFzIvPDmm/ujYRrcSGm2lH1Ufhjko+L5xnrlPxR27EpMmz1tFXAs1xi
	EZfs/oLFqmlk2ZNPnBz1/1jFpXL/khH4PvsXT1qJgCwhctZqI1GqcN0W1H+oaDi+wo4vaD
	s+HZTY3W3PwnSjKDRh3kiCD5L6yKlcQBRTL03SL0f88qQaG3T9SDSPzB8Ozq3Q==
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
Subject: [PATCH] arm64: dts: imx8mn: Split RTC pin control on ifm VHIP4 EvalBoard v2
Date: Wed, 30 Dec 2026 22:59:02 +0100
Message-ID: <20261230215920.352695-1-marex@nabladev.com>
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

The RTC pin control setting should be in a separate node, not conflated
in i2c1 pinctrl settings. Move the RTC pin control settings to separate
node and update RTC node.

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
 .../dts/freescale/imx8mn-vhip4-evalboard-v2.dts     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index d17a6911090e9..ddfab6e2795c9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -81,6 +81,11 @@ can0: can@0 {
 	};
 };
 
+&hw_rtc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_rtc>;
+};
+
 &i2c1 {
 	scl-gpios = <&gpio2 6 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
 	sda-gpios = <&gpio2 7 GPIO_ACTIVE_HIGH>;
@@ -160,8 +165,6 @@ pinctrl_i2c1_gpio: i2c1-gpio-grp {
 		fsl,pins = <
 			MX8MN_IOMUXC_SD1_DATA4_GPIO2_IO6		0x56
 			MX8MN_IOMUXC_SD1_DATA5_GPIO2_IO7		0xd6
-			/* RTC_nIRQ */
-			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
 		>;
 	};
 
@@ -206,6 +209,12 @@ MX8MN_IOMUXC_I2C2_SDA_GPIO5_IO17		0x1d6
 		>;
 	};
 
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
+		>;
+	};
+
 	pinctrl_uart3: uart3-grp {
 		fsl,pins = <
 			MX8MN_IOMUXC_SD1_DATA6_UART3_DCE_TX		0x142
-- 
2.53.0

