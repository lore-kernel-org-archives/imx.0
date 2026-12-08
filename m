Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706259;
	b=bAshvIEvsGpfhfxW79TcaK9htGMKZexqPQ4/ykO5Jstc0f7ay1H/lNXmJmojMOriLQ/n
	 cJJPrggJJ2TVj0ug8F1eop1maQhCz3IsG7Zbysn0eGp9W+VXatjGJSBqJOztp/FfPLwTa
	 f5h8gqWyb5L4taJFjxjNivbgZVhYmB16tTxobdehtFi70jDWHMi1qqjTs+uJjk+D6dYD4
	 WuRfy9oIQ8OQKm3vYERvaH9d5BAhGSiPIckHo3l1K7Kq9gzlp9Wh6iXdNEILBKPZemG4D
	 eRNt07CkiAryWwWIEV9HynnlehLiOk1EgVCUphWg2SJt0paqvNb48usume3ssPZAAHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:In-Reply-To:
	 References:Subject:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-EOPAttributedMessage:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YCAD5hAWggv0WZubLDOhT+sqpmfUMy2Ha6E7Q5ZPaLo=;
	b=TqXeom5FJ7qiW37h/QNXkwsKiduS0+HSoBwS2zzVr5lq9bJ6fzkFObzimLMaTBHibeIP
	 /osJVDjGn/laWfw1zIs3ODXrnp02NTIO/4+XwXt6PIvcJt9sMHJJa4VPoj87ox+AxfWzH
	 wUsXFHXvUX0d32CvHcTPW7i6aUtvGaaS29sBaghdF+U6kZd8mX1MuigrfE3RyuESlLCeX
	 aWH4m+WMYwzCKVV6d02PJV/b+6IMHuI7rqcCOUdeLG7mOmBOzbohWaScS+ugIP27Kshfi
	 fchDYBrVW40CaapmlzSbd96IozOIXmuH+BHF9GEF5F6ffEnoNbHYAjclD3GlHUYloaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NDSNHkXW;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VfmGgqJT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37568606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 05:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37568606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NDSNHkXW;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VfmGgqJT
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B81j1K41104688;
	Mon, 7 Dec 2026 23:04:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=YCAD5hAWggv0WZubLDOhT+sqpmfUMy2Ha6E7Q5ZPa
	Lo=; b=NDSNHkXWWp7pJy0Y97IB95J5le7FJsMI9dnnLRIpqz7ZS3WWXpCCjPK4v
	MTJhH9mApas5TLTEkcUQ3Lv157UkPPitCKQvQztjuqsIWvcgcUCJ+/wRSfuLuRjM
	cbQTgzimOUY+0jhBPwD0y8W5PwbIeFUShYGlWkxHpunXAu7ahv4YOZ0OjG97nmLd
	L0I5KwDmcjDVJzEKMsuc6KiJc6KDs1SaIdw3DaaBuSDjR4ovwXOVca248s9yfLT2
	XCS6XCidQidB6m3H7TaLz2OCqZoVhJRCS1H/1rFTgdlbMN922/LAZuj9az8opxBX
	MCAUDZ2pE5/LYICU738HDco3sYMvQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012043.outbound.protection.outlook.com [52.101.48.43])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gp8qrf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:04:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FBH7HIxtJbFCC3W2XKEWNFaMldXm70O+u/kxAl++igfOUZls44gCNWFsCq7TdxYWnv74yhPCPFYkJQbGxoZN8oK7mVTqEwyuovP0t962Xme4LPpTsgCgRqoXsMWTSFHmjkSdbLfEMiQUIk2CH5G8cfp1VS2oyxqRoJ01y/LlNHTbv5iBrnwkO2JAy4h4a084sQbK7o9d34oJj9wYhgx4jVM3TLAceZWYh43G62IsUso5afinoXV1JXsmsQLy2ix6K5zkk2ilFje54qKb6rn194DxCpKdXIrE4KiKzRG0cldGO7HWe9VMZVuafDw2v6Bjrp4iEtRxImcSgFd+4WiIHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YCAD5hAWggv0WZubLDOhT+sqpmfUMy2Ha6E7Q5ZPaLo=;
 b=mgTTW8EbzoQlr1/dQV/ioS0fUdPYLS6uGhDiYchLRBW0/FvXK7ukPsKeXciSmifmzrtLfPr+uQhOM4TBtBC1fUbgcrgct6G+Dsa0c/fQPjCVM6ofd9sC8zUVDQXeRZP0OgqhGijCq99qKDOaXcbWrygvcbPt4PhwuLn6Jkc0VadZOcpsvr3ufMmsauqD3h1EOuCiSxJi255IuK02ux7QlkmtTg18UNggrxxSqNkdBID0iQmKnMZ9PgrtwF1+6vIs6HyxqkDzqBfi2LfWGFNXFY0fJON6PoXpbnMiQ65/8BuyYIfy+01XsjT7CTCyCusqOxPBaucJlgpH+JqZjcSSZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YCAD5hAWggv0WZubLDOhT+sqpmfUMy2Ha6E7Q5ZPaLo=;
 b=VfmGgqJTozVGLtT7SpbmEw4O+08I+/cnW6IGIsYVZi3oENkLc+4Lm9i93+TKIaP6mhwprKMU/qA+8eCRYgcRDxAxSXspNnt/GaNms28Z+jQ2QymwXi250ZbeEuP2sJfIVfVM0w89e/WnjiKE8/ZZj3oVhgeMynbuJpSRmJhTeFM=
