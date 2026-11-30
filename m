Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019222;
	b=i51HRoF5hJnq2iYH9L36NIYL4/ZhPyRoNIg6zXB/ZEqgG0/2XYewZxQR6c/9YP3TSqOx
	 ouKk1+XYMciNOFHhPhANnB9gv2+tH4f6hGgPxxAWC7i418fEREbkGbGh+3/uVwKfuKpMj
	 JyN/YCCj3dyPg3UhebSHR1k85IXOO4CP8Glzon4bnoC8prx3vvYEfmxlTi9ufNWkkYalS
	 acNQkp1MYclDRH53J9OO6HCr2sEHpMEojryZde+66PzURlWTGZC8RrcxPJ0f481Ht9NoT
	 cQDIDwSIvgApoRCcEBNZcu93OXePvHYMTB0hi9VzOm8aey0iLeKo+9gnDzPdGJQJnYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=oiPbMv7D4xHdb0Kr/CcSAiTIXjXScCCl/AXNhcdZssY=;
	b=uhrKxSJUvfZ6DJvm9zJq+t/xKI4yIhirYcN/8UlzLfHFxLUJWkYlXLk+vtkoNY2ldcLG
	 wJvvDG8fsc850s00xypy097y+N49y7KkdwjVKpxNT6X6wjORwxlsNk9gUzfuP9/+R2IR2
	 vnyjDpx2pRC+xQ9pNRxDApGn2Ycg2kLettDkGkzOe5l9MbDaGsgsZV9eqbkNH22Zr+O8n
	 f7YmmQ08lM9WoDcq3CYaHalQOfoWkkbchNxjcvqc9zZaLZ96WZuwPNH6wh/iiAfpxsh59
	 RiIQV4/T/I/V5RNRJoeVvWH2le8nuMl6ZIe1E62zhSoXH6f+K1f4zTOKgweI8oz9PZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=T6ZTFNep;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="Pi/NzPwo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE1A606A336
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE1A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=T6ZTFNep;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Pi/NzPwo
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HfX6372853;
	Mon, 30 Nov 2026 00:13:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=oiPbMv7D4xHdb
	0Kr/CcSAiTIXjXScCCl/AXNhcdZssY=; b=T6ZTFNepqavVJ+y7+t/OSVdAUvnJl
	f5JEg+KuQCkWFa2lWEs+i4ss3gefb4xvkAXkM4n9lDTLOSAx47ENaswZue1ekVG5
	Jt6ZYOPmhAo58qy0z3+JKwG53wup57DwEW7rpLEP72NnoW7GvfsshMl9V/5hTrLk
	9pwXFjaPDjs+A1scdWxuJk9IvMFOIqVoB8wE6VNLZnOnAEbON+5XqX9vvDdb6cQz
	nFDAl4aIsDnlGwIUijvpzK5WqWzgy9h+EoXDDZJQzJJ9Cb392auqxnwwWXWMPXzi
	LtOyPzzWinh7s4JDfQjE1UDxMYKCIEoKK/7Os/jE47ttABv9ASlh6qlBw==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011049.outbound.protection.outlook.com [40.107.208.49])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8eyt402b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:13:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sptJxTIhEq97oVTXpJjmS85B7jMw1CzH5B33LBkBHZYRCS93fC8j6OQAGOnmt4Z6Mh8sgqoN0mKmBpPJRkEinm2MDEffhTMk4TKedNQ8ewPn3W6sGG6zkrOBtrImoNEG5WWUyo3aXxwrodUOdqT0bvzecHSuy++frQSM2sQquX8vvfMfVlaGeXpAdVc1axj3J13es/KQQg4Dc8l4tj5dnS93gUnuksm4GabLNI6Kv0lCBJaAVt3kiybh111kmXS+NJ7K+7h54EoC6QuTzx2YF4rfjUREb5v2PfmL64WGxNQzFRnzpn+9malFmkaGBQNob9n7rSac9an9xG55YAi8Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oiPbMv7D4xHdb0Kr/CcSAiTIXjXScCCl/AXNhcdZssY=;
 b=UWHZyCRP3for6yNxddB/AUZg2Uv3OlMc49GUDgjUpsIY4EergcxRTlFCEwbq4A6MyxI86jkO0rnzjwKuv/CNg0VlzWQsYc9dkM00bDWvHV5GUz7Se+Lt2CSLQRzJOuuCyR5kxcWDCZnEz1fuMIDTv5ylN8ygAqcR+afBUaLkriRwTVesecWM4KwkVIDhqWd8ugzPiLBxONjMeq1iWrSFu0+6v5lFF9ebqjn6yeFzq9zlYndvsHtFLfDxGb84D7gHav/vCjbaT+v4mkfJsvrs/Kcev1RLLMmI2K1jDJvO03S/IdEcUI8vcHVfswfutq1jejVXPrkVoXMP+bNOAeLifg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oiPbMv7D4xHdb0Kr/CcSAiTIXjXScCCl/AXNhcdZssY=;
 b=Pi/NzPworGF3jv33+Sgl8rGFDUikF98Po4NxlNvzyAEdjYUwoMOqRCDricxC6BF5Ge+x9TchlDFBgEcr7aw9H0edhTYR10fzuwbCJujcYDKLZUKRscr8q04Y9ITRBfm1qqbZd+5zgwLW/OvueFiEOtKnmQxD4qQFGqdwGLeVKns=
