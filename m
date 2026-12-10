Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912782;
	b=ThymjplAcHhQ57VfkhiH2TvIxj5e6WJLbud9ihiddiOghQBGAleHel5ffTY1iLNk0cPC
	 GklKdYQqsH4/zB8XN9LsbIq2eKbOB9mCUVE/UxDLqC6l3/4Hch3cAD9V2XXFIfLw7JFOT
	 e/tX47x4cBx1B6SZEhfWw9IknSr5XtfggdevizuYFCDouIfpRCmeUUVQvb92UshhUFyLv
	 qEAKy9566TaZNLGjj2OhU9NL1PLTaNRSBppZvsZlhRsEXwImEDCaDBxm9MLmqfIYJJFPT
	 31y0FUR1/cnBDxph3/E022bPLxi+NMQlvJR3Kdf/qSpwWCp4cE+HDHVKUSlHiSrRsEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912782;
	h=DMARC-Filter:From:DKIM-Signature:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=LoY8Rl45vH0K2BPFNAgW1Z0UjFZpoNY0N6olq0QV4M8=;
	b=F7QqVJzmAkcxNZhstGlD3ifWH0Y93MaMIdu3n3w26XIwXcuOKfZ21rg3M0grrezR5t6v
	 QRsEatjm+1IdsMct+0Do7taHLCShFbWqJPJWXnI1DhBV3lwsGhuEKghl3U1lks//O7VmW
	 p6qXo6Y3qqwZ/OVUZDfdERJ+MDNERaL9oc2BiWMOH23ALwvbSc0N6BgxGsh+LAOlU5UqT
	 kaKfAehvPPg5pPX2djuojXTEa94OuRKoPhwgxVbdkIhDqcTHQJ7Wu8Js0n/hPuj5GUuYz
	 Ktt0N5ROxKaCDC5zfLlnUZpNqAc3gbRI0QcMnz+wM1/bA1Ddp82El3nstUSF9+iEk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=yAykhJ7z;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B15606A327
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=yAykhJ7z
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LoY8Rl45vH0K2BPFNAgW1Z0UjFZpoNY0N6olq0QV4M8=;
	b=yAykhJ7ziEY6SUORbDPIgg8/hD/VFG68wtllRyZNx9zT3/HfBjGnsm5CUo2OhQdX0wI7VT
	YuXOCQJTvtKLWi4tID3LkfwLV++mMbb1V48s6nJHfNO5MI5QBoT4UNzuSyTlTACkYNlw/f
	1UDxeMIJTGkFMcNO+PRbdUUWMlLiXvq6afwDZ2oE/6UdGENOotGKjOXOrxLj++VgB1+X/F
	nLbIiq1WmCqRxS73U1E4uSJwLOmJW6qZHeWetdr0kO394m28JrnfpWRzFlEXWoZXtP8bOI
	zitRINnth7P+ABgTGffTZ3sFHbiOeeOPLobV76oxkp7wlAwXDf1mwLbtCq0dGA==
Subject: [PATCH v2 0/5] arm64: dts: imx8mm/imx8mp-kontron: Fixes and
 improvements
Date: Thu, 10 Dec 2026 15:25:56 +0100
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OTQ6CMBCFr0Jm7Zi24UddeQ/DAtoRRmNL2kI0h
 Lvb4gVcfu+9fDMrBPJMAS7FCp4WDuxsAnUoQI+dHQjZJAYlVC2VFDhPIXrqXmwHzCFKhSbind+
 pwd6oRpLWqhIEyTF5Ss3uv7U/DnP/IB2zNC9GDtH5z/7AIvPu31uLRIHlqZdlZUx9bqrr09non
 T1q94J227YvqFeAbd4AAAA=
X-Change-ID: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, stable@vger.kernel.org, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1546;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=Ti/WAaBcQ7HyFsH2J1zmxEmzDsXfLK/xMcJ4+x2TH6M=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW0Nt58PpaVeSdm233DzjfeJfc9HqPzVib9T382fla
 r3ma9jXUcrCIMbFICumyCLFb/Ha1izWR/5YdRTMHFYmkCEMXJwCMJGNsYwMx3hE964/Odn192Z1
 S5n3f7S83jfN2fm420hP/ch2xu8nJjP8z13cMGWfxK25iyxqysLt15oEn2fN7X32v1BpXvBa759
 ifAA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

This series fixes the SPI NOR flash clock frequency on the Kontron
i.MX8MM SL and OSM-S modules, adds missing GPIO line names for the LTE
extension board and runs the eMMC at the full 200 MHz in HS400 mode on
the i.MX8MM and i.MX8MP modules.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
Changes in v2:
- Patch 3: Add pinmux for LTE_BOOT and LTE_DTR (Sashiko)
- Patch 4/5: Set USDHC1 clock parent to SYS_PLL1_400M explicitly (Sashiko)
- Link to v1: https://patch.msgid.link/20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com

---
Eberhard Stoll (1):
      arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO descriptions

Frieder Schrempf (3):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on OSM-S module
      arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in HS400 mode
      arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in HS400 mode

Oualid Derouiche (1):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on SL module

 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 6 ++++--
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi  | 5 ++++-
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi     | 5 ++++-
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi  | 3 +++
 4 files changed, 15 insertions(+), 4 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>

