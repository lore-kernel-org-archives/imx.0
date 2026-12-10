Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912782;
	b=BwhpXGYJD5wBaNksoDDYv0DnbJCtBYFrMGR5JL/FtRzPAUiFGaDxUWjSWQ2Lx7202Z0e
	 c1pDEloFsl4fLjCLrEnTZ4Zq1oClKZ6ksyXz5SvVRjpPGJJhjU/d/sPJZ8ZGLkL13tVBa
	 Fg3tyd9KEJ1rCq5i7IxZDmqP/0jtECskthZ6Yaa9T0iBVzXk+yLba10ZrHqij7Zx/yroZ
	 gJfQUiO0nT1HD7bK+jqgHvystuaovGfGil4hG7snTSQaLDxKWGsAVATCuyEy4eMWH/2Az
	 dtbR3zCsuR5U7XBbbL+RuZ51JTzi7opzG4rt7YQrc6Ws4wFkFUp2avH8Obpl3ZC+AwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912782;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=Cp6m65safXhr8nkZWZODNSiMIaqNHpmCujAbW3n5dmLgYnZENgB/P8m+vlGrVdEuOHaK
	 lSHDu2pfsJDqkHzIp6ojZJv7z5kQ4whXgL1gmYi2zmwzeltK8yv5BwnbzQoixtFFo+hwE
	 tcraNpP0MNkXjY4mU7TkX242Rk6b/Fvww/A6kkrLsuwqckmDCGV8YX3GjZD5RPJqzqsMt
	 940LKZhBfVxmr22uJQCJUjaGcexEPZOnB6TN434h86WHi6G8xa/kxEI/td+uzpHXeSDJZ
	 f8fUFaQjKG1i4zm4O5dEyjG7c30gsT9ZvDOn5WBcY5BHS60xfzwRj6n3zGOpm3G6D7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=3+Qo4IC9;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F40E606A32D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F40E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=3+Qo4IC9
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=3+Qo4IC9D/m9wag1MUNQbvODRYH5ifELZM437AmsyzxBiQJkCL1CnULtImldPRDjs60Up8
	mMGvL9t5mY0S7xEv/1g5OQnpCnyFJDvs7nqUz8uNQkprjBEzARLCFszWNPMUWFegYCJuiL
	Aj4wHid0wyPASWNRwbvAI73ZRT3PUZxS6vRJtcLqp0qxrTrdroHfGiKiicj1L8ixsFG10x
	TV0yFE6Uvx7fleHDhEgWbU9lqdDU9Rn/v/XTXvq3/o2br/FPBQQHOp/YQP8aoaYRe0c2kw
	jVhlJUsKcZKqdy7gYDaCXWVzRedJVRl7o8zTpQkJWrBSFcwAPHPh/jtmNtpv7A==
Date: Thu, 10 Dec 2026 15:25:58 +0100
Subject: [PATCH v2 2/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
 frequency on OSM-S module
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-2-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=1177;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=n0dzo1UyF1KsHOUDjWBXWjBSOqI/y2r+1pVFajCSFFI=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW2fwn0WLAnzm+Nd/uBkQXRb9/JfZ7OpFKcw9ejqb2
 9iTV7p2lLIwiHExyIopskjxW7y2NYv1kT9WHQUzh5UJZAgDF6cATIQpluGf2lvW6ie1xnlvLzA0
 ROt6/HzbZHhMbF2Cw0HpR5PjV33wYvgrZ+kawX5iu0tS7o0rjIFsl3j873Zqqr9MmHn/tvuUuDA
 +AA==
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The MX25R1635F datasheet specifies f_RSCLK (clock frequency for plain
READ instructions) at 33 MHz max. The 80 MHz figure only applies to
FAST_READ and other high-performance-mode instructions, not to the plain
READ opcode.

Lower spi-max-frequency to 33 MHz, matching the flash's f_RSCLK
specification, to avoid data corruption during plain reads/writes.

Fixes: de9618e84f76 ("arm64: dts: Add support for Kontron SL/BL i.MX8MM OSM-S")
Cc: stable@vger.kernel.org
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 4fb13d8ecfd45..06b6de220a803 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -138,7 +138,7 @@ &ecspi1 {
 
 	flash@0 {
 		compatible = "mxicy,mx25r1635f", "jedec,spi-nor";
-		spi-max-frequency = <80000000>;
+		spi-max-frequency = <33000000>;
 		reg = <0>;
 
 		partitions {

-- 
2.56.1

