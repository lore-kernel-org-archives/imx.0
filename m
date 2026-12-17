Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511859;
	b=Xcxi+RgCVRx8tA5g9vme2HUO1zkTmUQ6YrbdWMwRv4cbWeSyk0bjr2u8lJc9B+iDW+m3
	 jiH3EjF840E/gmm3ZV96yW8XcmPqQEqGR8GljdG8Rl80bp/z0v4/6K8CUO5s2ROHvn08k
	 9oCz40ZdSwKZ4j+hr+t2irryNf0pmokiSLn8XrhHthXs/yM/PpgWwhEpU+xwxpJ4ktsqi
	 NmorKl/qI+i2qgjr/Ajuwd/rzgjaULrV2DrMCbmSXcXoVs+ruemDge3VUaaGVIZ5wwP0b
	 vdrWfLK/lKqVz+xR4SEH7Ky7657JvCnHUEdE9jBoTSsqose4Zgw4jtqoY3YSa+HpdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
	b=2T9GQ8bpwF6YmG+MBt66ughITLNMJOITt7UAgjk/LozDS57/0723XkpmxcoaOMjhohU6
	 NDUvEbUvycCLrCqPT2oxfvLSMjMC1B5IwNJAebDm2sEPBCHRxTFs4+2bs22F71yAIixQ3
	 4noCo4rN7CKQ5CcP1GrROhXuJo975UCAG3j1b4BEQ+8SfVhdxZgI/D/tvnaqDMLB2H+hk
	 4W76l6AjWThD2qTSuJj51Y2nWQCxWigP24hSZAE2+jrjZYhIOoSC9F3On6kGRRfMKVkbE
	 E7d1RJVu+4vTz+RLgBv6dhYeiysMGog+VWyvXU1Ei1ThDdO8MKYTNRXj5erH4ET60Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVwkzeXl;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB9E606A689
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB9E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVwkzeXl
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso442365f8f.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511857; x=1798116657; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=DVwkzeXluWUkfabrAALNMVIKxgqGRAE9WvYRZdGjfQBXTdqmj5zOo2xdAmpE1r9EFn
         Ln4l1spwEsKQ6xcBZwWlYS3kkv6frZn3JQ8l8M3YkUfh9Hm8FmPTx+dmApXTYZvA7ECu
         sZuCAcKz1TAP0EbhXXjwGXH+zXmTT8MMyv+tuDh0bzBKJt+CPjVaftdsmlt1JUFrq+0i
         r2PilmYDcB9cVgRnq2qD7WHJE7TyNQKNqBZGAuE+OQCgpyLtVfYNvMy6ZGLO2RL/6Myg
         h6SpR3tpjozG3/RhxVzrMqlB3RcYqNUmjhPP4R0J1gUZsK5H/8pnPj5y5/KXE8UIzVnL
         PfJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511857; x=1798116657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=WPldR7acTcdjfzCwP/Rl/FPQxaCLysQWbO7vt7yLkQfJqX3oW5PosIYLApWkGxYMP/
         mQsO/KkfrHHSidzL9eNkdoWnX8V++c0YN9s88eNqQNPxc7pPJDCzbAZHBXEUMP//Yszs
         daLlx2P99uDsNRLRaNcA+OujStttWMAHeeHnaC/647fhG5Agux9ly7fc7qSrX7aM5i5X
         vYofw3uCadAZiJXu3RUmtm5IUhHxjqUclBVLSaRiXwsBSvukFGwPqXWb4FNeRuJlopTF
         wBmUmUcYdLRfFFTWkzzzAdU+m+YAWjjDHDLWrTiuIl8Iu7RAWFo2JDccnJ5G7EDxmMXn
         39ew==
X-Forwarded-Encrypted: i=1; AL+hErHBZTrcPqMD8JkD0oWI0/0CKr2Y4y9EKuzDmRN8YPDIxesTg9bUBvZmC3L1AQyzgByrBeM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEaNSeiZEchG8zxCeoZnxaQkjOGfTyXOJ6MencaD1Pp0lNlx+LT
	j3fEJhz5ElYBnQ5x9qLDEzeoB+Pr+68KnYrochDQ91xcrvfAna00uGa3adWhBe3I
X-Gm-Gg: AZFdTZfQWwcpYZPUQUZs4dNQ+EU7yL+nzny/08MCg0IBGNOuKrS6I++rzCvIC2VJTeT
	KCzPZlpZmMQte1wziphR2z8ttyXb3lp1l5GdRyMuJk3XIz8XacXikwjU627ZMYbwry/Gq9wNY5d
	K2Nw3Yi+NZxfi24Puy71d95DHFvTQG+Q58DxpN3YWxQkkkdqX7cqGuku2gVs1PfxhuEsvD3HteD
	l7p10EEhrY77Ml4xHET101BaFIzRdjyhxqx1uYF5ZWBGxlOaGwF7bGgmTDNftTrgb1KK2nTlbVd
	2mQSyPpiPtCZmQi9LonMhMIpA4KvSWbOephr/fipJKwButR6z+NsidhPu7I5AQpTdNHJhUIlQYn
	FPzUpJzT2prQZiDb0/eGScUeqHDUxxVQJuOa7ZW1ErFEFLANSdBSPnWnDLnGuFP7FD5fD6PEBTy
	xIm+pJGiH7SDbJsAb/EDQN0tmmdyn4RXvef/WwErNaeZBamtTIy0bHoI7EbUbYYC0c+GbKxCEfF
	YuXDkCH26rzg3wf0tzZ+BsxS/3L3FPsa2g0KwovG7yawln1gRTEQ7+HCYlN85Am8lGFF27Voygr
	6UIchw0GCRXOfrwv3ba872WjQ2AcDOZvO8dnTdB/nX5UQ0zyH2HRFcdgAQ7adPVMthQxSgMLOUk
	lBh9UX0fVMPLAUP84lo+OyEp0v/Z3Pn8n4aIi5JymRQWTggvWW6ll4O6SgdczkXTLMekn/7jbpT
	W9PFRQalAVOS8=
X-Received: by 2002:a5d:5d12:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ec1da7db53mr3238692f8f.51.1797511857119;
        Thu, 17 Dec 2026 04:50:57 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:56 -0800 (PST)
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
Subject: [PATCH v7 03/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Thu, 17 Dec 2026 13:49:59 +0100
Message-ID: <3e02fe723c9c88a6122e8c8a4bc95eb2fc2ac02f.1797508448.git.stefano.r@variscite.com>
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - No changes.

v5->v6:
 - Collect Krzysztof Kozlowski's Reviewed-by.

v4->v5:
 - Put fsl,imx6ulz before the fsl,imx6ull fallback in the new Variscite
   entries. Leave the existing EVK and BSH compatible order unchanged.

v3->v4:
 - Split the board binding by SoC and add separate VAR-SOM-6UL and
   DART-6UL entries for i.MX6ULZ.
 - Drop the redundant -board suffix from new Concerto and Symphony
   compatibles and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 6f3188726c68..f42f040ce584 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -948,6 +948,50 @@ properties:
           - const: fsl,imx6ull # This seems odd. Should be last?
           - const: fsl,imx6ulz
 
+      - description: i.MX6ULZ Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
+      - description: i.MX6ULZ Variscite VAR-SOM-6UL board variants
+        items:
+          - enum:
+              - variscite,var-som-imx6ulz-emmc-sd-card-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-symphony
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-symphony
+          - const: variscite,var-som-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
       - description: i.MX7S based Boards
         items:
           - enum:
-- 
2.47.3

