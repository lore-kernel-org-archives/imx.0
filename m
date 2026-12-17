Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511860;
	b=XgpXYZajahDa9ccx4Oq/zMy51pk2iqgf+K3JSHS9bX/VqHyHZoKoJylc/+ou3aT9qHu+
	 l7Uy3fSZJYNdjJG7QLGqx53wpVlAXbSGnZGVNpDWX5FGPr9WPKsF4/+SCq0ZQHHRCZIAv
	 71YjeudBHjw5t7fi13yTtoxXAVQa2v5SrZlh8gC5WyQyqUlIgna3OvqCapDua711Qk9NL
	 q1G6NZRXyp2SGndFzVLFHC3Y8FnpBoKBIGMnDSAPiRTJvtV/9yzFLPnuw3fwcCLXsO9aN
	 FH2QPLwvsbY6S/zAaS3ntNQVkGONaJN2ZasWDdd14BaNJ6gNt1hWVgBPjqkWijl6xpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
	b=ChK3EtXcCL6umSiWfhOCtTgNInXY/wEplZ1kimP8JsIRqmi/nbc71YjMjphBVn8PNaoL
	 uSQWS2Z3mQ9dbSOZj5Q6MS13naHvGiYywuKWPTHZfhizpNJtHSpxxJifcBsflvr7JlcbG
	 P8i3CyIkWNs/SLSw8njZQkqC+ZvBTwO3mwXbhDEEM4ANKfMC4BATzvvkyEBPiviUbgUlI
	 4Tq6NK9HrOsTia72lyPnonrPqqRCG8gBeveEeAXxQ1U+jQp3ifCpLiJz0g64KqWIAamC8
	 nitgt8J0wcpSOkp3a/DTNQrY2VWRHBtN6f0XzBl0QS4BxXI7fT4fX9JbeUFBGPB3XjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ap3JOJ/E";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8E5606A33F
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8E5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap3JOJ/E
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so735176f8f.0
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511859; x=1798116659; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=ap3JOJ/Ew/sD5CNv4elHTpfb/kJYUin7JhYQGAhnuUPpPFNPIFJrKLWlJVTCo77McA
         Uz2M6XQH3crQ0yndUEni0LHDmxr+zCRsaKc9fPGoyWnByhmSJrw5vWLmRdvCcVvNaRFt
         Q9yZvZR7waf89D4ocrI/IeDPorLpEzI7qRmi/gAxIjyYAc1FWCzMCf7zVjIEhF8uwo4w
         jVel/vkbvrwT4usQ1ald3tPPpduOt5jH7ZOKAvqrfnm8udjFP5fzj+hdowzlIiiFDSzd
         BJIBUiDLW6XONDnHlsu2CsTUyBRg7agcTTt4b9rMfUHC4J20X6SNgmenEWK4Po6p7zPa
         uCPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511859; x=1798116659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=NL6S9CZu1TKBiVVLNiMlnZUm3QVbqVoD/HhskHO7q1TSY87PXrqiPIdHUrVEt91QXC
         pF/etVWYKmeSSNetxZZEIvhcg8Ptdt+E6sTWHSPZi6AhHXZ6wS1b1D3UTJVk27c/afkD
         Ue3t6Msqn9zumsvZzkTmFJ68T2yg0xi7HBmDUvbVbuX4c/PCuhb1T3YFtrpP4JMdcdxd
         PXUAbm4O2bzkZ/OqxZDE7PMlbA85nOMcQzZkbQ/5xvjwZuA77RllY+MEhbcR/wO3yPpX
         wQDXd+x8wwPUk/KpYGeULYqTHl8YNFHJQLxvKmr69TrTbvZ3caRifihwXOR/Du5petFP
         crsA==
X-Forwarded-Encrypted: i=1; AL+hErGgaz7r7d9SKaQ3eySNb+0EYWqX/Wzckz8A9EvQyjzlouUEYPTZGWCKNRpy/AEpYOXS7XM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGKSsXNXAVaf3tAk762IBbsHzt7f6hdskF78pU4mj1G9WdsIZU3
	0UZ6WLYZpwoi0+CR9kSOf0lIgnWSiUvprk7QzckEGq5Dix7iDQbM3ktY
X-Gm-Gg: AZFdTZeFyggRSWeFaOO3h3iFs65jz4A1xYNXh4w2ohnCwKVtJ59EIBG0FOXA4Z8yATl
	JLdm37b222glNlZrofMhC6b0NnaJCcxlGMbY+vekjrKCKtjQ58mU7WyNFwW/2LuoR6CJvcjX1w8
	8jl6XO4P6k2cKCV7uC6ob6ERX27nCs96pOa9eiBMZovlNNEh6IfpcoNJQLsuKWwnBQsoU33laRf
	9SUEyMibp/abTZM7wCdCEcXi+oBeQyNL8e1bNbbtKi3Y6PKsf/kQkyhUltTzetXrvwgf5Q/Pg7Y
	Uq6IH7dzro8sfpiWxk2PJ2vOdGY4GSIYntlvhIfYLYI1j8pcG6Odhfm1XMtmMMGjtbJpdPCLCR9
	YVMBFuUrqXYxuOTvWAQcGjtNMXAqD2FjwnTMdBh7QeCbs3xgnY8IBMV51ggG4r/IIlefZZwolAA
	11P4qDQh+7Wz8MyLqBphQ81xeDdp33LEAozS4ens7z19ybe6wFO+FxCmtbZ7H6aqZEYWLcyBoY8
	lq185O8BmGajCrNLrd4BuRHQKT1jkPR2P1KfMX2HvPPisluI+DbmU77EWQWlfBhYiFGvHwy/XmC
	uBgsztLLll/wNE0t8noeUtmy2OfS6DA3MbWH6H/fTeswDwFrJ19PWS11e7LP++bNANMswL7QIcY
	xj3QpQV2h/HsnHPFLYYkJ2BdJSjlLPiZM+H3+Be1spLsUO5t5/jzUKYXqV+F8bH/3CHB0l+JDFl
	xhhJyIPudDRi0=
X-Received: by 2002:a5d:5e8f:0:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4eb84e00294mr6915678f8f.21.1797511858738;
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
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
Subject: [PATCH v7 04/19] ARM: dts: imx6ull: Fix SNVS pin muxing on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:00 +0100
Message-ID: <36c75e3a2f7755b8a16fc434dce798695bde0c75.1797508448.git.stefano.r@variscite.com>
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

The TAMPER pad offsets on i.MX6ULL are relative to the SNVS IOMUX
controller. Using them under the main IOMUX controller writes to
unrelated registers and leaves the TAMPER pads unconfigured.

Move the Broadcom Wi-Fi and Bluetooth control pins and the ENET1
PHY reset pin to the SNVS controller.

Fixes: 235c070343eb ("ARM: dts: imx6ul-var-som: add proper Wifi and Bluetooth support")
Fixes: 38296261b071 ("ARM: dts: imx6ul-var-som: add support for EC configuration option (ENET1)")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the SNVS pin muxing fix out of the i.MX6ULL module changes.

v4->v5:
 - Use iomuxc_snvs for the i.MX6ULL TAMPER pads.

 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..7049ac0283bd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -14,7 +14,7 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
-- 
2.47.3

