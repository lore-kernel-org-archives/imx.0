Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716459;
	b=VuNkgrv3CmNcXsBr17dKMEOOTYjiVWMQ3AUKInHBBy3Lww7YgtUneLSty0YqFwxi0OtM
	 pSS47g8iHdhoGO4ebiw3CWs9/PtiTQvIittH6XUTT5zbgypgNr8aqhLOHjXkV0zitJkcc
	 w1N/PBti5jsve2PRtv7+wjlot0CsK06USzLy8L31HCJAlOHY8OuFxdfJWpeOwjB/Hd7i6
	 gggf865fvYvaLMNa5dLj/j3xa13ajV2mmyw+4m84sJiklPOt5RXCUGXDMSXb9cCL5NDtP
	 Y4nQAytx/P1ve74ods+DgjWVFhNxSQRDtLKiY5AUw0nhRXrNzQkOaEc3U79zKaFDMtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716459;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=lwPwX1vfXHSPG89QBmitUAhTpmBCghuC7IsRWexy9zU=;
	b=O24ZKnCv+gg86oxzwlgftqwWCRKPGuNiLKigVH2h4w5c2VSSByFvADvGikDKHC0HpPAg
	 ncJDsAXJAVIBdXI1dBJDJT7XSPsetyhfNgRrJwID3uQWqcEC2R019CSUf8OZ3jaPfGVCg
	 BtYl2WcDIu877NgwzLlSUS6HYI4aljKek9BrmIRJ8dnU3ROu+87Ye8rIf5eDJ3A/QCwJD
	 I9l00cTWqVByQ6vT4W6OW+MrMt+HdZc+jCwwFmDS+O+i/VX+2ApkRHWFjHLbav65cS79A
	 BATOwLmuun2Px4T1H1TO9elaf1gl99PIoFUql6yaCBosRnj0Olu4YEt+PdxD02z9PgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=Ry12vOio;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0F1606A33E
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0F1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=Ry12vOio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=lwPwX1vfXHSPG89QBmitUAhTpmBCghuC7IsRWexy9zU=; b=Ry12vOioQCBOjDxK7kZb6uTB+g
	/NqU2gOkz7U3yVGdAG3IlaEAasiZTaSCQpoxWgl+jBHa/36YWaU+dukpklFpedWT6Rg6cNYDCNrys
	IG9XCLiM4rszinQNLX1AbYOzVZcEyY3tboasZvxXdIUQ1+5LKlU/RpnLKcLw6e/CYtAR8pUQu/XSg
	qSm0W3sMm1OKWZNG7GShxHWHwuo0eCZZr1QM5tesi3nBidesUZfjYGaB013ZiH3ErOakqeSMz0Qxn
	M8sk10kTrY55CtO/dLplHL+5ArFLz/7UMLYgI6Hk5SKnJGIQfUIsKsxaWfMVKzjVZb5ISbG6KgrvL
	cIffXmvw==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xaq1c-0000000GtRY-3lSp;
	Tue, 08 Dec 2026 08:54:10 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Nathan Morrisson <nmorrisson@phytec.com>,
	Yannic Moog <y.moog@phytec.de>,
	Yashwanth Varakala <y.varakala@phytec.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 3/3] arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display glitches
Date: Tue,  8 Dec 2026 08:53:41 +0100
Message-Id: <20261208075341.1718159-4-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208075341.1718159-1-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The PH128800T006-ZHC01 panel randomly shows line glitches on this board.

The SN65DSI83 takes its LVDS clock from the DSI clock, so it runs at the
nominal pixel clock of the panel, and the LCDIF pixel clock is exactly
the same. With the pixel clock slightly below the LVDS clock, the
glitches are gone. Set the DSI burst clock to the nominal 434.4 MHz and
the pixel clock to 72.375 MHz, with video_pll1 at twice that rate, the
same as for the ETML1010G3DRA overlay.

Link: https://lore.kernel.org/all/20261127093953.3541816-1-andrej.picej@norik.com/
Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 ...phyboard-polis-peb-av-10-ph128800t006.dtso | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso
index fd819bd563b8..5e2fdffe45a5 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtso
@@ -23,16 +23,54 @@ &bridge_out {
 };
 
 &lcdif {
+	/*
+	 * Set the initial pixel clock, so that video_pll1 is not changed to
+	 * reach the 24 MHz default.
+	 */
+	assigned-clocks = <&clk IMX8MM_VIDEO_PLL1>,
+			  <&clk IMX8MM_CLK_LCDIF_PIXEL>,
+			  <&clk IMX8MM_CLK_DISP_AXI>,
+			  <&clk IMX8MM_CLK_DISP_APB>;
+	assigned-clock-parents = <0>,
+				 <&clk IMX8MM_VIDEO_PLL1_OUT>,
+				 <&clk IMX8MM_SYS_PLL2_1000M>,
+				 <&clk IMX8MM_SYS_PLL1_800M>;
+	assigned-clock-rates = <144750000>, <72375000>,
+			       <500000000>, <200000000>;
 	status = "okay";
 };
 
 &mipi_dsi {
+	/* Nominal 72.4 MHz pixel clock * 24 bpp / 4 lanes */
+	samsung,burst-clock-frequency = <434400000>;
 	status = "okay";
 };
 
 &panel {
 	compatible = "powertip,ph128800t006-zhc01";
 	status = "okay";
+
+	/*
+	 * The SN65DSI83 derives the LVDS clock from the DSI clock. With the
+	 * LCDIF pixel clock equal to that LVDS clock, the panel shows line
+	 * glitches after some display starts. Run the pixel clock slightly
+	 * below the nominal 72.4 MHz, while the DSI clock above stays at the
+	 * nominal rate.
+	 */
+	panel-timing {
+		clock-frequency = <72375000>;
+		hactive = <1280>;
+		vactive = <800>;
+		hfront-porch = <72>;
+		hback-porch = <86>;
+		hsync-len = <2>;
+		vfront-porch = <15>;
+		vback-porch = <21>;
+		vsync-len = <2>;
+		hsync-active = <1>;
+		vsync-active = <1>;
+		de-active = <1>;
+	};
 };
 
 &pwm4 {
-- 
2.34.1

