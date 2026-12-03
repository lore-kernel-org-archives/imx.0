Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320305;
	b=w9EPknwklTZSQZ9m/WKO3/yT6dbjdCf0QYrLikjNwcnveHVr9sL+BHVtKndPv0uj6RrM
	 M5ueSDbb9UEHIkiHgIA44lYhytC8LX7WG+nOiViWP7l1iCugZZIg+RoNx6vjHgC21GMRD
	 weFysTaX9WrYV6FvRIibGHuhZCE1fZA1tWoopwiNq4G/5Wt1pU8sUcyp6+LoqUrifULiT
	 Px2xVoRDM0Pj1b92icqKtrK6g8Je1s3l5rF82in1WJglOBYGdvHK+FI5DII2KY6Xj8diS
	 8KyJ2IsY4Iq4MuC6FpYyL8oNX5tFx4nA5QDgn3XV4xuv3LMfDP4VlKAK/oNwfB71c2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320305;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=L18vqGSFoutBH9Bv9bcwUkf0Frld/FaQVQx8wf+7yBc=;
	b=cgkoR3CwzOZq0ptEoyjbmkIW+EhzFAqjAYgEouM+Qy5BvGLJ2+DpGEyMGB8e2mJpGHLK
	 cjU0vyBslOivLOnhSoltxAGZBZqWUk6k8Av1TQLIdW1lBopDNZDLsrFIlcg2zi797dtRL
	 z/NR51l9I/jpANHWeDRk/QYzNzsVMMU0Sfy/cLEUvilcSTqu5WUWyrrOF44meoJuOvB1+
	 KoM9vdnquQNJaNVv2pgqEFDaFwDvoYiXQFev45RpazqHuoGZD6GtXgr8Cbc62fKHOXwP4
	 tb9C9jaNn9lCuA6B3kW5e/5uZ7lKb60eQ1s1yMZgFm7cDTsDGaGAKuuLdf9USl5cegQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytec.de;
	spf=pass smtp.mailfrom=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=ThhR2K93;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.105
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021105.outbound.protection.outlook.com [52.101.65.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DB9606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 17:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DB9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=phytec.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytec.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=ThhR2K93
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JkLPWMZMjtSyHINUO8HGH9/d6Eml60hvIfn/gVX9VUjtSX/WbW3YHG6oW97NOOMYdjU0MmfFvgG+FjuCgm+KiPxJo27cLLO4O1kpZ1pSHsONzP+cjFEGKTmlWdy4KzAclQKV/TmIHY4eIvnXW2NSK6FMbPhXfdgqts/ffLQdVUb10cLbBr/fP3wmNHz/4U48wUFB69JGcqE20nyYFyWiYWEfk4ffzsZfPom9b/3OvUZM0b5bDxUr75sVNnUq3nNL5twxPJVlN/o++pVf4Hq+rOnekpVcqjfvDmH6jzHn8+/efxqFMta++tbQd5Gmdlg2ae/xn9QRwA/jQKmLvFW6vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L18vqGSFoutBH9Bv9bcwUkf0Frld/FaQVQx8wf+7yBc=;
 b=T0dzmnMQ2PcIaNfutaCf/S39UBckcYtCQy3kzn2OFNqGxDDFh6T0ItETm+1R0YrmTJd6sMX9hBru3VqEiVYgZ9NtiXaB57tN1ijwE7jmJ4iFwJ/EyC9BJo33lhBzo8GfGou3B/3URJTXfghhVuKU5eKnY6eR3Oh5KFMjT5YSRbHTjd9A1dCd8potW1WiD9fhSQBDEAi7dy0blzKGOK+W59NrtwEyAIk7n7SLhp9yEoOrbdDbKbhc6+/xBIPQ3mtJm/5x4YFuQM7GMTVLcJs336v7hVRGxJQnp9dZ74hUA9ZFY63Ey+ormZXJZs4rObvQo2nJvHKa75em+ha0+FG0QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=kernel.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L18vqGSFoutBH9Bv9bcwUkf0Frld/FaQVQx8wf+7yBc=;
 b=ThhR2K93BXCuuAjKGLOMOX5me4JFvfWo7sNEhOguitH4vK8yM8lADwUy9axn/bLV/gk9oc219aqmVKSRumcmWchUsjBqeuCabNmK5QkG5BYdXOIX98oVcQQaV/VDYVuVjEdd2g87Lz/JYUd023scWTH13i+Nu+ky2yWHBwhXWXbMXM2QsPZqpEJHcDpG+NCOOd6I56f2Wnt8AqwLnF7xmdMkf3o5io6K7vu7o9CO++Hjz2vuPjFjRPtaYNmg8+dE8yEInJEGTLbmm2zLMavQAL9zR/djf7rAK11p+Fiqa+GD4dtLbYFVWlzhaXNMIlOGc2ON7OdmuXqtWP9H6otZVw==
Received: from DUZPR01CA0211.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::24) by VI2P195MB3293.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:800:329::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:51:39 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::94) by DUZPR01CA0211.outlook.office365.com
 (2603:10a6:10:4b4::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:51:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:51:39 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:51:37 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Subject: [PATCH v4 0/6] arm64: dts: update imx95 Libra for the newest
 hardware version
Date: Thu, 3 Dec 2026 18:51:19 +0100
Message-ID: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQ6CMBCF4auYrq3ptILUlfcwxkzLYGchkBZRY
 7i7lY0mJiz/t/jeSySKTEnsVy8RaeTEXZtju14JH7C9kOQ6t9BKl8oCyDv30gUMreTrwxbnW5+
 GSHjl9iKttdudcwUSKpGFPlLDj1k/nnIHTkMXn/PZCJ91dkEZteiOIJUED54y7sjaQx+eA/lNT
 eLjjvprAZhlS2fLUFNU2BRUVn+W+bF0uWyZbKF2NSplHfrq15qm6Q33xpwHXgEAAA==
X-Change-ID: 20260911-wip-bhahn-imx95_upstreaming-99947bb5aea0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawnguo@kernel.org>, Frank Li
	<Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
	Yannic Moog <y.moog@phytec.de>
CC: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<upstream@lists.phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>, Conor Dooley
	<conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320290; l=2901;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=gwPlkxIYw76o3tPpjZIgaaWUXYT6NrXHAccPapnuqFM=;
 b=ty8NICzpWTv2OTKloNkRcygSPPkNklM/fE1wdjSPeU2+lSQq9dbeQ0WmMSimm8qjViPWclUCd
 G/K3IMPM7THDPoDVJ5f62TGjm3qbd1Gn9eBaaMu3jZeVuRSbjbyOgyZ
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|VI2P195MB3293:EE_
X-MS-Office365-Filtering-Correlation-Id: f9a673be-6a71-40e4-a3b1-08df51661517
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|261021121427099003|261102123227099003|56012099006|10067099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	QcFSBW5+n3YEu1eMHZRWcMp6KtUplXeFbmQEBWKY1mBodVLJBie0V0BQ5o5DRGSXzY7tNMB4thUvy+wRj9093zTTpJyvUb3sM9UnMb0w5rC5ahaL9zDsLvytHJ4/3p2GzFNv5zfdPb7Oj2qba6xgXNKpdlRtTQnvc40LINCQCugziZ5sJI5DDTJPbcviDOppNqfX1PvpKxs0ZnESEhYcmNfkZ1cJY/bYhnD5zDFAkAuGOrUVaD1MB/N6N2jpU79m6pGi3Echb8oI3Dy3mlgTgur9WNzZQj7FfNbQ5zmLrV7WYLmuNt6ApGnPUTU+l3wczGghCAYHxwxfK/ZdQPY5jRejy+lfHq/Hb048pEOZLB3G/qImNspkk9Ft6QIHvpVpmHYic+Z9VTaiZI4VaCVt2KYNQkYVntdIuMvuG6a7a+znAJ0KoeCBZJ8YQIOPjHFnt08uBr726O1mIKwoEo4NStzNTIuj18lKc7oO7kRqoJzpLS3K1Dzu6NUN3gP0+2jzqRp+grDWMb3J77pCm2tGk6tpKUf3L0KBwxBOOQMNTiK92ZX0twF8b+taWkme/tgYcuSMda5poy9nKg/GM5tI6uHwJP3K3/Q2q9qC8xRukq6MYmQHr7/p9c1nDnD0WejwebXTT6znrTqLEhYI0fPXxg==
X-Forefront-Antispam-Report:
	CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(261021121427099003)(261102123227099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	u9TCZ+8J7VkJ3CffQQdk2Es/4wiTZnp4HsGFuB3TS1hgzSjdcuUZ9fuJ9/DzYR2cMh5ZvawQM5it3SAtaP+8whqlx1qiOnOrmAi/8wIB/rXK0AezTX4hXWw1jvRB4+djw9LfiVtX2NoTCgUar5aJzVzjarR0Ee34GkXrF6FPe6DI+7QOPaue62VlrJNYF0UrFSghPrAOijD/HTz0Ut0Z52WMWGPzNmA+LmxoKntfVtckyd5ja3M+Brg2nBlBv2Jfrub/8EYP9kDj/AUyDMoiqnCBrpHLcpUiPKZnZlPYKrcKhOEH4IQdpYLEFMlcmPKD9g0433cQfo2GJH7tmAKTdgusK+PBU5fp0tfCL5sGIS9rhw6Aag193JYIT1iX38pTx2u8gucwWDPWT57WDocKIxm4MHr6VJCWfS2F2W/dJ7gVbwCRahkC5o0Krgc92imc
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:39.1548
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f9a673be-6a71-40e4-a3b1-08df51661517
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P195MB3293

The Libra RDK and i.MX95 FPSC SoM have been updated with new hardware
revisions 1618.2 and 1620.3. With these new hardware revisions they also
got renamed slightly, as they have been integrated in the phyFLEX
series. The baseboard is now named phyFLEX Libra RDK and the SoM is now
named phyFLEX-i.MX 95 FPSC Gamma. Add the new devicetrees and bindings
and remove the old versions. The old versions of the baseboard (1618.0)
and SoM (1620.1) were only ALPHA hardware and are not longer supported
or manufactured, as they were based on the i.MX95 silicon revision A1,
which is no longer available.

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
Changes in v4:
- remove unused gpio include in bt overlay
- remove unproved aliases
- rename clock nodes according to naming scheme
- rebase to for-next branch
- Link to v3: https://patch.msgid.link/20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de

Changes in v3:
- use gpio-mux for bt_rs_sel instead of gpio-hog
- fixes according to dts coding style doc
- usb2 add dr_mode and move vbus-supply from usbphynop to usb2
- fan vbus supply now works (usbphynop blocked the regulator)
- switch to 24c32d-wl compatible for SoM EEPROM ID-Page
- split overlay patch
- Link to v2: https://patch.msgid.link/20261113-wip-bhahn-imx95_upstreaming-v2-0-3ef58af5e689@phytec.de

Changes in v2:
- fix indentation for new dt binding
- updated commit description for removing old dt binding
- fix naming for pinctrl_usdhc3_200mhz node
- fix misplaced external-facing and wake-gpios on pcie0/pcie1
- fix gpio2 gpio-line-names
- updated prefixes in commit descriptions
- Link to v1: https://patch.msgid.link/20261030-wip-bhahn-imx95_upstreaming-v1-0-1c1cebb5be99@phytec.de

---
Benjamin Hahn (6):
      dt-bindings: arm: fsl: Add phyFLEX-i.MX 95 Libra RDK
      arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
      arm64: dts: imx95-phyflex-fpsc-g-som: Add temp sensor overlay
      arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E 88w8987-bt overlay
      arm64: dts: imx95-libra-rdk-fpsc: remove devicetree for old Libra
      dt-bindings: arm: fsl: remove outdated PHYTEC i.MX95 FPSC

 Documentation/devicetree/bindings/arm/fsl.yaml     |   6 +-
 arch/arm64/boot/dts/freescale/Makefile             |  12 +-
 .../boot/dts/freescale/imx95-libra-rdk-fpsc.dts    | 318 ------------
 .../imx95-phyflex-fpsc-g-som-temperature.dtso      |  23 +
 ...ore-fpsc.dtsi => imx95-phyflex-fpsc-g-som.dtsi} | 214 +++++---
 .../imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso |  17 +
 .../boot/dts/freescale/imx95-phyflex-libra-rdk.dts | 576 +++++++++++++++++++++
 7 files changed, 779 insertions(+), 387 deletions(-)
---
base-commit: 013139af7d14fa9cd15bd5316fb719165b1a8c48
change-id: 20260911-wip-bhahn-imx95_upstreaming-99947bb5aea0

Best regards,
--  
Benjamin Hahn <B.Hahn@phytec.de>

