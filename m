Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019339;
	b=nIE62Kgxkp+5//v/jemW87bJ12+wXnp3VUPzOPWy+HGRXyeI64tqdCiea9UE4uCwMn7r
	 HsNeMTg8wDDmnIkrf7eAT8YOuAB9+URJsJjTGXe0BSDN6BBnvZHKbMvPJyFbkjsXHN1Rk
	 54gIrBQXxnpJbM+RLC9p5+BVOjN84IwXKQVRMBel9NKyQqmuaVDGjCgG5zQUifMHGdL1m
	 69XwvCKKh/Yk9c8ZL23NfNT5IRIrCwgQCUuKNVdrHkgRmFBUPyLDmaug32hf8saRBphKn
	 aacyvhQozIkSPj8H4loxkM69/wy8FtV6Z1qUHS+03X8i0rqmpw6t9Rb1l/fS0HUbJNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019339;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5LWudorFusriq4uhXKAfMyxxRPPkPrGzr4Pfn5DA40M=;
	b=ZV79m32q0w4v2pkRg4an+rC/wNWcsA0NagTxmGzKw7QkUVIoP54NVgYo2zZMXVEJCfvI
	 Hv921N9nSLEFJuSSbFp40ODRE/AojthdBgIZNLKkPVb+OnZ6x6nGadOVAlvH00KvfgIll
	 RMRZ+K+H/f/lyzqTdmpIMw7qxQLmT0evpMMbI6sBNkZrt7ziLz/gTfWU+L4af1g1S2Qut
	 VZRNaloibhbouoyu1B0pAK3DVqrpCiX2QtJUU+4ZZHBKgG3YyH94P56nXD7Dt/HtOiSDL
	 fN6lh8nIQhMbEqv81AyAZl9RpEbe9JqwR3gOBRy+HfElqt1BgMCmJs0l2yY27NiGxJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=d5f0pxSG;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="iJD/h6l6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD2A606A333
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=d5f0pxSG;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=iJD/h6l6
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Hcam372712;
	Mon, 30 Nov 2026 00:15:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=5LWudorFusriq4uhXKAfMyxxRPPkPrGzr4Pfn5DA4
	0M=; b=d5f0pxSGUjHZJ5+4TKmXBXS/NKhNyqkUHSr1SXbU4KflXPeo9Xgi5YIyF
	AGu+5aIiBSALg7EZx7HnmnIkX1kBqzCbOX5QgLoROy2s4N09SyKje4ejO1EmKtS3
	peBP8nRWfTVVXQz2SpnNkIvcWrRgvlEWRA6uzBv/mjtBzi9w1fb5iwIcDWWP5c0/
	dzvcHHcKve0SiO6MVc+fh7yTy6zRYKBTkul3OorykK96zgfxQ7ZSmIP+tAgqz2pG
	rzyS9z1JwJXYoPQvs3f6JOlzWcd/O+0eq+2sUeJhNgbbZiU4INASP5wFTH9efQFC
	WQp6kVEuZULy+geUGES5IDok7WcUA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012046.outbound.protection.outlook.com [40.107.209.46])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8eyt40by-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:15:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ae9P/BOWFNPJJQ4f3QgLyj1P2YTNxIoz2a5zzaogqWdldw0Xbnzmz7N19DlZRmZIheRJy0oqrqfXOxrky57Vz+aVCSgJasq1QXgutnXMEt3IOo0Ey8rDe8zmoWrYYD+CybtDPOR+2J1AChnK7FHirDtkbBaVk0gdvL0es+9HTm2IX9DND+SeZpQZiDnZf8TGMMgb7PAvhfFDlJXT9h4FOJjMVUvp1R5JDoqDVe2zLZjeKccS7+W0mBo0EIU11H9SJB+04/Tt5wJtnZkGiOBBmEUkoF+44wtRv+iX/TKz2osHOBlpbexJOiE7oFJZ5mwjitCbSsvxYGsF2xZEt8In3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5LWudorFusriq4uhXKAfMyxxRPPkPrGzr4Pfn5DA40M=;
 b=lI+JAMqg/o7+gqPRNL8cyfPrjI7fWmV8uQweSZJ05jauTXUEwYcUb7wkSEIDshEteL9TKLXlJVAk29HDydwdHt4zTmdnHbUptA2/y6jLS7F1Bre9aOXqPuAI5bCX/PzwU2TQAIV139YcwgXVYmURKwgVvPvilhiF8etaKkOMOUH+Uh5TcmEXNllzCrrfgu/XjFIiE9WKtfQjwFuWuNM4nL1cWlEaUbyAVdBFJLg4q+1rX8eVlaxY8BF3uZ/x68U8wGu7giExcdeb9csltKLExc/i4igmBb3yfYUUAZv4VAQDtSIu7f6VmXOmzCxxdp4HneFJXRYgSIE+f5B0283TiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5LWudorFusriq4uhXKAfMyxxRPPkPrGzr4Pfn5DA40M=;
 b=iJD/h6l6jp0vOb/pVbLIbuhGStvEKOTKVIYM9SptNg0noScevFRWLqUxWjRSx7upjz9aC2v+kQnUby0F7NFJSmJ6emsWhr2Z62TXkkCwCW1wCJTkbxHRmhNSbWwA6dL2MAF1wNPm03LtoUZIA8WLqmJhyh6IzFS4nQnIQlQRAdM=
