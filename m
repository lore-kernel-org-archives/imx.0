Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019375;
	b=P5TMOS0slv8tSs3gH8wlEz1oxLuMI8WEo05npo5hwp9twTA1txFPoiAXfTSOJCv4CuJy
	 IoallxKXwQyHhObI5qEHbchrcZXHDnHMiJB3rlbnL72b62dTOXpY78Nd0ioUQ3j1UqlXF
	 QLgOTV5oq9GZhYsRl//jqMSJ8mwrmjyaYWamRHXb5E6kF18yiRSPsZGBCrLlenbhmBiNe
	 qVWR2vQ+ciBJ/3cfQOjmk5xh+9ZcwGhvzC5BNVtzZMZnr8CUB9By9ch6H0+VrGuiKX0NE
	 H+nDgSGRaxmZxfA0a2tkv8Sdtie+oq+yitG86MRbrxo426X5/AiZqrkNB/wDpev2mLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019375;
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
	bh=v9LX9Teb8n9TP3M0CFT/sS76GXqNkOSdBiQ0UdY4hW4=;
	b=LFQshg6sRd3NGEalf1XuGwa+3Lx7RyW/P7w1au/0lnPlhgfTfVfSbu/xsjqYjlmueUMo
	 Q/+Np4yJ3Hx9mrxuu0hpPspRobnEkmO987kBqEz2H6h9qoSVZZAWLmGyUpEnNIoyZWQzI
	 IxHll0O8tZlq6mUVjDp9c3LWoLyYdFziBohThAWONo4OPc3FDZbdub68OBv6gP5slY1Fy
	 I36V36wycrxrGUHJuSgLSeGEYIimVuCvraHV8yepig+HY19wli0i2ZWiB6qtfMXIDmgJt
	 YpBoWOQPN0WUBDOLN/4duNYx6lQvsgA1Iqk3HLtr97mYhOYWkfE9Es4yge6ZYcpMedg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=brEqoZRo;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PVTSnmP0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B75606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B75606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=brEqoZRo;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PVTSnmP0
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vnuk551286;
	Mon, 30 Nov 2026 00:15:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=v9LX9Teb8n9TP3M0CFT/sS76GXqNkOSdBiQ0UdY4h
	W4=; b=brEqoZRoBIt+zFrCUq9L1tknijsxmIoUTnfN//woESAin1tFmXiF2+xQV
	kb7ayANTRE5DHcrXsTXv2XNcz8wNbJ/G4oeG2XhK2WyHkmWFHHUAdYkWHfnXXPG0
	L3DAyLQYC+dZ3ggoaZPZm2tiwB0Rc9r96bfkwcs4DZ4l6LdO8dYicQHIHgJVm9+H
	0+REhsnByy/xWr7LwWd4zA5oXr82cGcMv1dJNudhJnIZOiJl43WLlvw6tB+GDufE
	qNehvNo1bAw8J/vWwNpgoFeIBFcD3m5PomzDxW0tb+jV8AWZNatyOwqzw4BJtz0C
	blnwrChyNjLHHEOyOnqMpxyN6xzHg==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011018.outbound.protection.outlook.com [40.107.208.18])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg31h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:15:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iJ/GQpZopM0iiJghxsGenmbV4AkVvuZ0GooLPzjp3TyizdWoz1xVUPm3iWXPebe3NtJRiE/Ti2/AsTk0VGWUemz2k9xHRnbrXEN9/EK3app8ZjId7s4CmfGnFL22/v7MAnqLotK98nxuZKBSy5ha6Fqd1nR2ISFHE21N8NwQeEQPeZ5wJ3cqf61xn2vXr095IuRI4B3pCSouJgGN4mm+Uqoj7m69L7TRcYbiAyxn+LRdg5EX+cWjNGWJzV/1BQsNyM9+GSys+eO8XaQ71Akqa2bZrC2ZqEYvXCRpkV2wX02uMWs/ZUgmvHQk0NUyg3SwrktHrdHB7BZ2BY3RPknOKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v9LX9Teb8n9TP3M0CFT/sS76GXqNkOSdBiQ0UdY4hW4=;
 b=gGL1T/YoDyr7fPyCiwxaAGtU1FiIfTv3WooY0/blPrRwSbBuQMhyBHxAjzt1WGerdEUPZG+EMt2kMNw7PJ4J+/nIGwFbya0MOzWM+nMynAP9pPAXp1Ml6BgMJrDH/BGXKuIlCRuTl4pi6WvzrQ/8Bi2gpF6/9lDay5SSVtPHIA8Z00LJ1peWXFuizAySWXTU28Bc/fzMK0dwm4DxvgF8s9QE/27KMgQ2OfMt7xJTVz8OrHm+6QShYxgu3252mhTmUKiUR82xuwXR9GNWH4leZ5i6p3RJAPIQAtiGJBeYXk3MaRA0k/AiGKGRgNQkVXLXctZcZCDjnqdybuPUpIlrbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v9LX9Teb8n9TP3M0CFT/sS76GXqNkOSdBiQ0UdY4hW4=;
 b=PVTSnmP0tnREoQ0/iRa62tbVwPR0nT4/Wsz1HLMw0fFHBGdyxQWBh4VAAMIkCxlaqWu1uxE/BTyqmD38GXPA5TvuJU0talrLwC4JpEOjRNg7TnV7R1HrvtlTYlcGRkYUJR6C4UTl8iQ/gMs/eozikTwkVgGoMx+lv3Yndb3z/TQ=
