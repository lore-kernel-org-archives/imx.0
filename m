Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019332;
	b=LOr0L9bKSghZB6pceJATffeLbTV31Qwhm5fIu2SSYebTj0JReTXt//Ff229SEu6v0sui
	 xyAE5Ea2jCEIa9SlcmOuWah1OIUionKTpSasK2XinkHDl/V/ZJzERLH7T0a+cFFifkYP1
	 2P2llu2+Lqv05gW7wqgkmQzherbHQZ4w8jaFp1mIXp597GlGVhuvZiCroTrsEDDN+vD5t
	 d145p4ZRBRZNhSiEg15PjIcjBxzzVCIssq7St6j+MIvjn4kRtHWysAGIGyRI07Jw7vgcH
	 z185Z/GU9/ZufVuwCwUC1J7uG8wx0POGSsmby8a6c8YJAwMEVffRNh4CA3b/nT0b9pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019332;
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
	bh=bCaXTwPfuAcL6XaTT/uDIgPkejE1ZKf+DGkqEt4rVEQ=;
	b=JRMAQp6h4nOGLT27WzIU4yMxhNXioz1c86FLXJIPzM5Ecty0s38H6lmhG8eEx1s2W7xw
	 aerfIwfLlt1uli9WHtZARl3cuRmcI+Rai9C9pIAyy5nYUSlxziQlrectbO7UJc3tyzR2e
	 xwxK5O8YMJh/Ybn4z9D//cpYqNrEJ6pMSwQ+W0f/V/92SNnEcrjHfGYtGuDypLVjJDquh
	 daLTMguni+/UsSNmbAYRf9+9fkE5gppD/G3z9fFW/BYM5+Fh2++MFzc8P78o7qjjIz4Mc
	 FM7qYPDta5dJcnWd39kiVWhXHUjpl+TYq23H4DoW2383ar3FYORPKEXq9xAlJUrySBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=R2h85oG9;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lPgUoSWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DD7606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DD7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=R2h85oG9;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lPgUoSWl
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HeKC1132860;
	Mon, 30 Nov 2026 00:15:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bCaXTwPfuAcL6XaTT/uDIgPkejE1ZKf+DGkqEt4rV
	EQ=; b=R2h85oG9aWLk/uYYEX88VdBStqJu6gQZw1+92SyaGTyTtEpiUDbylABVs
	FFhGJ1S+XPNfa3dJOLqmbcbQEGUQ+nSlURpytz1xQeXHQnuzeanfTzjSngEeSoOt
	icPX7YvSDhLLftbteLSHjOTDMAYQjADFH8IC1UHCCvcNJyb+vczv2MnBAZre70CC
	R7z3fkmMeaobadGd9vwZxoRkZrSzJl5ObUE7iK+ZI9vVXcm2sjr+kBP9vpSeDZkK
	4jYY/FIn+vfpUeW0U7vWhcggFWhBWBamNege2Xqn5zjP/O5RskNGB4W5SLXC6KIR
	0fjQQkKVQY+sLKpWOHTHWLTJBOdgg==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011009.outbound.protection.outlook.com [40.107.208.9])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bwks-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:15:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yY5R5n5delMhILSrMLATJRqSoXXw50Ym3RdDp/+P3JpG7VYi6g5+k1E4yoPlbEPLBnYfxwCHwhk9PFVI2k7NjgHXRUm29PLiPpcQX0ClMC/ShWLJKbkgoIzloPm6FgyFYs+158do4lG8BHJ4qplgc1rW50ouPRGZNAGEsEJ7JLBPoFyCq9rpjbttrU8GNF+i8FJ8mTLi/tAOiH/2uwIHOEPysVPxljhP81jsPVVjc9QMJFdKp8Yo739UdBpDQ3A7rnEkiDo359g56M6ozco8mrLyzD6fIrQnPzhnTmcF79kVhw+ortpqXS/TFgvtimrNg2gco97JzRKhQhyKnJoOAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bCaXTwPfuAcL6XaTT/uDIgPkejE1ZKf+DGkqEt4rVEQ=;
 b=u4SDIvSf30u/jEvmq7Kdr5NXNFPqao0TcZjT5r5MP1wzUmjKjBh+55/5I/U5+gkQNRkwrHT6OXdC2ooeWqLFZ6rYbYEobVd4MmIm6DM8OviQNadpkCDuQqOk7EFUeUrpVApY8NRf0MY+QU/McSUhK1VwADXHBbemuDE3LYZEsSyMdeNBgd9cKXldPzVsR/PDFlgncKqWv7bhLBWjK3Qk0SSKdIQ8wPbsE6KfDFvREMavtgSmcpiPYbPW7HapMywLambNq6gjZHdHMVWibggnTwbbElCvW2AH6BQH+/V02yd0HVfFNe94jWi/25UYGWo8/0CpDvdwT76gT7vUAOI78g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bCaXTwPfuAcL6XaTT/uDIgPkejE1ZKf+DGkqEt4rVEQ=;
 b=lPgUoSWlSfGtO76lsJmAbSprejHMEq0QVTo+JMB/N9yaD7Xj5Q+6HAVrs3Gr0fb/nueC50jSiW/io41kv85MrlIgnNWj+rK8UW0vtPfSPkJeCyrPBHFZ8ytjIBROeFDbAgUmKE/FtctJfgZDkCogAeNNoLpEcWO1artp2XgSHj4=
