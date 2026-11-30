Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019256;
	b=2Obyb0fZGBwOSz+ICR9tFu4ezwtn4nDQky5aYD8h8DU2IhSKPQUtaNofcaZ6dtmu0gPZ
	 qzmRUXBSdN4EsffUQfbD/KEutWf5rtDwKE8KF7aHdFTs5uiM9cy9vekG0W0TOWws0XMmM
	 2f4b9yO3eRy3x7YbrTUamMAUe7S7quJBMbTdASaBag+6pOUtpTCaIHssQPIH1BYRCSJUx
	 y/WS+XD6brVwkHilakcU/Sx/TRRk/gPrEu0t5DWlW5O0GAzpxk5dfxonRSa8U89/W0C9o
	 mrelTAf9hLwhk8oKkQkOrBCg4tTNPcWUcqLk9asFvzuVBkur7ALh5866jS4hfUN+1ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019256;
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
	bh=TDpVJLG8toxzSe7C0MCMoD/QUCfGwCytD11o9lNqxio=;
	b=bluNVCTAFBX6OlxKq9iQVYT1lOVoK2Ulo0qtqoeTUJyFL8L+1bAtVmavQuR70uTyP5/R
	 J+iJPgLYLugblE+4yXGumke84ha/eDJ4S+oAs8yKXBtUqBwiAkfGKfjzmj05Xo+GkeEGD
	 tIlAfXIusMda14regq/gvc+i11QIsLPXXJ5BFWkVzVaKaUA5cIXZlhYG5t0IUoh4CvKMs
	 DTUsu4SjvU4yQQHJiuwpDwWPKyyrbbULq4M92fFQWZ6rluDnDclp9C+0Iz5H26UrJ8XT8
	 cjEz8vu/g03NI+lomqBDTTXEYllrXBxGS1MIFZW3zG5/54auUTr+SRqfcVK12ritEeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=J62WI09e;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=o0KVOKeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF1D606A32D
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=J62WI09e;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=o0KVOKeY
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HbVK754879;
	Mon, 30 Nov 2026 00:13:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=TDpVJLG8toxzSe7C0MCMoD/QUCfGwCytD11o9lNqx
	io=; b=J62WI09eQ9aG/I+eaDT58ENwA4L5DnI1jgO3BFQ64ZP/0S5lQ+4xSX3k1
	SpmakNbR3t5qjtFGt3kzCwjfBpkCE3Fl7qgXf6Ddlt2HqzBb+4EPV8fqRz/4Vdeb
	/aFDrySTdMrGKHYmXNRsJKQbCkycAtR7LNwNUj+EvGJrbiY2U64DmUHwwTf/AAnY
	lfQhmllS6BpHnJsI9LAigRcLKAcZcnrJ8UWREYjNyh+IkIVYh+u5MC7d51ETsxoz
	HeOMuhDXB8tp6qJU9yZWVVAOQYZjmBkdUNaV4ltxGU3en+HUM4lkBtopxVNsd1hb
	+iQz5wTz4EFDmc7FQAh/JPc9qudGQ==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011048.outbound.protection.outlook.com [40.107.208.48])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j8gusbqdq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:13:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E7Xpg6vTUb6A5ZUWpZjjiQa8sbhw86o6DgPsBjTUMFCsntUlu5N2Cp8ewNqDXq3Fzyx7FoHC5/YVcf+1nMeusTY/vNe2KtbVgYJM5fG/YInZ1UPXncfXpU4f8pr4kwNxrDXcDzhUEMVAfmX9C0iHKvuH2vCLQLGQ6MX7pNovsZs+50WBbljZXK2zI75qIZfRvKRlkjFCXLYxfftr+6f3+GXpbSr5oqdxg9WB4PmkAXIhCTmluWELzVL5zdCTeRceIoNEsQSAQAEddhURvbK6cEHUJ0R5UNCUH5SwIevwy8EKGJfcnuxlwIxCV+1gaEvM2MjOhY+n+7P59F2/3hESow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TDpVJLG8toxzSe7C0MCMoD/QUCfGwCytD11o9lNqxio=;
 b=Lgp0ilvrAfDfg3qvtw4MyFJ61j9ViOul4nvE1mS33Fx0nOkvuoA7YGg8M3ygtTPKKyW1FrupeOU1CNN+Zpmhpx7LEkl8hv8rnqDOSaCMyMG3g4MWhFYZhnjxsVYEJsIBsSurbFQWI5qYe5RxkIrEwKMmRB3bqXxNYV5QKACeYOXomSFoclXY0ir8qtXTejAR6Cs8ScgnaR7BhbILTaOXqcvik5zdCX7ShPw89NeQbJPFlsiIjT1B+f1+Cfi5BBD7rM1EoBHBmPwcPJxYJtcV53JKxHOb3ZRhVf+7FHSk+pH58zuATlOO6d9MUY17bWrFj4nboTx3sRtxV+b5QnzYbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TDpVJLG8toxzSe7C0MCMoD/QUCfGwCytD11o9lNqxio=;
 b=o0KVOKeYLtzGBhpFKAcFGhhHfvT1MhOUO6GYtdu1mSvNb5DJahgRVThl2Yri9GyHYJooM+fjZxCoXRgtlAax/GjACoidtJONA0zj5vTDkPm81g01BHn/Fc+omg7f/XIbJ+DqLEbRp42aXICWXw/nd01e68fEbNB4qOS1eU7YNk4=
