Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910534;
	b=quuY/kQlu4jCX7K01hz3yfrHTSj31dOlb4/pn8hAeqS5VchnA/maWB4HvKlsMGj8F5on
	 lNlM2WnMsmTZElfEV2T3uyfio+3jFavtSBjcQfgKKw3fGLEgD5OmWzPtuSsOYUfWCaymu
	 Hjhfz5kX+h5TcxkXrg1Pe0ggte1uGyg6SoZdFuabADp8/m8kiImcmbAsMzQFuZJBWUeB1
	 tegmQWDVTfIg1bxIAwtO/6yywmiYLjdDzBGqDaNTwMByoHD1+SQXy10DiN/mBB1usnmvw
	 x+AV4MzZNXH95lwJ3PENyyjkjZYLTsON4m1nb0Z/+G6+eNCgzoselUTWW7582Y1B1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910534;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=Gpp1Ptu7Ai5Af/alY9g3XT5N9eOyIdCxN5G4kPobj3Y=;
	b=KkxOGw5AAdjgP3PC/UXyPiGPc98dI0lrz7wPAjVGLdd8FWzKedVMn/SznddsMnqR5Hd5
	 BxkPbzLbN9BzMgTmiIm67XyxZxqMWAbygn/FINeq0kfxzTsrPrVJwN8t0MZ76MF+cnZlp
	 1n/+8PxT39uHFKtynsvaw0WrnyKYgK9Skqzr/sc9kGMcq8MYoVwDoF5Q216upwyCUom3/
	 qtW8PiL/+msktThGXQvFc83pJklqHb4fEOcCwHJ8rQGx8KIlMEBu7e6q3Mu/OkGuTZWno
	 gLfPM9/TuF1E6mPM2ssbryp5kKXYHZJCxEgDPABdnbgYrHNpcQsopkpqzfdeWXvPHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=s+YvKGrq;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFD4606A680
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFD4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=s+YvKGrq
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gpp1Ptu7Ai5Af/alY9g3XT5N9eOyIdCxN5G4kPobj3Y=;
	b=s+YvKGrq3WIORg8+30wj1nlm1KrcOjMW/qiMwZjghKBz/iRfN+ibIzzLoV1ou3Vm9jV0W9
	EU+1JtfALUVZcov6TTVadzMZkOnZjd63lYV8t2+b5IJ66EUjAQCBS7xmo6QR7Bz9eRRmID
	PIObohtwP2M5P41dnyryoWAqy/3ZP1woZNW4fNMOxorPtV0261+GG8CbO/lQJQpjr8Owut
	VpnYSxGdUyM7ZmyJewvrMyPvGZjLem2uXmF/fgLG/IAWdJxue1kmNa+4HREUJ82S/Vl5Gu
	JgxY25YC4ZJkzTOcfOzhKj3STxkEb2csdBbZ+3q6nPKgDs1EGNsVY1qtWdeVcg==
Date: Thu, 10 Dec 2026 14:47:59 +0100
Subject: [PATCH 4/5] arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in
 HS400 mode
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-4-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1804;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=UZlt5G5i+M1mVLaSaXiK3z3UitzMtzExTHTbziwgND0=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c7sE++KDqVb5U95nsN1duG1ud5HpqaH5e/R19ucp
 58pYrO1o5SFQYyLQVZMkUWK3+K1rVmsj/yx6iiYOaxMIEMYuDgFYCJHPzAyfO8TKVrcFnm07WbM
 OtZrK28YNOTpiW5Y9raMM9J1uWtbO8M/C3+JwDUG/s9k///yjfoWz6qxNWtfkuWZ66ufJp0KWr6
 DAwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the SL and OSM-S modules
to get the full HS400 bus clock.

On the OSM-S i.MX8MM this raises the O_DIRECT read throughput from
160/171/174 MB/s to 233/271/283 MB/s (128k/512k/4M block size).

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 2 ++
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 06b6de220a803..9306a86e2a28f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -427,6 +427,8 @@ &usbotg2 {
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;
diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index dbdf503980fe7..4c83c367ae443 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -207,6 +207,8 @@ &uart3 { /* console */
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1

