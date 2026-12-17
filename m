Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511855;
	b=QI6Oy6ZT9Tto95lD6BJIVddYHQAiV2PlSzKC6MX65LlxnDh3P25Mmjxgv16bMMqs1J2z
	 L/xL1Vx5mzcy0yIX/TZDKOF4dFR4ITMxRLKwN3Zn3M6XTIB0PKa8FwxHrWvkNhoZxqyDg
	 zIMtzIq2NF1PhSGT12IBooN05rYEUMRWL49cagHKRDVwKX+yXUZyO4IHoUc6lxi+nppTI
	 GSZAgEaHtPCf/jNQbEGZ4713nUphrDJN/yUPUHYAJUQQN7uBkZmrwVPq/+NpYMh1itB/7
	 PZkZHfePr3FM4ueVL2vk9bv63eMwNt++hdx9QTibGTkLfNNcHUqkU+wUZ5Ete3v5ohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
	b=zHK0lKmDvURMMc8IW3F/eH6/44CNHMpLjFXysIhpbHARHtwgYPYYnZMp13bZ8wydtw+0
	 ba3hsqvA3ZHRR1UDo0OdV7mAgZQg3IEa2jZe67rw69jc7vsm0YOj/vG8xwBg3By2xlorA
	 m43bHlQ62MjlZY7nkPqznI2DiNg1fVoRn4q/8erCuymoAicZxvGTqEulaCWdivViH8zUq
	 3E2VmTx72wzma6azb6Qo66XFACPxesonnXRmEcMV8fpdvlniScz8hKbtpcRogmOplXFfk
	 9ZKsDLZtmsex9ARx2EJ9a8Et6nx430P1I3Ex7Gj58/cGXtMp76zVl1MYjmIMSI54n0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yGO/bsaJ";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649FB606A334
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGO/bsaJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec11376809so372239f8f.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511854; x=1798116654; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=yGO/bsaJHe4SLzJ3mSNR5U/ao23OoEVE9NcarRzzs6OhjXBnuXUVHT970RKOuKtkAz
         Wroyet5ngsHukC5iUS6ggg9rUytakFBizer6alOBF63B1B4IpvPS2uKecH4qA8s9E/AZ
         LCEFlkPCebDPRsOCEosvsVSE15VwczP4o0N2uArWMi/LnfNYrpjgHsKRfoZ/GPhdUUO/
         d5IlZ610Jz9qq2uUDmQYQfL9ZvTXHFIpQbcsfvcYrH3z7ET4DqQ5vGwo6N3zlakJRmaj
         OGyNKQPwJOsigWTaxhKUP1KoiCzmLu8/8jwadpyO2CqTnOl2gfVcWkW7p4vnIgQVh74T
         m3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511854; x=1798116654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=OBwaC2/1w3Yzb295Uu3BoKxa5pQYYJ33hn8tK4a6LEdZbn38bSRuAfwpPnEWF+H2uE
         otAORUg1G5+SepOni1QhUXlJmoZ7zUOMM81lLCF0zXj8lNMMc6hZbIa9qNCwGgsitt/f
         nL5T16cik82Z0emsa2jKPLRr9eXLt43TGUgFHuUvl+F6cuQxFvyfl7paXdYQrwl8VC3O
         FoaOw6yntjtf0iLeV8YKS+1aPLasodFD6YGZwy3QsE+atTKybX+YgRwFQSbATkUbgSwo
         mvYPPX5bzlc/Gp5D2T6MBAaeATV/jKRSa9te3D1KrMJkJYok8G07+pdharfUoHSPLSzQ
         TwbA==
X-Forwarded-Encrypted: i=1; AL+hErEwXVFKKJuBMtOztfrch2Oa4ig8nfpFKA/PsHFxJ2qsdpdxN239OUf1/acPRv0EnpmOFu8=@lists.linux.dev
X-Gm-Message-State: AB4q+uE0dZ0cHdRQ76PrA4ox0EyH7O6eSSvRJC2HVrBeLFNnH8kak81E
	npTp4ihf1FjRlWIdtxrz5P/ZLdUMsUlEd3cxb+DTZ/4Ox9fh0kFp3Dp7
X-Gm-Gg: AZFdTZfz7DKZOXT0tRXlfWY6YIqFckN1OJ5iGiTVNGXfeKNiGljQpjukK8m2ww1Ynmy
	aN757fHHFYBnTGc8zxa70f4jayjOP4jlwY5grHW7V13m9rGL3/StcZEHJte0v5qbI466dS//vDY
	NPzc3YbO9Pbe7r9gcOG15GjczPu2rsNXqhpGgeJ1sRVDVe7dEZioT5kW9EslaNIrOfa3O8HC6GC
	ReauRkDcb/bRHpLUMl+ga/5syoNo8MP3r7CeAWNzGxG5224uI2e+HpvGoHBPsMPY77gNfz7uyV9
	/ork71V0kbWIlN08B1TkGB3mzxpysm0uUvIUXWhJBJzT3ldz+KmuvOCIbUwaeDG26xAiFFUbFtt
	kIedy7AmFl3Y2tF1nilrJnXyXLXnLyknhB0bFVWjE6ecnBzAb6Kf59AxV+OvJvtRrTW/I8rE3YV
	2Z5c5O/Fg14b24KJvaH+j1ryOOHYBBqq+5Qxia6X09Rzq0nuEjJTxr4el59/CCkpmT/SUZy82d4
	a8Ftf5AUMRlDotKvp3n4kOcxhuO/SVpB818Y96btUBCx5Ke72JFC50ZVnimiiljBqScakIn+nT9
	Htp0J4HkOg49Nk8bbHo7jJIqeXChE7eehq2DAinviDTx/QwIOevC+DQbpFsCAb9nh+tp00pZObx
	6IHcnw04iVjhovka5jO8u544J98QhGHAzHA76qBykIuRuofDoikE6Tkfk4TkobGjVJX80jwHey6
	uyc2wo0Ry5BGa6
X-Received: by 2002:a05:6000:220f:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ec1f76f553mr4002240f8f.50.1797511853726;
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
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
Subject: [PATCH v7 01/19] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Thu, 17 Dec 2026 13:49:57 +0100
Message-ID: <41209b032eb52fed57718c4817e96baafaf709af.1797508448.git.stefano.r@variscite.com>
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
index ec0ef6d1f772..5ffda38d7dee 100644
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

