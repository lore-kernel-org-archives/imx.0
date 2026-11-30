Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019223;
	b=bWfTI209KZVLQOJ6sIrvGaxGPbd3yFI+NhHyVnesJFjmLKawFpLQh/HE+KwYADY6ZQQg
	 oHyKt2eJB4+uUlZjiY+xqbP30u4lA3A/PV3uuW02nIECGsI/zJNOchkV5YIu9PLLq0w1X
	 fI/aiMXUQWebO+6h44kt16bJWNzgUu8HgOUrBo8FSPXt20cFh2V/jh7nNwNlBTZLo44oh
	 mGYxFaVlBBDi2N7tB7lo3+Tx/0IttFnZoF2aah0Qec9SdHXpBxh9GxoYqjRr5LUurdjFK
	 NFOutYMrQ7PjpFUTCa3vrJDRRxorjxTAmxg9E0pzRF/CQDWBN/w5N2BSqdAa92pwYYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019223;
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
	bh=8nyidgO0rfX1Me5n5UCLPJUmfq06htksLV4giqn+q/0=;
	b=sHkH56wPcKHOUj0BlYt/lvn24CSDQNBTqry/LxHSF33CMFv3T5Y/Qe4FjZJuIEKfSIUE
	 6RuKA3MSDuysl1ZKQie53ep3jCHHUlJ5ljMzc95AFbdZ/QWj0a02Ki/q/I2JYUB6Qxg+z
	 CqkZ3ThHfmRKosXoHULe22BhakcjGW1Sfrt/M9B8RaI2W/OOUQPx0VRQ6MI2dk7KRsHU+
	 Ul6gywX09w0BXxtIYIrZcBjHqs2efjU1UialGEm9H+MxGKptZwg6Hsk7bfGLH3lQr787r
	 1qynTtOaRkeFJdeAVz8cDyc+SEdGgxNJAy/cW5vHSe+BoOgy02PQn7npYlHsZ8FmLuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AUXrrh1Z;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bBP7jo5A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79862606A337
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79862606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AUXrrh1Z;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bBP7jo5A
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vg0q551225;
	Mon, 30 Nov 2026 00:13:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=8nyidgO0rfX1Me5n5UCLPJUmfq06htksLV4giqn+q
	/0=; b=AUXrrh1ZMLkEcxLXMm1qAjE13QkEmZpfltZAxNMC57G6cT48E6YYLrDCg
	TVSSnEEKzkCg6e4d9MPqzRnC/6dIkAgkRoX5Aq7akKjbUBHwXc5uvbSEL8SFXHUm
	Q8oy90mPcH54qakTv+lLA9LyEsczLfKwUgROVfDBz+39TwmQGsbKIDZQFNFZ54LI
	Nvfkvh385xPCdF2bUxMw9lp6wopp6Scq53MRKi2wwrzyU/jIgO5v2iJpTvDqDNy2
	JdyMJrFo7E3oOpWcYmPWMM9OGpHZZWBjQ9f3oRYHH9TE0gYf1hq8hFzIVdjokybM
	ZOB6AHD1Ywv6dAXLnYYy8gAT8fgsA==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010059.outbound.protection.outlook.com [52.101.85.59])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg2kk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:13:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G0g4Tft/U4pEUpwJf4vbMAYnbH2tK5bxSCZHWTC2xfx791mgFUD3XPXsBM91pJkuIPBOAgCoFa18y5Qk99XRByKiDCXvUlCtWEezS6nOWPcPX8CWAp61DyvCu0imrYgL+AvFRMenudXvP9GoB87pB8eY37V3Wd/UnYcJdzsLo8CmoIk4fD6vaGWLDiNm3cY4jPOpptMsuEHpA1SiyEUKbcQwzt8WPoiuPa4EZNqeb5A5wE/hbVsv++FRgrgiGoMQwhP27LyroQdljMd8kqYxdRIQANLooY0oAklAaOqgweRLuDHryTS7FKH3faiiCkuA263G+8wa++BTpDjsGVPnQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nyidgO0rfX1Me5n5UCLPJUmfq06htksLV4giqn+q/0=;
 b=dHVqS3EK8+E7IEBtaQoo3JRCypKsYTJ52w/YItXqAhVXcC/mwcBMXhTShUKiQEBXvAo9eHyWAUKa5UovQIPmSLzb2lhnLpsnAGiAd8e4pMNhrOeYxl2F4vA8Y07DRv+BO8/sgjWtkPnB7Z8nVaFLPcpOBDAuqTPKzlf8Y0FB2Uai7yevLyL838e99mIGtfHSF5IGzYNXfRVbdeYukmScpTxUxwuBqInGE+6hv/hJxpkSOr0OD5l43yW0Z8nUMEjazdgGjokLfwzsZHpq7VPJ64bsHz5HKK87RdZD/OtWuSttg327Npx5gLg6GajYURmrw3E4BMy6MJgLRxtzIR5/Xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nyidgO0rfX1Me5n5UCLPJUmfq06htksLV4giqn+q/0=;
 b=bBP7jo5AP7tRjir/U9p+eTbH6vsjAnu5aghK5D+ZUnAeOJXrjZPVwcYhjoM8ZFjEnM6ej+g1PUKldv38NUOIiF/LT+7T5kpRhWWxyTtRoazU3B83ShwmDIoRcm+u2y30y58WlU5VU86jMNBbPe17fcE3RrHUIW/OV+ZMTD3RiYo=