Received: from DM2PR03CA0013.namprd03.prod.outlook.com (2603:10b6:5:385::15)
 by DS3PR10MB014539.namprd10.prod.outlook.com (2603:10b6:8:60d::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:13:50 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:5:385:cafe::60) by DM2PR03CA0013.outlook.office365.com
 (2603:10b6:5:385::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:13:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:13:48 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:15 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:15 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:15 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTs3698465;
	Mon, 30 Nov 2026 00:13:09 -0600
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
Subject: [PATCH v4 03/18] arm64: dts: ti: k3-j721s2-main: Add multiple channels for CSI2RX DMA
Date: Mon, 30 Nov 2026 11:42:11 +0530
Message-ID: <20261130061226.830617-4-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|DS3PR10MB014539:EE_
X-MS-Office365-Filtering-Correlation-Id: 97862361-f915-4192-508f-08df4ea91903
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	skURQtrR/oIxDkhnebCYvwOzLa1mLs/PL9CJ9U8OmY3xtUGhQGiaN5OKjTznUUGaeeN4eASvoaQZIybHPfLAeFYAizDeJgpeP20OtgsaaE2OhbyTv0LfYWQe15RgfQW4uLNHghdc49n86uHQ6yteG2mk/+7Uk8lSNgW3uCAK8o7ktlToRiU8Vhikq7gmfh0njMM6kcZXUZKWLfdF+7DSNsuaDome69NZ6t2fpJ6MLCInDgGx67jq3gG8A6Al+UsKjVXZW00oy2XbgE32r5zOxfLjl/z+jUhg287XvfioNIEwI0Cq6TCwU0u3NKLbIjJwQGwKZbCKdJCPZhVkZwEf0rmJVeejvScB851YkbSWKMahh2cphGN3euAcSKyWEgttl9Me5mmCaj5FcCHk6W3ZVFGV3uDwtLRtMGFqpfUCNcCAvTBcD+B4CrEEmaueYwaf1coEpw9eLF5rMn1ar6GUgbMs9+fOFwLlYVTggO4PT5/C/gdcLxqqHewaCfsqupbCklFbSFN1D//3HH7ofHUuZ/gQM2GiujPU3/KeghsgxO9zzsHWecsTydycZhRfijFEI4iYBL5ykUhDw7RBCopWfU3beeT4i7Gx52PEPLTEUecW6baUWmkzY2Dd1L6RQBcGC3MOhGufi7w/v6/dDxjRNBbnUxtfH5YBWOYEYzxFs5UUqSPWNCwTsn8HcIzafit6Un/9Pe8lUrtAladm6MLPLw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gHcM0lgO7EXtfaZbFJlKseYe4fR1TNRcIGolblTv1IwmNyGdMnjoznwmSybCMMYe5Q1yEoKZZJjgu53T/qs912jn1wAPNvEzoA1zYvbnqCLKK+jX58I+ZNK5g4h1e/gefj0Cr5xeVb8GK++enjhCbaLGEkf4Xh5Zy4NGSvKl0P80MhWNho+ccHFUbFYDzKpzd8sjVBXvJ8wUXzynpNa5daeEtxsa/ZXxZY/kzoQZE5BjBDr4DMESWZN1n0Mt/XduQSqD8KSmneDjMww4rCteYqcbv98qgiXOfquErhLCJ4upWeQPwHbvq4KJRNLBXhpZJMUCQAU4jqB2y6hbVpsCnofUbfPyd8dZ18wweP1TTzAe2frfL/jhSg0m/XNtl9OhKgII0FbsgExxplD/OA/VCL+MR0vX3+xP9v/79nGhHKqFra9mLPs3pLfI+yKnx6Cn
X-Exchange-RoutingPolicyChecked:
	G3ID11we0u33MGuN8ZZVXDKdqNQNBdpPgZSgvNiyO9QsKBbhQvxvjuJjOsVlWMfu6QRqN/OZrnNHKSnUcHat4sELcDJ3s8hOY9SwSeRZV52b02kPO+F1Pcz4kvJqxlFLm+WeD4vFxa54BogUECmPREF+uu9gOecpEzKZcdVN9l5a6DM0Z9lpopCoUVfnFWW68iUPV6tUqotTOsMe4hqSL5saDeTTltU/mpmdBRUHzyDp0jA7VM7DAy16JpFAhOCq31GyYaLYO9wFTwHli3sV50PrHrRbI2FxrD9J9sb+nbNwga5X2nLocq7daDNt2voBBRX1CBFIb1ETDUIh0f87tg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:48.4982
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97862361-f915-4192-508f-08df4ea91903
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR10MB014539
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXzZBLKKBlTc19
 JOOpb1XILrqsnCmwMG+RycjCuektMrW3CJDLnfg7i06Byq6LuisNKoLRr6tjuyRtGIqcH8Vzhuq
 yATjcQbyfKnujsgYe5nnTf84dsgBpJA=
X-Proofpoint-GUID: iG4B6wgyWrPNLBwAcjPkU5p7-vz-gOZV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX32GcgeE0Evzi
 DeiHljS/nu7o1KUPB3P/A08oF5EPuCdtty2UhE29gF6cA2JeRnlTsanPSvFI8xSjTEvK+o7bOpJ
 AyFegd+I989ve3Y83nISegHpvtdRB0yccVSji9qiIXyVovNn6CG6ueHj7gcACyKgEOouJ6R+Cww
 47/T6v6HrM/XQbMXVBKuNtw6LxQv2ZnMHUrKEN4kugwCpEqnhMXZgHnDQPvvsa0imsFuHnd7I+y
 MtKrHEi/fiOzqDE/x1SvYJZIZ8PVEVoTtrqdgxEYJRz6FFvUyPmJWuRHGHoRBy43K8faGx9zERz
 Sehe3kB1IqwE8R4uRT4zlD+Kvsn3ibtqD5IgZVXfprsl1tkxZb2DrEDU7Et5W8HStzabnw0tDH9
 PJ+QaJ1VXhHR35cIDzIjCTbBdj9c5E+zeQR0lUnfeQe7rlleGMkNTa8xzjdTNVIzxi1fW/Rfm7T
 ZMh1uxXVQ8zdUyIlOug==
X-Authority-Analysis: v=2.4 cv=a66lZkSF c=1 sm=1 tr=0 ts=6b0d1420 cx=c_pps
 a=9FihqjIFmhICW6KbYStfAA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=hgJp_EOl-7JfuhX-_g8A:9
X-Proofpoint-ORIG-GUID: iG4B6wgyWrPNLBwAcjPkU5p7-vz-gOZV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

J721E CSI2RX SHIM layer can support up to 32 DMA channel contexts. Add
additional DMA channels to enable multistream support for CSI2RX.

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi b/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi
index 7a1b2b000d86..fe1bb4b54d73 100644
--- a/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi
@@ -1257,8 +1257,11 @@ ti_csi2rx0: ticsi2rx@4500000 {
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
 		power-domains = <&k3_pds 38 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
@@ -1313,8 +1316,11 @@ ti_csi2rx1: ticsi2rx@4510000 {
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
 		power-domains = <&k3_pds 39 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
-- 
2.34.1