Received: from DS1PR06CA0014.namprd06.prod.outlook.com (2603:10b6:8:458::9) by
 PH8PR10MB6456.namprd10.prod.outlook.com (2603:10b6:510:22c::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 06:15:06 +0000
Received: from DS4PEPF000001C1.namprd21.prod.outlook.com
 (2603:10b6:8:458:cafe::6c) by DS1PR06CA0014.outlook.office365.com
 (2603:10b6:8:458::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Mon,
 30 Nov 2026 06:15:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001C1.mail.protection.outlook.com (10.167.23.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 06:15:06 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:51 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:51 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:51 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU63698465;
	Mon, 30 Nov 2026 00:14:45 -0600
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
Subject: [PATCH v4 15/18] arm64: dts: ti: k3-j721s2: Add overlay for DS90UB954-Q1EVM
Date: Mon, 30 Nov 2026 11:42:23 +0530
Message-ID: <20261130061226.830617-16-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C1:EE_|PH8PR10MB6456:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b71609a-3df8-4318-679c-08df4ea94778
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022113327099003|261009223027099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	mH/4N7pVSKE91uCfknyMXR4vL0yP1Q7bPXn456DkaSZMNy4U2Tf/NJb9vO9XepL3+ObJmk646sC8rLU9oeDyYHsgTii8XayXnuEr6e2pnr7Ho01XSaMWXFfiIyFzMLzmvY4VDg1GSEvviLACGh9udHjpEhBsSuLhvqVrwQydT04viyOU2SkTy3ypma6vXgkdSHTI4PEWnYw5ZtwzLGkc1lYNcSno2tN5XIrmGdzMyHiLXCXSQCu+UeNi3/wYe+tGXT1TFEBNm/g4SYDVp5063OHOWpr3HuoHvD9iKkxV485kRs/xcq/IiexRr2oIt4qSvkTJvVahd5GhdbLfES5ovKkysF4VpQGeG+Z568+eJOKMz1gexGU0F72z8d7OL2HywK++zXyVMe0xDcmOflXxh7H1KG0iKhXaSpd3eSYcj6jb3Nqe0zYCD+jSUkPueE75vqGCe030jG3LqSjdnV6GBjmI1hwibOY7Egd/fwjuAcpiUwkcnSKJ5MHO8kiKcWVvQ9Haaprir1RKyqxWUp5JC+wi2amX/Gt9qPll92X+AuVHheDS7ug+U4isTBGY4ccN+97dS/ol7kMDEmb4S7AIhzDwxMrX9PNj2MnxI5Cc4EKW+TMkbKyMvlLcxp58Mia8Fcuvf2NKRHSswDTXj0BXkA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261009223027099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YM0Bzj9LNhAxgnASLtjoIOU/Yv6NIEZoCHiKAStl/E8KfK2aLSEb1rjrtrYKzbSUjsDyoVI1EhpojPlGDSaKnA40cZlqrHT72JOOii52GciISbUxC/HIifKn6VZdf0UhJGuB6/zNHqIrh0hfH30MTjxnuPyZWYXXu9+nQPJLfZKKCMgnh73ZWhJlZgwnsKYVg0TEuVGdvLLL8DFtSRhcEooJpVH1xDN9sO1u1UCfKOPb0BDRWPOCrNNHACyjgdc1cde8apH3dKlON6880iSn+zNv3eNbilyW089BeV1Ae3fhvHckiUFTPxPDrK2UiRgznrNx0XoDyqd/2jqqb+GeEPypBqU7E89QSiqj4Ob2xHwPk+KM1hh8dmbo0vKK8qJzEYt0pEq/DwQBdsPwPQxlZV/4GK6KtVtyGwe0yRB+s1N2ujcVcW6bfDtakj0w1u/r
X-Exchange-RoutingPolicyChecked:
	B2LpF8VCVyGSt/3yMBFZER0gaUFDji4tKeeGxZIffYHVreI8cKZMjI0eQUiuP30KYJaYFvdfVZcNN9V3nxG+mcj7iFQjFJC1cH/r+HIR3TD2hyssKTJu8FWiduhClG5OAPVkRfymqqqvZkNKCJsuv3Vk8nADNOOLNRcIZSEVLIxl92bdv3B4Ci00g8VMIyWtKYhrVeYn50qaPiB5KUzp93ueJWDluO+oyLKKZDd53gDcDQjrqKil3/0M2ul22DU5XmIKdIrVBvWld6oNhhBpigERrHuw7gyjQ1DlP0E7nNlyHzldGPAFTuN2hujnLjzTifHf74IlCwwYCuvDc0562w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:15:06.4363
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b71609a-3df8-4318-679c-08df4ea94778
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C1.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6456
X-Proofpoint-GUID: HrDNT85HDvpaQdyU4z5PTNDWoQYIgqTI
X-Proofpoint-ORIG-GUID: HrDNT85HDvpaQdyU4z5PTNDWoQYIgqTI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX4VUyPo/bq6gS
 XCRqlGRyD9XWgNsDJhBVYkC26b3lpLHqJl2jVFrR2CoVTAXRCinRx0+u70kCrIiWPOiojT1wbm3
 cHIk+WfRd6Nzb8uosv6mGWKzYgCiP9R0Wg2u9vFcLwW0pFCGstHFHZOQWNgCa2jCydQ+8wDxH6+
 DUCEp01HgQGhmUPtdo6qG4wfY3S4kFsJbEVJCuYs58ubi9r41CRyylm8cPPzhm845XF3ubYl0k1
 CVJuyOD5hbZkFaMwuBillEYPSIAt4PQffbY4X6+B9UrUKRWKNC99jgCtsGSK9FHV25+dOrfdufG
 SygqxVSlbYFuuYal5T/Ll5xaMP/zVEexC7T/iFE0KRmcE9D2RGF//26uBuRH19TmdHDLG1p2zrq
 Gu6ekgzcMdTqRUrR12tHcOfWfu/oFjWuh78Junb2jgQ9Xk2BuH8BBJpLMK7v+K0HfUli6TInz5d
 XvvYe1ux/EsDqZzfGQQ==
X-Authority-Analysis: v=2.4 cv=LpMHWXdc c=1 sm=1 tr=0 ts=6b0d146e cx=c_pps
 a=M67J7PRCWxeF1x+4vZEXtA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=dddYAUS7GpBDi4dWB1gA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXyMBfxQYJxRK3
 H4644WWS7X5SPmbtLP2FKdSRzubdVuQ2iN97BOuoKhNoExubF6NhVfaKlBdLhzyZE7nnLS4xN3c
 roh9Ou4rRhDZho0cVTEF93QkLYQ6gQk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 clxscore=1015 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

DS90UB954-Q1EVM consists of a DS90UB954 deserializer which aggregates
data from up to 2x cameras over the FPDLink-III interface, and can be
used to connect FPDLink-III based sensors to TI EVMs.

Add an overlay to support it on J721S2-EVM. CSI2RX connectivity on
J784S4-EVM and J742S2-EVM is the same as that of J721S2-EVM, hence the
same overlay can be reused.

Link: https://www.ti.com/tool/DS90UB954-Q1EVM

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               | 10 +++
 .../boot/dts/ti/k3-j721s2-evm-ub954.dtso      | 83 +++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index d1e4882be3cd..39154340d2b4 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -204,6 +204,7 @@ k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-boa
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-audio.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-pcie1-ep.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-ub954.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-usb0-type-a.dtbo
 
 # Boards with J722s SoC
@@ -439,6 +440,8 @@ k3-j721s2-evm-fpdlink-fusion-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-fusion.dtbo
 k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-pcie1-ep.dtbo
+k3-j721s2-evm-ub954-dtbs := k3-j721s2-common-proc-board.dtb \
+	k3-j721s2-evm-ub954.dtbo
 k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-usb0-type-a.dtbo
 k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
@@ -453,6 +456,8 @@ k3-j722s-evm-v3link-fusion-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-v3link-fusion.dtbo
 k3-j742s2-evm-fpdlink-fusion-dtbs := k3-j742s2-evm.dtb \
 	k3-j721s2-evm-fusion.dtbo
+k3-j742s2-evm-ub954-dtbs := k3-j742s2-evm.dtb \
+	k3-j721s2-evm-ub954.dtbo
 k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
 	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
 k3-j784s4-evm-fpdlink-fusion-dtbs := k3-j784s4-evm.dtb \
@@ -463,6 +468,8 @@ k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
 	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
 k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
 	k3-j784s4-evm-quad-port-eth-exp1.dtbo
+k3-j784s4-evm-ub954-dtbs := k3-j784s4-evm.dtb \
+	k3-j721s2-evm-ub954.dtbo
 k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
 	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
 k3-j784s4-evm-usxgmii-exp1-exp2-dtbs := k3-j784s4-evm.dtb \
@@ -555,6 +562,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721s2-evm-audio.dtb \
 	k3-j721s2-evm-fpdlink-fusion.dtb \
 	k3-j721s2-evm-pcie1-ep.dtb \
+	k3-j721s2-evm-ub954.dtb \
 	k3-j721s2-evm-usb0-type-a.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtb \
@@ -562,11 +570,13 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j722s-evm-fpdlink-iv-fusion.dtb \
 	k3-j722s-evm-v3link-fusion.dtb \
 	k3-j742s2-evm-fpdlink-fusion.dtb \
+	k3-j742s2-evm-ub954.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
 	k3-j784s4-evm-fpdlink-fusion.dtb \
 	k3-j784s4-evm-fpdlink-iv-fusion.dtb \
 	k3-j784s4-evm-pcie0-pcie1-ep.dtb \
 	k3-j784s4-evm-quad-port-eth-exp1.dtb \
+	k3-j784s4-evm-ub954.dtb \
 	k3-j784s4-evm-usb0-type-a.dtb \
 	k3-j784s4-evm-usxgmii-exp1-exp2.dtb
 
diff --git a/arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso b/arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso
new file mode 100644
index 000000000000..3c3eb16031ed
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for DS90UB954-Q1EVM FPDLink-III deserializer board on J721S2, J784S4 and J742S2 EVM
+ * https://www.ti.com/tool/DS90UB954-Q1EVM
+ *
+ * Copyright (C) 2026 Texas Instruments Incorporated - https://www.ti.com/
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
+&main_i2c5 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
+
+	deser@3d {
+		compatible = "ti,ds90ub954-q1";
+		reg = <0x3d>;
+		clock-names = "refclk";
+		clocks = <&clk_fusion_25mhz>;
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
+			/* CSI-2 TX */
+			port@2 {
+				reg = <2>;
+				ds90ub960_0_csi_out: endpoint {
+					data-lanes = <1 2 3 4>;
+					clock-lanes = <0>;
+					link-frequencies = /bits/ 64 <800000000>;
+					remote-endpoint = <&csi2_phy0>;
+				};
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
+&ti_csi2rx0 {
+	status = "okay";
+};
+
+&dphy0 {
+	status = "okay";
+};
-- 
2.34.1

