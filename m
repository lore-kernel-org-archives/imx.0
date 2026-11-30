Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019298;
	b=LfEiHLMVLFK1XhYqGPvZZMgsvzGVznVBBssc+uRhLqPc3PIDcp/QKKLSvp3nwSPEeDyH
	 5E/Zn9WhAR8mp7rNixe1LpSrJCsOU2apoIQ0Hhb1eiSlY+mKLQ2NzoJa/azO4XCu9gQAq
	 S9ZdMN4wPgj2n4ZlKsbhk+nn+1QFlLhL/xPZHjm2kFQ96xuM1MRsYkANSGeYl7+5KduoP
	 Zuydn76mDd1qW+WQnMLGhl3bQThwtIGrWyzUfR2wuJsF/sFRbfoF4nxnEDAS+fNT3BJji
	 YpclDswP/4ActgBauGIUkwSg4w7kG4Cr7ElmQvL6DKGfeL6FKmJMZGGtrsJfUfWu9hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019298;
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
	bh=VuQGa/bwYAUnsT/bfUYIzsU2S/4lJOih7Oar9yJVfIA=;
	b=Y/IjcUiie8a+Sk5EXSrcNQnDKtMIsO9PRGIyYim7FdwgxpKNI93+rU0ueLtlZOTeHrJJ
	 YVyrrrjAWN3hV+ISKZWKQwAQgXfKai1Q/gExMWaSe/bop80SmRt8vsga0Sj5RcjUPClP5
	 wPB3V6ct7hHxWo5KMZQg6QXb9Wuvk49V2zi/aFdeZkU2jpMpPMOSl8W3sJY+BEXTdeTL+
	 vVcEDuAfLuyNORGPLgcFabwu+n27AaqPPYZP+7yC9485nrwQ8mYwOub66C5i/59FbkA69
	 02ClDaJG7YNAQ2PDM5WZ7LCmf/GLEsGLJL1mZgvFDrarOg/LsF7ysdJB/yBfbzO6Wsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="or/lPCHA";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="gz/q3Mzi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC3C606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC3C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=or/lPCHA;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gz/q3Mzi
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vf28551213;
	Mon, 30 Nov 2026 00:14:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VuQGa/bwYAUnsT/bfUYIzsU2S/4lJOih7Oar9yJVf
	IA=; b=or/lPCHAzTdUYtMaTl8LtTqiZMVQMv/5UbyIFil6+V1xEdbM/5qk5ZdZS
	H81EzF7t2cue+a/5vgHYUqbjLC86dKznbweIBpA8FqU0coDogpUhsZC3wFVX5yDH
	FT4I73019qwZHcqlTYgPW+f9W7PYt0mvOd4tCpOLHIyDOXBNinR7d8efvaPpFHA/
	QQ6QUzXfsqK6yZHnSn/uXlC5WUdj4gnvuZD5JmlppdOydjOovnJ26NjNc2gKN9xy
	canGdPEe6jSW+ApvcMvVh4GKlotfkBnA92bdck+q6qfk6GVtdSGcieN6G41hN8Un
	o3kA9r+INbu7Aj0NcQt2cc1eqtI6Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010012.outbound.protection.outlook.com [52.101.201.12])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg2s4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eVEl9fd/WaCwNK0nIRjeaomlbz0sBvUD2I07psCYwFFkBQim9Afk/1xvEiUVXdta2dxMWb3S+NM3ettyO+bYsybHDSPk9M8IooDBmUewQ2wQL/1rcZJnkRJdOK39tY/dTQ9w1GNJa7V1X0WaD9cMpKA0IT4bMUSJb+8YBnA8jQQOH/1QlC+/nnvGpnEg+aJ0Vy3BU6OG1qvoXFALDrSZmXMCY2flGseRNYFwy1hxn4vf9aHtmIcefe/G+C/kLK/ydGeSMaN+wB6Ea3haj/cLKO0bxXMHWHn6cyFzga7uIeKcyV8SM2U9pzbE0FxF0F8PW6y8uBxRAeh5RwXHcSngxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VuQGa/bwYAUnsT/bfUYIzsU2S/4lJOih7Oar9yJVfIA=;
 b=cUMIyHrbAKbIIoGeFUatw3Nus9VgjP9HRKbgqgwqBBoronSLrOsNnzTme+KPrBo7+A7WscsBOU1dfc0UVe30smQ88MWywEo0dtqyOE3hGU5y+Kchtwp9m72O+DJaoVMzPVETqmI9D5FYlLPb9ovgLrXbf7E93wxsdU8Sgr0HVHTojDfkJKQ/U03X7HdUWoW9R6RSCfE+cxHkQ3y1ok/+iOvnYcWWO6qW7gvFYX8Zh8JyzN0plq6fzMnBXBCP3brqNXwFhbD8bJ1NTlGoeeF+MKY2Yh3gpOS8+Mf/+eBd16qhzAbKAMqCDomVYNpWvvujAo0Ur5WQN2fzitdXmjiJ9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VuQGa/bwYAUnsT/bfUYIzsU2S/4lJOih7Oar9yJVfIA=;
 b=gz/q3MziMhA/vzaT9IWnzxz74c08zPRhs5sWT/q8iTRynGbwSW92RbvJEXOSZNNsTyeaJe2j8DpPIaRrOjj97647X8qEJ3GdU382nwnMCJbHu66OExXMgg7ZRe6RXQ0RPue+BBIAkft/oUyRLOBTd0RHbiCQsJMZIbF0Hwsv0K8=
