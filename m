Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302871;
	b=KavmqdqH6PV31XyTDrYyoFrgwLOd9z7i/dHwy9H6tOMaMq3mST7w7wmvA+G8svCobX6Y
	 gfcgl+5VFIeVdztVnEwuzQnF4K4+UxUns5OGG0f2w/3NYvu+qBfqribAcnbiGGhOXuNhX
	 zo00Y6vT6A70deMc7S17QTH6nszEzwGOZtYdfEakxGP0DvtUAWPqop5xNvc2hE7MNsjSB
	 Kz/ctTqTEzlO3V0fEO8jxhq7pmMjTe+qjXOVsB7f4ZpcFRD6IZCqF//nmynXMwtihQ5xB
	 r2L9TzVMRBnx9zi/F39vbMH8IlOyGJF1Nx2NqRItlVX+0euAmmxqy5GNbMHkPmf8LgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=E9Js93Qc5K2EGefpcFi0EgKMg8A2ZMYsR4YaNnejUwo=;
	b=E9Gv8krsb/2zB17a31UpGE2l9lmR9po9pTsufXgA+9IBOJU1rgfUjqvDmtnH4U8lYpKo
	 pcvQsN/vWiMAxtzeg1xS7NrAG0D6xPgZ/tRCW9JgJeAbosV1izPbmYNStyCE/IBhGr0hT
	 NO5wravhTd6Fp6WW1SAekPggyf2Qntbn6c++JYYj45L3wgONLgw0NICbhSkblfrjfLw+c
	 814lrlZotYWmMiv1qB1oSaF+hzNClX81HM10Rsb/tzgREafaNJ0heP2qPFPzYDf7mnJmH
	 H0NHkzUKhYuRO5KmHk6SnrJt9M1Nil089x69x4ciVPsG8VdX+UOAJsYDx3C6FgNcc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=S24dm2rl;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890C5606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 13:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=S24dm2rl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=E9Js93Qc5K2EGefpcFi0EgKMg8A2ZMYsR4YaNnejUwo=; b=S24dm2rlkhEoGkBq+1FyP4kF4A
	XIIyykcvO/BCWYEyitmjwoIediRtVe0N3JK4gq45k4/kjj9euYQIqDgDktVThjVYJWAucfg/xKZQ/
	MsCmZ9fgfEWCjM+TiGcPDAsHBf8yF/3OEGJfb95/6R/m2wUxS3nx78wWGDpUy2bI/VHbxX7soX31S
	EOI7lO/ZCzhqvaKFMz9e47dG92qIDkF6+jTt6Gy/aS5WabtfHOHX+HhUX8fg73Y4LZrJBc46XAtCj
	uGcAV9f+7dZzKiG7cI2ydxVtbTjOD/52nvlAP8r384U6H0xBx/xrfRNBY038f1W503ySIuV62heJs
	NWwNt4cg==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:51180 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <andrej.picej@norik.com>)
	id 1xZ6Qp-0000000BNgk-10vU;
	Thu, 03 Dec 2026 14:01:02 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Teresa Remmet <t.remmet@phytec.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Thu,  3 Dec 2026 14:00:49 +0100
Message-Id: <20261203130049.2041041-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
mmc_sdio_suspend() warns and the card stops responding (-110).

Add keep-power-in-suspend to usdhc1.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..e3e99485fae3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -304,6 +304,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1

