Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526882;
	b=a/5iE7JwIDaNYRhkXXdw+UAZzi1Dk8lFK9Y4oJwUWn0kMr+b+8irnjkmBx0X8hsdibfY
	 XN5vorhm/Vkths88ND9h+WlW38qL7L74pnT/GIHNApZ9UTsfWZGYC/H3A74FDYKw5g2aA
	 TcPhr4iZTjcch3oekZMQf0AWUTKJh7Ll1/jMvWcX3MX2pstxRQzfg5w83IOQuOnDi8HRI
	 BvacWNmJJ67BZ7hquMmVnAPie5Me20dttibDeDidGXzUB4wD/bDORtdkLavUUeD47UyO8
	 bohkmlYnfcXK7lc1sP0019ERejG/HDkEMEgOYzP5KMZnlkNEXafz3Kg7sx5RDwrYcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526882;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-CMAE-Envelope;
	bh=Pe0RY39S0amTxFV+xjEPNc/qGJqV7nUeF7s6wr+9yXw=;
	b=YHNj9OT27lg/KyEb2TLTaRI1AvuOdltPk2wH2FqCPs29DaNsRfprHCxKDpP5nuaWRFdD
	 WCjoilLtQi3HrtfOZiFM3LT70VBMr/5qNzJmJXdsQ0ePjvMBeLRsUuBx0dmaDqc1aANI5
	 WOI2XPaYRbg+nvebb5H4h9GJduU0w889e49K3z9VUTVqs0y/m0cFqefOW+oU1csGtYfVZ
	 GQX3QlNQMmKJ5BsWKGpBFjOLMFCvfv7LOCznJGFH/eOkEf6ZBan3aV4glv0qmDNsO/7yC
	 cEAJx9s6MTpmdfdr/EOpADaUzj93qxUDZv/2DKG8RWXbJhZIK+prV+lo59grfZ+up7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.213
Received: from sxb1nlsmtp02-03.prod.sxb1.secureserver.net (sxb1nlsmtp02-03.prod.sxb1.secureserver.net [92.204.71.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB05606A33F
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB05606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eEpvx8v5OdFL1eEpvxJ3wj; Thu, 17 Dec 2026 17:00:12 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=FsKQbGrq c=1 sm=1 tr=0 ts=6b24151c
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=oCdh37cABqpMrDqAps8A:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 24475D0536;
	Thu, 17 Dec 2026 18:00:11 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22D81C2F91;
	Thu, 17 Dec 2026 18:00:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797526810; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Pe0RY39S0amTxFV+xjEPNc/qGJqV7nUeF7s6wr+9yXw=;
	b=HywVK3FloVIXBFV8JX9l1RjsQVthSTBjTBHSVRGVklssyR3UrjPnB3pndWosNT667A70Cj
	dDzdsBu5bOJQVg5exeGrr8uKJNRzTgGuX6MPD+VI6TKxNCa6P8dX6inAYYEoue+l4x8tWW
	MJnYUiwhqvq3LU7ZCN200JPmD/5+Yyjq+uHaCI3OorrUspYv/zIHs+2+thwghJyE7ttnBS
	A0j/ojZiR3m8GKmPTSVbfsojrJ5u88Ft/7pAUR6RxKkHOjurQsAJvbutbN4kYfj8j3pbQ1
	sQY1QrxVAMVdGvzBpKVKui808ec07GyYubypGEBKDLdqGnv33UKV703IC2QwSg==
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
Subject: [PATCH 0/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Thu, 17 Dec 2026 18:00:02 +0100
Message-ID: <20261217170004.835405-1-iliev@ronetix.at>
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
X-CMAE-Envelope: MS4xfLO8kPv8wQz1fZruOdqP0AlJaiDhffynw/zbuv3G32kqdBZllELHg8DCWMguEODfVav2ehxEovLnRkRBbDy1owvNOjpfoa9hAfrYOyFzfoBzAKkCtMXn
 E2lxMVu7beBoR2lwCtwARQcWimfCs+vTMnGeZtCwNgukQvkg+n5Ddj86OhMuvd/SW9EEv2btC3HeApd1iC3a4ITNI7Slj6YU3KPDC4eE4sQ+UxBaVshBlvGG
 +yAgVi0R7ak13qUzPybzs17roNPUtPSSi+zQDeGDrEs7FK3PeT8U4mP9EqOM5fZwkUP8M2rEIFZLnXsD6z0h29uuWN9KUpPj4Y/uJIlDKqwOpwiIcajpX6KN
 yrOI5J0i48CstXEWAKF9GzSgNvukk5011O98JcdiRcnUqBdsF3RhZ9p513JYvg8IltQqXGty06A+iqVEYOysNmUdaaY3d7UtT4m2l/IGhcaCvsZLpEjxf0fV
 I9uR6VFFWjYpAfo9RLvEsrSjZBlBcfSaEZtVPwvGN7hZQla+AzmGHuTTmC1gEBAbU1d/ewH6/N1xyVSf36r7YHH6w5eWUuwDFSNRRA==

This series adds the Ronetix RNX-iMX93-SMARC, a SMARC system on module
with the NXP i.MX93 SoC, and the Ronetix RNX-SMARC-CARRIER board.

Patch 1 adds the compatible strings, patch 2 the device trees.

Tested on the board with next-20261216:
 - boot from eMMC (HS400 Enhanced Strobe)
 - SD card, including card detection
 - both Ethernet ports at 1 Gbit/s
 - USB host on both controllers
 - RTC, heartbeat LED, PMIC regulators and GPIO expander

U-Boot support for the board has been submitted separately.

Ilko Iliev (2):
  dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
  arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   2 +
 .../dts/freescale/imx93-rnx-smarc-carrier.dts | 202 +++++++++++
 .../boot/dts/freescale/imx93-rnx-smarc.dtsi   | 322 ++++++++++++++++++
 4 files changed, 532 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

