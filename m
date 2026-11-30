Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019239;
	b=rFRhN8YeuKVlNVgGhqx7WqmYG+JZTzgAS1xCUC+/Kt3/HC842VrLMzVRgcXQuBFQwxfZ
	 3BfKg4w87zpe85OSIZbSpP9JKztD2eigx+mwSvJOp21klg7sI70DlK+S22wCjvRbrQEwc
	 iZhkWv7F2xPqIqd1pm0m3LiwipAqeiECiU+qHhhAwlnaBsCU7EziOw2R/dQgYyyodxRUP
	 vO0qsekSJ1DpxkPdCWGIkhnc+eJsBQKVJaxNVWe3EXnG4OjowIBzeOVDWw3/JEM1PeZfq
	 I8WWLgt+Efecq+SQ2p1j7CeTm/HQWxEMPKVN3TZbxrF5Wb+Te9/I+BO1vRk2LQt3+cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019239;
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
	bh=odORZzHIJlPG2mmNtZCGeh5hEViAMRKchHbF9bRR1RM=;
	b=a4tTZQOb4xs1K59pepsN3dvU+g/O85pApglaoJ8c7hwH23nLvUo6CYS5mqx2+1g5Sbta
	 HIjarpZuTzmwbgAmiHN/2wPayO9/ug5YbirrUdRqpCBv1V6coVjakx9auRHGr4BFXV6IH
	 Khyk5jwG9D5nmtbKWwPbDqJ6TfrzF6tGmt1or9LUiWfGYYLlMMxVl7agyaZNqodDJmvd2
	 gsZ/0XTHTmRe42Lx4n4iRcg2qVBpFlSi7OYxYZ+BWq+/07ZX3rpqOdWvALOHRarTVrJ/J
	 MskWvtTX7nTYiLElwnneCCdUhHGe3Ddal9eoUsr7BTgTYkvSzyUrn3gLzDRfl+CSzOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LNvjPuir;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sJjPrAD2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8879606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8879606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LNvjPuir;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sJjPrAD2
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vnti551286;
	Mon, 30 Nov 2026 00:13:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=odORZzHIJlPG2mmNtZCGeh5hEViAMRKchHbF9bRR1
	RM=; b=LNvjPuir3hXYrZm+mScNBfjo8fVIBQSdqwM5suu8e9aCfBG0Z/YBD9DSp
	CA5upBKuzQ+L4fNhiVOt4mu0CMgKiHpWmg/fUMx56Xpm7qK322tr/LII1fgMAQJy
	0ee+2pUgAFAQlJ4I9KeGus/71tcWr7cl/Zsy4h2wxFKkXvFhBwZtOglolSD/wSQH
	XOg06eW2gohfmQxw7D2EaR44GJdwvGGjOUd2mu86L8EFT1YEfiWeagJ96DhS6NfX
	kPTRG8C72i6TrBsQgUSjq2u5J6lr6mGqyjS+IIA+kB48LBqsuPYcvKlRlIdtRFIr
	vXGFjPuSm292jHHB8pPuPA2O90dRg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg2m2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:13:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mSCRLxVSgz1EZbJgFJuA5q1Ph377Q5U9ACoLT6cgynNRsl4Co2zPmFEbSGw7ZuyRoIUy7EVR/nVAxLsmk6id11cw5nNWHL2RcGn3uvJcDXGD8faat6TFzSX2Ab34KosCcmtI1zmagfOv/LzxfMLYmn8xEqSR21ughOjG8qgK1nfzzgKw4Cr6eu4Oi9qsc0vh5owfdtxUeuQEtfaBiWgfkUz7A98TOuNnu9/jRfdHArfPEfYn6zo55amSf50rP+K+kebg3iVY7bFlGirTehEwk0Vf2Ys40g7N1gajKELVfleqje+mZeWRR8iAa96OPyfbouPwCCLTWJLH9kZVfWcHaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=odORZzHIJlPG2mmNtZCGeh5hEViAMRKchHbF9bRR1RM=;
 b=Fu9ReAZ4AUesQotpKY4YO5iM2iYfo/9ZqLBoJ9SnuUs+3zpAk0Oe7vAgOxqVyn5pNfM5qTOgHD/3+0TRLZkUnBte08Lk6QvTdyOkfW1V2K2gumKUIKnqdDm5PxPFRy1YlbueFMCb+Af1mC86QfQWrsgGwZ5dtZ/SwmvmfLSaoE85KUnmm7W6uEDSRGSvxVuaZI3px97LOBakSQXHyMe9pDIZdXeCMygXitdzhywpEW3+XNoPuOI3yXEQAN0pjgvomBUIyLZKlfXbqQVHaOXb9d9amAnJ+Fdou2DNBhQeVURTIxkpaQiW8vpU/Umw75/jmGbZ0h8JdXjqH5fjixkY4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=odORZzHIJlPG2mmNtZCGeh5hEViAMRKchHbF9bRR1RM=;
 b=sJjPrAD2HNBMZb4vMs7YWCAEVcE41ETdkMaEwHW35WjnjkaTDWjq3K3dsYMsJCHnKQ1NFg8YNK712uqVZoL3WfrBuvUmVgOw/vZ+xl+d19PWaq5aW/4gXykAkc83F1eyr78ZIIHfTPgO6+IM7EL0ZczZjTGVoYthL8qDlv5y608=
