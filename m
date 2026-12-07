Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667964;
	b=qcPi0EXmB2gAZAtJOFHh3NSvejj6QIAwnvYtnY4e3Kp5TZV+oDhoFX/dxtQ9dspWHRAT
	 6bWT9R9P/UtElFIkNHktA3VI+z72HAVmbfLv0NedP+zLemoyWHFUkZg1gcw5LUpCv6+OV
	 cU9Nhuqi9BnqKJFlF0e6YtHlzvdzIkUjukfSwvXVs14yPpcEjBe9DXLljogE1DcUj2hk8
	 3rLSAi0dQM4UZResraGn9Z29BjJQgHlU0kG7kF15d80rj4/nfIXbTBM1M+K4Bd8lBSWQY
	 CwN+MC+q9BRnpa+pgvlf/RxvIc/l+0f1f+jxTPo0HKSINlNhSNkt0NJCAPC/G4ONnTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
	b=4YW1oPdtOyYIekgxm4zAzyYYS9YEEUgjwBHt1UwiUW5IfhD/OQEuuo2v9BVGwneioJZd
	 7mTBoB1f7MyEP3cc4EgMNB/CBRDOCffU7Iz656eG8IFmakQattDgoSLYQKT79zRq7iz5E
	 v+jP58beBVVaCTdOYhoCBL7ZvRgCVchpe3i3FJfQ0R3XrY8SqJbqkYSlJNWNyM3FSc9E7
	 XCPStLceVonsIvQEovzlIpsyeLdKYrKSZ1MJqtImOf00EFxqkgEa2iXavlXObXCsgPp1Z
	 MUT69/HYpYFvAMZA1+WDetbFnoksU0JTb8J1IAgW2ja8wD7rtebTVEPlwX71hYsE1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Qn6gWKm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31394606A687
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31394606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Qn6gWKm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3045259f8f.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667963; x=1797272763; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=0Qn6gWKm/rmK4xsVToNdWgzRrjdkgvO2KiEyfglFfVSfMcr5Z9CRO385t3PONqS93Q
         Y1BfPFPtwj5ZBLcQyWRlK2EVWgZL7Uq2Wfe1JdDTgFHyPMNhAOmlm/aJyWI76e/Cov9g
         XMWGjrn86j3qy21pQxaUrtbvKyT0dlBsoe2t9v/7UICFwEQT2pANdI5S2QSauyz0mSEi
         0ae7U7S1KMSe/5AOu0xV0kT8Rceozoahl3gnY7aA/qnLueOYDe509Y1rh7JAZNF4SjF4
         suRUbRNWsxaDXZjoMj8MUmkTmhwZOOmn8J9ehoeB8RwOku/YJGobXIHjPCOlN/cH7o63
         QguQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667963; x=1797272763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=wzWHZTMHXEKvivaIrNwn92daR7UBfPF41ZCS1C7LLxY1dxRLoboUMdczNTi0zydKGs
         ZzPs+95acqsdCqtCLvXfRSVRm1oMKPe9pyPz/NVn1MTmHxX2GU83nnvt2O2J20ZqnqcM
         Ysupl79omRPbGGJBEbzNLZUoboVJAmF2kvUZA/oGGPDtzAdcMCPmt9osbwjMfPsu8MXh
         vJ7pAAqm/qNGYzlj/NDjcaJr+4V36/H5K0RK6qFnHhNfrm4a/S8gKhRXQCetRYLDPKXG
         +Tt2A95/FL6GIqXuEZFOuIFS/9J/kxXWALr/PhxudkUrCbXGk9uEglkTL8+c8rKI2SWw
         8UtQ==
X-Forwarded-Encrypted: i=1; AL+hErE+dpBuxts8O7MtAq+QTjis8MAxhp/rLImnJTARUPIQDQ2NoypPueqCW9jD4B2S+qiXjfY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFYHULmA6HcWJ8VxGGnE55BK9cCHR0K2J0J4x8zkkex/L+dYGTN
	Hc7yMIPaRLqXzgUTGMrr227AbRYb9jd5cFGXUoKh/9q2r7IirDTPffvtwMx+xVdc
X-Gm-Gg: AZFdTZdBmXql+ZTPN2hMq5VUfJS7tByGQJevp6XIkql93RYzMQGoF3PCILcgipKdRYX
	WBqYvsC7/9JxtK36PLgPN3rOF24n7sGKSYrhkwnG1sMOvcBULC8xOsxJcy8XVWFZRjcIJ55Kk5k
	tPBImEaklqJHTl4n/BBCLNUUcuYb1DX6/o8Rz1eXFUzzFRBbh/0AsIDhySYlmjAXyILh612v8TN
	433GydLiWcgbtF97ku6M+ZFKPV6sqO8r66dEy6Gkq21fHgeuJuW4AMO46V0VkFLzD3PSkujh3cu
	cXyE7AyVYG09Kw3GqrqWFgl2uTGCcqUmDyLuxN7PC/IfSDrBK5S3R1sUpt4S162gqOIjCMC4zrg
	fGhlHQY4fWw/WNH2oYE2bTS3+EQLcx/FrTlHKiRWKHBfMjrWxwQYthL9FcgsoNydLzTudT92Vmt
	PBFNn/1SX5KBls6m42HfDmMHPF7BRb0ox6r3llM3hsZG0agRekZtNLic6MOz63jtycGEmZsReHD
	Q1aTicJDmYKKPpmXFMA5NgI90fdAk+b+zPHBh65Zj/GZIJqTuwjljV2co1ITKRiH3UbZ+Se5lzO
	fQWH69JrEMMJrkAQr1hEeo0qqYWzfezwllM/kEjr+rtc8rvBIEsaDn1keOFFqA/nyiF3+xgl58n
	9P2ldBaXwZGpKvJQ9rV7Y2GaVJguJJvyEhV+4zgQDyCFxxNvYaDiQmjI=
X-Received: by 2002:a5d:5f93:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4d1e9562c24mr24193431f8f.27.1796667962529;
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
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
Subject: [PATCH v6 01/13] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Mon,  7 Dec 2026 19:25:44 +0100
Message-ID: <44d5042ddbb7fe51697c76aa21406d5a4af67309.1796660600.git.stefano.r@variscite.com>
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
index 041067c6a0bb..6683116c9402 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -691,9 +691,46 @@ properties:
           - const: phytec,imx6ul-pcl063   # PHYTEC phyCORE-i.MX 6UL
           - const: fsl,imx6ul
 
+      - description: i.MX6UL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ul
+          - const: fsl,imx6ul
+
       - description: i.MX6UL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ulconcerto
+          - enum:
+              - variscite,mx6ulconcerto
+              - variscite,var-som-imx6ul-emmc-sd-card-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-symphony
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ul
           - const: fsl,imx6ul
 
-- 
2.47.3

