Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019372;
	b=GnlbluK8y9MyXnLWqKCCqXO/d+Hjwm9IKeH/6XdJeO2fzBspsXlSrKPdMpd3snGCBUcS
	 kFmWuqBi5ym6gWz09pB1KPeTrlAe8IEraoaEtbOqpRjklRCEAgXooA7D58ShQioauD9c7
	 Sbo5OZeUBR5mmJ1XxIN31Pgg160jBm45oLSaphFhhRS900bqrIcaB60sPGSI19Rb87VOf
	 Md8G/cMtq5du2f41Jp7AI1Ag7ewHjpwiiwv+ekq85ESPRoFOskjvxlTuaeGxp9bC/Ub0z
	 holOWS3Q4FQJvNsie66KjTYtP8Wr0meXK5f1k7nFnIax01bxEx+ixb+ZAnD9NDrIoTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ciZ/rqZ6YeVV3kOJPHvyBupjDlLe2sEm+PmkxxbdhxM=;
	b=TS15hn74FRrtGeWC0ZYPMFWlLb/v7lgaBz44dKOow4NblGDeTsR7vSLOFqDoiRpDEVVv
	 AkR1URUqo96q5tcc/9IKPDdNdqiwDagf9G3NpdEU3139BkF80jCQ98MjUH7/zn3p3oVhS
	 h/9Q9uOiE0UD4jiKVJ/FHOA6jr5KWFY04gdleI+8XPtcETZgthet8SKPDLwC7YastbkOy
	 MvRAPb5VKu1J9jfnzTh4MKihyXxQ3PAs1p/09YaBDKe3vPHdPQLzpxFLaGcY6BXnTgMAI
	 K1qgn1EhcCakb6tEp3ggbpe9AijyeolpOcywqtMlqijtQGMNqw0pBCg1Rw5cjDqRZBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="CWj/UtuZ";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GX17J5Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9BD606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CWj/UtuZ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GX17J5Ij
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Hcap372712;
	Mon, 30 Nov 2026 00:15:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ciZ/rqZ6YeVV3kOJPHvyBupjDlLe2sEm+Pmkxxbdh
	xM=; b=CWj/UtuZRRovPT0KEkODcq3bkvO1RuUK1k6oOwQTS7mW5Oiz2QIhKx1BS
	4Pk2Lakhpg6mw2HS93j+yASUFORtUv6geoCuml8x7F6JCZuMhdXwk2qne7OpcF+N
	TQcOJFL/Rdli3n7vNg9flYCnpNMBv37JNVHiJM7Y9DP9b5jqlDxea7fZ2zVrdqhR
	0TYD3G6CkhQbByLhuFqaVqXmdPofhxxPfw4hrDHkQ5d3Mlm4dsSCeBL9Il3oZMT1
	wcMXPiL/OUCJpnbYP2ZHQZS1yRIdIEfSmrEUHXGYxCpggXqLkbJyGWezri/JOndk
	bP6GVskPxBSoaysmTEtM9/7KbRQ3w==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011009.outbound.protection.outlook.com [40.107.208.9])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8eyt40db-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:15:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n3Ezhmp4o+xH2dtxl341z+1fEsNgACm5PbXM7MhuNW+wgrJodXlAkpGPYWvIo1rg4QJ57bWpKjF15mRrgl3o+E77Aji4tAmsJnlHJMEq9FDAPBEBN0eB30W76fbSL/ltFQv3TwDrSdVezkb8ZU1mz4NkaBIJ2N4UHtgyeAJajumkd8RoDgi3iSQp84yZsebW052w8l7a9ZecJf2Us64RsKRfDuAt2v3nLgbzUXqoOErIUUlaRDRUITMgsxyphs2fVO+4TSK5+SfCEeF87AbW4QmH1+gvt4pbEaBFAR+5jxiyK9vcvpgv2gu1jgSP2ZTA7sLhDnrcg+sCXOwD6yu33Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ciZ/rqZ6YeVV3kOJPHvyBupjDlLe2sEm+PmkxxbdhxM=;
 b=mwyFLLzrsQVtt3bDzvAvPVCuhw2qGlxbIRpwPmgiH+E73MAM9pNESUQ8doQcNFnVHnclT+BM9ztrbFwXpYze3sp9zHfOrVqJ120vumYEutTp2qrkWoExgn4WwQD79oB4PYT8y/DmmOcPqTQg75KfB59VJDDd/klsBTRxvLrxQ5b1UI6dnwzDEFRSHJ/p2GQimHBbXqvtmBduqPsatTPOqsDKSikXhnhS/IbzPR3XqcNwhvVGsIfJsDppuW8QWxpTkvecbI6RUrlfi5hAkPIMesqEXbjHT2tnOGFuHetNpaBX32n5rmklWyJZucRylW5fAN2RtrGYui896eduYsZRYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ciZ/rqZ6YeVV3kOJPHvyBupjDlLe2sEm+PmkxxbdhxM=;
 b=GX17J5IjonyW8a9bnPehMIp4UtA8CYIH14c646cOioYCWmUJUzDM0IBjvkj/xgpiIVeRU25MY0khcI4a5c1i5+T0IsZkwOFw/RIPTqPcx5U6HOfB02Yf4FVF3G5z3pbvaqcVpRaTkKRDSgWZ6RkKJhr50JuYC+YmPEJ+pknriiY=