Received: from PH5P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:34b::14)
 by PH7PR10MB6107.namprd10.prod.outlook.com (2603:10b6:510:1f9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 05:04:00 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:510:34b:cafe::5d) by PH5P222CA0009.outlook.office365.com
 (2603:10b6:510:34b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 05:04:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:04:00 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:03:41 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:03:41 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:03:41 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B853Y2W3694982;
	Mon, 7 Dec 2026 23:03:35 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: <nm@ti.com>, <kristo@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>,
        Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
CC: <Frank.Li@nxp.com>, <s.hauer@pengutronix.de>, <kernel@pengutronix.de>,
        <festevam@gmail.com>, <andersson@kernel.org>, <geert@linux-m68k.org>,
        <dmitry.baryshkov@oss.qualcomm.com>, <arnd@arndb.de>,
        <ebiggers@kernel.org>, <luca.weiss@fairphone.com>,
        <michal.simek@amd.com>, <sven@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
        <r-donadkar@ti.com>, <devarsht@ti.com>, <u-kumar1@ti.com>
In-Reply-To: <20261130061226.830617-1-y-abhilashchandra@ti.com>
References: <20261130061226.830617-1-y-abhilashchandra@ti.com>
Subject: Re: [PATCH v4 00/18] Add DT support for CSI2RX multi-stream
Message-ID: <179670616786.717138.12341532352609143546.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:32:47 +0530
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|PH7PR10MB6107:EE_
X-MS-Office365-Filtering-Correlation-Id: 16d826d0-b390-43ad-8528-08df54e8abee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|7416014|261009223027099003|13003099007|18002099003|22082099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	/skUViurnKmFgrL65393uK9yAdaPPIPicVFzTWxb1Jfs9vmjtRiQfdKax8i+zEmA86l7Ux008whk3vqjJ17GHhSEdn+Bzd1M/8BiG2xbzL7rzgA0wT017zkhJvx1KoGHVE+9OzjB6HZJBDSM+V6Zr666/IjNgtzAV61KF7s3OXb8WPYJpiK88iMW48/8VTTmcCTC4Tb4MoW781CUAjAVqGYy76eg2nJTvo94bTWvfAqAjHtDffyYub8hbJIbWCmv36ra9TyA2dAuw7CFBr37enx3Dx+z3RtOwqmaHFrgySjBYpdCr+3/bSd97HCD+xT1pfCQbAC5PzigKH+6Kll3MhZcjx7RVCQ7frjiSAyBcWzNgfotLY4MfKLwuxDF8CeleFnYWgxb7+0fzG4Cse8L7g7k0FmWnvg94Gx0qHRk/JJfINLitrYN4lWV//qXe6kZVfjyY7u8X9MVS+WKv9oeUm6s+vwy337CVVZTy3Z1OsMlx/Xuhhfgw/XIp+3Y4NJVfEQtwYJ2v1vmIBdRYDCU7TPtx7z7KGJ+Hw7sXLt7h3d63ff8ztnmrF4zioCL3EvJWzCfW2I1W/chL3ld21FwZusRZtz6Kf84/NtFwqbtI0bYCLTNAr5m0T5lKlSoztn69tCYR1QjCZsXNftEbdopBw6Q88CH6p/RnJ0pcabhjLI=
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(7416014)(261009223027099003)(13003099007)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gIk+v+dq+vXXlD43/fvfKm4q93tD17tduI38+JY9w0thzWliHEYsFg5W/9SPVBYu0Ji0omEQJdYNSb09tIquFUm1MOFalZj/TnUzEa0mSWPA3Z+W6qb1vyiIq5qyRrrCkFv5YMsClhs4p02KGdhqfstYxk5YlvMBFgXwgvIbvsH06lVqy30w2t0/T1pPBO9Rfww5tO83WGebcDKckHZl73YOZcVrDa2etjEUXsBoQkcSFsQbGuuvDJEmepUBr2jdKzzNQCPsAraVNwsqg71vQhWzHcPGBO4h6r/myLc3XScRIDojLgODMBinFoYojS2i5ej1QRyLhQaj/Mm3yk8gEi8RKTQk9nPv4Cuvk6XTTPZbreneeo/QRwB3Qbp9nio/ywBND1pT8U6lkjOWV3rKkCJH2Zt+d4VSI9ZyXdpv4C7aQciEBFcppS8g4aaABUqQ
X-Exchange-RoutingPolicyChecked:
	XtKD3bauZ6ehMJO/SaaK6gI7qqrCGtcqSnfExFutq0/hBMuz0X8VLgrEUBdVreW+acHZAMePQGSx4WtLnuLmH2EVTUJzsL1xi/Hq4WDCQDSrV+dsU1j9LIgWlUfpjTBrpyAYJuSqx1NTGFmARwug45/uNnDDu8RXbQatNbgCl0x0++sveINacUiEBzy0uleGdmifO4e8G4Y8pHm8X3zjkkZAwdcSsgg3Fb4bmPhjgSoNUXC14kFq9oFypuiyVrI99ViUV4Ug7GoB3wjFXLYNgTLz5/x38RvLvOpSiJI8+4T6K8Z6gENS3xqmwMrZBMK0Pys0oJBQWqRFCrF3wdxB3w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:04:00.2597
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16d826d0-b390-43ad-8528-08df54e8abee
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6107
X-Proofpoint-ORIG-GUID: JLkVivWOTcHzqmfD1-WJYXSLZYS5kkDA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX5e4OLqPMTWle
 b3pqK4/gZJK0/wJmdfxLNjSiVb8n/R1vL7htIMWOkWbfkQecntiuukwbJWPtH757Tsdh1XD2jvm
 ZVxQ6q7GtfSCI/6KCkmJUAv7jmer/dC2Suf0mLP35gdFpKWxG0FQIhFwiOoPvayv2h1w1wgFijz
 buVwe8FzeyjSXOylx4aSDxil84ypyoNC1LVqv6dSeNNwo+GToCwLXcokT+OAmMB4sQxBOftXGec
 alcDlsHt1ERGFeLNGgsSv9IKAlPWeyRaBZb2opPSMYhq+1RPSrzwdtMKl+MIGhBF3sZ9UeKaVg+
 bDzjvykI/XkvkNEN/hxAWfZfabcQwndPzoqXUefMgNNH2nH1sNk4LWV0kTNNubh06UyxSYEr6i9
 WwZ/8naltvRkRGcKdBRZqaeGHPuN/Qd65g8cy9mXQomKOkJaFAJgkiUqVHDnCSL0W30VwqTSN/o
 mrRFh2umzkOtWKL1Fcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfXw9qmXKqI332/
 lsN0bQfRMb5HDknHWbNX8U6ppA7E1Mk01uIBsEWs4Mwo9oqe3hcPHM6rZRTB3N//jjoqi5XmDuZ
 h4vo1Buuud2E2ap2jMAeKqS7OsVSJzk=
X-Proofpoint-GUID: JLkVivWOTcHzqmfD1-WJYXSLZYS5kkDA
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b178fc6 cx=c_pps
 a=5ROfPwdIRWh2zNeQ7OwrBw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=VNlxUXigRVVQGAjdgX8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080019

Hi Yemike Abhilash Chandra,

On Mon, 30 Nov 2026 11:42:08 +0530, Yemike Abhilash Chandra wrote:
> Add DT support for CSI2RX multi-stream
> 
> Support for multi-stream in j721e-csi2rx.c driver was merged recently [0].
> Therefore this series adds the corresponding device tree support.
> 
> Patch 1 is a cleanup fixing indentation in the existing CSI2RX nodes.
> 
> [...]

I fixed the minor sashiko comments offline.

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[01/18] arm64: dts: ti: k3-{j721e/j721s2}-main: Fix indentation in CSI2RX node
        commit: 0b6bb305d907afd1ccfae7e95d5d325a7029b3cb
[02/18] arm64: dts: ti: k3-j721e-main: Add multiple channels for CSI2RX DMA
        commit: b52cd16af275c217216f941e1d97e6d8b9d6bc55
[03/18] arm64: dts: ti: k3-j721s2-main: Add multiple channels for CSI2RX DMA
        commit: 93cb061ec2d54718f27b461f2822fb40372403b3
[04/18] arm64: dts: ti: k3-j784s4-j742s2-main-common: Add multiple channels for CSI2RX DMA
        commit: d5c536104c57031098a2a2dc6f1efbacd688c7c7
[05/18] arm64: dts: ti: k3-am62p-j722s: Add multiple channels for CSI2RX DMA
        commit: ed9bd543a25b40f644af3f0697499da6054b8bad
[06/18] arm64: dts: ti: k3-j722s-main: Add multiple channels for CSI2RX DMA
        commit: 5b859125aa09841b50dabe2b4ac3e9044dc5cdef
[07/18] arm64: dts: ti: k3-j721e: Add overlay for fusion application daughter board
        commit: b0d94dd2db99ab636ce5fe1631ce2cf6fdae4ee7
[08/18] arm64: dts: ti: k3-j721s2: Add overlay for fusion application daughter board
        commit: 308402b03bb582a3a3028b84c1bee9c0f7e85f93
[09/18] arm64: dts: ti: k3-j721e-sk: Add overlay for fusion application daughter board
        commit: 1eea9c648f69343abe53103b9e4456d5dfe13d1e
[10/18] arm64: dts: ti: k3-j722s-evm: Add overlay for fusion application daughter board
        commit: 5c3a04d7ea3bb2ef9ac972a6ac4d97e3ce24b0b8
[11/18] arm64: dts: ti: k3-am68-sk: Add overlay for dual Arducam V3link fusion
        commit: 6b4e34814e4fef24fc0401ddae0810c8e1505f09
[12/18] arm64: dts: ti: k3-j722s-evm: Add overlay for dual Arducam V3link fusion
        commit: c4850154bd168f524abc3cfc1cf64fc0a26e11d4
[13/18] arm64: dts: ti: k3-j784s4-evm: Add overlay for J7EXPA01EVM Fusion2
        commit: e39a086fbf87e545a6960914bd75f3199d187282
[14/18] arm64: dts: ti: k3-j722s-evm: Add overlay for J7EXPA01EVM Fusion2
        commit: 94c1f875ae296ce162271674546a20c9e6ab8528
[15/18] arm64: dts: ti: k3-j721s2: Add overlay for DS90UB954-Q1EVM
        commit: 90c9127c37f73760f674a1628abca3e5a2dbfa62
[16/18] arm64: dts: ti: k3-j721e: Add overlay for DS90UB954-Q1EVM
        commit: 339787104df5204994edaf9de492962a8c4ab3b3
[17/18] arm64: dts: ti: k3-v3link: Add overlay for IMX219+UB953 serializer
        commit: 4fac9e05d65cfc64194b2974c09dca14ab248523
[18/18] arm64: defconfig: Enable DS90UB960 deserializer and DS90UB953 serializer
        commit: facec21e4f933eebd207968b8810e51c29033b2a

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


