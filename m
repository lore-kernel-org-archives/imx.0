Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320305;
	b=rCn2j8qnrEjDxsoN6BIuxND6/8Vxq2TaLzrmIlpulk9oGUmfwWLQISkvO86DHvwjk4l5
	 quLVHGd2tt/9OFBA2Brk9dyT+BTaHKA9a3QNFL2koS1zY94RYa8k7F398AHlmubTKlgSJ
	 Y05weaYmDtYAukfEWPOFt5ObK0l9pqcLapKJf5+Jal95Hd549h0ZcatYjemkHeFtoR85+
	 zXieYo7YZyq0KMbwA4EaCBm5rjiiqvbtMNErDHBv32n2N0GZJVT4543v2wDjzpmLJaLWA
	 +JMicadJnbooDwWh1vSMjSngzlSFs9NpAWAG3gaVH3lqrTBTelcbsWlTPIF5gS2gYhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320305;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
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
	bh=JlsHw6QpYC1R4KDsHHpoyIibVEfGAqg9GB7eMdoL9AA=;
	b=tkLTKT0TEcpr0pO/Q3sYPlZXNx+WrXp4kHA9wgNFyNUSNVFaBVuUBN45mBSl+XzotWwv
	 JOE2crVz7kio3gfH1NH0EgJSWsu/egZLlJzD2A5INshW1SqLkU0nhhPmn9GCjkyU8gsPO
	 xGL2wD/gdSlnRuO0QqUjZQHr/J1j527NAj0IisjEtB79ziOXezEUnJXPsB6YYhiDhRGAS
	 W1Dn82nXqDTsNWVtxvQwF1VBErTO+wxMfBR1enIE9dWX+IN1BiRqdnCffhfJCPCpmVMca
	 71t/0j8euWjMYJPJ262twhAQ2Y3fnHrsquZezlJtSjLXfWhGpmJrM7aiLe29lUdAzdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytec.de;
	spf=pass smtp.mailfrom=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=NWg4yfhK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.135
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021135.outbound.protection.outlook.com [40.107.130.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4E5606A336
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 17:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4E5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=phytec.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytec.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=NWg4yfhK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjFYvXeMIyUgfBNpphO2tZL5Skn7h4Z+wMU2AOp+wZeCpjgTeUciE+q6WA4HlPfo8yphMOX5XXia3SEjlF1Ys/SRtYPt1gxG2PGKGFYI7QVdmvwHHAv6TSr95daCw/rdRczKrjS0YHoOQPUqHrEDDNb+CD7kztHaWqK2qqYQMRG+n6wkrUjSWmZhkV4KKcAhMA039OaUVbWKNUXvLmiFEwKZ96ZOko0OBDQnq8qLPbM2xtGHdJOaemdp1eQsQxMzcSwMAKwI6rqvXgQTj3UUmWFFBEvgs+FGLvtyzx2XZEkWGxgx8JoCZtCVGtBGUlH7PclhB+rWjDSzkIoituFqog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JlsHw6QpYC1R4KDsHHpoyIibVEfGAqg9GB7eMdoL9AA=;
 b=Sb5Fs9HdNP03E9cxbxbh9w5+U4oV0HIsKkoNY+L+x8Yarxh1INCJ3TBbOwWJRoH6TGhk6Xr0JsPCDzxlehcdA5A8MWIQUGyM805JueFWQuKeLLF9u43hB23KwhBBRujlYcInjY6EZPy8ofM1rCqCrR2dtCJhRpvp0RyjShtlP2iVHN7NfdwDDdsIJ5TEMp7ZSzAFgglaNm/LN2TpdfEjIvTCOrDA+JcMWBSiZKhoih8+fpJEXo4tXq1Aat3kiAxtdAJQBn7mTPh0BIh1S88kcMoWUTlPQ/eZd2oj90qSWA1GWr0xEbPmH/WI9PE/ces1cKbkQ5AegJIrqY9h43F8jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=kernel.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JlsHw6QpYC1R4KDsHHpoyIibVEfGAqg9GB7eMdoL9AA=;
 b=NWg4yfhKdUiDEs0q0CaXx8pp2lRtEpsQVdsTtz0asG0K6hb2aPNSvRqW6dH58BTuGnMtuQrrE3h8uEBAO869kKDDvG7zEYDf+X+wNbP3Za1RArzn29EizCYcicu2zcEiC5Fv41KWOCwFz5uSsgVWr/KdACDDmyf5GqmK7dAMawWmrfpiL7JlXfquBH7R8Q8jsHO6nUIBkRYd99aYe28a3bNvOD86jtIv+x2KV4su9ht1AwDfwpPQ+hW4sM2/TL8FkI5vHcbhTCiZNufF8NWill4NabJ/VTnyb49VB48UhO3mOUIoixWDQmh5F+JChV7H1ruUNQ+dveL/yy2UKKo9Jw==
Received: from DUZPR01CA0228.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::23) by AS4P195MB1838.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:51d::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:51:40 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::98) by DUZPR01CA0228.outlook.office365.com
 (2603:10a6:10:4b4::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:51:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:51:40 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:51:38 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Thu, 3 Dec 2026 18:51:20 +0100
Subject: [PATCH v4 1/6] dt-bindings: arm: fsl: Add phyFLEX-i.MX 95 Libra
 RDK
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
Message-ID: <20261203-wip-bhahn-imx95_upstreaming-v4-1-c5e940fb8e1a@phytec.de>
References: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
In-Reply-To: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320290; l=1121;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=B+D+UIVCDQloFX3L/C4blBZxXYe7uWuYZG29A0eJtp0=;
 b=t1oyVHK45ah58v+7RmaQUNLRvucu5a/GJoSpCZbrbH2pSWAcVMIYibqnNKknGd9TIfrMNe+Hp
 E/VAATFMnEuB0f3B1H4Ayvy04grbMGnm7PGq+TzhLtIc5fO1EAWPCB5
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|AS4P195MB1838:EE_
X-MS-Office365-Filtering-Correlation-Id: c7ddff31-9797-438a-92ea-08df516615ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|261102123227099003|18002099003|261022075727099003|10067099003|56012099006|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	fV4FSFrNwk6RWJGwhPEyi1J8ueSAqALNFNEYkPxT6YxMYxQRRCNUBsmSHk1NUInRhyt4vBGA6OdpQGk5Pf7RhIvqIdgfegkfZMTF/ZthXxnPjSlkbyhpPwCxHj2xYZ+DW6tVcc0LtNML/1b3hmPLUtQeTR5QU5fsbl9mh14OQwJzXCBn+k6doNuwRe8Jwli/IKapj5ch5xuiz9jBatHrnOv31AZBUMKN74KbTmRL3EuWyxI+OqlNa+vazKwRM2GZdqKjVXuGfjh8/rmDJveHyrSrX7E1eFdo2db0Y4TAEvHhVmtGodpv2ahgK0XrUSh9AuyLWzCCqdw/J9W140i7yhhMvWjpBL+XYtiTy7lHfUfWnEFGvMp48T8plDMGMf/Bu0rGDnlpjJU2Hyrijfye8wu9mypwIv7AAMPO6Yd38diXgLaFkwKwAtkTCI0j5XQp8UtG9nNFB4d8cvd/0ZZ0V8akByIocXxET1LGiy8bPhzNeixNRW08MheTjx8eBPWFp84VnqUbeZQ/GNoxFSKgZNFJuXbRwwQEkd1L0xy/gpwMA4mxw1vWHU5Rv7hdXtjf0J/pocy+R/FrG22ltDG4KQjT6fGvZD2hz7pvuJ8GFjcvlZAmQKRjDyC1A7YogUXuoGs40MeyfptMPBsFE9kijI5yiZ6wDmfnTQWLHjTJ5Jvm94wFhThaDiwJ4T9tkxbuX2b8Ar9HGd1wBEDny97rpA==
X-Forefront-Antispam-Report:
	CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(261102123227099003)(18002099003)(261022075727099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BbGIMRCcZH2HQkCjP0zojdjuMMN+u12U/ZxBH8rPq9bE8un4It+JG5NNI5hWrA89B24QT2SuK+wlwN2QEgFKr/P/HM43vk4p/ajs2tMHrCzn6yHVrMHePuv3fXvurjEHUpTE4Jfa4tddZw3CWJ7G5Qzk/niDqAeXbddaBqiNhaD40wvxoH6MzanV1/Nwr9AVZeFNffOIoDrzaEbGs+9SvPFx5VeVObSA/jY5dVEJ52B5WuP4AgAaJVVK8lQdUDNXnYajXwf+lVm4cIJQetmSCOG37v/UI3AF0hfn3wEeKuEICaxgX95hKuwqNFCr9ekFBNnsV0vFYUzl0pul8GuhigAkBHcNmJsnOgA1AlzJEo1arGRh5NzBKXYAJElvRjzFmifCiLqGB1aiPjZ/beX3xJjZCY7sWxCs8wEZqrhzjf9UexYWg0a5Qrtxd49LO7WQ
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:40.1412
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7ddff31-9797-438a-92ea-08df516615ad
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P195MB1838

Add devicetree bindings for new phyFLEX-i.MX 95 Libra RDK and
phyFLEX-i.MX 95 FPSC Gamma SoM.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 041067c6a0bb..8bbc4b6da3f6 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1633,6 +1633,13 @@ properties:
           - const: phytec,imx95-phycore-fpsc  # phyCORE-i.MX 95 FPSC
           - const: fsl,imx95
 
+      - description: PHYTEC phyFLEX-i.MX95 FPSC-Gamma SoM based boards
+        items:
+          - enum:
+              - phytec,imx95-phyflex-libra-rdk    # i.MX 95 phyFLEX Libra RDK
+          - const: phytec,imx95-phyflex-fpsc-g  # phyFLEX-i.MX 95 FPSC-Gamma
+          - const: fsl,imx95
+
       - description: Toradex Boards with Aquila iMX95 Modules
         items:
           - enum:

-- 
2.53.0