Received: from BLAP220CA0013.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::18)
 by CYXPR10MB7899.namprd10.prod.outlook.com (2603:10b6:930:df::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:13:04 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::9e) by BLAP220CA0013.outlook.office365.com
 (2603:10b6:208:32c::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:13:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:13:03 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:12:52 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:12:52 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:12:52 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTp3698465;
	Mon, 30 Nov 2026 00:12:45 -0600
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
Subject: [PATCH v4 00/18] Add DT support for CSI2RX multi-stream
Date: Mon, 30 Nov 2026 11:42:08 +0530
Message-ID: <20261130061226.830617-1-y-abhilashchandra@ti.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|CYXPR10MB7899:EE_
X-MS-Office365-Filtering-Correlation-Id: efed290e-bf05-4222-64ec-08df4ea8fe7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|23010399003|1800799024|82310400026|10067099003|56012099006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	Celi/S0PvoiW5/apVuRKMeU8KXQAZW1g3d6LUULMeYrwN46lpupReS07L5xkEBfhNl+iYb7U6vM4AVVYizQCjYdIB/f0SNG9NWPPT3TvGHmU7c9i30yL7u8LPaC2Q5CojABpImCQPVV8dG3hbiB7wUGC+ibTkMud1a0MDkA9QZPEHx6HtZEQENfjHrpw7RyDA0WO6ne1bznbIiebE+GLSxbogrIdHZopht0PCFgC5uzJ/HRqr0CdRenvasgXRHBVcdlGBsjHg+yZNuUzNd61FQV7se8ZgiMU5/JGb/DnTh86VqYluLFR9peBFa/LJ1TqlARkn9wQBeBz8T7n4cP35KiPwy7LZF604FSf5K1zKiF4JnhUgjF0GC2FyIKwXifG3zIucK4PciK+YApaL16v2RWSwhbl8M/Kt+sEAeq5qZ86GOAvpDP1mT6gAv3KCBUvxU0rYO2DFGD9k1VnVYdktlClDQclebIgWXTyPM8oxvz9wzco4TcyAgy7NrIhbvaTsuEinOTcLRB+MSRuTenI9JVH7LD5G0RpFM2Q/OOJDcKRgdlIfRlcyH29etkiHTkO7mo3BSuMzaDCccui/OIKAX1c4k7pjQjiXzPwuIWDnZw1Drxo0zbZBlOjj3DeSvQtG5tQE66gYK+TXuWNv7q8iw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	47cFmszq8llcktt5A6Wvl7WBwTbqvnITCKq8HcKbBi8iqo+I/giC1+YgM97Jmy8JrZ6t2+0WsRUGXpCt2cA7YzIW/ngu6vljya6iTBlZg9z8BfEjkLwevv/V5oW36L/NT49KwTuw9Wow0+anUr2n8MwHEZ2J16K7nHtAm++f8Z63Y4FBWgEhunZL92pog0We/Hcbur20ahWLyRifwDgPP85+iURff6fuvHsc/BQ9a8fNciKa2znnBK83FVq6rzaHQ1u/JGaHJiyAHgYYooF47VOoD8FNX79LwSzKjDgdkwewH4hdXPfyVX/+/uu+TjIh6mDqg3lr2vKWLd9XZGjLdhh7zQM0QJX1BJAVc6DjXpU4OALsf6FvQ6p+5ae6uXg2AyKWEfqD0xzi0zCNwhr6F4g1a9qMwgfuCoU5YnEIB+qAItVN8YIJ8AAgdX3NOpE2
X-Exchange-RoutingPolicyChecked:
	QH/9NSq1FMAYgpJaZ1lcay7PjSra/vWERV6In/D9xiPn3s6aFii55J19OIPe/ksfug65ZhKQ2BZz9HSPlccgfdib4juKKOdWSL6g3FP73rEnYwOyflvmchkrMhPC8f0IRc5rYRLV5JEkvgGQHOaIzKCovTSlWJFL965768VHsir2E2xOrEPenF6KikaqByoF5hrL4h0/qqh2bY16Zcv5YrglWJA/xL8HunDmfSf4dcJr9evtaGI6OgCZzkv28dFVAXmcGNWwxn5TjhEHoJVUyC9HhEaP7gZ9pKMaTgLgpl+N25spJ92iJRjxl+A8jWdc8dZq0/+YIq+WcwCf54bfdA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:03.9709
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: efed290e-bf05-4222-64ec-08df4ea8fe7b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR10MB7899
X-Proofpoint-GUID: ShbW-THx7rM7iTeGS9JYeqBfYqveu6xR
X-Proofpoint-ORIG-GUID: ShbW-THx7rM7iTeGS9JYeqBfYqveu6xR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXwprOTQDEnI2N
 OIwdocScfkaNbB3zTqFbsOmUvsxfCyCnqAE1LohSkv3oAwntgw+gWEnbBRMi5mbhaiGmXBN5K3y
 0xdo/rUB6kfwuWXtHDTtAkGL0F14bH+MnsG2YQIV98F/RtIHE/ghOQPzotjF4zD4txla9tjLJXK
 WXqEuOD62WNgft79X/RZp/vzy32zxxfrglEnZ35VlhgFXIVmKdLoR/dPD6OnA+WFSEReJbWIPjq
 sz0QIq+klL5J59wpEPzkj+pE7BUqr7Qje+RD3f0tGL/ann7pu801KPv4L5ZRliuSdTTrDGr73OV
 QOaoXFMb+bfqsIn9TsdRkbLroV3E8pPJ2U/ZkrI+0iE1+MBEChmA5qHplDFUIlaOm95Oa1uvuV0
 y0c6KHPM9jxhH00hV5xhS6Ubrt1HqUX6PtAWbJCMj3lVDzUpydcVNScJG35WrUtH9UseSsqyHb7
 RV1Fvy/GqxnYz+FMICA==
X-Authority-Analysis: v=2.4 cv=LpMHWXdc c=1 sm=1 tr=0 ts=6b0d13fd cx=c_pps
 a=9TxNVFKjsEmGPsTOmRxrqw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=bjztDIV9cnpj0hcIkvAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX4fibqINJhy0O
 jbeG8fxbqGdJKDwHjliVG945XvSbNnwEBddwuSa5cV5n6ApO5j9obtTgajVjtvYiLn19DIOZHYO
 SdXkw5rWdJoqPrMomvJbf1REDTdw1zw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 clxscore=1011 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

Support for multi-stream in j721e-csi2rx.c driver was merged recently [0].
Therefore this series adds the corresponding device tree support.

Patch 1 is a cleanup fixing indentation in the existing CSI2RX nodes.

The next few patches i.e. (Patch 2 to Patch 6) add the additional DMA
channels required for CSI2RX multi-stream capture.

Multi-stream capture uses a SERDES pair based on the FPD-Link or
V3Link protocol. The serializer takes the input from a camera sensor
and converts it to the FPD-Link standard, while the deserializer
aggregates streams from multiple serializers and sends them over the
CSI-2 RX interface. Each CSI2RX instance therefore indirectly receives
input from multiple sensors.

The remaining patches add overlays for various deserializer boards,
and for the UB953 serializer with the IMX219 sensor. Finally, patch 18
enables the DS90UB960 deserializer and DS90UB953 serializer drivers
in the arm64 defconfig.

Changes in v4:
- - Rebase all patches on next-20261127

Link to v3: https://lore.kernel.org/all/20260923093459.28125-1-y-abhilashchandra@ti.com/

[0]: https://lore.kernel.org/all/20260520120022.539913-1-r-donadkar@ti.com/ 

Jianzhong Xu (1):
  arm64: dts: ti: k3-v3link: Add overlay for IMX219+UB953 serializer

Vaishnav Achath (13):
  arm64: dts: ti: k3-{j721e/j721s2}-main: Fix indentation in CSI2RX node
  arm64: dts: ti: k3-j721e-main: Add multiple channels for CSI2RX DMA
  arm64: dts: ti: k3-j721s2-main: Add multiple channels for CSI2RX DMA
  arm64: dts: ti: k3-j784s4-j742s2-main-common: Add multiple channels
    for CSI2RX DMA
  arm64: dts: ti: k3-am62p-j722s: Add multiple channels for CSI2RX DMA
  arm64: dts: ti: k3-j722s-main: Add multiple channels for CSI2RX DMA
  arm64: dts: ti: k3-j721e: Add overlay for fusion application daughter
    board
  arm64: dts: ti: k3-j721s2: Add overlay for fusion application daughter
    board
  arm64: dts: ti: k3-j721e-sk: Add overlay for fusion application
    daughter board
  arm64: dts: ti: k3-j722s-evm: Add overlay for fusion application
    daughter board
  arm64: dts: ti: k3-am68-sk: Add overlay for dual Arducam V3link fusion
  arm64: dts: ti: k3-j722s-evm: Add overlay for dual Arducam V3link
    fusion
  arm64: dts: ti: k3-j784s4-evm: Add overlay for J7EXPA01EVM Fusion2

Yemike Abhilash Chandra (4):
  arm64: dts: ti: k3-j722s-evm: Add overlay for J7EXPA01EVM Fusion2
  arm64: dts: ti: k3-j721s2: Add overlay for DS90UB954-Q1EVM
  arm64: dts: ti: k3-j721e: Add overlay for DS90UB954-Q1EVM
  arm64: defconfig: Enable DS90UB960 deserializer and DS90UB953
    serializer

 arch/arm64/boot/dts/ti/Makefile               |  83 ++++++
 .../dts/ti/k3-am62p-j722s-common-main.dtsi    |   6 +-
 .../boot/dts/ti/k3-am68-sk-v3link-fusion.dtso | 184 ++++++++++++
 .../boot/dts/ti/k3-j721e-evm-fusion.dtso      | 172 +++++++++++
 .../arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso |  83 ++++++
 arch/arm64/boot/dts/ti/k3-j721e-main.dtsi     |  24 +-
 .../dts/ti/k3-j721e-sk-fpdlink-fusion.dtso    | 172 +++++++++++
 .../boot/dts/ti/k3-j721s2-evm-fusion.dtso     | 172 +++++++++++
 .../boot/dts/ti/k3-j721s2-evm-ub954.dtso      |  83 ++++++
 arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi    |  22 +-
 .../dts/ti/k3-j722s-evm-fpdlink-fusion.dtso   | 179 ++++++++++++
 .../ti/k3-j722s-evm-fpdlink-iv-fusion.dtso    | 275 ++++++++++++++++++
 .../dts/ti/k3-j722s-evm-v3link-fusion.dtso    | 197 +++++++++++++
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi     |  15 +-
 .../ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso   | 257 ++++++++++++++++
 .../dts/ti/k3-j784s4-j742s2-main-common.dtsi  |  21 +-
 .../boot/dts/ti/k3-v3link-imx219-0-0.dtso     | 128 ++++++++
 arch/arm64/configs/defconfig                  |   2 +
 18 files changed, 2047 insertions(+), 28 deletions(-)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso

-- 
2.34.1

