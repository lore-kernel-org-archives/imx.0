Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912783;
	b=lWG/o7eqdz28XRVskBoXnXeJJ4IzibDf922/F1n5qUE6BSbFY+qxievF5D2sRngV9txs
	 qD7ERXBvTJN5fBqLY9HNahCdK9YIFbX4RaGLJBVlezOLA2qcjSLUyKf0z8qkM7x2AnrDe
	 kW9VLRq2rW8VgwKaZpnh37fnfbYkLhSJfVl8Etpek2Osr/KvIyziwttyFQ+S8G/GVWZOe
	 v2NiDkIiVjpW9uX/c6Clu6T8xot2V+bsU5dZj+kZd7ATXWdTnySTOpUV7O02u5YK5UM9n
	 Ow6luwnYQt6RDRe/t1gFdv28OjboFJbxryJUXjokBsz43IT23A8o/8X/zXtLBcgvUVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912783;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=0kM6kMT0O0qa7RteENv1sJhTuNX+074YwdO90txgTYQ=;
	b=Ag6BuwypLWvLMFA+QbisANrwO+QrilNSLJ2sslnvmqDf22h1+AnKH2vq/WW+HbYtutT6
	 Uhkk2WD2sCP3KjzvXXNLVzpCvIeT5VO8GL9z+O+XyexpeZSao7iRbSkFr0JY9lQSFFxqU
	 549uNObgXXHa8PZRmuOt6oyZvZLiwgg0Emp+9sLqyreAZkMDSV4TrgUTkx7hh4d8x2/NG
	 /DM6TXVshQpuhoHdJTiRv1Dy7odEIgv2/igvKlzotGuALJrd26nH4a+7LrWZ5dmSNRDcl
	 HyxaMgHr1/2ST7UVCXQtKcfAowJEwpWIrvFoYH4IjvFlzhsBNs/ud0xmMFiQmpxiDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=lxWoFGCf;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E161606A68A
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E161606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=lxWoFGCf
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912781;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0kM6kMT0O0qa7RteENv1sJhTuNX+074YwdO90txgTYQ=;
	b=lxWoFGCfkXiHeG3CBnBq5rDxLHmaTjUKq9BNAOzyjahIP//gn1rnPiTJeXRFonbP2F2sZx
	zdoBIytanfA/JtjUGLn/1AVRjktmVGm5HVOztZzKK1PUFnCVVWvJ/s0Jx7mwwjt+vC44Lb
	wawaOGQsKmJXwRuLNsZADexaKQxhv1/O2Q60xGq7N4RK9EXaY3zrqc2dieHZ+++hRuqrpd
	lmOvJyOqhM3IOcy7Vt9SkEYj0skFrspR4LzwtG6NAIoqKmY3mnKj0zZHQxHocJZuRwtUZM
	11YKOqn8HHHurgNXNSI68AMDS0JRYn6AHnQtneD6VXB98nOKxp6lQG6GJ+0qFA==
Date: Thu, 10 Dec 2026 15:26:01 +0100
Subject: [PATCH v2 5/5] arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-5-75a389055afc@kontron.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1387;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=d81nR9gZz7Y/1mqNUouCrxNDSa5Bzc1nBxqD+Kys3to=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW9eOFc8kv37zkUiL2eWYppVycmK2KpNF56EfjVWrd
 u1yldzWUcrCIMbFICumyCLFb/Ha1izWR/5YdRTMHFYmkCEMXJwCMJHqEwz/k8z/Sc7SO7isfonK
 asc40fIT26/vL8ky/pgUe3TyeY5PWxgZertmSgl7GVWd/LzNqdbbYim74vkpRULeL8W38BsINfG
 wAgA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the OSM-S module to get
the full HS400 bus clock. Also select SYS_PLL1_400M as parent
explicitly, as the clock is not reparented on rate changes and would
otherwise depend on the parent selected by the bootloader.

On the OSM-S i.MX8MP this raises the O_DIRECT read throughput with
4M block size from 159 MB/s to 260 MB/s.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
index ea69c639b30b8..a6ffbb4186a62 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
@@ -392,6 +392,9 @@ &usb3_1 { /* OSM-S USB_B */
 };
 
 &usdhc1 { /* eMMC */
+	assigned-clocks = <&clk IMX8MP_CLK_USDHC1>;
+	assigned-clock-parents = <&clk IMX8MP_SYS_PLL1_400M>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1

