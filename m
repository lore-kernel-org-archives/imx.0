Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584602;
	b=b29YavXVkdkc55d38hMZYujD1WFG/nvbIIV9ruF1SWSYL+sdiQf3yfZ/jJ+Anmz0qY0b
	 irY+/g9GjC9Ho9QeIME7NtIL3wdZx70HhanC1I5A9jKUUfa+N7k0whWY9MKTtbUhbCth+
	 urFfMwFr23FY6aWOxCC3cpCjq48/8W9rY7g6N0yBFlgcBVxSmzV3isrTt+MjeUt6l9FcV
	 Zv0DdV935sd9AcTC9nGah2p85pYZkytohBvDioX9/VcRcHwXt5VJN5nRflnzOsQIIw8Fa
	 Vg2jP/NFXZUv4DPYXV2Vj4Cb9NFjBiz7E+tP8afH6j3Cc+fAJogWpbQJKt4yn6RFGCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584602;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-CMAE-Envelope;
	bh=+F9lxoLgJ0silCHyUpzlPmgK0UMAgh08CrrIcUAOhjs=;
	b=ylzg0TjzC0TyikFRUo7A3ZtqaHVVjigx32yxLOapeo2XD5AEr57WJ428yPCIRKKRv9Bj
	 uthpeBRB9hnxbpkZBS3OE7buivba7mnomLoyzHQGQecntccWaSA5bQVjJ82ZkiQdDMj1t
	 YE13Mqf9y/06kg7CsMBfl5Nz1A3pLYqb9CDIHnSwiv+SWUZi/0CeoYun0Fjy/8zXD6dwf
	 pIMOreNI/2XH6Y6LSypH8F243PQsjggCQbYH2VQ7bs92q6z8+9OdUqoc3RbJf3vHaFAjr
	 Aix7dS86Oqqfq3cWPtmF8e5YEjrAKy6+6JnICQzYqyMEj8FSnkSNDae22yDy60PIzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.140
Received: from sxb1nlsmtp02-01.prod.sxb1.secureserver.net (sxb1nlsmtp02-01.prod.sxb1.secureserver.net [92.204.71.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABDD606A331
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 09:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABDD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eTqvxzov4whKoeTqvxmyZv; Fri, 18 Dec 2026 09:02:13 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=GvjXaU1C c=1 sm=1 tr=0 ts=6b24f695
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=VwQbUJbxAAAA:8 a=oCdh37cABqpMrDqAps8A:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id DF408CC633;
	Fri, 18 Dec 2026 10:02:12 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C4EA4176C3;
	Fri, 18 Dec 2026 10:02:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797584532; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=+F9lxoLgJ0silCHyUpzlPmgK0UMAgh08CrrIcUAOhjs=;
	b=GKkrR9PN2A334sPl3xCO/f6g51v5W18Dl9DEAWKEvGuLZgvgCTyTcj648vIIUg/ZDrPpSk
	TbaAFJVOFza8wVURbeJe0XguB2J78Zec0rlWy1/4coIzNWTXxVx5Iunp83MgPfHH2ePn77
	iXR7FGZFxaxY2XAOoBZZyK8fpdGnJCV6SdNEY9uz4TJbBbYSy9re/WsbUXQCDTiCiXcsEV
	ITn7+cZosPod8iu3+COYXGQbREFYrPd07RJZO5vOiXjAtxJok75HB65B0Y9tN2yz/kqL2u
	fTpLgoz9a9Z56bHVB4XU3hELojDtkqqbQERBMk+rGiclIbzOK6sx28Bbtsb/xQ==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH v2 0/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Fri, 18 Dec 2026 10:01:53 +0100
Message-ID: <20261218090155.931001-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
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
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfH1+JcEgiOv4tOQUI1RIEuJeVObPy3Ze+09acc0Ynsko7/eWIJE8f5Z0j7I7pFeGbSbXo01FkM4bQDitFU4YE4VG4WD/Xj04ceIKiDplIb7GovQ9yGx5
 s0ThSc3i5YkVKFYaxMc9Uvt2Is29AcULdSJkj2VeblM1z3DolO3krtgPdDWmTjRVEwEmiGu/bBqatoBx+NMlnZsRgtM3Kche+d6UXFrpBBKKem7WJcu18oA5
 P6kDlgR/eBBKFTy1DVT2pCnqxX+psBq8PmsFKZISSEgcjH1DF5jxblaowX/jklW4ECSlC1tIFUaAaq4IdJ8+jJ3yBSHfHH7QmI9h0GiZFdl0i9w/sR4IP9WV
 CKQAnm0sHtTz47U3QADM9h6Wm46LW8m46DOBJIH2mQ9PHSR8hJR9VUSdRhiv0wfao3/ry5SW/S9fllxKVjIfbYc8n2o8H876t03Se/pWejo5w2LvWnmyNJr1
 /wMePIp2hP3Td12zn2QNkEwJSDHG6y50XzJ6O7me+5uR09jIJp+pmY86IKBrm/G1uBH2/dLJyNw25PrqMn8XmeYll8eYjA80ixF4jw==

This series adds the Ronetix RNX-iMX93-SMARC, a SMARC system on module
with the NXP i.MX93 SoC, and the Ronetix RNX-SMARC-CARRIER board.

Patch 1 adds the compatible strings, patch 2 the device trees.

Tested on the board with next-20261216:
 - boot from eMMC (HS400 Enhanced Strobe)
 - SD card, including card detection
 - both Ethernet ports at 1 Gbit/s
 - USB host on both controllers
 - RTC, heartbeat LED, PMIC regulators and GPIO expander

U-Boot support for the board has been submitted separately and will
use this device tree.

Changes in v2:
- Use IRQ_TYPE_LEVEL_LOW for the PMIC interrupt (Frank Li)
- Drop the PHY reset from the EQOS MDIO bus. The line is shared by both
  PHYs, so resetting it from one MAC can disturb the other. U-Boot now
  resets both PHYs once in board_init().
- Add the bootph-* properties needed by U-Boot SPL, as requested in the
  U-Boot review, so U-Boot can use this device tree unchanged
- Add Acked-by from Conor Dooley to patch 1
- Link to v1: https://lore.kernel.org/all/20261217170004.835405-1-iliev@ronetix.at/

Ilko Iliev (2):
  dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
  arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   2 +
 .../dts/freescale/imx93-rnx-smarc-carrier.dts | 215 ++++++++++++
 .../boot/dts/freescale/imx93-rnx-smarc.dtsi   | 325 ++++++++++++++++++
 4 files changed, 548 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

