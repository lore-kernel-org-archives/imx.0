Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511864;
	b=Y85xIL1wjyoaOF4am4GtpamBBjJBBnFw3USE2Ey/YynpCMWJmqJC7KdYxABFkooHAEmJ
	 mrMVYZ14/vBFnymS6Takw8i9POaflZyEsRU8IrcY24XS7axTAcvhB8HSYGY3iIDVr6KSP
	 1KcO7hpcknRhjEJfzICNAUQU928S9Ku8wUTtgnub30yXJrzpUWTPnl4yApA2P6MFBCsJz
	 d9woytsMvqiulZvo7XoEQ9CVVin+rHzIUoYAI0q9LiWTXKv+nC8aRvn4iG2cl/vI4booK
	 xyJSjDpLyFni7fkZbpBUTeQgPmRoghBSY6+WYpiBThEwgo/Ny+u1vQKerzsOGIVwpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
	b=kHdJzTe8rrDwWznB2WTV7CyOu0lxMZOTIfTBoHcq03L82XSu4+9iH/iZLZadpXY/X4t9
	 EHjfkuAoecNgkFt869qPLICrVQxzhkKltE1DX/i0nbpjnbBX1Felv54MhaLjK+RllvuAo
	 ljL/IWs994lDGhCCURcDTrn1M69dEt5Doa0/1cud5dS8BMFcOOQH5cL7pN3lEVRheapd+
	 dUmsR6bKqkRVjvR8ncpSZCQAiWCZl8ViRKlhj95AVdouFLXYm0XpJRZOtqiAoWtdKb6V6
	 nz/YElN2omvgE8Fw47M76iDy0pSvXkZnSIdfQHOUIbr89eM3OYktp/elOp/2scSidWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvoWkpMT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8259606A686
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8259606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvoWkpMT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so447569f8f.3
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511862; x=1798116662; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
        b=BvoWkpMTMz4OKJ7GaYMQVBZFbmceJvdrgihC7xSFj+58dOo+eA5x3BilGj1krm4sMV
         /DxgSQFiYw0/+nf//yi6MVfPrizU5FXF1fOvuqMMZ8h2aW16EU2R24Lx8pSKwI0zT/TR
         Kh+YVW0cYpx8MUgpejUTJfN0eDmVSKlEAF9WPv1qGdOl5G/hKLATP56KVAdh1fquh4Vt
         1d1a8W+vCbglAGUlOuCTvLqQ6z6FC7lBswK1NehjtR7G1kd9qVnovSs5OFQc+SQVUnfK
         7OtRWecr+tv00yXKvDkE2LyjYrjfRBf1MCC6/7PSaMoDKiABXAvbsBW1naM1xd1Z58yF
         3iXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511862; x=1798116662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
        b=NnYq/4V3hxSRfHEQTL8ihNn0lK+avZKiIWaOa0CQ3Wfg4yARiY0bTCtsIqKAtQUOtg
         gYUCkfMfcJm8AjmYH07EO36cpNtZAbAfGCwjAQlk1n0Kx9punt50+mmrR/360egph85P
         cUFV9Ic2ZjgbIXsMEO5cr2iVx62p5kXSiX1uHFmsSiDpAM5X0MsMp0REj6g9f8+meq2h
         VjEg9vBJuRQ/VQ4fIlvk8myC9gi2eV8mrpEhuYOaSaSNRDt8P2k8wT7jcfLt+a2345Kb
         HYlGgOFNEuDNu95M8fDaim+hKzoI5NPSqlt5eKf3WX/0kEHbYDfWq/eNOSV2PKPdzZM1
         dbLQ==
X-Forwarded-Encrypted: i=1; AL+hErGvcsnlNGy9LoUOhvMBkFXUcILOCmyMqfJ/YshAgfGwQrVR4PMq7RM5XpidcellAcBhXw0=@lists.linux.dev
X-Gm-Message-State: AB4q+uECzZXmip5n3G62NV6XlkMoQLNS3ErBKe68DhRmeGEgQbF4ZOIj
	mghgb1j61lAuAHDzF/xcqdifcDuOsNQo5Cn46Iy5pdKmntfzCfsOUzJ+
