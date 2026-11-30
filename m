Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019274;
	b=ANwrTM3UaNPqV9TppTsZ9QVW3VugatzwUDsgzYXEJ3cr/8l425WnDywE/hgbhXx5el6n
	 eeb+JltXr3ck75b1gmid+z0BjdG17lCbzsnWfBtVuPgSS+VAdMxcdBuu3P5SEkLsubqtk
	 VS98HFy8Ckjp0XVgpwq8np8OCAkRYjZPjIF5Z/rng6FpYD2y8O3Q2PIl0gYR80Grnys9w
	 Ty0U/6Eb4nNWbAFH+pm5JKVkTFlXGlaji1vMnDSeN1YiXfsJvBsDUz392UsM6dtG1LRvU
	 +3PUbVgXzsVxBO5g84ZM0QvCPtzI/apjC0iVBcx1S9rm649OgrkkdP/AP8yW6uhd3sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019274;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jDkwwfsqI1TcqzoFyc3NPG4kMapNsl/NFqba6JQcg8=;
	b=xzcwdReXq5RaZVRVTw0I3FkZhPL0S9+UvdkocqqG8hFY8F84msEWp6mO5xjw/dORurnS
	 X4LNSUv7XmgWkq+BP8V3xwdEeuxudzCPYnQwI1o1+3LtCCIaJoIHQV9rp2cukbf65ethT
	 W+YRFhTfD8mLBlhbK2yn8qEIEk+fTK7wl2qn4LhDumpku7/+hO3teS7hDSwqLZAbsjRbE
	 Zwzg52VbzurtBnf5wR4w3ZTkajFlODCQJjYFE2c/1jkmaTDyX3rq5FlKYIVOr+CYIHSW3
	 hHM4L6SKbAr4JxqzLFnQrjP0Me0+j5rKXOUctirGa+GFL+GI9iQhfgSMd5yOaiKawig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZeSs5Gn1;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=l1BP7P1o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A024606A325
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A024606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZeSs5Gn1;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=l1BP7P1o
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HbVO754879;
	Mon, 30 Nov 2026 00:14:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1jDkwwfsqI1TcqzoFyc3NPG4kMapNsl/NFqba6JQc
	g8=; b=ZeSs5Gn1kyfRUPj0w8rYqbODQEA5Op+mfDLWa7m08XrjvXNP8dWhyv20z
	gP5rrElFTR5QoV9XnfZmCJDq0pnIHgzG2DH0atcP/n1/Es6fJwoCTdUSujJfAIfJ
	+ETCn7yyX5bGvft80iPEy88YFHCYm5nMGOOmi+M0b7COoY0wqte7M+dBclLMtlXc
	Yhmw1bH4lbcFSaf04fVi8IwaAPzqbqbGb81WFJJTIOKd7JVZOK8rCIfoIOWxZRlA
	bH0yK92GE3HIPTDo9PiVm/HHbRyA6hPv1cBVdjjqF4zLXGcHUsCd0YRGUtw1qwTh
	2v5oKbMlu3Pgv3v2qs7hCRa5b0MXw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j8gusbqf5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HOzuxFF9agkPG3yplcspUrF0/HocM7+buLXsLFs21myylLptV61tuxEwQgT0YsyhhHx7prDK2zaZuTYhChXfBB+wGGFVsaoxkoozSugEQS8j103kVcQTzkkw5Z3zt3zlS8zXtkifFebuVX54dK+pCXm9w2+EjQAFANlhiZ/0wzyImhGa8CHcvIoBF4lt0wME5e2w3JQ4caDfPwbPerSXaIV7uKKyG8VjU5UgFGbUCLv7QjtiHb0IlHkXu46PfGcuZphYrsFZ2uF+ErUN087VczV7bkarxs5wwfLlpDocO6/MaskQ3HELJLqsB/JWP+bKhXYrdsYgx7lcR5Kz6U5xAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1jDkwwfsqI1TcqzoFyc3NPG4kMapNsl/NFqba6JQcg8=;
 b=nSbjM7fKTcMfaoiZUm0xa1TF+eOFoTsb0Vz9W8z5p8c2O/NDVDeeEPiOOXUvvT6VXpPrKNgwTbgd1KwVEP+Evg4t/KIUpvVtheg8n/JWpNbeenacx2sk2p+NWjyfoynMWIbu9tPwTHvJIkH/uhta1RykaHZmXRo65EGynsTCg/4RlY8whxtmEhkMCtjTMheRF2jdkjtWlL+1sQhTFZBf50yp33M0hqIuyjL4yC/5Y8ONSmUYE3KUFxwqspkB3eEnPFXq1jspgGQbfgWRyxEDRK9FcyxEAjXno2uOZp79mayW3kp8DkN3f9rINOOyDKmEBQtdC2xrgkpCroQgYGsgJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1jDkwwfsqI1TcqzoFyc3NPG4kMapNsl/NFqba6JQcg8=;
 b=l1BP7P1oCYYlMuzbTZ167CIOmWYwkdALu9y2lQ8amMeL/gHvlOZ/QzxUDbgkRPNKnHV0u92fdYPjQ6r7UcXjUO0TGOxzqiLN6IHU2lR4dqfOynVLG+uj3QSW5HSI4MpzmTNyeSq6Twnhc2heFxx+Kgp2jf8QDMBBGxWuUC+642A=