Received: from BN1PR13CA0006.namprd13.prod.outlook.com (2603:10b6:408:e2::11)
 by CY8PR10MB7379.namprd10.prod.outlook.com (2603:10b6:930:96::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:13:22 +0000
Received: from BN2PEPF0000A894.namprd04.prod.outlook.com
 (2603:10b6:408:e2:cafe::81) by BN1PR13CA0006.outlook.office365.com
 (2603:10b6:408:e2::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 06:13:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A894.mail.protection.outlook.com (10.167.248.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:13:21 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:07 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:07 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:07 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTr3698465;
	Mon, 30 Nov 2026 00:13:01 -0600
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
Subject: [PATCH v4 02/18] arm64: dts: ti: k3-j721e-main: Add multiple channels for CSI2RX DMA
Date: Mon, 30 Nov 2026 11:42:10 +0530
Message-ID: <20261130061226.830617-3-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A894:EE_|CY8PR10MB7379:EE_
X-MS-Office365-Filtering-Correlation-Id: 883ef9aa-a2b9-4334-9702-08df4ea908b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	U+tPPJpGdBjQHyFostxPQ8Qsz+6VBALJjNOKiVzb6wlFWO0iGgn0Ai3mPX5aGpqQMF66/5TI9bBgp1Sp1Pt24SxZa+eqS0m33+PcF2zJ1h/FLpjq1fcsvFOarbVjukaE/GZVUXOlYdcT+9HZAvOiBrNJVrrypl/KV7oHG0x659MXgSqFfPVapOMAK+59P8P/g+GzK2+BeS6mqbupLBL5Kjga8EOdlZEfB4AJiQdaoF9nQMZGqHpWpUNJmtzFYSd9werl6c6HGF0YfSPvjRzdWOS4BF4QUCnIXGQ29nCG6aCiKvPxX6BgwE3mwOAqBjR6XXgQNeYwCeYdEzZW+jknP8knFHxLzBhg5U/iwjxcMZijwBW2z7hNGK9s8mq0juQldYyvqT1OQj3QUDpnAKM2AHn0T0ximFWl7JATYmnYOlEv7zJv4UaSeanIXiRxMtP63jgDqGRqbiFP23qmrMqc+YkeSm+w3nOiO8y87UkmJUObLqOzvdivTbO/K9cUEJtyv+u0jXoMnLe6GvKIP0nA5OXgheYqivDaEsNmNpp6gGilZEWmSZVV1MXTh2LRAogHtGFjF/QNp0M4plbJRbBv+o3yjDD/UhA6weznKprSt4Z79JtAjNIhmatyLvbtbv2zYVGUaVjUdnEEsLASL9yDMT87yi30Z8R+R9Xw9iPvapVVfpunzuTDc8lmphMUMXySZGobUcgn3vqzEJIF/Gz2rA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2J4EYPRlqmMChdWocRSvoelXM0Ob8jeb+8X5KfEvzpmzjomPqKJFsyUog+aT9baQhauuwMK7MNVnhRpjLdzV81JpOZRZDl8fxEEtHnsN+PRp4gf+1+JCRyEeexXvx0SLy5tVaWoJX7j/ZdneRVfMwG4EatqQIcuhRd7AkYwZ0TmAQdyUu8X9YPPeeyBcWFbkQVaIUyC50FBeiHAUg3dibbpcSeyonigJmqgtpqJv5elbvhslOIw+ZtTI+e5jQ+ptS4NY5PAEzfCx70LnkwYgi527n5DXL5xgEMgTBuZxr5vPuOj8DDpE7/ZxiHumBTiHMU6g563frIl26sMBYrpEIXUYC3GV/R6eN8Vta7sKHVVbN90QThLJvgZEx/KPtmUg1w++hiX949B7tpd0S/RDOfce5whL3wjd0Czj7sNLthZZ214ZpUpKmIZwmISx8fWS
X-Exchange-RoutingPolicyChecked:
	Ehxgk48HM9/eyd4gE9na6POUkhlIFDlgQgZDxdgFTJp7tf+1pKpkFvx5dY/Ul/IyHuIcCp/GaSL/NkMorQfwwgMzwVGVdTWF23lyxse6V4bVgtI7JRjnGGkMlnbqt+boen5t1ZQC/eQaS1v/1vIZOgaABRuKYl+JX9fsdqpm/7LY9c1e1kBHnqPxiqTmaMeoBrlnwGYE/jjtoQlQMe0ybFGuBGhsbrGHV1/jmCc8uFArpc2ls4nfrIsqhWoh+Ju7duKMIqJZnYqJOIK4zhGM5jU/5kmEx5LWCtQN9IRzYQlau4ByhEbR1xvAgq/U4k1d3pSXFN2CzvXuBS0jNai95Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:21.0940
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 883ef9aa-a2b9-4334-9702-08df4ea908b0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A894.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB7379
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d1404 cx=c_pps
 a=mniIB+Hk/8HPdz+5sH7poA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=lWlUmI80TkwTl8jqF04A:9
X-Proofpoint-GUID: OGEZk7YAW_LjkJOc-_gAZHW2TBP212XI
X-Proofpoint-ORIG-GUID: OGEZk7YAW_LjkJOc-_gAZHW2TBP212XI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX6rj7/TQ7cNPO
 1pJAlrsHPkdK5sor87FNT3Pf9szrkSQEa8hvwLPHFv5wGXqrzae74A0seyouFby9VT9sPU7YTMM
 2a5v0pqQ5OsB98XLxZ7CmZHCuSvDtdw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXxtBjyT7rFygP
 a6JJemcAOwE5SU4EO7rItq7m/ZcY47C+QoH9p327mzANiGVra8m0ZRleks5TLJFvP87VUM1H73t
 p2ToQ5zXPBkJJJ5dOVlHs/euqXAxRqIzsgpn1+98huty0nqeuKBqg26UPhuf4N4qlj6EimwVFHh
 svwTBFRRckeVlRpqRA5L9xYqXlV8MKRU8FmFyMIDxNxdpT4E3o7/JIjMXbo1mGb0IAFT4kCm9BM
 R5Z/kHm4/hteie6OSr5wPcOrLiBp19rWEJrnK2INaH7C92B3t6Pse8q3S252ejldHWF/04x9L9Q
 bnNl7WtNOkzce66A+/OWGw7dnya45dP1+o6+PKylT4/+y2aoVDegR+W0PDv/OUtaKdaeE5TEWNI
 LSSnM5NT7681UUOKyhNxSX0uBIdd5+vtyIzoOatEyLeWTualzi1FaSv3WFuvov+bMjuAsbZZuDF
 CMyvJ86u3S0YYPwVwpQ==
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

J721E CSI2RX SHIM layer can support up to 32 DMA channel contexts. Add
additional DMA channels to enable multistream support for CSI2RX.

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/k3-j721e-main.dtsi | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi b/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi
index 5a8414fc5751..b1988437f52d 100644
--- a/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi
@@ -600,8 +600,14 @@ ti_csi2rx0: ticsi2rx@4500000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_udmap 0x4940>;
-		dma-names = "rx0";
+		dmas = <&main_udmap 0x4940>, <&main_udmap 0x4941>, <&main_udmap 0x4942>,
+		       <&main_udmap 0x4943>, <&main_udmap 0x4944>, <&main_udmap 0x4945>,
+		       <&main_udmap 0x4946>, <&main_udmap 0x4947>, <&main_udmap 0x4948>,
+		       <&main_udmap 0x4949>, <&main_udmap 0x494a>, <&main_udmap 0x494b>,
+		       <&main_udmap 0x494c>, <&main_udmap 0x494d>, <&main_udmap 0x494e>,
+		       <&main_udmap 0x494f>;
+		dma-names = "rx0", "rx1", "rx2", "rx3", "rx4", "rx5", "rx6", "rx7",
+			    "rx8", "rx9", "rx10", "rx11", "rx12", "rx13", "rx14", "rx15";
 		power-domains = <&k3_pds 26 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
@@ -656,8 +662,14 @@ ti_csi2rx1: ticsi2rx@4510000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_udmap 0x4960>;
-		dma-names = "rx0";
+		dmas = <&main_udmap 0x4960>, <&main_udmap 0x4961>, <&main_udmap 0x4962>,
+		       <&main_udmap 0x4963>, <&main_udmap 0x4964>, <&main_udmap 0x4965>,
+		       <&main_udmap 0x4966>, <&main_udmap 0x4967>, <&main_udmap 0x4968>,
+		       <&main_udmap 0x4969>, <&main_udmap 0x496a>, <&main_udmap 0x496b>,
+		       <&main_udmap 0x496c>, <&main_udmap 0x496d>, <&main_udmap 0x496e>,
+		       <&main_udmap 0x496f>;
+		dma-names = "rx0", "rx1", "rx2", "rx3", "rx4", "rx5", "rx6", "rx7",
+			    "rx8", "rx9", "rx10", "rx11", "rx12", "rx13", "rx14", "rx15";
 		power-domains = <&k3_pds 27 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
-- 
2.34.1

