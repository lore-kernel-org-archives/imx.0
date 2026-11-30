Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019263;
	b=CwqdKp7JgDhAX+W0Hkdfpn3v9ZwUvRrjvwe3CQ2keZdjWFV/0Clo1dyRnb22xeTDLjlm
	 veB7O0wAEBv3nWPb11rbZoOuHhfQGolxtrpocfcOOkZVQt02FfM+0UIQ2CgSa2c9A0UdA
	 jFl3aP3GLGQsdqWcWarpP9ufOgn2gehWBTpR59pPkQW+O6fg19jwnqtJDYCQkWlR8UOEI
	 GAUBT5y69fLQdrQCNAb2sW0nN4N2jeG6p6G4W5QVCnq/4TaK3F1hGXQWa8UVbXXp9Dk9n
	 Kb9ApvYsSQ3kW0B5FsLfe+eU5u8/7/+JrHPCARP6uNsmw7yPwUc21TYnMSxL5+IMM/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019263;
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
	bh=epnRCcDfdBfHHOrHS/2w7ZC9iZf6pQlwNbl3Twyq++s=;
	b=0goFMRgbJCejDqb1jlX8Pdz+kWcJVmkINIrZ/YPdeH20Hf8cKykEy1RJ9+DScgTMbczg
	 1AYG+bZEpnXBi1zmmI4E9NyhlE7/mzD72GXyKpfWmlPCmizyIohF17VATzhWpAIv6/H01
	 zqfISfJGW4JqA8UBuEe/ilLPyQYkJoKoyGw4yoYWg20Rc7XXJueazBbZp6UtLfxN91ygo
	 +vjqAms86Wkgix97ZGyARjkYNcchXkkaCNSx0wYkpQ037g/LkokXzvlcvetBVFIUkdkz3
	 Mb4546uVvbO1culWVR9pzne/jhs1zSM9m5ebMgdM+d3rUrmPLwLYrbMwhNXmlPLMaeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iItBzzdX;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=edbKA07P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B01C606A32E
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B01C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iItBzzdX;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=edbKA07P
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HeqY1132861;
	Mon, 30 Nov 2026 00:13:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=epnRCcDfdBfHHOrHS/2w7ZC9iZf6pQlwNbl3Twyq+
	+s=; b=iItBzzdXBPBgvjyGXA6OEUYA9USHG+hrNEIH58I2PKOZq9LHJrCZyc+xL
	nPtljBxD7PsYnevTIL4Nbl37/z5d389cdxqE3tp/34MYx1mLYAcYGz2DuHLj1oD6
	t5RtiLJwxb6BkNW9dIB8vddVunPqXLU3cFomQXNu4j2wWmD4foWkjmiBsm0njxTT
	rSCDZnqcbWq/Rf9vRaDEnvZH3pesD5lyygY07r/mK0oOy1lXhRg3KSx2v1N/WdAC
	sUw3hyX2LvxEcgxhu62n7+MsjE0v+8j8YR9/w8y91qkxvtqbxuMo6Q4jKc9QuwYp
	NJ5opZNSrJEpNkkIeNIOxMVCwoN2g==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012059.outbound.protection.outlook.com [52.101.43.59])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bwer-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:13:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R1kCcxdoHTfnUbXHRiyHO29RHIlK5OVebSqytnnQj/2Bcaq75lG77Q1/frLjgsAe1xcSeiNUpnyeXMMpHkUaKuh2o5IiL+KfzCGAC+nxWmNH1exsAX8ZMiHsTfMKWxCvKmRKS/Jeqezy64nfpdJRowMkTfwudUgqOSrRDvGntaL1s88uVmUMmc8TLb8YVZdMn/Xk4Q5Tru9l+7jYv9VAlDwro58ikxjh7dvf+Hur0vJTHB3UHZ9xl6XjgVOQM/acbKJ54rB3YnJKnRTSnR+2j4izUU7rFkUJ79mSmwolNKcaZfCqZzTh9UvLkuKdxnU+FhpQZYNIggA57IEm2Zkerw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=epnRCcDfdBfHHOrHS/2w7ZC9iZf6pQlwNbl3Twyq++s=;
 b=J7sUFB1ryC0V1TVHIfF+vcLVH+0Bcdhzjud//pqBoip5Zr69qv/EFCy6Kaxobmcu/WXLeAUzbwUP/gPR8CkwMjtNbQ7GHsA8UxsIDde7SqJxq/ltik8IO9iBK+fC2LvK4u2/ghVHgxIbSuAIIuejqnu/SH+kpp/NQ2pYGQ51JiQxX80gighaMntDeUtcMnJvZLYCPvMzLYR6+aJNtKE5YolONjsdThXK1vsIqE83/pf6uH7O1kal86V/W0cEi0MkZW7OvGuaq4dunhn4DFIOxukngW3kf/EVRxrismGS7SOY+KSkmRtqLvOg+Gg4dtp+hwF79VacVzro0sJKZ15CaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=epnRCcDfdBfHHOrHS/2w7ZC9iZf6pQlwNbl3Twyq++s=;
 b=edbKA07P9h3awXovtzvPW/0mR6mGZV8aCtnQctpWTvRQyW+rGTLRuLMiTTK0jD1GGSQzkKzchcp96qfKvM0bwefmS89zYYJlX2diO1rvxO8rUtMqo4HYgoPo548zCPzyq4+fD4S/F24j1DY7MxeHb2Ze8RNm+/JnPkWcb3kaEnI=
