Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511857;
	b=luI4PdQ/iDp05ofLKNhC19CWc+Rn6y4pNn+5qUyTKfZdtqwJcee2N1K/62yn2Tsj1vWY
	 qzxgbeAEOyCa0kplGM9QiyIbIkYOLKQ41W4fC03nX3kWnW7eZTjdKpZjJHVVrrlQgXGrz
	 sv2wneDIVjogo/heS1wtrmtbeuu9tIeWdFLnqQnjfMm6lK0fNG6+/a5vwXVPNHD53z4U8
	 QcJNm3jc1R2DLCkfr0zGV+JrucR+atW6xznj9mzEUeBwGFDx30UolB6VlYVAsSRff6vWr
	 IdJFU+23WO+6bWaKVnfxdfbNTcyC3ZLRjmIEycQ/nEYGj1Y775DHlsFSisodcn64xZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
	b=JnrAHGdimEO2hb/kT/AVI/xv78PylSCILPmP06LvpODTKdmiTbcvNQqWj92s33FS7TOO
	 +4ltdVZnsaLalzW39FH9XJfZLN1czDwhEPWT284qRszn1b5SssYvfCf2D0bNaLLRyZehT
	 LpY3NaUK23UloOCeoy4FjLKXiOexYOa+6u0RtppRzcoPdpFKimZRIcWwtmOcd/zojnUc0
	 k1Ycnnbi/RrCEpnuSAejTISNDuAUYasi1BX1KUBH4rw+JUY+m4Zay9Z19Jzmbrd3V/VoH
	 V1eMdI67Y3WkjSTJpCAD/TefNmLfZzVyXre1A4L82wsWa7qD6uH5JoC9PpSm461bUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pOf/pX0Z";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39709606A33E
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39709606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOf/pX0Z
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so7594215e9.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511855; x=1798116655; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=pOf/pX0ZQYgE7YVBnMeoYNNQ8K2+9lvC42hXz5zodCXQNoBU3qxegRKTFYRhi2h9Gf
         wdODNXstgaCxvy0k6kiRu6iTcrk88XNboP1YH3dASOCfcSEpcj5CoS3pTTlQ0P39bWas
         vrFKxbghqC6ZOxqv4dXl/ygC4bY7T7Vemej/k9ruzay5eiGkqp0IfgCHcIHmBgvC1uNm
         NHrD95lPEGsVZrh+fFkIn061ncjqQODQAMXZGUDWtHIRroZ6TAVv70HQza9XM9odhvid
         JGbmwDHeky8gridOS5GXaa/NpzkW5GUz3dBnhuPspwtRXuHVy9dQxJt7+ihd6ubM2in7
         AY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511855; x=1798116655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=xf18l0QfjvMNDhtZ+xea0UwsPPofOPhfc3ZgOl0jUioGLV4j7CQfC5QyAyCYkG+OEz
         g6z/4/1OHXv1kUfoDZvrXRfAzpXVFj9N+QuXN8Cl6y99y/U0rkp/KIdiC9T9LCfZtbPZ
         gkOsrLl7jWtnZ4Nbo0e7W2u8LBEeuY/feqWmwk7I9kQwmXcoKL/P1x+POFY1yn7BJDit
         COlUboaCUsiC0LBT/01dk9Cssciz1zWeG4qihHBuCEhhgkekp/tHkAMC7XuXymfE0pUq
         MHS+d7HaDoFU6v5UDlj1MF1BflDWd7YG96DgU2xoONKBQfcEhNdnDCkhIPXMnCkuMJim
         S9+Q==
X-Forwarded-Encrypted: i=1; AL+hErGwl4iQkafOqOoO+XnJfrEhKxOt8GWF2xly5e0fKHerOC48fsmAVg8KZqGW81qO+U8HsDo=@lists.linux.dev
X-Gm-Message-State: AB4q+uELv5GWeGqNcZnxFKtFN+FC0NG21cRQsuLRTdF0is6q0GLAGD9X
	w8Pj6SM1XgLW6vHT9Wu4UGAXr36gpsX540M3p3H2jaetSIRFh/RYdVTQ
X-Gm-Gg: AZFdTZeet6GAOziiWUHqVnZhX3M7U8n1xUfyg5GGgNvFw44qgeESw6TGy3SiteS6XqH
	4Jjmc7qqX0sgoFFLtzaE638uo+nhkXjnPJ+KdmRKqxudUpHMkaA/8p2Tov1ramO0Z0Egkxp4eJ2
	mEaFi53THaCXdmZrZHx+KLIJvs3Dn50Lr3blfHBWJKbEKprq6mBQijRn9R1liZy+JxP23SA0ZIQ
	XLboDGFPfKpsT+63+ntwvh037wd9gT6rrLTAYg5EeA13yweYDmBU3ZGJxcyDcPeLsrqRjp/UvJr
	QoiiEZ36TkSBhB0OfLCeoXSU/Z1XGS+SrZ9kuyujiQQDC62P9uYUy48kAyOxlBeXHQb1GdgdJyo
	xc8oZVb+x7Uo6EOMqDre98n3YiufrgI/5r7AsdwW4SbDBlZvdzlJtCX5CqrFPHieMlqxo/J/YtY
	zOPNnfj9Not+NISn4P8nAsqa+MQ8sHcRzB3AY9UOGPE4OHWwS7qekNlr9JR3QJYhflIXxKFLdtG
	l936yUUWB7suq1YJysPRIoRuVQrMUnKXDnjI9sRM5+8N51dqxr6eWJS2Rg5VhQtgjepkaO7H7G+
	9R7LhorVziC3gQgJthqt22zSbzRJDTnRqrgSfXCxMD+Nc9fdFZ2GtFaMeVetj+3XxTKLCVe4WYi
	4LVVM+QGY2hDF/IDmhKS7SoYLVnTi3fgJnqgxC1BlakB34dOklM/V48zW0X+/g7sqMVDs/n1BT3
	bVvy0WfMWvw6mHn/xvH0Hn2v6NCYdZra64
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr32785465e9.20.1797511855380;
        Thu, 17 Dec 2026 04:50:55 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:54 -0800 (PST)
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 02/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Thu, 17 Dec 2026 13:49:58 +0100
Message-ID: <4915ef0e2d4ab47ab68563481013fa99e3549d51.1797508448.git.stefano.r@variscite.com>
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

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - No changes.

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
index 5ffda38d7dee..6f3188726c68 100644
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

