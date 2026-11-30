Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019255;
	b=PkPy+Rd/jN7LDHbPPNw6hHhWSdXS2XCFr1MLs/IqNw6qUagxdvLhgXdj6cP1/nHHUicI
	 i4EJSFa5UQ5+uqKI0gua5OgRk3g44BPrDfd0q8grS8ehPqnJA451NemJ0laWbx7Y5YfME
	 Gx5bvXZmFO0p5BXX+C9HVk4Z/uISS4dLMmtuVq7sZ68WdFm6UF6xJ5GDSgSPQY6wMDvGK
	 OHoClcj9PYTwXAZwNaQ4m/y7pMYm2FnHO+r0pNlIrr5dcOj1MulfpCn8FFdQj8fmjMMfP
	 R1KlzudLZLnyXgswv2FQ6WY7DIcxlcZsAjvT4x/yghB4APKOkuFUQFZ8k0RMYXUtIzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019255;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ICqqHKwRDZrJbM/4uXzyXoocvfYxnIgQVMFD631sbTU=;
	b=tXYQmP9/byyYxwGjm2r6xBjR9ecK3GBge/NM039jN6jvUTT6nFcCIQA6baLuKUwnxQOq
	 cyU/7WM0TsDE2HWwp7ZaU4idJCxVyrCzLHleOlm/VeD8elOTwTx8JILmo4DuRN3kyHkrX
	 N3+gbACnQ3kLxVztHEpPZegsRB5G8YPJBA72V/I4X7kKidp0gww2DV+AXOmjZPwJZHIK2
	 rwz7z9mv2C8+P/0o2AJbM1WNlvQ2G5137Xuy6vZaioMoIFlGJVX0sFdfc2VXlddfN0Ogn
	 D0SpEaOZWp17l0ZwgWP/WRUcEWN41mYLLWMcErS69pJTDS7ns2fuae1Umv+VYl4fOfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DjzAAOwI;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SBQxA6QX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B75E606A32D
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B75E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DjzAAOwI;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SBQxA6QX
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HeqX1132861;
	Mon, 30 Nov 2026 00:13:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ICqqHKwRDZrJbM/4uXzyXoocvfYxnIgQVMFD631sb
	TU=; b=DjzAAOwI73zXZS56ReZ4oJw7W7GfvmKJIbw48dlLKPM+dHFDwMTwicWe6
	9/SsVIYTUJV3ZjdBvnYuviMR6qeWXPhyRZhT60ooYTmkP2cznrODx9GKVIdBZfgF
	4Mm3WMAvi7eQ/2hHe/sSxuegsfYyl3Vj0Ol7FpDwBUoEeQ5iK8ZHeCRCNJSI9O3v
	+mDi/7SkMkm0RcpxaA+NFFrdRyKqcXxTsI07Brq6frfnQpqh3Uj2IyfbkUOYJHQL
	BeRrdAA700utyisapowoYtK2RbSxh44NuaJL/nxOr7jn+OmzSuuZj5GezKcy/E85
	mWMKXatM9ZYNJV5TuWW+QTorxQiow==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012014.outbound.protection.outlook.com [52.101.53.14])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bwee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:13:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kzXw6/Hfm4c1GzI0GV8H1QBED9TgE7GwfudqNQQrbgDBeqKuAhKUPo4ieHaFN7fTnWrO+apuvDFvzsrhUy2b74oPK+EAk+aGcge/anlKcd8F4PrUZmdMTvvylHAA9NPMRfIIQDJjF54KDLNATYxXGmCoJPR1qKLPrALDwmvNT45EORmeVtCF1ILrG5c+bg6ZI/envOO9Xl+RBF+HbvAkhNCRlH7PyoZcCy9NsvBVkAv69Cya0H4ri2SEaE994LQDp+q475AtGaqek0ksK8UNC+a0JSE7YAEZbkOf1hHdJlLkSYOdaFW5N2Qc3Z6DJ+4vriNCTHexx+JP/IZYI0ekFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICqqHKwRDZrJbM/4uXzyXoocvfYxnIgQVMFD631sbTU=;
 b=Qn/a/mBAUN+7XYMkM8j4+UYJV2xM5cbTgvTkT5oCROCVfAwhB/QznPpxBCgB+M+NEH2dzqUXIlGpg0Euf8TjHxa5vuQnneKXGexuRRmXNTMHida4Wu3Zb9J+VNnSluuVWkSLnd3mzRhn65fUg8jbYr75AxUohh0a3Zyu7ZdPWH7Fwf32jj05B1JpebzEILBlEYEpjEQVgUpzEPHh120Ukr4MSgh7wqdJgHy1U880DCUcAEsIATRB22X/Fu4iOmqBOkSqEiSAaUj3ENn1Wyv8jYnJ9M/z+dHDmDSIoCLW2zLvuwoTRsOqJmFIt6hFsSirpw9Ws7KyAEnTCqJs+KGk3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICqqHKwRDZrJbM/4uXzyXoocvfYxnIgQVMFD631sbTU=;
 b=SBQxA6QXjJ/gn88a//14ZdPp0qxwjniub0dwRE0MfbfbJ5BuElChzFp9ax79kCHSy5T/9Son9nijsD3a32N6pMpqyYMrHhSmgO7DmcBTEwh/z8vR0M5gQcps4rI9DLxTVwgK+ImhRtS6DYK3+2ccSKh66FzBl7nXaChY7E1Q0qw=
