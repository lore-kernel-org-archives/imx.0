Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019330;
	b=HwEXtANPbVEsJFb8M5jtbIh9NC9DnMj+ogwCitXSQxZl0yzrVlKlLxGfwBdEOHu/rXNX
	 6mVX0CnIjHr6Lw4ArJHMfFvTGCymrMgutKIp/doSb+f1qs4DSKsVCAl5q4vcPCiwpTrDe
	 rJuLHJsil23EJg0Lct1VMooeKpA4ZEuGL01oVpClK/bz0ru6YAeeiRkUeKItJURzpfr9U
	 ctq360DIoPS+B0GBMsPVlFGCDDTKz4P251dHdJRVfIzUVbuRX/gKhD5m52amMjErc277D
	 erKO2L6rQja6nq4YB77io0YMQDnmKnOL3HSa+9PdaP5+toPA+kYiuTcaekwmG9zHrXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019330;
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
	bh=EXqUOugn3bJa1p+0XZ+9afkjSqQ3EyB/X0x084AQmIQ=;
	b=MNExytg2YgPuvYlGz1BE1smOit/QA5btEUusF0Ap/mrn1BdQpKyhsMRGrlPGJ2GQ54uK
	 qq5MDshyhSFHZUAMmigCEZBFObONcRNBgZBIfnXfgkKtcVCHtD/pEcrX++kgHMZXS9f5j
	 uaDD3E3WihW/Ixo9EGRBq9LIi/ZHGGV3yCnG5T2DZDNiS6AgDWjQiV2Pbioc7E7moocDi
	 HK2wowGUD8b0jCCu8fLvWJE3lIfKULgKXcCZCJYGE7Z5BON9izLeZPzqP0D6GfOQU2SbM
	 eCIaQoqi+SjaFmggCvm+sEa+Hy5W0FojyZCUJvFug0vhQ2TSbgBZ8zeHbR7t/tyThCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YV2vgSL0;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=C5s441yv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21E9606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21E9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YV2vgSL0;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=C5s441yv
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HeK71132860;
	Mon, 30 Nov 2026 00:14:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=EXqUOugn3bJa1p+0XZ+9afkjSqQ3EyB/X0x084AQm
	IQ=; b=YV2vgSL0kEJu7VINrvM6g/Om7NvRqn4DZKrv9UB/eXiBW76I0Zs5BT0wY
	j97NFlhW3uPkcWu4z5ElQspusXdusgi5SEHlOUvPzm3AGCayeo4VjVBgnqFpy14K
	EZpS8ATOmH6q5oF3zmcP1Slg2LPV6qimRIRX15L2i0YZ85Yk4jzKBg9oxYK2b+EB
	FxBei3Ak9s2riN0F1jMPqVSE1xo+XWandx8JlCdSImgvK7uTTvLyi0+aEqgQHAUG
	WrISjrGywo/8qij0AlzqDt2/oRkbbo/f7I0TpmI7T+u7ZVRFVMVTq2wFVqklAYV3
	RsK7yj7e85YZl6uzBqwiFBYNDZGzg==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010034.outbound.protection.outlook.com [52.101.193.34])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bwjg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:43 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uqGk3ys6xMqt6BxBUkOugPUUUy663frZ3wDAvJCf5uf2EuI+bgVFdJA7hbpPV+aKGwba6K5+A/Pd0A77S5UquOrjbUqjoMgWHxfLG9B0Gh233DKLwDR6a647PhOoOYby0BtDdala1std5TublJuiomrDm0rXr3fsXdzofycncM/s3mMT0B2fA3YtQeFEob7WCH4BXzdnveq7gRrbFCjnwbaltKgIgiGOmqgEz0f5gkB1nuO4jm4lqrbnZNQpLNm8TD6N9ZEuLxr0a20bVXwtzAyL44tEFnm4sIt1JUzYm/GAJz1F7QKbRy0mfzRDi23Ewe8wC76AO5C3V4zkxlz8iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EXqUOugn3bJa1p+0XZ+9afkjSqQ3EyB/X0x084AQmIQ=;
 b=FxXhMb8dEnldJrFWC1VfEvQ8946jK6r0zm2DrIyk0dwB8ssmV8ktylo5ZReUo6Bj/veGl4wuECwJEKWvwZD2bVsEaZJLueynnIuiqL7GzdmwzAGPcCV1NhYdClVPTtuKR1KkyASSS2LoZQxeNJYZYjrNzuEhItIHINZq/dAoraCcPpfEuB2AEeQfJEDo4PqxuHOB/BPO6QY7kJfVVGZ4g7P60UbjiPX5SDEPwZzMJGk+G8XqTTWrqBWTwCIoClODwm3Hhb3+ewIlq7Zitqnxs1rTh97Q5kqEWudxci9r4p3aGKT9qr0+wz0p/KItzi5oXutKAPhGJ35G/1MN6X3KYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EXqUOugn3bJa1p+0XZ+9afkjSqQ3EyB/X0x084AQmIQ=;
 b=C5s441yvGzFp/HJO755hGbC1uDHZeNIOEoiDWq001gLLs+fuImoVx+QVOqap86qK3+jqKFrZ8uy1TUAugfz23gvJSQ0FtFhZ45U44yxNd4q4umikbYRPrYKjE2+or9Yv2up2OZzG7UU3ONF5NQ+6IiNSXHvU3hLQGH6DMKmS47Q=
