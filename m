Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019331;
	b=X64QJoxBUCRfATF2sgPZrSTzXeDEAqbtmqdQjQb0YW0p8QSsTg6WuaEsdCQN6smbQecQ
	 DmQT+OWlY4io4/XKT76pyJD+M1qW1PhKU40f9jQahVGV6Jwj+RFtwLw0g7y+WQuh6Ca8J
	 Jk6B0CLMyr3AGymkv4x+BzUXEwB61uyK8ECmNzt60Cfskfb4fBy7D/sBnpom9NpFk2D73
	 O0zry9b53PL8IraeB5tEtoAkXEr0FvdJF7eFCagIkhEld0bUvJZvmWfHuNPulZ+XfnSFe
	 9uodQH/FwsjHU06i8lgQYhdhFSdnlr5m+VgpuZku1tkFecwF2m9dYzGnV5ZZ6EatJ8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019331;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gmPN+6WqzLrFJ/baHxq7LHHez0gkEiOG/5NhFy5uVi8=;
	b=FAybOfyauxcF2mejJ2wbBvuJB6IK/zGN0Q0/ghYxCMnon69HBSJnuHXosRkB6D4yt9su
	 0DP0r65tXtfqSPE0qfyT83AjqP2POHBnD5if1jad4QYtaxpIPUaazqsaOD5xe40ZWdjty
	 CAJkKvj13r9/pYxNyct3pWaygSg3zyTmfJmUJVdDOrvwEBFhW2YHKbV+EBuI68s/nGDPg
	 yMWOoQTC5TR7aPxqDrf9xfg5HN3JXsDaF/dC8UShvwgMm9XBelQlWgc+PsKKFu2QICqYo
	 22GXJVhRqpYr/uh+Z7Xze7PL9osc0B4ou+Nox5DVer1Q0oDb6kLiKPicWSiClV/9Xyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="DhHgju/+";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yu7XYHen;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD700606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD700606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DhHgju/+;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yu7XYHen
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vg18551225;
	Mon, 30 Nov 2026 00:14:34 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=gmPN+6WqzLrFJ/baHxq7LHHez0gkEiOG/5NhFy5uV
	i8=; b=DhHgju/+NDT2zS47yhHietlmfkfSmF1pCo6+ECzAG811UQ7ip6OkrAgMg
	49tPYtM4rs9zrkgYoZIsprvAaluAOnz1Jky6tN2wDeJBYBJGZzcdbvrMbef8aGmj
	QkVVuMW2ALQxPTp1r6YEGw59SnHmCAKCu1zTcZThmJgz1tZfemD5F/vqEup8uvr6
	YJYs9B+F25CIy2S9sQnnu/o/xdNOs1jXoxlGHkGV293/aOiJQGNcX0LztM4zEB/z
	hn78Eytjg3eTmfJMffTSHo5AdCpUhXaN5VEUqq1NH6ENghd7xMOsrfmT0cGYAIq3
	Q9KqtaZ5Ayd0w7ANsGQISPt18PPug==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010028.outbound.protection.outlook.com [52.101.61.28])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg2sp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XCF71cnAxYxITDcuAlb45TgBvhSNn5kZymI5VtekcrYI3g6+rLdP2a7cUmimG+teYbzcVoebEKW18cSsNlVDleFvY3V3FO+wCwGL+nZw5pX1BGHPag3Z3e+CajakPxaD7+6xeWCQ5C5yBNp96mmA+keWeRaic7BZkgZhdf9lqsJTmgCwKPsmPv5PFpvQW4gHk3F84MbxwX7G638hmT+FDm2g3yqQCljcwQrc20s0Vpsrq0zpoLKCV8cOezJOo8UjIqHTKOOxNMUwXHRLKm93yRFeUebyJAucZ9XhL+iH3K47061DHsZ36P2JzGoX7w0KdHzHwyfFyDkRhdCR56Cy8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmPN+6WqzLrFJ/baHxq7LHHez0gkEiOG/5NhFy5uVi8=;
 b=tfz7d3zV4n0ea3rsum1y1pvBgh9ZrhRuuoQisrOJ3Ns7SrPcilthsq+6snrevw6aEakzLO46AvsZNfmJNX58gTI2J3BxVX4UbuP4OL2UheWQJ/fVUhrMse5+Om1/1duQLuu2HDKOj+l8b31MM8RpiSDEs1jgYCy3dTbV6ys+NZsnyRAHcf/AzGGAgmRaAHAK+UQkLLnPLNdHbv8mTySAerzMXCAXgQT19YUtmept2fHKEXPHlt4Okj3vzyzTPlmd0L2GWvDWaPhgn/pDz9a0LYeKWYeenHQ02VNOaC+IlX9q4yQf12dOHuKCsYlW3I2NM715IEv2LxTGNOWOA70x9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gmPN+6WqzLrFJ/baHxq7LHHez0gkEiOG/5NhFy5uVi8=;
 b=Yu7XYHenbHCGZpRZpdIposQ35WEJPtd6pRHwf1+CmVbAtSkTU1q8udt/vJxlefcUlRQJXof1Q17CF2HijEjVRwWP4NXS1TDudWJ/sMzyRVv96PkCU49pcA0p1s9pJ4WwLEVDzm9GFmHJjOzwEQEgQ5DPC/Wsu+BxeCPO1QohnrE=
