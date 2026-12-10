Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910534;
	b=eeBHYz6kdGWudZRqaZ9zpcTGeaX4r8khwcZlQnjozuxGdbn9d/Z+XkBhTxTPz9ULp2AF
	 zTxT+YbKw7rpZO3zNCCXX5w7bOxIjljhrH2t6Z4jZQttgc63iS4LnYbCofWGiaUlkp8Kw
	 TcM9kmFuGn4sABM9AQukOPLokfXkFbNIx3sE7mwcBAHGQeftaEEBZV9gWtpA/LNHwyl7D
	 r8dKUG6oAstfOGdp4zrksocLqBWEPtQQQx9OWVf2FWgsqFt70nHzZilrNc0quLjEnnwGS
	 hCiElXv5pmc6W0q+fWTLZsNwSMrqd0QKiq/4YzUoYCNaDlA+gPhwoOzcS/Eq90J3bDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910534;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=omaMVQINuh3MvWAqXJ7J3ZkMqcJbxC5Q7+rJcRw+II0=;
	b=LqDWSBx8IcFFvfKAIzsMn1IAe4aQ5s21RBoO4fJbRFOvZnfniS/j28v6DmE5mbx82yBO
	 HDd3cgRzXe6Fbwa3mVHeIp+3ZCQMz3WvXiFdg1jZ4TpwRIhgbg6In4jixH1h5VUrfuYz8
	 yIz5GpPODDygZ4nWVXbBhocL+yAuUJ5dKq8aVC5C8tFvrvwpv3kJJYf4cdI5hcGtU1bY2
	 FACizxxQLSiv6htVuMh4YTSgZy/3qHS6KAfzOX/xVnaZtkZSrMUAi44xXyIfTqqAyXFWh
	 UmgxmHUVHB4LZDK70qmH6UTmhufI3OAQWqkLlYwYlRCFRyrfOd2mRzasRIeKps5OjuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b="PyZMo/No";
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24EC606A33E
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24EC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=PyZMo/No
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910525;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=omaMVQINuh3MvWAqXJ7J3ZkMqcJbxC5Q7+rJcRw+II0=;
	b=PyZMo/No2wnOFp1inqm2OmRk+SoGwY+X6syQklAeIMp3+S0W500ZIyyWw36qSsp/Hz+GM6
	CyREcfNA30rV4Zs3jptAXFMU8DtulbV6o8ki8RHI9Jf1/6H5rQvLax+HD4qJrUG3AytXdg
	Et3KgVb1gQbvAYPIlgdVsk7HBnIm3d9lEo5kzYuSgmTHsJpBVUWPE7X8zAL8Xids6e/Ffv
	2kknUdhluldAVjx3V6hA3aUuAYw5tr49V3NVprJOE0VuPvSkXGCAjtc1tuLkBZxXMFr9sV
	rCofx33/K2UEDdDfXBpffSCZ/DnHlrvzPlq/gpqwriToTjUJSzd7rY/usQjYXg==
Date: Thu, 10 Dec 2026 14:48:00 +0100
Subject: [PATCH 5/5] arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-5-48b145dd6975@kontron.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1163;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=6U5IqOoS88hH86b7CND3/Lzxg0FLfnXJRzHsEdcO0vQ=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c6tCa++y3/8vT+1RJw5f6/osnclx8TFpx1dyiFXv
 khU7Y1MRykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwEReX2X472wne37iNTfH7gCH
 F1+O3RDNzFmV9eRj1YkVcbl/rn/d0c7wz5JJptr64gXWR1Wnt07TZzvRffFuuEz35QOhHswa3uw
 cLAA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the OSM-S module to get
the full HS400 bus clock.

On the OSM-S i.MX8MP this raises the O_DIRECT read throughput with
4M block size from 159 MB/s to 260 MB/s.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
index ea69c639b30b8..20aac81467557 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
@@ -392,6 +392,8 @@ &usb3_1 { /* OSM-S USB_B */
 };
 
 &usdhc1 { /* eMMC */
+	assigned-clocks = <&clk IMX8MP_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1