Received: from BN0PR07CA0007.namprd07.prod.outlook.com (2603:10b6:408:141::24)
 by DM4PR10MB6789.namprd10.prod.outlook.com (2603:10b6:8:10b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 06:13:50 +0000
Received: from BN2PEPF0000A88F.namprd04.prod.outlook.com
 (2603:10b6:408:141:cafe::34) by BN0PR07CA0007.outlook.office365.com
 (2603:10b6:408:141::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:13:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A88F.mail.protection.outlook.com (10.167.248.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:13:50 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:39 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:39 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:39 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTv3698465;
	Mon, 30 Nov 2026 00:13:33 -0600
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
Subject: [PATCH v4 06/18] arm64: dts: ti: k3-j722s-main: Add multiple channels for CSI2RX DMA
Date: Mon, 30 Nov 2026 11:42:14 +0530
Message-ID: <20261130061226.830617-7-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88F:EE_|DM4PR10MB6789:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d64105f-5be3-4a67-26a6-08df4ea91a22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|18002099003|261009223027099003|22082099003|261022105027099003|56012099006|10067099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	N6cFb95u+WooLWGAZ3XVrpify5dhh+STsMaNCLeLKs+vTEMgZDriLqIEhOoIDyjkVM/pmN99E2mwmVwuRw02aXJEQ5sqyLqE6o6S6YMrb6o9Fo1q8XGL2C5mASAaTphEBH7UOBkKpNLDjVTla4wa5hHLhit+/rX0sXOUO9gIyKmKg9gGKgCUUd0X1TNujHvBJfECGZAUnEzZRTUREtg5fMm5O/mJtZcnW5UGgnHX19UbO5B2KiCqBLB0IjJvrVX8CaXqSdhujWUh/ylEC/nKHUklTDoDiLtbunzdWRVJ1G01j6ZXsiRIa775XIIBeol3A10EBj6DNBSaAvSzT3JttQLmHhsQXcj/9xJ/faYp65FuJO9t07k4xGNA14D4ZxZXFJGvOKv/ZBQiYR7lXTsr2eBJEidluhF8yoaLcZFvuQDfI83xp7E4g6zsDBNDvB3bMfgYZ/peTQT3Fy/Ri/lyUnjtl/Fxx5AKzMCCWgtOQFL/r962XDHeTHiqUnMDXS1okHenYyYI3F1TYncUrAYwNjqXbBWTtiIGrpXMY+cm6cyQ3edkbsrXxLVyaE9HqPYr7DFFOQ1y0KmiGqihlZq0A2hatyEi7aVqSlHonW/3+nNFBxo/1kDedlBfaa5+VHzTNIniS5i/JxoGrUMl6MqgKau+ENXAuqYepdqVyyyk7GCq8m88/8dVff30G9FVBmXVjEemRxH8TFjRIyMB0kPLLg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(18002099003)(261009223027099003)(22082099003)(261022105027099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	F9r+Nev8xolSexCt9jfgUFLzMoMZWhcJ00XNoWg7DIP4fLx4V3BchgL6oY4K1+wmufSUS2/KdEsi82SuCBkpU1iLNlrztJ+Zw/+jmCY83z6KxtO4LD2yFiySoZH2UFSHDhoGNtkRjtsweGsQGIT9AzOzIHncx4GGYw2oM97Tw0W7tK4Js3dkTeFfLcqtiaqUlVqp0T7IW/7V8/HdZH7NelNRpYpFoTzubmawNqZCQgs2mbP8reeG8rYO8P/zYbhFUUC4Mz9xjpBakpZWWG9tpnFfc2YirWc9t57nKbA0wfM+F1L1b06E9mpNu6QGgmuw5m3ZAsF+YiyEI5x5VOHvWsVQribi6qDFg1Fiv4CCV25i+HD1G6h8xtYpTSxEE25p7cfJ4EdMVw6NhIJhRwWwzt5Yz0tg4Uv0NsLoFVtWrJe/89N1ng5bEDNo4DmLpUJR
X-Exchange-RoutingPolicyChecked:
	Wo7M7K+KYRO6vKHiBBplHAU1RV6ZpoFEd80m84vMF27wAQRZ49V8hGD0UJcvkOvp8ftgM7u+/TcA4hv5g/vzoImrkvdjPdxEENrduZce2FDz9+X8Na9aLbmd+MFRPDkWTSt5yd5HqIWKuv4X4ahop0A/422S2iUiCY4KUNEGBNnbFbzVgMQKuH8Zdf9FCgs/oHo7Zk9MFu1cG4XpRxZ89FDZYS6bHNsNURndomtfoS1NSRiKw2S3xNbXAClN6bLcO5MejXwSRR20TCOf5XnDWTGzU7eXJYNo64g1Puo8uB8P2no2JSMdExJUdI2+yh+s/pPY/zB0+5KC3TbKPY34NA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:50.3640
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d64105f-5be3-4a67-26a6-08df4ea91a22
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A88F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6789
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXxp2j8U1e1Cx7
 yJkUeEfcCDw7UCu/+Jw6yxYdAVaaUFLH1U3eJojAUq2PzRymY6dM/tftMymOe6JilBO6L+hWNDT
 tOsBze3TYq0oE/SueNAZbH91Q824Gt0=
X-Proofpoint-GUID: KLNyQyTyZncOJpRZr_AIEhJgG9TWGqTV
X-Proofpoint-ORIG-GUID: KLNyQyTyZncOJpRZr_AIEhJgG9TWGqTV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXyskj8l9MD9iF
 NCvSgDawWsRhWlRN2acR3YZFqF+Q9F/ZNPFl6oaVqG+NpeTpPbXvOnFbwIJkVefpl/Fro2DDyp6
 cDnYmLqOzd2WeNubZg1u0iIsM814DF1UnPykDaqtSYU/kRqZGF69OuDUHOwiPVM63ls5q/RzUKJ
 utdDpBU7pFckh4KlGGkXRSHVqA+fEzpkjnoKrlCfF9CqGnk0UwoJ582bb7JU97cjjCLxbPEi2hj
 cpTKZI/A2GaOygQWAsOvoYfJ7B6Eqt4VYxZPvUSFIFY6Y0NMbAssUVTbWIWVNAi7sYO36cszw4H
 ZmjxTurMbg2Fc4S6mFkS7sxU+FdfJ2ddyMlmHzbTlJWRFIcyJZoP1oSM2F/kc+YMky6VeIiDOIx
 4FNdD6SQckTQ7nYqW4KCd6uKJjSgS2XoOGJtcblY1zV6hQobI1LiHBbQLqFk0MMyjrifQGySOsh
 dzStpSD2hXO+L1X4hjg==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0d1421 cx=c_pps
 a=XC7dmRpti89zb13hwgmGPw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=lWlUmI80TkwTl8jqF04A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

J721E CSI2RX SHIM layer can support up to 32 DMA channel contexts.
Add additional DMA channels to enable multistream support for CSI2RX.

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
index 5a5b9a1bfd9e..199c8652bcde 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
@@ -173,8 +173,9 @@ ti_csi2rx1: ticsi2rx@30122000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_bcdma_csi 0 0x5100 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x5100 0>, <&main_bcdma_csi 0 0x5101 0>,
+		       <&main_bcdma_csi 0 0x5102 0>, <&main_bcdma_csi 0 0x5103 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3";
 		power-domains = <&k3_pds 247 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
@@ -230,8 +231,9 @@ ti_csi2rx2: ticsi2rx@30142000 {
 		#address-cells = <2>;
 		#size-cells = <2>;
 		power-domains = <&k3_pds 248 TI_SCI_PD_EXCLUSIVE>;
-		dmas = <&main_bcdma_csi 0 0x5200 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x5200 0>, <&main_bcdma_csi 0 0x5201 0>,
+		       <&main_bcdma_csi 0 0x5202 0>, <&main_bcdma_csi 0 0x5203 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3";
 		status = "disabled";
 
 		cdns_csi2rx2: csi-bridge@30141000 {
@@ -285,8 +287,9 @@ ti_csi2rx3: ticsi2rx@30162000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_bcdma_csi 0 0x5300 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x5300 0>, <&main_bcdma_csi 0 0x5301 0>,
+		       <&main_bcdma_csi 0 0x5302 0>, <&main_bcdma_csi 0 0x5303 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3";
 		power-domains = <&k3_pds 249 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
-- 
2.34.1

