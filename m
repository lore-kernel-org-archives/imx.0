Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649860;
	b=49voR4+Xwf500yZIo6VG1tzYZhXBXq+aEKQ3oX5kc8hk6AtS7p8orIKpOblgpyQCnTZ8
	 x43EvDwGDIdOf7pHrHZ2nh12HXg/XLGg8hC4GrPAfBolso1g8S3lTmlvW9e9jo2GJeYJ0
	 E0HoKoFUnJtlLnGg8l7o8t8sF7aJv/PO+E/aZdrBgvmZqq09ygRMu5s9RxpB/k3GCsH2E
	 dWSo2BRViIRAy/nUOjq2BYIZ4vCaPYj0dySH0kRnGO22wv9YT0hGqW+GsCn9wd51sO+LA
	 GtfSOyzP4GLFtKQsoRTbXYgXZTFABqcka1b96dThSFDxVjYqQYbHH/d9/8dFz4Wa+eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649860;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=KbsVFHHNWEIQ8gIVOt5ue3JIGnd5xN+OpcNqAdKpcd8=;
	b=oeKrz7jRU+3Q1F91gvhCCEvhhbH8BxaD/Bg+RaEmdBLY811/F5dt/pSMoLfJkDlvyaqm
	 TGpmcyerEJNcQk2H0SM/FTk+7GWy+sst8FWQSyEbDC4jS7J96qUqC0VpUWxwpRDsyXpva
	 rJre6OM3KrawK09prkD8D6AtMTAK8SQOlTbJyWWXviCszuHDp+cHo/UK+Q5KCOUKGbT+Q
	 8G3tLa4SP6lTofz5yif6gYsb4KAUp2NnV6wcnxKPlMF09MVqURYN2n7Aa2lkwpK1wEW+B
	 a7z9Kvw7bgnZNuJOchM85/R8Oc9laCu0ML643nDg5usTlucHUTb4kRGuGpAaGuNqHug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bshg.com;
	spf=pass smtp.mailfrom=bshg.com;
	dkim=pass header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=ctl+l40m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011030.outbound.protection.outlook.com [52.101.65.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A33A606A31F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 13:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A33A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bshg.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bshg.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=ctl+l40m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mD0w1ihdG5WuQ4cC3vU0O8lLMhppaVpKtOKqGyqLU/rFihvmeUimcaiswuaOkn1+iPw9xtZaqlY1cxk5LO2bQk5XtXDyBhfV4hGu89Rt/fNFEoocDVjKDTIsTmHYubScAY7lJyHx3te44LSrvNJzOtoIytVR7wD39VDDaFf9MVY+ZnHFGjGLkvt/BIHQhp9JtqSbVvYLVgAVMD1XWLOURibtIwwvp4SCJ1U2MUy4GmQamD46SKqUBeJ5VcbZZNxj0HfS4LVnJ2KQOtGpDKsBP2kGP/BMkNW7ytHuikmJwpCvymPpfgBbg8aaMMkxkcZGeZUBOc8JdCLp45VHazi/Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KbsVFHHNWEIQ8gIVOt5ue3JIGnd5xN+OpcNqAdKpcd8=;
 b=uUBdMZMXhYYvxkPBPCYm6I7T+My2DR8d7pib+sZAwSzz0Lv0QsNuZVn9R4/X9EYkuWL43Z/dZ73k1mYtEuZ+cQjiSNs0eNBEbWOLawGdPMFyl47dB7McVHIBrRAXIoPGo2SkySUvARrIWbWiQqaYkJyJMvC8qK7FZ1SIsIqKgpvTEGTEzHfFw6B+sHjIkjxqYVjPn0XTe0ML/qQxIzfc+2WoQiBrFLAYlOJHCTjxE5VnUDM1t3HNnggR6xhUTDrEaaAOXtu7y7Esn+EHzLHJScxmreY/wRVUcD9WoKMCqF5H7NSMn4Y/1IP2jwI7aZwzDb+gHwrQlN1byu+wul4FKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=bshg.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=bshg.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bshg.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KbsVFHHNWEIQ8gIVOt5ue3JIGnd5xN+OpcNqAdKpcd8=;
 b=ctl+l40m7F3rrpg0aUeAxg8JYnaiQXLp0pHqBZ9OMywnvp5+K2goysGb+1FEONnBL7onHRTOCjqXyHU0Rggrqlv6MbB5wsoCOnFSH+T2utE103qsmLYoTJEZEbmD7UELHtaCtaZyx10ydeDu1ua/WgOydj/rT56qLaP3YUgsh7IocJqi+MOk7+efY/QvUdeOR/UXUDF/s9PY2ONbMvtVUA/g0OJzXU3lNqcy5hJqovKbrHe0G3jDpMLwCL/PY64IGrhv24k0UInWgXmoO0FBZJmfovFIPOZRBMYrIHMEPeoBgIBKK50WcUW3LotFkWGCnonCO1MxGulQfv/tKTDZsQ==
Received: from AS4P191CA0045.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:657::28)
 by PA1PR10MB8502.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:441::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:24:17 +0000
