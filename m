Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667966;
	b=WGi3/8n0EYdNvHd8aWe6CPeY2s5gIP+XjHwsxeFKWC1yV6bW8ObXj0EeUwU2YCUfVxJ/
	 JAkUcs6AMGzZgbQWDjJOIuHrx1hlTl9X4+dJONnKWBZ2SgqiaEm/DlaaNkmCYogIJTDdm
	 mQRP05HbPseUYtPwjm00a8W/KyQipCUFtoPkgoCdqZ20OyZtQQd1EtGL1qALrXnDsmWl1
	 WQ7iuqvsyGB1EoXQUlz6+8v8mm5XlAi0rbtqAQLa7BQZ/ruQLtK27XzZNBCkFQ6TBiTbG
	 CVZQXLxQklVRjHDQnI16JEZf8nvq0+6rvB83fI93cE3G41WpsErQKtR5SJLHthko92A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
	b=jwGArQWAuf195G4GHZoX0dScV/PFgyWAxHnr2FNayNArwnZDYGYWNnyiKqI3kEaXhncR
	 6Xp75ydy9JgPKHMAa0pELcUB9enszRZXJ97aFhsT94Fx8F2I2JbdEEiu+0pQSHw6FCN6D
	 +anA2U5XXZwWA6pO/asV7v51j1JBShr8XTV5DXT/KGWiJIU9uqjnC+5gdqHgNFDZiUU0Q
	 HXDcq7vTN3fjUhltwOiARgvtIaImtIzJAhZYVEYCTlSf5jBRXf9ggjsxiYC8qyufC71gd
	 3YfOshmrGuhPf8hkwvfAWhc3+bLReaGa7dVcPXXLaVug8svDPfOHQxEUPlDRfOwEQWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3Ym1urR;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB38D606A692
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB38D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3Ym1urR
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2306003f8f.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667964; x=1797272764; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=w3Ym1urRfwm8Yd/LNdgFSvQqvar0dnDZFC0QcyMEfGGZ2Fe9+PpoGbLSzOtG1YnYJg
         55SNker0KVTh6oVcwh2nDso/1+JrkHfAAc73v7yBx+wyF7F5vUhOWSMahAsx0onQdbYU
         wwtthudJywYyCq6jTaMQOxVV9LWwQGWEfbrXSxJnumEbrlQijLAArUZZD8TO1oXxSYPM
         Al1XJSWVVyUGAI2ShnJE44DSwb53Mf3dQ5wT5YRJgGJk2zatfdE9AAOL9KiSItw54+p+
         8whodso0DKpswDoWWP3e4/gqx6aHb0c+pxMJlNZOw8sTAV0j52xY7AL2ch/E6p8dj4aK
         A+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667964; x=1797272764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=YTPH22qJB6kCyUF4h2Wr+nXHs8qLMa7A+aTFV0DxQBF00gdfenZIhWM04R4/DWfnDU
         Z4GngvuF88GTrnDrS9FrBqst+oMlCAnhQzU/ErAsn56ltizvhn2b7TrBCbBC/Si57b+1
         VPaJxxKSupirgiXyeoQ/QnNWAMsI5rohIUMkVQHoGMtRpycCUvUuAZ2D8lZV48JPQvbD
         M5WPkQNpjDeeffN8MSfex3QpETUGf85hpYhLknBAMiPVpzrXxDf8B+ZMS1hhQbR/DcFr
         IaWEfLJ0KxkDqBQHzn+8Zn5EYlJSZ59trmcgaogqSbsG27yBvQGNP2gU/zlKFohJkR23
         AZ/w==
X-Forwarded-Encrypted: i=1; AL+hErFmEjpA45N4y6V8d3oHQOlViKZx0fMDYvu3O52INed5p3dLkyBoD9obbksvTQeJF1EzXq8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHHFMPuj5YzIpU9WaWP4j1nAy9LAEstxBAeHgRAkvnfOPd0eOUl
	yjb19IhX6aXIB8E1ArPVDCeXRgudOCCeG8zK0IjToQRzmk/3wmpYHGxF
X-Gm-Gg: AZFdTZdcuX+AhBiWnDdaL+9gLXR0Ph4tgKpdL8XhMdHG2e/axkzNAgEaXkguP9N6V8V
	BZVYDV7+NfjZragA/kEpvJMxhsVs21liuBxv21CXXmElSYuCJeR/ruh9DCX62GM47tpeM7HlkPI
	N2dg1UgTiv6ZmFlS1VUOvNmE8nkxO7UtQcFWcI99QN6FyVsRBvbPWcaoxQ/Ozr9fraG1isnmmpD
	t7NaV0dxuKaY/zexL6Pxtie6LjZ6znA6HQmD5cy2+lemmS8Y3/W7+LPYehG/7B2xRtZBov+8jde
	vvNaM2WmTEiMKbI/lUbYvEra7E1LJGEEDh05JpMtLlzr0ebsR7KL3JSSK7TqTBakQQVrz9ACN7Z
	L1imyjsUYX3Jtpk/VC6JGcR6I5IDRFT4lRiSNdVsCJqG+RZW4IK3FLCDxhEIXMWpbqR/CAsnApC
	yPY5CjEqGtUyhFumxRO8EquEzBzmAI714cx8ghJJYdBUgXfa9BdmRDKeg9BaTxOiw2Tvgq1OFmI
	4H/bJJkm4aNoAgwDW0ZBILGI5VGvYhcYs0ShmEoFuHHBP3/m7XHGcXA9MGV7xsDI6nxjAXIaABA
	PSJbAClq8kWg+tQWMAsgOJW3KdO/yMwv4VzPbDeyPH74SvuH7M8Y6fKyQ3azjx2P5gIjOQw2hc6
	OQeoHYrg5X4W1Gl7GT7rFbG1lCuhQLtMKaLgvvUe5JVmIqoR8IAPxd0Y=
X-Received: by 2002:a05:6000:18a4:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4d1e9b20868mr23059982f8f.19.1796667964177;
        Mon, 07 Dec 2026 10:26:04 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:03 -0800 (PST)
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
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 02/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Mon,  7 Dec 2026 19:25:45 +0100
Message-ID: <1bd4a9d500af8dd169bfb6258039fcdea66d996c.1796660600.git.stefano.r@variscite.com>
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

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Collect Krzysztof Kozlowski's Reviewed-by; no binding changes.

v3->v4:
 - Split the board binding by SoC, extend the existing VAR-SOM-6UL
   entry with new Concerto and Symphony variants, and add DART-6UL.
 - Drop the redundant -board suffix from the new carrier compatibles
   and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 39 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 6683116c9402..526e45ceaf5f 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -837,9 +837,46 @@ properties:
           - const: phytec,imx6ull-pcl063        # PHYTEC phyCORE-i.MX 6ULL
           - const: fsl,imx6ull
 
+      - description: i.MX6ULL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ull
+          - const: fsl,imx6ull
+
       - description: i.MX6ULL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+          - enum:
+              - variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+              - variscite,var-som-imx6ull-emmc-sd-card-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-symphony
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ull # Variscite VAR-SOM-6UL SoM (6ULL variant)
           - const: fsl,imx6ull
 
-- 
2.47.3