Received: from MN2PR08CA0004.namprd08.prod.outlook.com (2603:10b6:208:239::9)
 by CHBPR10MB447142.namprd10.prod.outlook.com (2603:10b6:610:401::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:13:55 +0000
Received: from BN2PEPF0000A893.namprd04.prod.outlook.com
 (2603:10b6:208:239:cafe::1f) by MN2PR08CA0004.outlook.office365.com
 (2603:10b6:208:239::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:13:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A893.mail.protection.outlook.com (10.167.248.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:13:55 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:47 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:47 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:47 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTw3698465;
	Mon, 30 Nov 2026 00:13:40 -0600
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
Subject: [PATCH v4 07/18] arm64: dts: ti: k3-j721e: Add overlay for fusion application daughter board
Date: Mon, 30 Nov 2026 11:42:15 +0530
Message-ID: <20261130061226.830617-8-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A893:EE_|CHBPR10MB447142:EE_
X-MS-Office365-Filtering-Correlation-Id: b236e86e-f00b-469a-2c6d-08df4ea91d11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	Kbb1K89+l7myrVvbT7tbfjMTdjtwHPasmJ2BAuHTNPXffFvzRVmkxjYGWvhY/MIM8sn8j4E/a0FuE4H8KfS3qP+qI8Kx4rSLe0FK+XOv2NdVrdxHc1+7Uu8J+K4H8u7ic7inOeB1qCNurrBKAvNFK2woPzJTLPxE3YMU36aacegMTbUbKG1ohp/PiWPfYWTMXER2ZTE0d4mDIkSIbOO4NH1ZtKRLh6G/BisSM03HiMkKsqYcU8FiZnCjjODndZagPFkGGbTDPNFm/hIhwVLpmUuVZwGPz6xX1vf3pIkwqwXXareUhwZbc9gCLmuDDFsobKcaz+EYJF7WMaLXPg41ZQUsh8FecyY+Ie0hY2cKCnd0lpac/OlhvSJdBp3diQqZzTYy4lTK7e1SzTQVg0oejyUBNQzXvQCAzUcZO17j4cWS9W2bZfDA7gKiBKs9Ca5pPWhKqlfukAHNehbQiaWzT1lvLyzdyae0S6yvSw73q4V4UocsGXkTYGZ1LbVpEIstPspFN8hyC3z8KZoW6sHNRhtZQGb9qbPz3GDlnxbmNC7FLMHqsoEpmdqcY8Ib+WbtEm4L7WvYSov/6KYCgzpulYFyTVLdRgO/HVjsXSeGltT61wbS0YPP58laawaZOoAdl6YeBkMFCRdzedPi+Ef7hw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HfdU+xO0yJVKPgI+Vfd+hesRL5WpeTtYGz5ttHfRF37Y5WFMrOm7CSLunLKyilWHE+8YH48J+kOk69QPby747YCGyfYS/Cljy8SA3kXQWPn8hWZ4cJoPGNk5DEGoUIXJFc6g+3RujizVwCHYNVvPLEo4F0wvXZSJEr7ZPzBavkUbaZ5fMGWEinN6jFMzAupg9UnNsLMZrriSm+FmH4s68dsAtKKRAvxyT+P5GvmWuftQi0uwkoUQ+9ZH7JjQIL2iwmIXkIMqrWLfzMefC9q3JcOrRfTLerQ5UJDX7JU33261t308gKa71XLEfo5Bves0poz0Pc5lQCTNn0Sf3NvAqJssIYsPtdZJ7QHPzZIutDUDOJsIst7DUUDUuTAy7sQCbLboYvaDVeSuBe8UmPiJLpQdwwgCvg5PjgB8T3PodAAM7CgAdzoOeZ9D5OiKvf8Z
X-Exchange-RoutingPolicyChecked:
	eJzHpwoX2/cCQmq184X1atnPznDNddS5pBD28fkfaBw7dgzvYx4Xr6Im0d8t4TtIDT3UO85xWfLtA2D+5bjwJCjxATRg7qDo24Zpa/1JYRWoBBVb4au61zMYkwv5Dehgga5Al8L1kYbG6RlwxZpFgnFCEyJqz4K5w7TWr3dEC3yQtXIpsq1LANgahQdXC3K0BZR0hNFmyexSd07rqbzCo8fWGouTiY6/EAlyC9A5uxbln8nIRdyUvC7EgvsX7l6PDxmjyVkiTXQFalABAYod1xolT4AqNwV8zL4ESmJYfcf4lacLfeDZLoieDDVxlCGPph/R5IRbkIHADtffukis1w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:55.2828
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b236e86e-f00b-469a-2c6d-08df4ea91d11
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A893.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR10MB447142
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXzsdIxMvWmVcs
 x4fMu6wzW9EJVCddE8AvBJ9HeNINjeaiuu5+UxKzDzbWUnWBvoGNA+ZzibIRDBUpPhWHL/Jo+qV
 J63sTdLPojw1kEJ1uYTfIQp7VXv7ak0=
X-Proofpoint-GUID: YyoYEnKKOMmnzRlG8vF9-X8A6XSRKO1l
X-Proofpoint-ORIG-GUID: YyoYEnKKOMmnzRlG8vF9-X8A6XSRKO1l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX+h96NlZsKwBw
 48wcmuM9Mr9bzvaj525HVUBEPaeRMixw4uchRwrcjwaM5MnMjztlVut/aZkN7o6liZNIGC2Pzby
 OzVSHJTiY9Lx2FBZJeW645D7IgckYyxjqXBcIzJPosx1Jo9piLnaMt81+YztobaZ3PqyBn6Ms2H
 0j+Rd+WV6+ILWtPFhJzlj7xQjbpvs5tKDoUZLp2xGs3ksWvSf9pXGb7msQTAruwNdLNMIy0S1Cv
 CdMjgpBcagYRuQEBuT7P6BdBNQ7vASLytHUPq1JOnWLD2jPHFpzthRNPovtkBLHUm6xXG2h+kAJ
 jmWO9mCt6qca3udnkjPhQY+9uAZIrpoya/J7/NdoCzFNQe06PMXyH6+rmLdTukcZVa/fDIdEW+8
 CGbLV7Tkr+ONeDpUWIGQnSPb9G5MNwvQ9VLFirzBYPdcYqBN2PM7OlsQWutIMQiJ8dEB5dGwuVe
 bdUGi+NCpQXV/CjAiJA==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0d1427 cx=c_pps
 a=tVU0SsWZS/EEg8/MReKahA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=iY-8cndAAAAA:8 a=sozttTNsAAAA:8
 a=7gAdcGXbCpeyZ2MACgcA:9 a=spcmYsBHvreeK_59bKkA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

Fusion application daughter board [1] can be used to connect multiple
FPDLink-III based sensors to TI EVMs. The board has two DS90UB960
deserializers, each of which aggregates input from up to 4x FPDLink-III
sensors. Up to 8x sensors can simultaneously stream over the two CSI RX
ports on J721E-EVM.

[1]: https://svtronics.com/product/fusion-application-daughter-board-evm577pfusion-v1-0/

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |   4 +
 .../boot/dts/ti/k3-j721e-evm-fusion.dtso      | 172 ++++++++++++++++++
 2 files changed, 176 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index da654153a35b..813d4111e307 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -174,6 +174,7 @@ k3-j721e-evm-gesi-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-gesi-exp-b
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-beagleboneai64.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-common-proc-board-infotainment.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm.dtb
+dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-fusion.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi-exp-board.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
@@ -405,6 +406,8 @@ k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
 	k3-j7200-evm-pcie1-ep.dtbo
 k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
 	k3-j721e-common-proc-board-infotainment.dtbo
+k3-j721e-evm-fpdlink-fusion-dtbs := k3-j721e-common-proc-board.dtb \
+	k3-j721e-evm-fusion.dtbo
 k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
 	k3-j721e-evm-pcie0-ep.dtbo
 k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
@@ -506,6 +509,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am69-sk-pcie0-ep.dtb \
 	k3-j7200-evm-pcie1-ep.dtb \
 	k3-j721e-common-proc-board-infotainment.dtb \
+	k3-j721e-evm-fpdlink-fusion.dtb \
 	k3-j721e-evm-pcie0-ep.dtb \
 	k3-j721e-evm-pcie1-ep.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso
new file mode 100644
index 000000000000..b9fb93f3a9ec
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for Fusion (FPD-Link III) board on J721E EVM
+ * https://svtronics.com/product/fusion-application-daughter-board-evm577pfusion-v1-0/
+ *
+ * Copyright (C) 2026 Texas Instruments Incorporated - http://www.ti.com/
+ */
+
+/dts-v1/;
+/plugin/;
+
+&{/} {
+	clk_fusion_25mhz: clock-25000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+	};
+};
+
+&main_i2c6 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
+
+	deser@3d {
+		compatible = "ti,ds90ub960-q1";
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
+				ds90ub960_0_csi_out: endpoint {
+					data-lanes = <1 2 3 4>;
+					clock-lanes = <0>;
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
+	deser@36 {
+		compatible = "ti,ds90ub960-q1";
+		reg = <0x36>;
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
+				ds90ub960_1_csi_out: endpoint {
+					data-lanes = <1 2 3 4>;
+					clock-lanes = <0>;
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
+};
+
+&csi0_port0 {
+	status = "okay";
+
+	csi2_phy0: endpoint {
+		remote-endpoint = <&ds90ub960_0_csi_out>;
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
+		remote-endpoint = <&ds90ub960_1_csi_out>;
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
+&dphy0 {
+	status = "okay";
+};
+
+&ti_csi2rx1 {
+	status = "okay";
+};
+
+&dphy1 {
+	status = "okay";
+};
-- 
2.34.1