Received: from CH5P221CA0005.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::29)
 by IA3PR10MB8490.namprd10.prod.outlook.com (2603:10b6:208:572::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:15:14 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:610:1f2:cafe::6d) by CH5P221CA0005.outlook.office365.com
 (2603:10b6:610:1f2::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:15:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:15:12 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:35 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:35 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:35 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU43698465;
	Mon, 30 Nov 2026 00:14:29 -0600
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
To: <nm@ti.com>, <vigneshr@ti.com>, <kristo@kernel.org>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <Frank.Li@nxp.com>, <s.hauer@pengutronix.de>, <kernel@pengutronix.de>,
        <festevam@gmail.com>, <andersson@kernel.org>, <geert@linux-m68k.org>,
        <dmitry.baryshkov@oss.qualcomm.com>, <arnd@arndb.de>,
        <ebiggers@kernel.org>, <luca.weiss@fairphone.com>,
        <michal.simek@amd.com>, <sven@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
        <r-donadkar@ti.com>, <devarsht@ti.com>, <u-kumar1@ti.com>
Subject: [PATCH v4 13/18] arm64: dts: ti: k3-j784s4-evm: Add overlay for J7EXPA01EVM Fusion2
Date: Mon, 30 Nov 2026 11:42:21 +0530
Message-ID: <20261130061226.830617-14-y-abhilashchandra@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061226.830617-1-y-abhilashchandra@ti.com>
References: <20261130061226.830617-1-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|IA3PR10MB8490:EE_
X-MS-Office365-Filtering-Correlation-Id: c59747f5-934e-4364-b631-08df4ea94b23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	nqHTzSjT0wSWR3ZKAzvKYlGMvXymnsO4A0oxR58nYfVVvuNX8nyCV6cfOicdJVKzg2Ky/5GuEgRv2NUiehWUhykqDArXfu6alu6439jJ8ZD5ZnC+KJgSDDzkiGEE/LB+xsBrXZ++GLBS8jWGXkormuo+IHWQLHOVvDHBt4eSzWMl2qOZGi++YJaplKNZy4+q4QgbhuyflkaQZTvYieJlZxHNVuejc0x6drWrIIuq3B6eYTNoRwCn9f64maCPSovF3zQ5SqiYdMmyc8LVrF5zf0zuIBtxJFsMvG6OOcklB39klfUcz2F0BeOe9WydlnOIcluiCcvY3AylOsUM9CVdc2GgbNqF8ocIm6JLj8n5WYknDNeveM0EtPye6B7Jeqi/AOJ+YS90sCCZm6zKpqt4EA3giU2Aczcd1bp0HwbKALeGFy5qq5EroNkW7WULIl6WtsN/89VwP8dJuNRkiSrPJnovp0/MMnaQXB0hgrm7121BZrozzG8gddMO8+4dDDK4fzPakqMbKzogvrQK5J0agiz3nYA7N0WYvHOJq28/LgWrLbiEimekaX1APwVWpkDDx/O48DVSHMPM2nTPW2jCfqdfkLMyOBKHpBhh8tH+qbnuyuKGx80kCtnI4//bRN5zNjqCj12TbXYL6t5CQ/ED5Q==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2bdRiYEySECN+ykd9vvYEsMsPL1oSnf1UIlvj9lOV0Jrw2gDD58riDrtirOkvDwpftZ//oc0j3tjgCmouY72vCfBldAUSdf0/Xy0diURQPolZL2lK3nkEK+BS/Q+ttS2NNVdy8Dkfeeqk5ihzSbcf/REqDWlR51UR1woNOB/1nOTY0ZeKzP2LeLI1pfkGwGUQ5DvvmiGd+4jQ8bZBP3szY48Q03AZTE6wVICDYJva0SKdf7PiWqeJs54RCRIXzl6vzYKhwJTunaC6IHK74oy5E4VfcEfhBFaEN6wY2P4Rm9dwparvVtCBQO6a0ylYPS/cv36qhVdtmgXYLMFEQtjlI61e9bp+809GxoejSMJUxFE7IevFt/j4vo1cmRsTtN9UUSa/iKYNBgaSLTk2xj6zaJDxcOojsLSRm0HOI2ZKwGbwZHIDPrqKTpO14F1KF5V
X-Exchange-RoutingPolicyChecked:
	R87eQ0aizGvKH1UkSuBStnRyBOZ8jQQNM5kmCYYnM9SFWFcxFnjJ9p14nsNp/6BtZTzRN6Zzfq88NaeN1btf5U18POrwbshWpk220xp19bVJs3YyiCyFfTZQZBGbspP+XqbLig7O1DeRKF3lOse2pJI8gkx1Cwp6F3j1xFUPKeGh4b9vDO5hH2WZWnpI5GE0r/ONayOX8JOh6lohWLiXJTWPYzKYBIjEoOnkhfO5xCNKQcqQIjuGT9DKCXnQzNU3FNBAY2tHIicQ5ox4eGuhwcEkT44qwRprCVsiGCHuDImQ+XYalQQzAG5Y71Un30ccPa/+58iTXsBVv3oDscab3A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:15:12.5871
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c59747f5-934e-4364-b631-08df4ea94b23
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8490
X-Proofpoint-GUID: c_HRIx3vB0AXQ7jiFcFLCr_7fbpQSLJc
X-Proofpoint-ORIG-GUID: c_HRIx3vB0AXQ7jiFcFLCr_7fbpQSLJc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX1sf+2/HhcrKc
 zqV/EP6rLz9NjCNuEi8T9kehukq2+VKvS0Y56DT1v/c960kKm0VcJvQJD/FPViYQEPmqb484sN3
 7sUqKRJoJ02FP40YXTLl+s9o3bMGRQoCELLkNAoNUpRYtOldP2xieFZwhUh+TsTr57dbvrcGMw8
 sMAbpBPahvdzVuUNCJH1W1gIezfy51DynubnNQdJ+FuDOvXfXvDNaPSIaPA7ddYxphDo24j6sAo
 WyTaJukBBG+rh6hRqDa9owC3dh3oB3oFOYX7Q8tBHpljRbxqHksyXyjriXKp85luWBlzENpn+KM
 AmP+tKe05DdhYTHM9l/i+ErP3M2PLsDujiw4V7n2Rg/QDbWGLfNLMtO7zXTgqv7ivHc6uPFdkoB
 P0P55iZk8Vy5fdTxEepf8XxS5H6Wt5fTcN5VSJnAqS/sIOaiXOSkrwHndJIZv/LHdwmhAKlMKIh
 vGswSSjUzFgKfSSh2qg==
X-Authority-Analysis: v=2.4 cv=LpMHWXdc c=1 sm=1 tr=0 ts=6b0d1478 cx=c_pps
 a=8LlSNZ/L86USH+wcAhsXzg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=uwQrR9Qa0u5Xng852bcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX4kTjBpO4NlLd
 4KqtKCtb+j5Fw5+mx7zsx85HWywhK7m94GYkDNixJzIEQlj9KHiIwOoYxJVDP1ixTyGorlTwzer
 uMhjyuXbnVIUykB+PBYEL21tYtvgScA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 clxscore=1015 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

J7EXPA01EVM Fusion2 serial capture expansion board features 3 UB9702
deserializers, each capable of aggregating data from up to 4x cameras
over the FPDLink-IV interface. Add support for the same on J784S4-EVM.

EVM schematics and design files: https://www.ti.com/tool/J7EXPA01EVM

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |   4 +
 .../ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso   | 257 ++++++++++++++++++
 2 files changed, 261 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 938934c09196..1e72b7589772 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -241,6 +241,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-am69-sk-pcie0-ep.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm.dtb
+dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-fpdlink-iv-fusion.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-pcie0-pcie1-ep.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-quad-port-eth-exp1.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
@@ -453,6 +454,8 @@ k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
 	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
 k3-j784s4-evm-fpdlink-fusion-dtbs := k3-j784s4-evm.dtb \
 	k3-j721s2-evm-fusion.dtbo
+k3-j784s4-evm-fpdlink-iv-fusion-dtbs := k3-j784s4-evm.dtb \
+	k3-j784s4-evm-fpdlink-iv-fusion.dtbo
 k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
 	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
 k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
@@ -557,6 +560,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j742s2-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
 	k3-j784s4-evm-fpdlink-fusion.dtb \
+	k3-j784s4-evm-fpdlink-iv-fusion.dtb \
 	k3-j784s4-evm-pcie0-pcie1-ep.dtb \
 	k3-j784s4-evm-quad-port-eth-exp1.dtb \
 	k3-j784s4-evm-usb0-type-a.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso
new file mode 100644
index 000000000000..d0429bb58b31
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso
@@ -0,0 +1,257 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for FPDLink IV UB9702 Deserializer on J784S4 EVM
+ * https://www.ti.com/tool/J7EXPA01EVM
+ *
+ * Copyright (C) 2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	clk_fusion_25mhz: clock-25000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+	};
+};
+
+&exp5 {
+	p0-hog {
+		gpio-hog;
+		gpios = <0 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "CSI2_EXP_RSTZ";
+	};
+};
+
+&main_i2c5 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
+
+	deser@3d {
+		compatible = "ti,ds90ub9702-q1";
+		reg = <0x3d>;
+		clocks = <&clk_fusion_25mhz>;
+		clock-names = "refclk";
+		i2c-alias-pool = <0x4a 0x4b 0x4c 0x4d 0x4e 0x4f>;
+
+		deserializer_0_ports: ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				status = "disabled";
+			};
+
+			port@1 {
+				reg = <1>;
+				status = "disabled";
+			};
+
+			port@2 {
+				reg = <2>;
+				status = "disabled";
+			};
+
+			port@3 {
+				reg = <3>;
+				status = "disabled";
+			};
+
+			/* CSI-2 TX */
+			port@4 {
+				reg = <4>;
+				ds90ub970_0_csi_out: endpoint {
+					clock-lanes = <0>;
+					data-lanes = <1 2 3 4>;
+					link-frequencies = /bits/ 64 <800000000>;
+					remote-endpoint = <&csi2_phy0>;
+				};
+			};
+
+			port@5 {
+				reg = <5>;
+				status = "disabled";
+			};
+		};
+
+		deserializer_0_links: links {
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+	};
+
+	deser@30 {
+		compatible = "ti,ds90ub9702-q1";
+		reg = <0x30>;
+		clocks = <&clk_fusion_25mhz>;
+		clock-names = "refclk";
+		i2c-alias-pool = <0x5a 0x5b 0x5c 0x5d 0x5e 0x5f>;
+
+		deserializer_1_ports: ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				status = "disabled";
+			};
+
+			port@1 {
+				reg = <1>;
+				status = "disabled";
+			};
+
+			port@2 {
+				reg = <2>;
+				status = "disabled";
+			};
+
+			port@3 {
+				reg = <3>;
+				status = "disabled";
+			};
+
+			/* CSI-2 TX */
+			port@4 {
+				reg = <4>;
+				ds90ub970_1_csi_out: endpoint {
+					clock-lanes = <0>;
+					data-lanes = <1 2 3 4>;
+					link-frequencies = /bits/ 64 <800000000>;
+					remote-endpoint = <&csi2_phy1>;
+				};
+			};
+
+			port@5 {
+				reg = <5>;
+				status = "disabled";
+			};
+		};
+
+		deserializer_1_links: links {
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+	};
+
+	deser@32 {
+		compatible = "ti,ds90ub9702-q1";
+		reg = <0x32>;
+		clocks = <&clk_fusion_25mhz>;
+		clock-names = "refclk";
+		i2c-alias-pool = <0x6a 0x6b 0x6c 0x6d 0x6e 0x6f>;
+
+		deserializer_2_ports: ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				status = "disabled";
+			};
+
+			port@1 {
+				reg = <1>;
+				status = "disabled";
+			};
+
+			port@2 {
+				reg = <2>;
+				status = "disabled";
+			};
+
+			port@3 {
+				reg = <3>;
+				status = "disabled";
+			};
+
+			/* CSI-2 TX */
+			port@4 {
+				reg = <4>;
+				ds90ub970_2_csi_out: endpoint {
+					clock-lanes = <0>;
+					data-lanes = <1 2 3 4>;
+					link-frequencies = /bits/ 64 <800000000>;
+					remote-endpoint = <&csi2_phy2>;
+				};
+			};
+
+			port@5 {
+				reg = <5>;
+				status = "disabled";
+			};
+		};
+
+		deserializer_2_links: links {
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+	};
+};
+
+&csi0_port0 {
+	status = "okay";
+
+	csi2_phy0: endpoint {
+		remote-endpoint = <&ds90ub970_0_csi_out>;
+		bus-type = <4>; /* CSI2 DPHY */
+		clock-lanes = <0>;
+		data-lanes = <1 2 3 4>;
+		link-frequencies = /bits/ 64 <800000000>;
+	};
+};
+
+&csi1_port0 {
+	status = "okay";
+
+	csi2_phy1: endpoint {
+		remote-endpoint = <&ds90ub970_1_csi_out>;
+		bus-type = <4>; /* CSI2 DPHY */
+		clock-lanes = <0>;
+		data-lanes = <1 2 3 4>;
+		link-frequencies = /bits/ 64 <800000000>;
+	};
+};
+
+&csi2_port0 {
+	status = "okay";
+
+	csi2_phy2: endpoint {
+		remote-endpoint = <&ds90ub970_2_csi_out>;
+		bus-type = <4>; /* CSI2 DPHY */
+		clock-lanes = <0>;
+		data-lanes = <1 2 3 4>;
+		link-frequencies = /bits/ 64 <800000000>;
+	};
+};
+
+&ti_csi2rx0 {
+	status = "okay";
+};
+
+&ti_csi2rx1 {
+	status = "okay";
+};
+
+&ti_csi2rx2 {
+	status = "okay";
+};
+
+&dphy0 {
+	status = "okay";
+};
+
+&dphy1 {
+	status = "okay";
+};
+
+&dphy2 {
+	status = "okay";
+};
-- 
2.34.1