Received: from BL1PR13CA0081.namprd13.prod.outlook.com (2603:10b6:208:2b8::26)
 by DM6PR10MB4378.namprd10.prod.outlook.com (2603:10b6:5:211::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:14:25 +0000
Received: from BN2PEPF0000A892.namprd04.prod.outlook.com
 (2603:10b6:208:2b8:cafe::8a) by BL1PR13CA0081.outlook.office365.com
 (2603:10b6:208:2b8::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 30
 Nov 2026 06:14:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A892.mail.protection.outlook.com (10.167.248.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:14:24 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:11 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:11 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:11 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU13698465;
	Mon, 30 Nov 2026 00:14:05 -0600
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
Subject: [PATCH v4 10/18] arm64: dts: ti: k3-j722s-evm: Add overlay for fusion application daughter board
Date: Mon, 30 Nov 2026 11:42:18 +0530
Message-ID: <20261130061226.830617-11-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A892:EE_|DM6PR10MB4378:EE_
X-MS-Office365-Filtering-Correlation-Id: 7380e88b-48fe-4168-c300-08df4ea92ead
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022113327099003|261022105027099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	PT32oyIZDJrZko79xo2AZdc/xB2YtWMg9BFlZqopZmYSmMUHYXFUVNco7ozgeFmGSWqkx/nQSw5QOkvY7o0gdK8k+0+4gWg4Q5868N5GVo8agxMj7C5AK9TVwUDozRRNqrj3D+ilA4kFDf8B5uLMjgxzn31jSq/IW+kk9Wd+XTzHsgTr0d4EXy+iY/PCCEUDZ0xXOrMvDQ2sTuzNk4I6+vvbO44I1pe8VxEK+BrnGhxsLyzMh+wSFyEXHEd7D9Ix0+v0whNuMk8ZZ/gJVcd4o1dChvidJYTxLtBWYvIxBO7TCvQiGIduL6jZ1s3uG6igeBzk51bXQihpBXk4uNRtXhDAwLeqR+Tv8nDUnpxmdmbRndnMjxwxhDLFLimAhPcL1/GcDBIjuSnoMup5JsDcM9upzkH47sKwBH8nu4j//g/dZL4eLbMfJOYGhdmWv+0prXBqCGr/Sh1aJhu2qmg9He45BMPnkQIWva3P5PB7N6ZcVEQC/dx9EgKNAwNJQ4KJGyGpf7BEfO6VY5gIjMdOvFpYklsY5SGGatLSKmyqeniXjhkxRNdCyTaHF7mvyK/NJjDBK2MQglfRxsuCQvybeo01iu2VW1h0s/HfHTx+pu468KPehoKXd2HqTd0ljzphrxq21MXob0khlkxMBazNZQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lEt18FoCB2Qj3Q2PILNGfXCAgCD6ecv5/+7qrtBMogtfJq2eM037eLeqv5w+MXpVDao1pD54XVTOc4HEARkMAVHLk+aPXtwYa2hKBFwGi72++TpR2vg9kFRd6GgBf+VB6Q7BMIN0bixA27mahe/d/aMTI7NYdvrH7snaEqbKzK3ZIuCfIPe6RIb3n03i3FeFA7A7lr1cpKrIg2gYBz1ZG0Q9S/ev3sZ+MrpPQxLlaMzgVLqn2hMKEorYTaSJ9VuiVo55pas8HnKewz7GHFvi4eYiSbDZ8tuCrJ7WimcT4PXgE9la5mhTD9CrQLHZ9RAQclkK76QyrTE2pJdFFvpJNeC4osJpIZIbi/pD0aj79RsqOwn6hHmp7HDEvzVEIG+/6td7rN3Ev0+qTDlxVP7+iHc6kKP6hKKvJS3CRpliIuJ9XyepEiMMemMUjbvl8kVs
X-Exchange-RoutingPolicyChecked:
	Qqshw8UxfLpqBiOWMsZmIbCnsvJoboDSnZlckbLYpgxg5XEyenejets+Bhpu83VpIOZt6L3dGr3NDYm2MU/U2LW8TX4ubLHNBzNtUUzq1vtcK8uq2aMLMqI2XAOflK76XHTBBtb8EGJzQP6NJUn5s6dSRsRTygD0yFEx3QRFtHxZkVdE7Ch+e2Chna41d1dw6ZvVM7Ld5wYK6MpDMDuqNvN/Dd/HDCRqedjsSEXmPj/4foLdoVSgGPy1Q2Z/D9o/6qk0lV+VLrHlcgxDsoTIafjQ7wt+B4IDjCxDBIfKCcz1R7tVGbnjmgZMpnZ0jrbjOWiC39kkhaLMJMx28av77w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:24.8292
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7380e88b-48fe-4168-c300-08df4ea92ead
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A892.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4378
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d1445 cx=c_pps
 a=jCxDXDPT0EaKR6BOOOS6sQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iY-8cndAAAAA:8 a=sozttTNsAAAA:8
 a=7gAdcGXbCpeyZ2MACgcA:9 a=spcmYsBHvreeK_59bKkA:22
X-Proofpoint-GUID: 694bGfm244YcfRRVsPjY6XQIpLX16yHn
X-Proofpoint-ORIG-GUID: 694bGfm244YcfRRVsPjY6XQIpLX16yHn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXx4jHKwLSviq6
 tj+uMrFzDxd4QovcW9z7FKk71fY1GCMlio+aLThgki5bNmZ4//sWtMaI0YqK1uNtJiaZBn4xG/y
 Wp+xGnPrn+58NJRon0O6rFOrgy2yLnk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX9CZ0WGAYjqCQ
 I55+EWZ5sN/UcxsIFPIv57p5ZdhJOdekEGpE4rcj95YLwjYyL0cMM3LCW+faRphf5BrKfOIKMot
 ZYeDgx3Cy02/8g8MQ10eonE4jLpjQxgtsCREWKc7XMg3cv4PDv0gAtMHt1uEtsxfKDB++ZldSb5
 RiuDN3crfS2fJyolAgybldseQTbuNX+G1ajUOMjsENzPkI016vwPiWFXczSdmtHXYVFiP5+mGPx
 WBWgJmBS+m1kLPXbkwMuTUv7palUV1OiXAxZfNzZZVXLE6ZX5h56G+s9mCrFIJSzbYGdcR2O9Rd
 q+2Out+Gx/o5J2gBaEN+cgwclesxVMFJ0+uuPcVqgF2JEQdq1yENOyquIxxH0gD9S1WRy9lzl8j
 Lqajnc6t1uHxmjIUNtcqbriHmR9UyIeJpC3NMqRnRIi6fg+i9pACqBqHxpxt2voI80f1GxN8Nko
 BPQtU6m7fC/6gN7eJEA==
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

Fusion application daughter board [1] can be used to connect multiple
FPDLink-III based sensors to TI EVMs. The board has two DS90UB960
deserializers, each of which aggregates input from up to 4x FPDLink-III
sensors. Up to 8x sensors can simultaneously stream over the two CSI RX
ports on J722S-EVM.

[1]: https://svtronics.com/product/fusion-application-daughter-board-evm577pfusion-v1-0/

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |   4 +
 .../dts/ti/k3-j722s-evm-fpdlink-fusion.dtso   | 179 ++++++++++++++++++
 2 files changed, 183 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index a5155280b277..01b9ed1c01b6 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -213,6 +213,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi1-imx219.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-fpdlink-fusion.dtbo
 
 # Boards with J784s4 SoC
 k3-am69-aquila-clover-panel-cap-touch-10inch-dsi-dtbs := \
@@ -434,6 +435,8 @@ k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
 k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
+k3-j722s-evm-fpdlink-fusion-dtbs := k3-j722s-evm.dtb \
+	k3-j722s-evm-fpdlink-fusion.dtbo
 k3-j742s2-evm-fpdlink-fusion-dtbs := k3-j742s2-evm.dtb \
 	k3-j721s2-evm-fusion.dtbo
 k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
@@ -536,6 +539,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721s2-evm-usb0-type-a.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtb \
+	k3-j722s-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
 	k3-j784s4-evm-fpdlink-fusion.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso
new file mode 100644
index 000000000000..05fb61eb19de
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso
@@ -0,0 +1,179 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for Fusion (FPD-Link III) board on J722S EVM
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
+			compatible = "ti,ds90ub960-q1";
+			reg = <0x3d>;
+			clocks = <&clk_fusion_25mhz>;
+			clock-names = "refclk";
+			i2c-alias-pool = <0x4a 0x4b 0x4c 0x4d 0x4e 0x4f>;
+
+			ds90ub960_0_ports: ports {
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
+			ds90ub960_0_links: links {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		deser@36 {
+			compatible = "ti,ds90ub960-q1";
+			reg = <0x36>;
+			clocks = <&clk_fusion_25mhz>;
+			clock-names = "refclk";
+			i2c-alias-pool = <0x5a 0x5b 0x5c 0x5d 0x5e 0x5f>;
+
+			ds90ub960_1_ports: ports {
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
+			ds90ub960_1_links: links {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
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

