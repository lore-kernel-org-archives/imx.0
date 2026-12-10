Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912782;
	b=EpbOadAlttZB0s12+5YhMb1fE7VAIbCjYpquosajFFRn0+XmczxpbW4l/7zCIY/VPaGR
	 VlSNpZYjcNsJaf+vayf+/SHWwSMBbd9jFrQYD9Giwnk9nF7IzPXL9gZCgnF4YBRy52jQP
	 VMPbpC1Io+AEYlaBsIPoJL/HJJSsZVcrKeBV6F07oX5Q6XWvRk9jcMWRwADD03JZfT2I7
	 9bUWD0ev4lLE3udSzpJk0OY9RtGm5pvWxTND/S3npOZ945IjuvQUa5A1pCrMKN5n4LNW2
	 7IXusD4VHB8bp8L9d/ZH26UnroS3EsioeWImbOF4cVRT9hrV9wZEwuDcQkUqjtQS6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912782;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=TD74RxshCuliVAm3vO+DfzXtFl4btvrPMnwFyGJ973s=;
	b=eLG4ZK0b8dqnols6PEX0tXouzNPjSjJ1wZIUJ9croCZ85bBVLKkhV+338wkcBQByCW5m
	 qTrCYW2Ej70wqcxKo/As5EJxAzuKybhgZzL2zry4iHv3fZv27/p8MF/PXQWX2GoemWVH1
	 CYzMl4jsPyQy3l2hiD3iPW7Te9/fti80QED/nYgFuoPEwxA2qczLWUwjuN63sI7jgjjp/
	 V03RUECLl8kFXUsGG4cjQh3whaz7T+ENYO0XZzNnL04lUURdifDx6X3ZNoINZ1/7aqcIA
	 N3LoHIm5mhfWYJF1VQhPrtQrb6gO8rh2VjIyFb2IIJz2iTPtAKH6dwrctF6QTdWM/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=IK4sVpSk;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA5C606A33E
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA5C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=IK4sVpSk
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TD74RxshCuliVAm3vO+DfzXtFl4btvrPMnwFyGJ973s=;
	b=IK4sVpSkzlnRODTE2FygY5d8wVX07+ws1Ae4meUZFfiG+7hU1ViQZlaX8Xa9zA8wIJSbbQ
	y9l5jew2ApYz7FimCxvfuQSiPkLb8+CiD3IcyDm1egZ9pj/E7b1sop6mNYSDSZCp5DrYfu
	OgOu7pq8Hb0OUTGH501/4POu3nSoI2CrIxaSCJ3oNO8Sj10dhixIZ5CTRsIZoF+d25wOKp
	kkOs1CR+0e8w7Vqu5JoGE98HAhM6wbHqRTbBruSCnEUw5E35AxUdc4jb4vua/+3dgzatPx
	X5/g7HAmycfrpYwLZBbYgao2sOeKivGyAbP9NoQsKY1T1zVI5XYYOR5+ZDVtgw==
Date: Thu, 10 Dec 2026 15:26:00 +0100
Subject: [PATCH v2 4/5] arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-4-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2086;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=whWBWQzQht/O5KkKR1kCp2IhJYtZRXU87bCIek0l9Zw=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW9fBjd4hxwsqt3BbfP6od3XLdAaxr15FM58ndfm3z
 H0XELW4o5SFQYyLQVZMkUWK3+K1rVmsj/yx6iiYOaxMIEMYuDgFYCIzshgZ+p4m3nc9NE9t85Vp
 T/I+fvMT9N4iksR84dQ28YgL4RLVjowM/9lXrbrve7BPPf4L23ZD53vrzmjwFRiy9TBkrN9y7P0
 qPgA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the SL and OSM-S modules
to get the full HS400 bus clock. Also select SYS_PLL1_400M as parent
explicitly, as the clock is not reparented on rate changes and would
otherwise depend on the parent selected by the bootloader.

On the OSM-S i.MX8MM this raises the O_DIRECT read throughput from
160/171/174 MB/s to 233/271/283 MB/s (128k/512k/4M block size).

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 3 +++
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 06b6de220a803..112d7a237afab 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -427,6 +427,9 @@ &usbotg2 {
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-parents = <&clk IMX8MM_SYS_PLL1_400M>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;
diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index dbdf503980fe7..a279e803dc5aa 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -207,6 +207,9 @@ &uart3 { /* console */
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-parents = <&clk IMX8MM_SYS_PLL1_400M>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1

