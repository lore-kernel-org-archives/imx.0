Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910532;
	b=00SEyIj/kTs5A4CM0FcMuyWbi8g47iowB49cNMjnqJTti2E7kTkbIyN0eDjrazVT+5Af
	 sYgJ66DyQmICsiXd2THuWNhaVqXK+AZRJzaeFkeA3+4+mos65xurafJSZtBiNgRdtTcvi
	 GvBrkH77sGVGw4IrJ3xMDtHc8jIDFQVnuuwpbe1gjSiL7y86XTBGtK8so5vjiiCaXl/aQ
	 MXQEcUmn7DoP91nvwD7NFWN4M3hp6+i27LLO/mdg6GvMx2Q7JU7VRsr6xqLI2fSGvITca
	 3gvfEiqvgrEULiHMJn+uOTm1rnXuVMNM6vpg5gZJQxi/zyTkgxHu2wxbXJLntUVBNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910532;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=q29YD0chRs1jICh+fsrISKm81Szl3ERxEWOc9RsfMf0=;
	b=PzMk65HHhhzMaCl3EexsWTAvf15Ohha2yRw38JNxXADp6woqI6sSxoz0SsvPzDsrWXFD
	 6Wm8/kv4o/TavsmrDOz3428Rg+8mB8yO8xuVyU1WMAluB8HW7ZtPUYz+lDYViyGWwHsou
	 ubqs/iYBWCr4jdAdfn/aMVKkgQZJqqwGLQ9r8oRIeG4A56Fo5K+E1fCHftynkkKtoqI4W
	 jWOZdHecQNkLHDOQ9i4PzCn24wvjn85BOfgLT3iinm/QMYa4KV9dr32ZWhVNc7MhlwOVC
	 6gEeC1MYnv0HMo7r0hr1wLiT6OHRhbkH1HOVBLsYB/H8fo0goQE+yy6ywdJaCy+RcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=BR3Q2q3P;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DEC606A327
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=BR3Q2q3P
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q29YD0chRs1jICh+fsrISKm81Szl3ERxEWOc9RsfMf0=;
	b=BR3Q2q3Pewsa6E+sAhISE0MnNHl2eFhjK6S5n3l8MXNC9FEKX67/+2Fyq4TeRn9ka7zA3N
	DYaebbCnUa3cpXkm3aGWrE1eM8EsGju+1/NPBdosjfOfm2dHeuJFPWboQu7Tk+wVyoZ7Qr
	IegOF2tLPf83GZYgP2paIQeZDWIrrrFdvMeEiaBnCEii5DmAkvDCEsh5DU2KTyGHMaNfY3
	SE5hWLoUUTSvbLRToAsycgSvNfcfdSw0E2wZfQzL8lchbYIYcQ5Qx8rMX968c5xXmj1DZu
	zLb3PNdhHdoqhkNH5b99OBNYwAOgMVpano+OHQvwTOWyUUKLgE1ip5E534sXbw==
Date: Thu, 10 Dec 2026 14:47:56 +0100
Subject: [PATCH 1/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
 frequency on SL module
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-1-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=shbX6/11LSpHJbKcQ1FARUmYU0PlXASLvlsQxD86IdQ=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c7rJ4683HH63axJsxK9L5t4clY2OrCVb9H61vJIP
 i9xGmN8RykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwESqVzIyXGvMqHKTli69EN0g
 bZX2MzWAf8Ex3vRz19c/WXR4KeO9ewz/7KTdnEX+x5tv+L7IgOHU+/UeHFqv5i5szRR+rDS7bE8
 rFwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Oualid Derouiche <oualid.derouiche@kontron.de>

The MX25R1635F datasheet specifies f_RSCLK (clock frequency for plain
READ instructions) at 33 MHz max. The 80 MHz figure only applies to
FAST_READ and other high-performance-mode instructions, not to the plain
READ opcode.

Lower spi-max-frequency to 33 MHz, matching the flash's f_RSCLK
specification, to avoid data corruption during plain reads/writes.

Fixes: 8668d8b2e67f ("arm64: dts: Add the Kontron i.MX8M Mini SoMs and baseboards")
Cc: stable@vger.kernel.org
Signed-off-by: Oualid Derouiche <oualid.derouiche@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index 2076148e08627..dbdf503980fe7 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -64,7 +64,7 @@ &ecspi1 {
 
 	flash@0 {
 		compatible = "mxicy,mx25r1635f", "jedec,spi-nor";
-		spi-max-frequency = <80000000>;
+		spi-max-frequency = <33000000>;
 		reg = <0>;
 
 		partitions {

-- 
2.56.1

