Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649574;
	b=F7GyPqB9kuwQf0L5i6/6rVrUa0aC+mNyUvlX5u7HfeMnlJfa9cbgh73+t1Fr2fSy1P6x
	 lL7EXkHHF4WnY+eZ1db37ZT8X+ezcFiS2dPJ2khPGNUt+SrqNNysAG7MHkC4tka/9oA3P
	 dxsFOiqPCr8FFSr8U+BbUs6lS6IkUJ84m8J39qvKEUyyo+bbZ3tUJ7s3DPbnPVjZd4FvT
	 sZICisopZWf1WCIZQy6/mQVcdDTwvzXmWxnu6sqO7StsB8ziU/VHCxk3Q7IRfBUeM54Zt
	 raVIff9eWnYvUrHg9nr8cC9bmh3jkpBoanFXlDg6HkC2VFAlwJhFzw+aogp3g/W4QFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
	b=ouSHB00pU2u8FX+W3fiORM7XMYrenHNotEuyIUb2uqmfbKgoLzsY6DLqXKDxkYz+1WcB
	 ygt3q4VxfUWU1lxavwvgfmUMwOh2oNxS2AWcqlrH9hhkQwD6e6GgnqMsVQ/3iMpxc+jQf
	 Lxn+MDkexQyZgeRe0UCBR5xmYqiM7DBxdlu0dCXvTqTCM5g7CHf6yDl1sa8wJEpuQIpcg
	 nFRwnrg2evezhKEx04LCsoGXL4h5djANMZTo+OTOCZZPru2yFutmEk2uW4lJ/mqHWae02
	 JAqILO0Pw8/uBUoDIdKAFtYfV0D0MPwnG2ae5AOXvk7lSVM9/CoKf7wuKD86moAw9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hT/pdbW4";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEC5606A68F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 16:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AEC5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hT/pdbW4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so66899275e9.0
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649572; x=1799254372; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=hT/pdbW4GBjB8SDEBM39vmZdhuEiiukx0chD9jo+XbMFOJKuGooBrp5EfwCxmYAEdP
         aj+Ml5glI8N7VLjCfSV1kesMJbkx03zYS3lBvdsyaV+YUz39oj5wFAj6K4UPU57LwwVi
         eiVIX6/uEyQ06NbFAPrmIneTmJfKANh9uIUFPYdI2rSZ/I1KqBJLA+Jd0ZacaZF9XVC/
         NYUEvr3fcOqWDBoJaxgDrtkAHGH0h7Nr0wdzH+wyd+aF6oz9zlhxcTEQQ6wKDtCyjRoW
         cIsjwnkaXGxCZZkFrRdW60EbUatxect0qW4fJAra/70a5Dp8gO1cwrsHYkc90d7L/qx7
         G2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=I8PJMdOjnuLZh+/ezJAUKXv7hskjpR1tL8EAeI37LwbZ55LmsKyrsikRGkxlosIAkA
         5BFcPiJd6axsOAr9gO1de59F1Os2aF7gBwwrOh7jjxGzXUJ/nDNtfeOUjd/HI+pu+5Bj
         hk4fkAt/XQHpoUXbCbg6RGj33TOvTct0tXHK6knVz+MN72JMyBO8XosZ6OlJ6T4GDx0o
         MIVkVpwazpd2zyplCvFn0BX7OuPhKaoKvsxayUQh537A9ekMCxFsMIKVTVWx4RtDDvYx
         g/qtBY5wH/uwClWoJisC3cdQ8fxH3st2ygsnHCn5GsIFFFNf2WImiRlCWH6711EETyxn
         Xfbw==
X-Forwarded-Encrypted: i=1; AL+hErEl82Dn/0bgzok9Q+mHkahgMO4yefyR3dRV+zkjhBr+K/tUfSE+8u9lVHspAE9Q5B+29Uk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmMCSnTuFWqsifwozbMkN2ouGj6WBwpdFpmbbaj/VdhoAUR87I
	X2O78KMMAJHi8fYT0ucww4v0Xhe7VXjzPvKnmaMoShFJv/nAnKHSyW0M
X-Gm-Gg: AZFdTZf0O75AaL4+8b0qgyii6pjkpLEJmC1fddJuJhtkAsKj1RQG7pSndLmWPQ65o3V
	5s6Yw9IN8PDImkYoTewChmaEwTNtQZ9TTab7tJA5qTZMWoqImBANvB+TCC+97mTEwrG6sWWO7K5
	MfVbWLexDw0nFWAGl51rPpZM2No8aGR13arwQfm/cVA+R/dfUSfNqGfe3zq3Bzl1xeH0jfpmRWw
	ShW72ShB05Qh0d+VvDep3rL/rUU7IRR6HcMF7TXWlxNsZYg8+tZPj4LRPLqh4NuEurhP4A4UZoT
	lKcAaseg/jSw3CebfHgAKNeWivZ1GRiQgaXfAXe7QsqTzZjpMaviaZskAZ+0o4RlYDH1MUMtqL2
	+To6iJ7cdNivdEm9rnwws/vv0dMtBTc5gA60YM/fuP0t6fncA4gKbiLc+xPGvZ9P8wwfitSkOqg
	r8vT0vHBzeI13QnEXQSh2Kg1L4a0mZkgLQuBW4oK9S6sX78fiEBOQ5PmO4fsIRlUWVEZomSdy2P
	zczdSopuQVLZfxe7tEZcVIeC1CtFtgJA5IapSkb5lWXxEnAveDePMHjzC/bA6UUkkgwltTryoGC
	a4kPyQOcQldakYOlH85LAd4sbIb5h0PR/jzH1AWNH2zRSi2NK+KUJXu+3FyjrTDIqrqMCmK8rob
	o+LWrTAo8rVSZJWl4aHH+70QzejB4Y0FaKPC4tgDkTZAIe0PKzyn3Ladudkhhn0bmGkKri7FTAa
	u9QImcy9xwaFyG
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id 5b1f17b1804b1-4bf3cc1a675mr111357545e9.11.1798649571501;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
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
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 1/3] dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
Date: Wed, 30 Dec 2026 17:51:47 +0100
Message-ID: <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798555375.git.stefano.r@variscite.com>
References: <cover.1798555375.git.stefano.r@variscite.com>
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

Add DT compatible strings for the Variscite DART-MX952 SoM and the
Sonata carrier board.

Link: https://variscite.com/system-on-module-som/i-mx-9/i-mx-952/dart-mx952
Link: https://variscite.com/carrier-boards/sonata-board/
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f772..179a25a8028e 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1686,6 +1686,12 @@ properties:
           - const: variscite,var-dart-mx95 # Variscite DART-MX95 SOM
           - const: fsl,imx95
 
+      - description: Variscite DART-MX952 based Boards
+        items:
+          - const: variscite,var-dart-mx952-sonata # Variscite DART-MX952 SOM on Sonata Development Board
+          - const: variscite,var-dart-mx952 # Variscite DART-MX952 SOM
+          - const: fsl,imx952
+
       - description: i.MXRT1050 based Boards
         items:
           - enum:
-- 
2.47.3

