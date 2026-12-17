Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511880;
	b=eaB9/mYePx564zRv1+VdoQImORPWOEfDLFTOTkj/wsyFqMeY4f86cU6YuDN/J2UwUEbk
	 59jBBHT9Qc7X1nKZlMcl9/wTeLtjM57bTrYvfMR6do9RC+rWcVTMITGBAn6rmkcnoa+/h
	 ad+T/Mjb9L8ww8v5rBRX2/kgl+QMU8AzU75PsqEG1yXqMzzhExgmfnC+QykfdBz8tlnbH
	 JiT7U8Ysc41pQR9BBRFYqJN5iWbMjmjaoCGDphdnFRzRzJ81QMIupbGoR+ijN/gjAgPBN
	 hKmjAIHSwEgT6iBU6WFAPMyrHNKzF5YsIxzSzgfqaNSZLFLXUC0WYO86PnRPilTv7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
	b=dRohIRciGNjt/TQN+FHtXlAPoN08uxaO5Y9F8FhgrY0oVc6yrMAZdceeGVT5EyXUDQxP
	 1pINXsj9SeCjSnG88qbMd/VAm6F6OpzhgDs6sBNlePjBoJsSM1zVJHpeRt1+4AtlvffDb
	 /NdWZdrdaiUiwi2i//UX2tiBRn/YTEhXUDShwM8F16tXl7bOg3r0ilDmJz4up89uh0Cyu
	 5f8yZqYWY7qN3NMkixZ+UKqfbwDZH2YUAXtPTFTzePRsMrTSGyjcQ+6zmocMB7tCV3Ma+
	 E4uQaJuwRfT3fSioMj/FTqguKBSKwza4bFp6CjZPLK2s9NleBm2YvUKUj+Y2X/e6eiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaEutbjM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E557606A68F
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E557606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaEutbjM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo523085f8f.3
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511879; x=1798116679; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=EaEutbjMVMHo4PDLBjn0OVUpv5DejrpIMNb0ig51c5BG96fBpYz6Mt5NRQzRsMagMS
         H6Vgzs5sVXxMCOgGrzrGWuTjAHqHa3F+RlGbNVb3in7Ixb5OwPZBdFkDxec53Gie0mAQ
         33ak67xhYG/sjIkcLfLvvtEbniOlUYp5zJC+/jVYO2b/UZ9fTl7zI1jLo+Kfe1socq7c
         EobXX569kV19zlB9eNAJbeN0vya85q/w/L82XbdX0Syie1SQY7eU27QIsl5svOsmD/Jk
         H2s9TQe/J1KX6Hbl4sPzwj0PJ6sSMhcq29pWmSeBr9CHliitnT6mHmme5eSelcL1Egcb
         8aSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511879; x=1798116679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=0vQ6jRyvArvoREL5Ghkz82Ivf8WTj3OVSeZfqutwepeAL/BtAEHWsn5iKWggfaRuro
         8hlEofj2WiA68InITTlod/VTGnFH8Oaf0qEiRb3XTq/mYX+qxjJp8vB+ZErXBsh3DGBf
         gvhgJS9vvBtMxFna2k0CWcUVr7ZKuSvNr282VEOl/A9WRFpFivK/IXrcFFOTWP0UbEvh
         l6b728tAr3wmSgjssnxn73sDg/FlHuB3tefGcS1VLTetu+DiFCe76jjPD4M6U03SqFtF
         iDBBPbFP8mapFp3HPgYtf3Ol3HOaBaxPLjmlFp12Yw3TZM+C/i/ensVvSbv4clFtci8/
         lm6g==
X-Forwarded-Encrypted: i=1; AL+hErEM76iOxn671w+HfkihxzUw0qpDvFD9LycyJuzmZVgSvPqMyda1ek3EIsH349kU+Uzm9bI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUvvE2YG0qtLbCn8YDflSdeYh94NvbR+NVUMR2GDg1bFt6JdKr
	HfBdDUhgVADwc89iu1cv/N/NFZ/VIzzLgvRIanYm+V/LQPg0j7fHg8qO
X-Gm-Gg: AZFdTZe/beFI7gm6UL552pnJga8eOEem2EwkVeqizUq+7e+nWAkAJoK4MsG+mNdyMpa
	yFARaXUQ/iGEpYeHgdi1mNzKHinLsXTn6YjqCXVLOWSBaQeWj2820XxMAXU5HfFNumvNp26RA3T
	ca3WM5xQATPxuiZ2GqOpGxkGwLoOob283y82hMNB+N6VKfnAxNO+4+RDir93Tbh8cFAPGcuPgNA
	oXJnkyaQ5Npj7m0b5ZTbNEEX+vkP4IWpyvVIABJsSZtXdIx7eWJDiti/fT3SK23606qM1BzjYSv
	M9Dud5obcJmCgoXnRbZY0SV2JN660NIVZiKz9pd/tcVOE7WJZ63cSrsC/yd9GAAJsUuvITvhHSV
	PoUVIAKVVviPSoImPW6QlEbYDwDM31zLBT04BcyII4PJCcDmaBrSbO+18TlwZ++0mu+2GEIujtx
	u455nAId4M9m73NyKHyF3IxM78YuZeI6ACGGOfAhBaQ1jYhPacBHr59ByxVpcX2uQZ+qciXDTnA
	xIoKcEGuzGOEdfTkNhnw5fk5VhDxx2pI1aZOj/2NihlcfhyA5u+0xXCUW0ihuH9FoYWc5hi4MjK
	A48g/DLN2coyF0t5AtyzHl8KcoGRYu9jEIDvHRJGKiK7mq7CBPhm1R9/toh4C6rJUHkOKPe2qXH
	5oM3DFTFkoXR5GP7aW/y4JL0p1DSEH06YeWc7oiEMVO9dISSSRO76FZ3ecQ6rJcU+zQbCahmj7c
	gAx78SbFFfa6Q=
X-Received: by 2002:a05:6000:45ca:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ec1df53d73mr2501184f8f.11.1797511878687;
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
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
Subject: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset timing on Concerto
Date: Thu, 17 Dec 2026 13:50:12 +0100
Message-ID: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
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

The Concerto boards hold both PHYs in reset for 100 ms and access
them as soon as reset is released. Use the timing validated by
Variscite for both PHYs: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the PHY reset timing update from the RMII clock fix. Keep the
   same timing for both PHYs.

v4->v5:
 - Apply the validated PHY reset timing to the existing Concerto boards
   through the shared Ethernet files.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 4 +++-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 6 ++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 4ac5e9b8d7ca..f137b9f64303 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,7 +38,8 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index 63e8c6b393f8..cf658d907254 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -24,7 +24,8 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
 		};
 
@@ -34,7 +35,8 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
 		};
 	};
-- 
2.47.3