Received: from CPH1EPF0000051B.eurprd04.prod.outlook.com
 (2603:10a6:20b:657:cafe::33) by AS4P191CA0045.outlook.office365.com
 (2603:10a6:20b:657::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:24:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=bshg.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=bshg.com;
Received-SPF: Pass (protection.outlook.com: domain of bshg.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 CPH1EPF0000051B.mail.protection.outlook.com (10.167.241.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:24:16 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:52 +0100
Received: from TRTWCN12235.de.bosch.com (10.44.106.233) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:51 +0100
From: Waldemar Rymarkiewicz <external.Waldemar.Rymarkiewicz@bshg.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>
CC: Shawn Guo <shawnguo@kernel.org>, Waldemar Rymarkiewicz
	<waldemar.rymarkiewicz@gmail.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>, Kaiwen Zhang
	<kaiwen.zhang@cn.bosch.com>
Subject: [PATCH v2 1/2] arm64: dts: imx8mn-bsh-smm-s2/pro: allow powering off SDIO Wi-Fi card
Date: Mon, 7 Dec 2026 14:23:09 +0100
Message-ID: <20261207132310.120964-2-external.Waldemar.Rymarkiewicz@bshg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
References: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051B:EE_|PA1PR10MB8502:EE_
X-MS-Office365-Filtering-Correlation-Id: a31d8399-33d9-4e64-0fea-08df546564d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|82310400026|19092799006|23010399003|10067099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Rsm2go73IKZAmsOoszTIT1SpBKGmCdLxCZNZWQzfVirt+PP2nmBtoDy/R0WKBnzhgbyksSV83xGI/6WS6iuu1iYSCB3DDIa2XlVDf8MAGqp7RU2MUahVTnYge+Kp7goCMPMrjbqcleh7HZUR89NBXrLneyl2QMLWsiFM6P5dFmBXoRnyBMWSxhCEbBjLwwOIDqn3p6ADueN+/XHlAAoRlgPrsSL20/+BuPIt0HA52+PmmsYqdOWS6ZtoypXG/N1t10SraZz1hoPJuWjm0g43t1E5LbtL+HtCWMTbMMy0zacqsbKvbz0nrFTidRvz6s4xbR+JZIk5v5X1OgB6+1AEhKjYvtM9n6wgXg51D4fHpnHsbLtRx7+N/4hjKfNq5ip7+ZiQNQ2xqcW6AR/JgNh5c9P+YymsfnpWNUehkniPHVz7JRrZZs3E25bpK7ckjpjxAiAdiJsYI245C48Q+UFYj+hoyjQWds+LcpbSqHXV8TtnzIIstRut3hH5fbKloRVMLANqW4RKr5jBqbsLNRKG6YzR13+12txn9w3qFNWfG0nvWqFeTkqbMkC8ZR3w3aT2knxgGQtG0oJ5ugkSqcbkmZxuSRt6tJjJgTyw/KmiQ1yE5VJs4qml42GunpBvri0fZuFRb8jayWq9GKIUNXiWy+4OnhXIAIZowhwYl1Suzpo5DndeZ6iM8qFL3XFIvMHPXOX3beiUMJEhIwj+/ZPbjw==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(82310400026)(19092799006)(23010399003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+7y7XnxxEiqBz/DesIKkomRpN7n1z7PKmpKjMhR4XTWyUMhCltc8Maa9X2NK5POIjjih7cbPMWtmHNvonLWyXszQTEaYaLqzjntF6e7dfmC82C5zG5EdafgGGclB21XprD6j5k6Zvr8eAeSVWhjCclpBc7OBNxnUkT+TbWLRaV6yCfZpyfttXma3QAKWa5jT0x8HPtTm/6rBvkrKHMMEHjKb0OyhPsj4yuyovhhFi38EGUxrQQB1sZUCCAsaKffK6QGXWP/WOoNC44HTfIqVaBpZJXYDA6KpoQg3V4L6O0nEZEpQZ0467zYihz6HV2jCFWt2jAcQWDTjy1zq//lAKIUqn1oih4gbWNjfM58wL2mUzbsJ7okxpgB9K+Ytl+pq7CgoK03P8XcDQb2m1cvn9H0VuHb8eAhy0nb5VwJ1FGgKFwDR5Z/DDVNDACx1u90h
X-OriginatorOrg: bshg.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:24:16.9010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a31d8399-33d9-4e64-0fea-08df546564d1
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051B.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8502

From: Kaiwen Zhang <kaiwen.zhang@cn.bosch.com>

Add the cap-power-off-card property to the usdhc2 node so the MMC core
can power down the onboard SDIO Wi-Fi module via mmc-pwrseq during
runtime suspend, driver unbind, or card reset instead of leaving
it continuously powered.

Signed-off-by: Kaiwen Zhang <kaiwen.zhang@cn.bosch.com>
Signed-off-by: Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
index d20393c2d901..67c4f3e364eb 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
@@ -263,6 +263,7 @@ &usdhc2 {
 	mmc-pwrseq = <&usdhc2_pwrseq>;
 	bus-width = <4>;
 	non-removable;
+	cap-power-off-card;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.43.0