Received: from MW4PR04CA0178.namprd04.prod.outlook.com (2603:10b6:303:85::33)
 by DS3PR10MB997703.namprd10.prod.outlook.com (2603:10b6:8:348::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:15:31 +0000
Received: from MW1PEPF00018890.namprd03.prod.outlook.com
 (2603:10b6:303:85:cafe::6d) by MW4PR04CA0178.outlook.office365.com
 (2603:10b6:303:85::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:15:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MW1PEPF00018890.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:15:28 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:59 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:59 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU73698465;
	Mon, 30 Nov 2026 00:14:53 -0600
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
Subject: [PATCH v4 16/18] arm64: dts: ti: k3-j721e: Add overlay for DS90UB954-Q1EVM
Date: Mon, 30 Nov 2026 11:42:24 +0530
Message-ID: <20261130061226.830617-17-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018890:EE_|DS3PR10MB997703:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d559133-5821-4e24-598b-08df4ea954dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|82310400026|36860700016|1800799024|261009223027099003|261021121427099003|18002099003|22082099003|3023799007|13003099007|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	k1EOWOC4JpTBOqax/F5eBKtugVFkxutn94zQfWytf78IiHFpabs6Zy3WZrfPl+cjKde5Or7soOpi33sPlw5PWKVv1zJwfHTODm3pVN35yqNntEplfA+S3eZads39VNdR4hYSIg9/cZ2xsCLkEvro+wW2RwnW4hKRKKf4OszHsP8LHeFeFwaNXGUIIs+CMtinVAseGKYjszSZW0ZuyC6NkLtUCFLdJaK3JrbYUgoaG9UegYt1d72XNY1gb7quYfTF/fZo0lLnqV8sbzv0iip3PrUqFGkL5a/IazoIVnY8ooJUu+PZkBkeRFneH2dhvgcFD8vL+U12eWTqXv3xpiXlf1ff08wyaHg4cZ9icRFmv8GMDYTlzG+d3tCjiWDmy0vn1Nyi2MTEh1Yve3bM+sAqsg3kEXwfzX8ETjXj4CzZS6bq/rSMBU4PArp4wsfZqTt1/ZU62EC2R6ZUiq9QkFGWLggFb4T7/NoKyJDbIbbugpaEAlX4fxUtwfti7hZc3BscferAxgTASAg+TZcsxzvGO7apSuI8Ou5CpLQ5PKdoGkd0KMQuPIka+V7fl8nvbsxqcjaN/n5YM6wDxba1HmYcbzYXxdUsJVutQhwkKt+00YdZmKOw0N/DxyP7QCt0QJRi+ac2hBL3pDxHxmqOniTHpQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(82310400026)(36860700016)(1800799024)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(13003099007)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9eZz5Z/6dcL/NH95jghP4PU5V4ZUZhelGT6+doXI2fhUaZzISRFNFFiogh7IssNlbqf7HTEFEv/sZ72jmCLPInDG6Wkc6QtnOKt8gYhcF2MEcGdkJmvF8XQqKNzdHSCTP+kcMpPZ5SGCSiln8WrxrHAA5JkOhgR/hva/X+7RxudOCo1s0xqdA+7Hb5GUthTT7/CXhi41YTkpHudjp3oz7PQut31lNfG7GDxhpbcOAHRYfrCE6ygI2VZIJI2PGyD6rUL8dmnSfZkM7I7smJ1BysObEPS1OYSlYmrr4XS+j6uT7E2X51GmjLWmNbA26zshIKykDhNvXfwbLf+PpLa0n1RZwFULX3btbps7Sw2X+i+AP7ESx6YzhGfBB7GLkRq7iaH7VX+t649x7c6dVdGxSyzjCyvyxZyP+3aJhjQ+LShhTuS8DMCiv4LS54Hbrpph
X-Exchange-RoutingPolicyChecked:
	cHDoXmwuH3htYpsxDm6teTdQly+nO7SpNo0tQ07E2hWq04GTqJf7s4YJbZPIxnCvGlyjGDYPjYO1R+wsmU3egf5dMRZtjnYqLs8q8iuuqiCmKgFgW6Q9WstH4llauDwcL9E2zFqb4J9qy04HUWyIInVTlY5tYvv2kZp4ZJK+iSD21JYOpRf96g4/EcCWPdmF2E0bcV21P98+7DHsWH5NGKEhizrx/D7c6uEFQMytUsZLO0NJuBnkISOSJEiUR/0OHM+Qm5r9voXLkiOynGD70lFUxSt+/KMLb8tKwXyif8XSWcDSvniv08xHIDw3/DSXe7XyFt1loM8aPZWzkz8p/g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:15:28.8718
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d559133-5821-4e24-598b-08df4ea954dc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018890.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR10MB997703
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d1487 cx=c_pps
 a=6KAf8mVNDH8Ped3ZwZ6wqA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=wb0ZgZgsLJO2NsATMoAA:9
X-Proofpoint-GUID: nhXRR-OhfkFfzoA_L_a9q21VEsfj-XuA
X-Proofpoint-ORIG-GUID: nhXRR-OhfkFfzoA_L_a9q21VEsfj-XuA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX7Xp0iMzOOFjm
 a3WkJcHODmJmT5u1y4MI5SLsqtpHGOGKpzRgIgEO9oFInj5fUYXB1MrMcmaRL5hlrwmTA85aphL
 GTNCsy7Q7U2ALa6M/pfppuT4fQLYDVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX1Rf3/3PZBLM/
 Mo5TX/hoaT73UBn8abbkG7swGiYR+++Bug3k0CQga9s9vRk+GhzxUT/C/gAAFBZuDpPREg/6Xzz
 Csx2jmdF/5ViK4WlKrJ+W5YEPty/1XvKPGs0yTyvftZj4tG2YMfsYfRslt30LiTN/1K/mnkeWRj
 IMfs28LGDu9htXGtFIglHh11GlKuiU1Y0uGBQUYf22AoryyYjZLUx1LLdZ1UjXlc+lcDY/VPG+L
 XdctbTcuCqjQ5nmkYzB2hfO3s0jUjcK/XV8RZBaRt5a6oh+dgGKRdFFKtAd606p72uh2sso5qvI
 CvQSpXArNKlN6qIlo41uoxb4rbB7p0kvVCBE43pGQmtqPR91qokpC6qNQh8HlO2JZLmSE6zA4EH
 s44jeoTYVM41GuG0/3vP6hbRd8+VcS1+bL0Bv1jg4cFK19lDhHO38zn6ZLRRclNkEBHKmsdz1JM
 0Da3pFrnPzSFJbWGo6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300024

DS90UB954-Q1EVM consists of a DS90UB954 deserializer which aggregates
data from up to 2x cameras over the FPDLink-III interface, and can be
used to connect FPDLink-III based sensors to TI EVMs.

Add an overlay to support it on J721E-EVM.

Link: https://www.ti.com/tool/DS90UB954-Q1EVM

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |  4 +
 .../arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso | 83 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 39154340d2b4..156a9e1ff51e 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -179,6 +179,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi-exp-board.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie1-ep.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-ub954.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-csi2-dual-imx219.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-fpdlink-fusion.dtbo
@@ -428,6 +429,8 @@ k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
 	k3-j721e-evm-pcie0-ep.dtbo
 k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
 	k3-j721e-evm-pcie1-ep.dtbo
+k3-j721e-evm-ub954-dtbs := k3-j721e-common-proc-board.dtb \
+	k3-j721e-evm-ub954.dtbo
 k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtbo
 k3-j721e-sk-fpdlink-fusion-dtbs := k3-j721e-sk.dtb \
@@ -556,6 +559,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721e-evm-fpdlink-fusion.dtb \
 	k3-j721e-evm-pcie0-ep.dtb \
 	k3-j721e-evm-pcie1-ep.dtb \
+	k3-j721e-evm-ub954.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtb \
 	k3-j721e-sk-v3link-fusion.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso b/arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso
new file mode 100644
index 000000000000..8db95c977071
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for DS90UB954-Q1EVM FPDLink-III deserializer board on J721E EVM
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
+&main_i2c6 {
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