Received: from BN9PR03CA0332.namprd03.prod.outlook.com (2603:10b6:408:f6::7)
 by SJ5PPF0AE915473.namprd10.prod.outlook.com (2603:10b6:a0f:fc02::789) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:14:55 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:408:f6:cafe::6) by BN9PR03CA0332.outlook.office365.com
 (2603:10b6:408:f6::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:14:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:14:55 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:43 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:43 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU53698465;
	Mon, 30 Nov 2026 00:14:37 -0600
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
Subject: [PATCH v4 14/18] arm64: dts: ti: k3-j722s-evm: Add overlay for J7EXPA01EVM Fusion2
Date: Mon, 30 Nov 2026 11:42:22 +0530
Message-ID: <20261130061226.830617-15-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|SJ5PPF0AE915473:EE_
X-MS-Office365-Filtering-Correlation-Id: 56d589d5-4480-4fbd-4b27-08df4ea940cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|7416014|23010399003|22082099003|18002099003|3023799007|13003099007|10067099003|5023799004|56012099006|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	31xgGB/J2bWOv0LKa9b/IMwhxGpOFxp7vFJt6sCoFW90JlyE9axj1nVnCDk0K8YvxLuQDfGpfZFuxSsH3TJP/FZa/84M6Eykzrriuh67Z5+6ZJfv9HYljx6JQfH9XWnKq1dYmJXgF32fokmEc5wtMOsu/UpxhmlAgGWS4vJp6Ba7uhLuq+Vy3U4FNKqt7nqLvakSR+3UwXMo/h4OMTA7b8wMYu8wUfWhzC6w1xl6pnC3jeGy6P6YHi/F1Rfl4Oy5fanJ3bu00NrRH4jCHb4qzoZMeXQxuWcuJ8iARaZ7rljqnwEvDzkPfDj8kQYeJctzK0PYpIDWm61XavaHzSH7wVjz6EzuI86MIDUCIdoV3xHHI6Lwb9fWNlzRRlP5LZaRQ9CSRsM0QBFjr5pkg4Baw9ofDOo3wg2vD/66LkNZz8He1aEFadK2hQxvNADqgSDzUhBqviIEMGWcTQrHUQ0rPxsI+8XDBm/wj30PQqpVeZRzY6H7tmACD0vJB6oL64o+W94ySsIjRBstXOHire/WxjieD7XkFrwbrtfuo17dHkFO45WQ40kSquf286+L0VWykbLNMG9yhsTg2VTNv5c+3s14Urqdn93UZH0iyLf8WjW8Ce2E6370SvFK5o+y8iqM4KYjvwtEjnc1ei7Fa2XxBw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(3023799007)(13003099007)(10067099003)(5023799004)(56012099006)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Jv0ah1bDaXDFL/jxVZkogdmKNa2YkApPNCIwN4/Q88et1OA03TLLJJCRWl4DgN3Y00vJPyrfbr2lK7BsNR4cKUw+ZufNlnd/DAwc4/7OUkclE67QYHhaN1TVOezy+EiVSNeTr4v49z6WXTcITafH3f8q/sStvtMaS2XX+lVRnCAAoxanRORFCbjwGYp+whUpPXBAl21Qy9XrgUkw/CMAXO2CHK8K4R74oHMh1b2NNjlzrij56oWvZLQkmAf064qjVco+pRAusqcJiHr/l4YGUiLZb+MX0nMVw9c5yACXVo0es3Hdv2iDZIx0T5tQYotcoNpZQsZk9VExs5/fuUSASYKlET4N0ROqP34kJ4JwkTLsnQW9KO+DxusKEGinrwNru/TWQkExVPGDuN83jKy0hgrSL745gQQJg6X+0Y6Ml11GGE7UFTw7q15DxOr+CZx0
X-Exchange-RoutingPolicyChecked:
	bZADjQXpsgjBVLl5k9dwSAhf2A/sqFKv14T+YD9NCmNya1YOnsjos+ffbXvWvl5mlGujS/cWEIyEtngTylnHf4/4maFP1f01wLJD2xaO02uj1yTnI/orA6H8U2gxxkpV+4jjJr+18uPG6wojHlDT40kp/Tc7Oaa9xfmH//NFY3GeRRdPKfiUyWQRCFUhQo1+sPaDFL1oVHo/DOwhWf9LZPeppT+feoP9uNzLn9L8niM0rCL4JJ1GFJ9r0mhP/IjkLy77WVWTIUurzCFlwZE/XLKnF6Kh2kIThzcAGgdmy9Gv2BjD/90JVlUYgmGtrvovfMViSrVoWbNW21UbX2tkMA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:55.2331
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 56d589d5-4480-4fbd-4b27-08df4ea940cd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AE915473
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX3e9+1R+x7SBP
 qot6945j+gcvCnZRH08pl3upfFjhORGeNqmoQoPk0Tp3dNxO97i1HEgYkC9O8lvEngHmr181/2Q
 SL3Pz/nIL3WeB/D/ZxXQi4rVwmPxVrQ=
X-Proofpoint-GUID: 3vtEq84Npj10tL_V9pXtkY-VPqeCb1qb
X-Proofpoint-ORIG-GUID: 3vtEq84Npj10tL_V9pXtkY-VPqeCb1qb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX6uBbKzas1Nkc
 nXqYz2xg/yHl6WgqQyaJLoT6Da5CNsS2mQca2U75W907/zhJw/Wn3bFbiyypKhM8ZlvAKrmZevl
 QVGhZswtwvpIdoGasa1mcHGDr3mJ65nTQMsY9KqcJ2SzA+fGRdGUFCIifdGV6Q0TKn0ZurLQTrm
 hzDxdedJRE0RlMgdWGjupdoX0hecbYU6xxsmaikFawrxsDL4UCM+qEQBtXLAcq/Qdm+mWzypkTq
 86FxIlktcel+FZZdKalQiiW5fNzOrjKf//x9c9QcRe9Dgt1hGMpYl9tD+G675r8CugIH4Q2wgLo
 T4pfP81VRxFPBhjQULtcMxGj4RdNFsdxVhrqfaBNTqi9MZKvhY8xbl8UbzXf17drYeFGNDTARxz
 Ki5ABD8QvHxlgPC3s7rV0LD8mR24l+VJOytmkdRB+3hYaK83U2DuHuOTKgPApd8JrutFVAHdhKq
 peVdbfAept0KXcfBvlA==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0d1464 cx=c_pps
 a=8LlSNZ/L86USH+wcAhsXzg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=-ataLAZeJnTW1ooz-NYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

J7EXPA01EVM Fusion2 serial capture expansion board features 3 UB9702
deserializers, each capable of aggregating data from up to 4x cameras
over the FPDLink-IV interface. Add support for the same on J722S-EVM.

EVM schematics and design files: https://www.ti.com/tool/J7EXPA01EVM

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |   4 +
 .../ti/k3-j722s-evm-fpdlink-iv-fusion.dtso    | 275 ++++++++++++++++++
 2 files changed, 279 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 1e72b7589772..d1e4882be3cd 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -215,6 +215,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-fpdlink-fusion.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-fpdlink-iv-fusion.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-v3link-fusion.dtbo
 
 # Boards with J784s4 SoC
@@ -446,6 +447,8 @@ k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
 k3-j722s-evm-fpdlink-fusion-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-fpdlink-fusion.dtbo
+k3-j722s-evm-fpdlink-iv-fusion-dtbs := k3-j722s-evm.dtb \
+	k3-j722s-evm-fpdlink-iv-fusion.dtbo
 k3-j722s-evm-v3link-fusion-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-v3link-fusion.dtbo
 k3-j742s2-evm-fpdlink-fusion-dtbs := k3-j742s2-evm.dtb \
@@ -556,6 +559,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtb \
 	k3-j722s-evm-fpdlink-fusion.dtb \
+	k3-j722s-evm-fpdlink-iv-fusion.dtb \
 	k3-j722s-evm-v3link-fusion.dtb \
 	k3-j742s2-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso
new file mode 100644
index 000000000000..bb20bb925681
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso
@@ -0,0 +1,275 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for FPDLink IV UB9702 Deserializer on J722S
+ * https://www.ti.com/tool/J7EXPA01EVM
+ *
+ * Copyright (C) 2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include "k3-pinctrl.h"
+
+&{/} {
+	clk_fusion_25mhz: clock-25000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+	};
+};
+
+&main_pmx0 {
+	csi_expansion_interface_reset: csi-expansion-interface-reset-pins {
+		pinctrl-single,pins = <
+			J722S_IOPAD(0x114, PIN_OUTPUT, 7) /* (G26) GPIO0_68 */
+		>;
+	};
+};
+
+&main_gpio0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&csi_expansion_interface_reset>;
+
+	line68-hog {
+		gpio-hog;
+		gpios = <68 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "CSI2_EXP_RSTZ";
+	};
+};
+
+&pca9543_0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
+
+	i2c@0 {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reg = <0>;
+
+		deser@3d {
+			compatible = "ti,ds90ub9702-q1";
+			reg = <0x3d>;
+			clocks = <&clk_fusion_25mhz>;
+			clock-names = "refclk";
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
+					ds90ub970_0_csi_out: endpoint {
+						clock-lanes = <0>;
+						data-lanes = <1 2 3 4>;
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
+
+		deser@30 {
+			compatible = "ti,ds90ub9702-q1";
+			reg = <0x30>;
+			clocks = <&clk_fusion_25mhz>;
+			clock-names = "refclk";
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
+					ds90ub970_1_csi_out: endpoint {
+						clock-lanes = <0>;
+						data-lanes = <1 2 3 4>;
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
+
+		deser@32 {
+			compatible = "ti,ds90ub9702-q1";
+			reg = <0x32>;
+			clocks = <&clk_fusion_25mhz>;
+			clock-names = "refclk";
+			i2c-alias-pool = <0x6a 0x6b 0x6c 0x6d 0x6e 0x6f>;
+
+			deserializer_2_ports: ports {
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
+					ds90ub970_2_csi_out: endpoint {
+						clock-lanes = <0>;
+						data-lanes = <1 2 3 4>;
+						link-frequencies = /bits/ 64 <800000000>;
+						remote-endpoint = <&csi2_phy2>;
+					};
+				};
+
+				port@5 {
+					reg = <5>;
+					status = "disabled";
+				};
+			};
+
+			deserializer_2_links: links {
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
+
+&ti_csi2rx2 {
+	status = "okay";
+};
+
+&dphy2 {
+	status = "okay";
+};
-- 
2.34.1