Received: from DM6PR03CA0101.namprd03.prod.outlook.com (2603:10b6:5:333::34)
 by BL3PR10MB6042.namprd10.prod.outlook.com (2603:10b6:208:3b2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:13:10 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:5:333:cafe::22) by DM6PR03CA0101.outlook.office365.com
 (2603:10b6:5:333::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:13:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001C5.mail.protection.outlook.com (10.167.23.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 06:13:10 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:12:59 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:12:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:12:59 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTq3698465;
	Mon, 30 Nov 2026 00:12:53 -0600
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
Subject: [PATCH v4 01/18] arm64: dts: ti: k3-{j721e/j721s2}-main: Fix indentation in CSI2RX node
Date: Mon, 30 Nov 2026 11:42:09 +0530
Message-ID: <20261130061226.830617-2-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|BL3PR10MB6042:EE_
X-MS-Office365-Filtering-Correlation-Id: 48c5fd7d-ad1a-4958-4ca1-08df4ea90238
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	5M4yCCZKzEEHTOh7JGZOLELjQYNRLGyE8EQlWuLogp5w3aAxNc17kIoeLRPPDNXAV+3aA5BE66wnLJaYsv823Jq8eLFpWAG6zaVruLMKd6bTI8owuAPealU/RbgSDnjO+JzkkRwzTv0P9hKNzOL74SYsAFXDWXR0kpwCRztk6ioqxqyqWaT/mJNgbmL0M+pjo2FnQq5tHrKyAHhnMbuUJu6ipUdFmf/dyTX21KvhyLXD+Z7pSv3s3+PtxXhAIfap9pDG1yvC1hwSneIMgYTzjTedd8HzEAD5uW7qzQtRFDaPF6FIXlaar4nPHNXbclzZV3UvNhcyMhgFllXucGz7dT5WEnaJDC3jqOMBwLIt93cbzIaSJIF5F6zchRrxhp1HynS71Gl7faBEIJ9WfcVRLEu/H8UtmGHetMXa3CdMr6Jdf8M1aE2TPMsK/PIsWa9rRd5oL2ULeUl7/Z3OhXLIqdeT0CM10nMb/lXl6oJDmBtyYyRvnExbyuPC1DcNBxJrcAv+N3M+M4FQnefaOwNFAb6e9jhV1VoOgLMjgB/nLreRJk9DACyY0tWh/D1cH5b+NFcH57BHrFaWtBxf6PXYcbHLzFXAs4K9T0BO+z0s05hL4PH9cye3qi7uOcSNTjjjV0U3Ipsh9jNW9FT62YdOAKbbGqYSKZlX4SzPgJwiOP7gcl1bQ8dGv3PRwKgTSuibwuKM8rwgcDtSBHgBnQdPFQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	N6tpQpI6lb/KuaymNftNRzZVVTcz3pL5YF869xDUGf+ib9l/8koU4q3fW3KhSgO7TjN1kRfr0FjZUPtItWXPCCCQL8Bw4fbMVsgxNEPAJpG4gmvNmslv2hmCalkYqxmAXPFjhvXVCkBk/FOQPhkFtemNCbH/6C3SXrAbaYnpgetx4cKC6wED64FkUGqIIzBXyBAH7//PzQLg0ByfdOQyYqK1VbwX+0+nyssc6TSQW33apGEN0oreZSwZe3/eoX7PXMHbTO3nriMxsYRsQJt5va3HalOCUYNFXOeAAGwTnTbnVyzVA2JjsvXTh+7UchKkfPepoLsvrl2B0fZle1nMpLGn6NdYaSwnUdEJNJcVvnel1hZ7/KEtO/S3WhfGp1mcx7d+qEBY5hsp4AeVFLbr578zFGPNVi7x7tFpnXrpnCcbK21RgiGGlnwNqP9b/4xD
X-Exchange-RoutingPolicyChecked:
	gN0RyMSt6GmPLDmu8nTncui05ruAey13c2wzNa8r7O0E/kG/LwsZMqvQwl2v1k72Ja0SdIzl87qw3XWzk6RFzmSI4dm5M84+9xCBKxJjj83n60nAYWHsOXzSfvUMQDM01mDKL8TfF4I6ibrBIEeo0ouxk8Omb4KRmJJFqo+NljmCK2cUaLXRF2Zn1DxkV4YNPWxET3a1eHnUCq9W9TiqLsUk9QpXgrJTpxM/9B/kTZ9+7qkqAI9SNUEzasml/KcP921oUqPHVQ7z0r6rWO+1h4CTqlV3KQF+pQG1yU6/XdIQxpxirchiYqCkpjIzBTJYY5DB4yPILcbRWAMYsGWsUQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:10.2564
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 48c5fd7d-ad1a-4958-4ca1-08df4ea90238
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6042
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d13f9 cx=c_pps
 a=333l4QiDdYhx7c8CB7C9lg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=rxlWniGCUJbLCV5Uw4kA:9
X-Proofpoint-GUID: 2Lw4Fh0ZFa0ySfDxQCbDdYKP5Q1hlUhb
X-Proofpoint-ORIG-GUID: 2Lw4Fh0ZFa0ySfDxQCbDdYKP5Q1hlUhb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX2O9YXHjnzc6F
 O1B+zI6sIQSM8X4upjBGghyhZ0H7leQIRFeZwnXXaTuR2s2m60y7CepbbiDMFrGieL6BfAZMJFL
 GbjOWkiw+yd5zNsu2NBCFPmwDsXaF6Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX+vxFsu6jbbyG
 gUOY4cMLw+ZY/3Vj+qSx+wHMuoryW7MLFgjB99LHyW7bhJae3qKO2RM5fnVpmHA1/BXWOTVMyUr
 Dy1Kfhn4TbcUkEpljjKyOXs3SNX4YA+HEKqr01HbiZ5RQn7P+u8h9GtBMUA5gsNFwkJZzYUsMbm
 IvjEJpsel0hrZuyxCywWzukVjscA4AG1O+LoWWfl3ZypFeyFoBt19eRQb6CIEEPq7PGNl+o8t02
 mcXGmovrU6fqhYXmoQtbw6tj0uBVmBZoV8G/w5p/ACouYSydv96m7GqLUrmU6rWKPHfSG2L47xU
 UFofAeV+PO8azgn9g6BBg4s5qrD2YDNTrZTpB4VlKOo1J6OzsJrzZPBpE/yQVvJ8ruya6n9YgUR
 0vufNlZcimdbmpEiS2gECiGwQ2ybc6k82KX5HZkQWofy9T90G7ekhCUU+CewaHZBEOtXwrvPvSP
 1LzUmoj6rvlA95CfE3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1011 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

Fix a few minor indentation errors in the cdns csi2rx clocks and
clock-names properties.

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Reviewed-by: Udit Kumar <u-kumar1@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/k3-j721e-main.dtsi  | 4 ++--
 arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi b/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi
index d5fd30a01032..5a8414fc5751 100644
--- a/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j721e-main.dtsi
@@ -612,9 +612,9 @@ cdns_csi2rx0: csi-bridge@4504000 {
 				     <GIC_SPI 152 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-names = "error_irq", "irq";
 			clocks = <&k3_clks 26 2>, <&k3_clks 26 0>, <&k3_clks 26 2>,
-				<&k3_clks 26 2>, <&k3_clks 26 3>, <&k3_clks 26 3>;
+				 <&k3_clks 26 2>, <&k3_clks 26 3>, <&k3_clks 26 3>;
 			clock-names = "sys_clk", "p_clk", "pixel_if0_clk",
-				"pixel_if1_clk", "pixel_if2_clk", "pixel_if3_clk";
+				      "pixel_if1_clk", "pixel_if2_clk", "pixel_if3_clk";
 			phys = <&dphy0>;
 			phy-names = "dphy";
 
diff --git a/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi b/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi
index 1bb25fb3cfdf..7a1b2b000d86 100644
--- a/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi
@@ -1269,9 +1269,9 @@ cdns_csi2rx0: csi-bridge@4504000 {
 				     <GIC_SPI 152 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-names = "error_irq", "irq";
 			clocks = <&k3_clks 38 3>, <&k3_clks 38 1>, <&k3_clks 38 3>,
-				<&k3_clks 38 3>, <&k3_clks 38 4>, <&k3_clks 38 4>;
+				 <&k3_clks 38 3>, <&k3_clks 38 4>, <&k3_clks 38 4>;
 			clock-names = "sys_clk", "p_clk", "pixel_if0_clk",
-				"pixel_if1_clk", "pixel_if2_clk", "pixel_if3_clk";
+				      "pixel_if1_clk", "pixel_if2_clk", "pixel_if3_clk";
 			phys = <&dphy0>;
 			phy-names = "dphy";
 
@@ -1325,9 +1325,9 @@ cdns_csi2rx1: csi-bridge@4514000 {
 				     <GIC_SPI 156 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-names = "error_irq", "irq";
 			clocks = <&k3_clks 39 3>, <&k3_clks 39 1>, <&k3_clks 39 3>,
-				<&k3_clks 39 3>, <&k3_clks 39 4>, <&k3_clks 39 4>;
+				 <&k3_clks 39 3>, <&k3_clks 39 4>, <&k3_clks 39 4>;
 			clock-names = "sys_clk", "p_clk", "pixel_if0_clk",
-				"pixel_if1_clk", "pixel_if2_clk", "pixel_if3_clk";
+				      "pixel_if1_clk", "pixel_if2_clk", "pixel_if3_clk";
 			phys = <&dphy1>;
 			phy-names = "dphy";
 
-- 
2.34.1