Received: from DS1PR06CA0003.namprd06.prod.outlook.com (2603:10b6:8:458::10)
 by LV2PR10MB997776.namprd10.prod.outlook.com (2603:10b6:408:378::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:14:41 +0000
Received: from DS4PEPF000001C1.namprd21.prod.outlook.com
 (2603:10b6:8:458:cafe::4a) by DS1PR06CA0003.outlook.office365.com
 (2603:10b6:8:458::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Mon,
 30 Nov 2026 06:14:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001C1.mail.protection.outlook.com (10.167.23.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 06:14:41 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:27 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:27 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU33698465;
	Mon, 30 Nov 2026 00:14:21 -0600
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
Subject: [PATCH v4 12/18] arm64: dts: ti: k3-j722s-evm: Add overlay for dual Arducam V3link fusion
Date: Mon, 30 Nov 2026 11:42:20 +0530
Message-ID: <20261130061226.830617-13-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C1:EE_|LV2PR10MB997776:EE_
X-MS-Office365-Filtering-Correlation-Id: b95bc1ff-deb3-4a9d-f5e3-08df4ea93850
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|23010399003|1800799024|82310400026|10067099003|56012099006|261021121427099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	dcuhC8tWds5KZ0QFRmg1dMvVX9dS7y6k/BoK6LLE2yQoulhYozB/PI3M2KCMl4d+iDsLgS7yah5kV5wP6wju/eEkdugZY4dp28QAtn2c9H/1EOwmwvX4Q++Vwh716MyUJkPyHkGE6XhiVzP9Ybir/+uXsXCPFmvyLxLZq6AKqh85UYsSZKNF/5cSGXS1Mvn4Go7/CCxf+gNuf7es8ZezomPMOQWLHRRNVL9eSBGjkX0pOzxFoDue+tXouNISdjFoWSTkZ563TS48nJjj8+FQtemn/CcUWBsyUuqAajnUxwf5bUrOOTpB9eCOJ+rw9PwV+GG/mgsAFh9ZG2l4JAcprCDVGsdgn27BneRh8NZzZhUuPNVih+W7yuOjYdFVsiqlKoStnv6Jkaj87eSsRBaUYJ4GivMErmremU8YexTCQZQ4dg04G+jPcKJC/ylTN5JsGwq7+s6USXy8c2jNf2yZMyvMKLcMYORzjsVVkFTvymrtHGv6GtBnpotDVlepz7hr7p5vPJKK6d1j/jxZ1mWOa7oH5jtyuaG/7PQqgyPqEYbvKahT9HGgxAUS0j1bHeoBduF9WP48BXgB/jIkW4AeMJkxX0NpeLCmSEAqdCtZw3H5vCOTsqGSrHOtqd2pBqgWMqZVybqS3883YItxE5yHKQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B+UyieZp1F/nFyFw46kXD5qqA3QNdxxex2enx0bwYHcIMUmuFrOIvhj6X2Y7ZfuNSGXMG79EonVJtEt69jJlqZ4ospF1Vc5GK7iBHHSH1TRKmcueYIc4IzkRSPA7/70cL6V6YOzzJ4kStkTUlMjsDL5aLy/gRrvO95PaAkbwiNfI3RCSK+fVGsehv5eemXCfh1z7/5hDFncb0ZmeDAbQNwm/8HaEzZ0bWFbxzqMRY7jJEIYZj+Wg7mlQAHkCoHK5ywRcMsW698E0FI1A4v9ubrofiZSbjaId02GMrvSLgubURl8j/py2I37fPpUVwe9xufDvYjCDW8jZ59YO6eKrWFek4zZq+FQmrnB0dRfBdBIpI2ji9CmmU5ADmpkeFwJdm/wgWZT5s7kwb79wi8cUrvxbu/wxlXhsnodU5y91Kik2qNKDIabgJf41rUZaJetJ
X-Exchange-RoutingPolicyChecked:
	QgPk/ZPYrX1HOB6LkzjVkAqfmFhUclq3XGITxVqoFHklvvDKT6eQ4xpB6YN7OWbkqzxqZzZP3b5eYN0lCAs5gx7qfuWBi/eXJlJX6CeNDPD1+xb1wZ97P7vfW+KiAIkVLIOgYvuJItWAHbXtc21heqtwQ2YSy8JY7oeyh6kNTs111T05sMs9vuOXoxuK9Q4/iFm66Qn9yUgNe7godx/5MluQCHBtwOxgI2AM/P4sCWDKIIPC2SOEQt2rJFvnpIZ9O8IHbBiWsXi/Ybg961ZBNZXzO+4xAvkPs5mCBZh1ktCZnLsKJVgk6jiQD7t7VCkgTuvf8mXWma4Vus3A3CnKUw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:41.0168
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b95bc1ff-deb3-4a9d-f5e3-08df4ea93850
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C1.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR10MB997776
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXyzNGpCtUCm4R
 TwPLGOnvqLgBHHlr+8M6tZ1ZzLnmU9rKbVvGBasKRoPjquXDFT1p7LLhQpwuWvJ9FWZ+rIgh1FC
 IkUVrZLwNx/CzTptHPr46q3Vm0a85pY=
X-Proofpoint-GUID: ptF8GJFUoVGIwuOs7l1-sNd4OJU0_4Hd
X-Proofpoint-ORIG-GUID: ptF8GJFUoVGIwuOs7l1-sNd4OJU0_4Hd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX02IyUeMqBW4+
 I3lX2ghjzgQqW6BCUnNgq8Ao/++vJn1lMDMqaGVqgP65RwE6/OdYprJVVC7E2LwG6/T0oeJdVA9
 7J3dk9958PXd8zXhKyBcR7dAKYkekxRsQ3MztxuIXr02bpVkE/OozM5GOmkN5OmT35lxOWasUnM
 SIcAFdAfk5nxrF+9VSgMCVA9OIGGEYKHlLSJnmJBDuqAXOphGdcFIMYiDSbtI4biomIGVramZ11
 y4t+zaYDa/+KsQ4u6XNlPqFEN3jWnk1f1AUcbMlfY7/1Qzq8enlEUxIGlxntBpFY/Z+0WDh2rpm
 ONrDYaGQeBXQ7QS2DCtc33f+CyWR0Nw5w2UZFV7QD7uNLWHLMZaRG+MJ71VbCmGPw2s4EIJ6+KL
 5cJpry/6VTCCeu9+R+AwGq5HvtXgKXxfciJgC1Q0inn3Sc44L11qxg8DrwNJgzRGeg9Wrza22DM
 m4qReeqM56BQO24Lyfg==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0d1453 cx=c_pps
 a=KwaHDfl+Bay0OUlNjUYd7g==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=KtRVGM7OAAAA:8 a=sozttTNsAAAA:8
 a=DLngAYNQE_NHSwaK4qoA:9 a=fO9at-cOa0qPyS5aOM0m:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

Arducam's V3Link mini fusion board [1] has a single DS90UB960
deserializer which can aggregate input from up to 4x V3Link (and
FPD-Link III) based cameras over a single 22-pin FFC (4-lane) CSI-2
connector. Add an overlay supporting two such boards, each connected to
one of the two CSI RX inputs on J722S-EVM.

[1] https://www.arducam.com/downloads/datasheet/Arducam_V3Link_Datasheet.pdf

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |   4 +
 .../dts/ti/k3-j722s-evm-v3link-fusion.dtso    | 197 ++++++++++++++++++
 2 files changed, 201 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 6702f17a031a..938934c09196 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -215,6 +215,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-fpdlink-fusion.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-v3link-fusion.dtbo
 
 # Boards with J784s4 SoC
 k3-am69-aquila-clover-panel-cap-touch-10inch-dsi-dtbs := \
@@ -444,6 +445,8 @@ k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
 k3-j722s-evm-fpdlink-fusion-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-fpdlink-fusion.dtbo
+k3-j722s-evm-v3link-fusion-dtbs := k3-j722s-evm.dtb \
+	k3-j722s-evm-v3link-fusion.dtbo
 k3-j742s2-evm-fpdlink-fusion-dtbs := k3-j742s2-evm.dtb \
 	k3-j721s2-evm-fusion.dtbo
 k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
@@ -550,6 +553,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtb \
 	k3-j722s-evm-fpdlink-fusion.dtb \
+	k3-j722s-evm-v3link-fusion.dtb \
 	k3-j742s2-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
 	k3-j784s4-evm-fpdlink-fusion.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso
new file mode 100644
index 000000000000..a384168a460e
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso
@@ -0,0 +1,197 @@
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
+&csi01_mux {
+	idle-state = <1>;
+};
+
+&csi23_mux {
+	idle-state = <1>;
+};
+
+&pca9543_0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* CAM0 I2C */
+	i2c@0 {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0>;
+
+		deser@30 {
+			compatible = "ti,ds90ub960-q1";
+			reg = <0x30>;
+
+			clock-names = "refclk";
+			clocks = <&clk_fusion_25mhz>;
+
+			i2c-alias-pool = <0x4a 0x4b 0x4c 0x4d 0x4e 0x4f>;
+
+			deserializer_0_ports: ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					status = "disabled";
+				};
+
+				port@1 {
+					reg = <1>;
+					status = "disabled";
+				};
+
+				port@2 {
+					reg = <2>;
+					status = "disabled";
+				};
+
+				port@3 {
+					reg = <3>;
+					status = "disabled";
+				};
+
+				/* CSI-2 TX */
+				port@4 {
+					reg = <4>;
+					ds90ub960_0_csi_out: endpoint {
+						data-lanes = <1 2 3 4>;
+						clock-lanes = <0>;
+						link-frequencies = /bits/ 64 <800000000>;
+						remote-endpoint = <&csi2_phy0>;
+					};
+				};
+
+				port@5 {
+					reg = <5>;
+					status = "disabled";
+				};
+			};
+
+			deserializer_0_links: links {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+	};
+
+	/* CAM1 I2C */
+	i2c@1 {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <1>;
+
+		deser@30 {
+			compatible = "ti,ds90ub960-q1";
+			reg = <0x30>;
+
+			clock-names = "refclk";
+			clocks = <&clk_fusion_25mhz>;
+
+			i2c-alias-pool = <0x5a 0x5b 0x5c 0x5d 0x5e 0x5f>;
+
+			deserializer_1_ports: ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					status = "disabled";
+				};
+
+				port@1 {
+					reg = <1>;
+					status = "disabled";
+				};
+
+				port@2 {
+					reg = <2>;
+					status = "disabled";
+				};
+
+				port@3 {
+					reg = <3>;
+					status = "disabled";
+				};
+
+				/* CSI-2 TX */
+				port@4 {
+					reg = <4>;
+					ds90ub960_1_csi_out: endpoint {
+						data-lanes = <1 2 3 4>;
+						clock-lanes = <0>;
+						link-frequencies = /bits/ 64 <800000000>;
+						remote-endpoint = <&csi2_phy1>;
+					};
+				};
+
+				port@5 {
+					reg = <5>;
+					status = "disabled";
+				};
+			};
+
+			deserializer_1_links: links {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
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