Received: from DS7PR03CA0351.namprd03.prod.outlook.com (2603:10b6:8:55::16) by
 IA1PR10MB6170.namprd10.prod.outlook.com (2603:10b6:208:3a6::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:14:00 +0000
Received: from DM3PEPF000265C5.namprd03.prod.outlook.com
 (2603:10b6:8:55:cafe::10) by DS7PR03CA0351.outlook.office365.com
 (2603:10b6:8:55::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:13:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265C5.mail.protection.outlook.com (10.167.23.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:13:58 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:23 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:23 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:23 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTt3698465;
	Mon, 30 Nov 2026 00:13:17 -0600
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
Subject: [PATCH v4 04/18] arm64: dts: ti: k3-j784s4-j742s2-main-common: Add multiple channels for CSI2RX DMA
Date: Mon, 30 Nov 2026 11:42:12 +0530
Message-ID: <20261130061226.830617-5-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C5:EE_|IA1PR10MB6170:EE_
X-MS-Office365-Filtering-Correlation-Id: 0752cc8e-461b-4a77-97fb-08df4ea91f2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	HDfEOZQGpJC4u+B+X0gBO+6J4zID/ASrIYwPg6yR/xDEKCZFUZfsn8M40oFKBNsw1wzFIJ+SxDfII6O4UwMu1Zyt45PGjSGxcY85vZ3yohPiWOyPRTOIpqhrhlb3voBwaWB0eUFsqdQwGPikltrGyDR+5KypspH9Bjzqdx9KTkzO7E7EdB6SOwiFhMsnQZEK5Y062n8rLVvBrwny85i8E6rGjZhj4AvO1PmS9J5+VTHe8+Y1LzPO7R69/TfKAQgIjumbV8DAGeiMN+rN062+4NZOeysIaCgfoOkeZrZwlQdgxDAXkDq5VL+pw3HlPmSBvJUzRpSooas1CBxx29BcY6F2Mqyf9uhcCMvZAXtYmpaik13MaOIi4MVs8rkI1qoTxUVelHEn8maS5+hs9uXBB+8/jYvHtaUI+pAtK0U9vcPvecwsZCU+2XtzGRRz1JP66JiFKp53U+cSCl3V4Hk7ROvOUD7j7S3JfZkk6DYs7zi8DYmA1qCzgprp95rmAfrNsTpaxvIl6hiD/N2IfNYjiTvgN6jIwZHnzhCSNr9ZfVa/nyfW1ENXXili85W6biBKWz+mnz+cXGW/3LaTsobhZCnIwA2OokcXvrvlbyaU3FwNAvqc2p0fcBTsHZKk9Xb7sZeMRNLwoBflZ7UqnGg8W7MUV+nKxDJh/yClj2CcwbuK4OAj7zik8b7mrjFZ5UykniwlPm0GItWuCB1MmxrvZQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JrEZfzAwSqGDobWMkpCPMbiWTVwZywejvKstF5lmftF1qv4zLvq4WGPkkyRCq7jln24dU+X2wTLb+xB614rdiMwraoSlsI7jnXvfpiSgK/9XtCLP/TJ56/UC2hB2wikj0RJmcrV6W5vy6sT/zv9oiytM8pKG8oOC1z4R3BsXGG0hxZjHr5a3we2OS7NAV7vol74D92f60vsEzKliUmb/7dVchvXIZuQCJq5EZorCxDuNPbCYHsoCsP9hHTqB3aI9yr7Riv3tCznay1lp2aJJyuB6qg8hTv6XXY6tGPtMh2yid2StIo1OKAuyvpB/grq3pL2A9VjAfqW4n/lG+V6SRrDCveORbLythVBoF2WmbmQFlYeuF4FTdJ+qGGWIvJ/97O+VFXF5+8ntt8WA6QV8oX0lXG8g50oqjExYTIVMduyBnHGjou+ozWq3/g8/VESv
X-Exchange-RoutingPolicyChecked:
	Dr8k0/fp9K9NHRlgB4LdzkrzH+9fnVQkZV7o3L5vK6H9KHJe8GwniEcRsDWR9d4dEv+Qq2NiujH4UyxETamxrgqFvmiD1oUouAL2a8ENVFSpTCZN6BIDCu/AYMZFL8neezaS2/2um2SXeKBx54jIRJphc3lJrH4k7Yh5ylDiuFCM6q63+FVN5aFphZfEiOIAmgvEq1p75fMmvfycDdWUsg2AZqiLRA1/ekHqguHH/6Inb883SIqPbjcFkcW2risVJRchVxLF4tWHVY04bCRDQomp5ES7BgvOmmPgL1iXB3XQ3j+BouQ4Vg+F65kZ5i7aUUulGZbVegHuGmqwOnPz1Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:58.8252
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0752cc8e-461b-4a77-97fb-08df4ea91f2a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6170
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXy3tK3l+M4ZdL
 lKrMg02mCEiErObuUkVpeWnHSUn7y53vk1ibjfvy4TfGXAwqtfoGIG3j7mENUSj4DGBykQTLPQ4
 Yvu1mwprUwyb0JdEbMYo4GgjRLPoRak=
X-Proofpoint-GUID: Go4Mjt-hwUo4lPpsyy1GMdo1qrXK2LSI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX4qI3BNxqYtBa
 L2GjrHkSyR4288sWJ/k4OcHbj+1cPegJHZ6coQ0jd1e+zuNdv5pqV/+XNLDRTbR2L6nggDiIVSu
 /mvK3ncShlBIhU22ZONuQ+hUJ9QkWDlKsUkdqQoHt8oQOyeByoOlfZd5//ViuBmY+a6a8KsAwZb
 F1gsF2crLgc3uuX6sZkI/JyrlYu3pqfX2ekV/5cdwtLyL9fBAHUn0JH7+MQDWFSaLPrEPUrr0zp
 5JAVaq3SJNNZuJZWv3f1mQcv8UNiRp+P6Mm1S9ywdrIDVETdagcI9Xq4Yo7LrU6lTKRg+Nvmmw1
 F7iFxdQyarmmuAC2ECEbwduLSfbUBjyb4ISsEu93zET5krMUjsvWDN2WBmxxlExITpi0jecW/pw
 tHpmANS09KXvEpL1WMcQqUbFgDzx+Kf56ve5P1s69/175HVge/mexiDeYc2LQK62U+Bh5h6zJh+
 mua+Qt6qzzgymBm8qCw==
X-Authority-Analysis: v=2.4 cv=a66lZkSF c=1 sm=1 tr=0 ts=6b0d142c cx=c_pps
 a=QQ0Rro+ZityDt3mHPSrFtQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=slwZH6uN_nfNMSXhCksA:9
X-Proofpoint-ORIG-GUID: Go4Mjt-hwUo4lPpsyy1GMdo1qrXK2LSI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

J721E CSI2RX SHIM layer can support up to 32 DMA channel contexts.
Add additional DMA channels to enable multistream support for CSI2RX.

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 .../dts/ti/k3-j784s4-j742s2-main-common.dtsi  | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j784s4-j742s2-main-common.dtsi b/arch/arm64/boot/dts/ti/k3-j784s4-j742s2-main-common.dtsi
index c2636e624f18..4b4545a5af19 100644
--- a/arch/arm64/boot/dts/ti/k3-j784s4-j742s2-main-common.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j784s4-j742s2-main-common.dtsi
@@ -811,8 +811,11 @@ ti_csi2rx0: ticsi2rx@4500000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_bcdma_csi 0 0x4940 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x4940 0>, <&main_bcdma_csi 0 0x4941 0>,
+		       <&main_bcdma_csi 0 0x4942 0>, <&main_bcdma_csi 0 0x4943 0>,
+		       <&main_bcdma_csi 0 0x4944 0>, <&main_bcdma_csi 0 0x4945 0>,
+		       <&main_bcdma_csi 0 0x4946 0>, <&main_bcdma_csi 0 0x4947 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3", "rx4", "rx5", "rx6", "rx7";
 		power-domains = <&k3_pds 72 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
@@ -867,8 +870,11 @@ ti_csi2rx1: ticsi2rx@4510000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_bcdma_csi 0 0x4960 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x4960 0>, <&main_bcdma_csi 0 0x4961 0>,
+		       <&main_bcdma_csi 0 0x4962 0>, <&main_bcdma_csi 0 0x4963 0>,
+		       <&main_bcdma_csi 0 0x4964 0>, <&main_bcdma_csi 0 0x4965 0>,
+		       <&main_bcdma_csi 0 0x4966 0>, <&main_bcdma_csi 0 0x4967 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3", "rx4", "rx5", "rx6", "rx7";
 		power-domains = <&k3_pds 73 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
@@ -922,8 +928,11 @@ ti_csi2rx2: ticsi2rx@4520000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_bcdma_csi 0 0x4980 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x4980 0>, <&main_bcdma_csi 0 0x4981 0>,
+		       <&main_bcdma_csi 0 0x4982 0>, <&main_bcdma_csi 0 0x4983 0>,
+		       <&main_bcdma_csi 0 0x4984 0>, <&main_bcdma_csi 0 0x4985 0>,
+		       <&main_bcdma_csi 0 0x4986 0>, <&main_bcdma_csi 0 0x4987 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3", "rx4", "rx5", "rx6", "rx7";
 		power-domains = <&k3_pds 74 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
-- 
2.34.1