X-Gm-Gg: AZFdTZfBVoPOaj4MAeTYzLId6EeezYvIiIkDMZehX0PmKZEXZ3Ydvj/R9LxM/jjC5/b
	SgvbksgPYfpUd1O/vMCLJQzLbKDVfvx9OSnZimUvSUY6cD5yUzdEUHIomqQjJkPlxQh3uDzcOHT
	FW+DNWaBE/euqhp7TebRX7+4UXlFN7gwwpj4bqEiHP6KzBDWu0a1Gdo2Vd+fc3AhgA7Md6hgpT8
	mDTnfFZNQWcyIN23f6zqE1lIFY5f29YdVY0T2/VlQ5MwSpeNgjTG3db8uvg+cV5tOW6kfS1j9G9
	eB8R5F65W+NltDNFduRCHpMkXjC/w/ouYwb+O5jJ0SLydH+MYCdXDhqZOPVcwAQzh1/I8CZ4ueQ
	Mimikqrejca1z9HB+Er2Fbz1scvlQb63QBneyvbqMC8JkCk85rXLXFe5ZfHXK/00CVX/RSXQiCo
	ke2/arrV9vl6xz/jjt0VgB4SiHgKH6g5FSXRKHNfTHHSpF3wJ5WwJF7ICrhPXx9LViMjPXJoKjP
	jP8RqfGQmQkC5VTSjU2aEhD32zlgRKh28GXcAWQsw4Pho4lKvweOS/ZXZGmoun9cB99JmtiOdJn
	9s7+mnbGesyibj50oJFtM033vDSQPYlvNV7xaohhF6G1DkLxln8PIYaRej+xvYuV6SxBZ9lBzCC
	D/e/tFM9QjUtvvHU+Pkjw6lbP5IFLhLVh4GHun20YdhRXJ0/HEpIU0Cs8woNY9iKeXh/U+sGMjp
	aCfZM/nKqknUM=
X-Received: by 2002:a05:6000:430b:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4ec1edcb44cmr2860136f8f.27.1797511862037;
        Thu, 17 Dec 2026 04:51:02 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:01 -0800 (PST)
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
	Antonin Godard <antonin.godard@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH v7 06/19] ARM: dts: imx6ul: Fix RMII reference clocks on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:02 +0100
Message-ID: <7e203702f54a85fe6ab13699ee5c30dc3bb6caac.1797508448.git.stefano.r@variscite.com>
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

The SoC supplies a 50 MHz RMII reference to each PHY through the
corresponding ENET_TX_CLK pad. Both PHYs are on the FEC2 MDIO bus,
but the PHY at address 1 gets its clock from ENET1 and the PHY at
address 3 from ENET2.

Use the respective ENET reference clocks and drop the fixed 25 MHz
clock and the Micrel 25 MHz selection property. The old combination
happened to give the same clock select bit in the Micrel driver.

Fixes: 9d6a67d9c7a9 ("ARM: dts: imx6ul: Add Variscite VAR-SOM-MX6UL SoM support")
Fixes: 44b96e7a389c ("ARM: dts: imx6ul: Add Variscite Concerto board support")
Cc: <stable+noautosel@kernel.org> # Micrel PHY clock selection is unchanged
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Use the 50 MHz RMII clock from each ENET interface and drop the
   fixed 25 MHz clock.
 - Move the PHY reset timing changes to a separate patch.

v4->v5:
 - Share the PHY reference clock with the Symphony carrier.

 .../boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi    |  3 +--
 .../boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi    | 15 ++-------------
 2 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..4ac5e9b8d7ca 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -34,11 +34,10 @@ &mdio_enet2 {
 	ethphy0: ethernet-phy@1 {
 		compatible = "ethernet-phy-ieee802.3-c22";
 		reg = <1>;
-		clocks = <&rmii_ref_clk>;
+		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 		reset-assert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index f0ed71798617..63e8c6b393f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -7,15 +7,6 @@
  * Copyright (C) 2026 Variscite Ltd.
  */
 
-/ {
-	rmii_ref_clk: rmii-ref-clk {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <25000000>;
-		clock-output-names = "rmii-ref";
-	};
-};
-
 &fec2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_mdio>;
@@ -30,23 +21,21 @@ mdio_enet2: mdio {
 		ethphy0: ethernet-phy@1 {
 			compatible = "ethernet-phy-ieee802.3-c22";
 			reg = <1>;
-			clocks = <&rmii_ref_clk>;
+			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
 		};
 
 		ethphy1: ethernet-phy@3 {
 			compatible = "ethernet-phy-ieee802.3-c22";
 			reg = <3>;
-			clocks = <&rmii_ref_clk>;
+			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
 		};
 	};
 };
-- 
2.47.3