Received: from DS1PR06CA0002.namprd06.prod.outlook.com (2603:10b6:8:458::8) by
 DS7PR10MB5197.namprd10.prod.outlook.com (2603:10b6:5:3ab::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 06:14:30 +0000
Received: from DS4PEPF000001C1.namprd21.prod.outlook.com
 (2603:10b6:8:458:cafe::3e) by DS1PR06CA0002.outlook.office365.com
 (2603:10b6:8:458::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Mon,
 30 Nov 2026 06:14:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001C1.mail.protection.outlook.com (10.167.23.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 06:14:30 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:19 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:19 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:19 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU23698465;
	Mon, 30 Nov 2026 00:14:13 -0600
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
Subject: [PATCH v4 11/18] arm64: dts: ti: k3-am68-sk: Add overlay for dual Arducam V3link fusion
Date: Mon, 30 Nov 2026 11:42:19 +0530
Message-ID: <20261130061226.830617-12-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C1:EE_|DS7PR10MB5197:EE_
X-MS-Office365-Filtering-Correlation-Id: 0aa90358-79db-4301-d3f4-08df4ea931ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261022113327099003|261022105027099003|261009223027099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	AkKAwJJ0oJKJZgqUXE33MX8Enaid8gWK6ELmQIvyiGtKHdImPo7Kujzq9DJeOtVdQVJei3v+7RF+lzr3GVV1vNqfYdzKFIvn7B1ZL+Sac7vcX1Ohuv/SZrbLzxgJJxIjjFlIql9LXZoqDoCsTIqPhlwFY97ie9KCpRP6u8g0mMggBxRk5NO1VZKvROVcSR2ifqTHXTvS7Z84jhZloZTCwoMSrXhQDgK7kbkoto7IiR/MzGCGBoXGQdldIUVR58JYd7GBAdC8P76ynpYvD20Om4g2xFpqj0qknepTDrGbn6R8eWPACM1g9PrSccoC0aeyyUdxr/wd7R89cfMJ2auTmVZGCDOUlhfq7rkPyzECPYiPt7ObV0pBlzKERzc7U5DQeIyciYdwdCjX8SytyhQuHEDe8wf73zRolyXVFgvZagOTbreqaYg7OpR1QZJF4CGQKjP1JwYM8vhjEdwtfu/fkqSTZCHd9f5Yj0iBZ1DYdpsff94f6OXkivyqRO9ED7B+hnQjzo0blIrmEGFr2xMZDYwYt01MJeSBzQUMt4VRK7AC7yeDA+JRmjiIU7h1XcYj0Yr6U93lAlrFnP/FB3xdStgfBOn2G2lxFlI70v2ajOUM2MSxRvgqbp9sNkKCxHqPAAkf3z0N+HDKq0d3825tjg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	D6SZWEp+/AD50Zyu6BIYRQcqy8sCBpru4qL+i/VB444uPLrTdiwQ6trIy9M+1ST2qDv0DJG4HMk9xvkafHdoSMDaESZCHAVeGOdLpk0A1Rff7m4injKrwBxrcyI2X71CN3cI5azYP1Cfqo+ge4BfHiXmGd8+0Vcv/sPoZCaOWYVaLHW2EaQt0Q4EDzUmRRFwiJmjt/EAjz2UFU7/TO+Ow9ZTGOn5Xpfm/eeGP1rhtKo/M7eIFBfhWx4Rpij5P6dj4zzZkE5jkzM07wIc1N11gVD8F41JTUTi8VIlW5DvGOqudYOX4IUvmSGD75J3psxDz68qXjdMY91/1iVFrRvPUl0lmhgLjcc1qyY7PB1Z64nkS5x8TT/31PkoCLH5MrsWIVURH5e1k3F/UhfA9xwigodJ2V31DO500Ft+xkESQ9yiF5XAXDKM+wVUulZvNERO
X-Exchange-RoutingPolicyChecked:
	AlshgwRv2Inq76Gnmdkw+8sa7/55OW7dYWHWkgn7KgKWnF+9p5nrbvZbEMK/uW5wP1qabrhwUlErYatmPffwpyYuHCAhkxnXgowfWeoNxzSk9FHBi/5nJLhoCafefivUfvpP3nAYUg8oMiZme0CHPBT6Gs7+WdvVHp6GkAYtpNDXzvNKx56nszWTCKN36G2biKR/cV8uGFEGwOmq+tXnTgadLRPL1Ee4EX3SWoGDoGTZXXl1LeftLxhvmbiSzcAQVp6GpnnYq7EL8ZIraYzekXF4EVm7sr+lSPGEcSbCiiQOBCsnnsnvVMltz7C+50bn2TzdlfMRDZD+qVw0qPTfcQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:30.3004
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aa90358-79db-4301-d3f4-08df4ea931ed
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C1.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5197
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d144a cx=c_pps
 a=zBqzCUVTuw7ADAyXD+R5NQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=KtRVGM7OAAAA:8 a=sozttTNsAAAA:8
 a=Me3zt4t8hVSPujjKYl0A:9 a=fO9at-cOa0qPyS5aOM0m:22
X-Proofpoint-GUID: u39YhFZlpvBqTRmE10QdrIVy_D9iaDw4
X-Proofpoint-ORIG-GUID: u39YhFZlpvBqTRmE10QdrIVy_D9iaDw4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX1hOPrBZLpaPh
 rjo6Tj4lBNzXvek2Id9LdfHk1tqpikpD6z0Z2lDEmJhmXvl399M79/ICkXa/8Lj01yictkqjodd
 ojTkhf16Sve2w9+UaCtDlJl+9i/2pwY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX8DRSW3fy3PN3
 rbrfcKZyUrFCL8exv7tuezogG/grlAst9Qu8f91mrhujWXmoXoI1aVMt9fFdUxifTqmES9igELv
 PPuRfE7gMQB4jIUq2yt3iEy0/4GIjjA4V3KuJ+Z9H7OahS3/NJcRMOm5WYxd+GJEtNkfkIe0/iS
 tbR6IS490x8SpWQvIcVxrqlf0dlrULprPOLIX+ZDrhxs8/rirh9zPO/E19LQJo6Pujznjolr96F
 vZU8K90rpwDIyVLbCCaiIn4S9oyFblwCckN9tEkyyDNo+qcq0Ynlxp8o1p7xUrwDDretomrnMz4
 nc1aDRMUHJSX9giWId2GgD5XYXrPbtDbn4M98OpiU2X8L9OLUGCBI9GsP38lxQz94otilzykySf
 +3qyF/M0Mdnwy5ZhoN5z4ztDWD/tJRPaqZxSMpO5lMLhwJJ/7t7TiZKP6kErLPvJov5feFlLtH+
 VWDYqMgyGM6y4j3SW3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

Arducam's V3Link mini fusion board [1] has a single DS90UB960
deserializer which can aggregate input from up to 4x V3Link (and
FPD-Link III) based cameras over a single 22-pin FFC (4-lane) CSI-2
connector. Add an overlay supporting two such boards, each connected to
one of the two CSI RX inputs on AM68-SK.

The same overlay can be reused on AM69-SK and J721E-SK.

[1] https://www.arducam.com/downloads/datasheet/Arducam_V3Link_Datasheet.pdf

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |  10 +
 .../boot/dts/ti/k3-am68-sk-v3link-fusion.dtso | 184 ++++++++++++++++++
 2 files changed, 194 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 01b9ed1c01b6..6702f17a031a 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -196,6 +196,7 @@ k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
 	k3-am68-phyboard-izar-pwm-fan.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-v3link-fusion.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-common-proc-board.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-fusion.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-gesi-exp-board.dtbo
@@ -380,6 +381,8 @@ k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
 	k3-am68-sk-base-board-pcie1-ep.dtbo
 k3-am68-sk-fpdlink-fusion-dtbs := k3-am68-sk-base-board.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtbo
+k3-am68-sk-v3link-fusion-dtbs := k3-am68-sk-base-board.dtb \
+	k3-am68-sk-v3link-fusion.dtbo
 k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
 	k3-am69-aquila-clover.dtb \
 	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
@@ -409,6 +412,8 @@ k3-am69-sk-fpdlink-fusion-dtbs := k3-am69-sk.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtbo
 k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
 	k3-am69-sk-pcie0-ep.dtbo
+k3-am69-sk-v3link-fusion-dtbs := k3-am69-sk.dtb \
+	k3-am68-sk-v3link-fusion.dtbo
 k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
 	k3-j7200-evm-pcie1-ep.dtbo
 k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
@@ -423,6 +428,8 @@ k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtbo
 k3-j721e-sk-fpdlink-fusion-dtbs := k3-j721e-sk.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtbo
+k3-j721e-sk-v3link-fusion-dtbs := k3-j721e-sk.dtb \
+	k3-am68-sk-v3link-fusion.dtbo
 k3-j721s2-evm-audio-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-audio.dtbo
 k3-j721s2-evm-fpdlink-fusion-dtbs := k3-j721s2-common-proc-board.dtb \
@@ -516,6 +523,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am68-sk-base-board-csi2-dual-imx219.dtb \
 	k3-am68-sk-base-board-pcie1-ep.dtb \
 	k3-am68-sk-fpdlink-fusion.dtb \
+	k3-am68-sk-v3link-fusion.dtb \
 	k3-am69-aquila-clover-panel-cap-touch-7inch-dsi.dtb \
 	k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi.dtb \
 	k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi.dtb \
@@ -526,6 +534,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am69-sk-csi2-dual-imx219.dtb \
 	k3-am69-sk-fpdlink-fusion.dtb \
 	k3-am69-sk-pcie0-ep.dtb \
+	k3-am69-sk-v3link-fusion.dtb \
 	k3-j7200-evm-pcie1-ep.dtb \
 	k3-j721e-common-proc-board-infotainment.dtb \
 	k3-j721e-evm-fpdlink-fusion.dtb \
@@ -533,6 +542,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721e-evm-pcie1-ep.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtb \
+	k3-j721e-sk-v3link-fusion.dtb \
 	k3-j721s2-evm-audio.dtb \
 	k3-j721s2-evm-fpdlink-fusion.dtb \
 	k3-j721s2-evm-pcie1-ep.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso b/arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso
new file mode 100644
index 000000000000..667c7e1edae7
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso
@@ -0,0 +1,184 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for Arducam V3Link UC-A09 board
+ * https://www.arducam.com/fpd-link-3-cameras/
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
+&csi_mux {
+	idle-state = <1>;
+};
+
+&cam0_i2c {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	deser@30 {
+		compatible = "ti,ds90ub960-q1";
+		reg = <0x30>;
+
+		clock-names = "refclk";
+		clocks = <&clk_fusion_25mhz>;
+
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
+};
+
+&cam1_i2c {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	deser@30 {
+		compatible = "ti,ds90ub960-q1";
+		reg = <0x30>;
+
+		clock-names = "refclk";
+		clocks = <&clk_fusion_25mhz>;
+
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

