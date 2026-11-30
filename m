Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019287;
	b=yZwwfUy6ko+Zx1CydQUfNr6NkwO33kxWZpVEX9spQokjj/6DyswAwNKimcm2SY5c8pOH
	 G1SF3yyspddd/2FQMxb1awTSWfvCk7clgLh8Qugn6KNTrq5jBiZViMutnx5/XvfIu8Tz+
	 f3KKXy2LZy//J3LDHZ+o6naJgOLsPG1hpilid9yg6B0cKX2FxGl8p8YH4nPBRZXV3F+IM
	 HF9kgwzfzvmrbTLXGf1VHmIqpSu5EpUZLir0XcD25VaU2gLF9gMCiY7wYlIpL9IFfKy7x
	 gYdlFKDJ/Zdv5VtErg3+Wo+0S3XUSpjCIm+RnGxBxCYmiqj2Fa0pbbTPqcvkiIDJiUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019287;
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
	bh=ano/HfVx/aN5qIGFlCCKArtJ21aEMFvvWhgbrhX5kw0=;
	b=TF/ThDEtE5iutnT4SfnMIV4iKSySpu3B73cvVHcNa79P28MqUFWRcsoCb6hNdLIgxz2J
	 sdndf/jyk8soEyOc3eO79u9jUtHuaugQWG1MK0BojkEmHIXKjivpcTckPx+AOcoItweoC
	 txBs05VeLcA5AIrNMd68XwKoRzH2TcS3sTXvR7h3eM6TEpqHbtNR03GVjH5GCIPtpRvDS
	 SPhVd7Xcsu5wIngRWj4hrVilbA7rOqw31nf7M5eiHQQvbAJJc6vcq3uwewgqbnh3YA6Z4
	 SYI7gfUNjegnzkHJLy1uNjfEqhCBxMQBjcGAmkLUGDBpFK4wIbFik+Mysstmnxzfx9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AlVJzI6U;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VS7bluJa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC1C606A327
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC1C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AlVJzI6U;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VS7bluJa
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HexW1132871;
	Mon, 30 Nov 2026 00:14:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ano/HfVx/aN5qIGFlCCKArtJ21aEMFvvWhgbrhX5k
	w0=; b=AlVJzI6UnSymGomqV7wJsjmjyVm4o9ieqDe95cNDzKNUmsM5KrPrRsY/I
	9wfey4ZZrlHqC0ktC/TLiapJ7o551Em1tbzLpUDtNNKhjNo/yGgxkTarY9J1Y9Hk
	30k2bTlzWbB/tbrHUY/mYujRS/LjjJM09CcJMcKu4qvy8anwUcElMYWvI7sZPG9s
	TlYXu1yiymUojA9fSr/ICCF6kXd/DmLHo9CpWn8sEjrP93WDQKyOFGvul+d/1RqH
	LFu170oD3JR8GjLbX589davUNUP/6X7D5DhwrXjLf4ZR33kp0Qxq3H1wFMXFh0pm
	DhM1ncx2z9KLrDRle/wqSiSm86nrw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011047.outbound.protection.outlook.com [40.93.194.47])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bwh1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:22 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gTxMGM2JuYSp3FQfHlXio+MTyM3sjuU/VJkJYvXCPvN0hAN97NlRQ5dVKGZx1pNXVxFLjgbwv0zMO6mZjSgOXuMr3SKOkKUlkajc2g6IRI0SNbf/tDW0fbP7REb1pmIQKFIoqYYsp3gEDobWGInbMaGeFtOUbjtNTFVehhdRiLDi5/Gyg7ff9XRtBAL2IZDGaMRgKUME+60hY67sAPi0Z3pWRTRBYJL5oaENXOnhE5D2iipoKE7KlqfpjlEzfEfM8mXMfqt2W4IKe6Jdq5T3WjzBRf9Fsh95s5Jd6Mo4V29grrEA6xPC1FZs0bOMKfaBXwE8fqX6rlc/R1r/EaQs/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ano/HfVx/aN5qIGFlCCKArtJ21aEMFvvWhgbrhX5kw0=;
 b=IJKsKqaBIqZhdENwSfxcyED4YK/fKxaNaPg3KR++tIFD2LVULbZplggouuYx2ehR1lOeGBpSjMc67+N4tNsiv4B2ECVYGTlYSr6ZSN1DlQ9NjBBasdMs17bGAmTTqRXSEbXw8iryogw/KbTgMhJXPjlruTlz5HkkqM47XJ4rE7+87ay+Yo4tJIDwhdSjHyCQ6a1GXS99eKKOKB8em/mlALmw41mp4jailgdeDJj58zuA7JfYuo6ddPEY+Raqs08w44aoiQMeHkgLe6bxaCG3v1eHsVajsGT+y0sj1CKlgnUs+dGftugdPDZWHlO/+AVz9hR/oCT2MQ6kSqZla8kI7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ano/HfVx/aN5qIGFlCCKArtJ21aEMFvvWhgbrhX5kw0=;
 b=VS7bluJa2yQOMS7WuWD3Cp1JfjcOhLlvR90bleIWbZ7V0wnSHytsp28kmWGeAHHP5aIp9SoS2gHZpeazQMGljA8RXpGbodBOs3MRye6GJZNi47UnoVvFF7RXE/+OqF2Ilt5Zju0BmqIcjUheENHqwHIliDFoMTkPhji4yLz8mYc=
Received: from BN0PR02CA0019.namprd02.prod.outlook.com (2603:10b6:408:e4::24)
 by PH7PR10MB6106.namprd10.prod.outlook.com (2603:10b6:510:1fa::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 06:14:15 +0000
Received: from BN2PEPF0000A890.namprd04.prod.outlook.com
 (2603:10b6:408:e4:cafe::2c) by BN0PR02CA0019.outlook.office365.com
 (2603:10b6:408:e4::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:14:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A890.mail.protection.outlook.com (10.167.248.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:14:15 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:03 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:14:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:14:03 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU03698465;
	Mon, 30 Nov 2026 00:13:56 -0600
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
Subject: [PATCH v4 09/18] arm64: dts: ti: k3-j721e-sk: Add overlay for fusion application daughter board
Date: Mon, 30 Nov 2026 11:42:17 +0530
Message-ID: <20261130061226.830617-10-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A890:EE_|PH7PR10MB6106:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e05ad37-2522-4b0c-0253-08df4ea92904
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261021135927099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	ih41O/zySHhjaHIlhuXZVjpsuSonuU0XvHdC7gmB5XqvMz4r6HXJJ0D6ra/M6/q38iRfLsh0VDxFEq9BR6/6cMulMk9HAgyy1tdjEUKKoLlEJKEJ5/QbK4sUjlKtqplsvU9QNbk2ppFIyfSdrntGuwYom0h9es6BIBapuhwhAOYiy40VPVaX1CfJMZ7AznU9Sx+hAiEW7jH0Rb/V82ohQdqC91+NqxP59zbLyKw6LFm6MmpItvYJSnKrI9yY6vxCzwVuZHB6Jy9cI1MAklT2Aatff+T1je+vL6kf7OeXdjVq8v8paWVXnC8+/80XCpJVGGIYlCBf15Uli3e1xExMD82dqf/Cjnw/s6K0NHt43oJvDFn8e/UJJmgqeMyl+r7hjile5qXs/L/Za3Tx1Hw/qPVjQA3t49sWavOx2jVSObPk4K8vG3hwKyEhZ9iXzXJ6oDqXGhu7nW4YkBMZ7sKxFAOOQtUThdrC6lHoH1WfPAsAcIvzGE3WkYO1B87raalQzsD+dHHG6EcNP1P+MpugYD9pybIwnnjERSvOD8dLoPG/YuJn58AQ7T5WFtQUiwHUcjJvN4LsovnVwmU9e8i8eHS0El3bKPSAWh4xr+53TgjzlCAVQ4Jfi0/ph/WoPPxjgSUAZJa3DOa9wNyrz5+2Kw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261022075727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MR85K97CY2p5C0TpWcCnV7SqeT6Bh51D7/AEosOVzPH2NkM7RG0L0mfm3hqDh6LSu/A41uH+GJwduphf8S9Ppo+/jgWIULXGi+XbQVV7mwZf8ENKb+F/K0ZPIp+iptuXPqNVTwf9Sft+4Bau7pFdh5DKYITZMbGJcOCArphcMxm/kj5rl0Ur7n+PI+HiWiu0vUF/herT5OInETv9AW72CuOLrMakODVw7UBX34gP/Lrj43NpVd3KNtKy97IsG7G4+h8dQNywcQppYik2gqvSnkvWwdc2+EA8UOFuHEng/Kbk3iecUUuhkdxZpR3x7Laxiy2qVGXpwZ7p+HCj5XKuOPI/A6afdtq9hm4ELtlQ6R49znCRcu33/MR8lV8AG89J6xEqbOAI6PEi05BK5OH1qYhmJpKk9uBH3hraiXPT3CJNtskJL5/AtrXXJSSPogcY
X-Exchange-RoutingPolicyChecked:
	D5n4lXdiG0wJUFoh5kkS6qFhzyEyIyKnWFj9JClsH9eUMravrm989wEkYXd6pg7HPpJ7lrVUAniUq9s606xBPpyhtwljQu1dCTHYGYCWaxPq0y1Ya2B5JnE7cOXDz0Ziqi9/90TyS+1Ii7v5KeO2WfK1Oo5hvEOqB6OdJBI4LfS+jB2/fAwHguEA4jheU59H96b7nublMfDIqe9cDyUDPjnlOFludJ5rpOQ5gnb2wukNHQt1U8Ho/qshNLWsUDlwrhc8ayVRwcMpJeKxtQM+WkBfy4SEDxXh4OvTTpM0U0IgGnMIS3pUpuEW76To6K1uqeu7uOJ2XrK/W7izU6wFQQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:15.3218
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e05ad37-2522-4b0c-0253-08df4ea92904
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A890.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6106
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX/G4IHQohmhXA
 y4RfE7wtpAZEFrLx0mX2yw9hVd+91Q7k9XBJLc+yQFWyihpHIBKN76ps8DiuksY1Yyyc/b8ki93
 wwYQIj0NWNfw/jZ0rBXTZt1G937krX4=
X-Proofpoint-GUID: VYCmXA8QK4G6asrg4jFG6U7Po6a3eUxV
X-Proofpoint-ORIG-GUID: VYCmXA8QK4G6asrg4jFG6U7Po6a3eUxV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXzgABGo9eKJoX
 dVV1bZuqmR+jUEwtKbD/d2C/6nrAfNzMuiS7GrSNvOVrTWOU51LdpLcVVBETVrukLtpKunowW4X
 6mCOFv2Mp9fB7iwvyxuKbX0nFXwtbIOtHj6U/hxeFzHZ4zji14OQ9ztnPQWc78X60R3dt0fWvwa
 /avSsuxpOsGQ6KosOjT3JYXow9B5U8VK2SToB3x8Cr+h698LoHM3O9lSUKkDDTbrv4GT7qU05YL
 DKCNSsa53dCyFiyvCq/wPy6lis4DxjyZNiFYtkmDNeJN3SyUsPjms2hK4LCu426wGYNxN9nnOzl
 HDuy49Tg5IF/8IMYFgoObRC7khD19hLPojmT2vGdZZNvzWqrYvbR6pcBosnQ8YOUqiaq8wmoQ/N
 ZoENj1jm3NTpjEnAPNJYd3mOWGvUXkqMIvGia4RT+Eip5g/f4Hop0COp4BMD/9jiwgSCQzVNbWl
 FSukebjW2CsIOCtDzLw==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0d143e cx=c_pps
 a=bw0VQspFR1l10E3Rz9sV8Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=iY-8cndAAAAA:8 a=sozttTNsAAAA:8
 a=pRwNsHQxv31YUGiCwkMA:9 a=spcmYsBHvreeK_59bKkA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

Fusion application daughter board [1] can be used to connect multiple
FPDLink-III based sensors to TI EVMs. The board has two DS90UB960
deserializers, each of which aggregates input from up to 4x FPDLink-III
sensors. Up to 8x sensors can simultaneously stream over the two CSI RX
ports on J721E-SK.

CSI2RX connectivity on AM68-SK and AM69-SK is the same as that of J721E-SK,
hence the same overlay can be reused.

[1]: https://svtronics.com/product/fusion-application-daughter-board-evm577pfusion-v1-0/

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |  10 +
 .../dts/ti/k3-j721e-sk-fpdlink-fusion.dtso    | 172 ++++++++++++++++++
 2 files changed, 182 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 88d76d979451..a5155280b277 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -181,6 +181,7 @@ dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie1-ep.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-csi2-dual-imx219.dtbo
+dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-fpdlink-fusion.dtbo
 
 # Boards with J721s2 SoC
 dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar.dtb
@@ -376,6 +377,8 @@ k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtbo
 k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
 	k3-am68-sk-base-board-pcie1-ep.dtbo
+k3-am68-sk-fpdlink-fusion-dtbs := k3-am68-sk-base-board.dtb \
+	k3-j721e-sk-fpdlink-fusion.dtbo
 k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
 	k3-am69-aquila-clover.dtb \
 	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
@@ -401,6 +404,8 @@ k3-am69-aquila-dev-dsi-to-lvds-v2-panel-cap-touch-10inch-dtbs := \
 	k3-am69-aquila-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
 k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtbo
+k3-am69-sk-fpdlink-fusion-dtbs := k3-am69-sk.dtb \
+	k3-j721e-sk-fpdlink-fusion.dtbo
 k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
 	k3-am69-sk-pcie0-ep.dtbo
 k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
@@ -415,6 +420,8 @@ k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
 	k3-j721e-evm-pcie1-ep.dtbo
 k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtbo
+k3-j721e-sk-fpdlink-fusion-dtbs := k3-j721e-sk.dtb \
+	k3-j721e-sk-fpdlink-fusion.dtbo
 k3-j721s2-evm-audio-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-audio.dtbo
 k3-j721s2-evm-fpdlink-fusion-dtbs := k3-j721s2-common-proc-board.dtb \
@@ -505,6 +512,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am68-phyboard-izar-pwm-fan.dtb \
 	k3-am68-sk-base-board-csi2-dual-imx219.dtb \
 	k3-am68-sk-base-board-pcie1-ep.dtb \
+	k3-am68-sk-fpdlink-fusion.dtb \
 	k3-am69-aquila-clover-panel-cap-touch-7inch-dsi.dtb \
 	k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi.dtb \
 	k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi.dtb \
@@ -513,6 +521,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am69-aquila-dev-dsi-to-lvds-panel-cap-touch-10inch.dtb \
 	k3-am69-aquila-dev-dsi-to-lvds-v2-panel-cap-touch-10inch.dtb \
 	k3-am69-sk-csi2-dual-imx219.dtb \
+	k3-am69-sk-fpdlink-fusion.dtb \
 	k3-am69-sk-pcie0-ep.dtb \
 	k3-j7200-evm-pcie1-ep.dtb \
 	k3-j721e-common-proc-board-infotainment.dtb \
@@ -520,6 +529,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721e-evm-pcie0-ep.dtb \
 	k3-j721e-evm-pcie1-ep.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtb \
+	k3-j721e-sk-fpdlink-fusion.dtb \
 	k3-j721s2-evm-audio.dtb \
 	k3-j721s2-evm-fpdlink-fusion.dtb \
 	k3-j721s2-evm-pcie1-ep.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso
new file mode 100644
index 000000000000..28bb4b265494
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for Fusion (FPD-Link III) board on J721E SK,
+ * AM68 SK and AM69 SK.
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
+&cam0_i2c {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	deser@3d {
+		compatible = "ti,ds90ub960-q1";
+		reg = <0x3d>;
+		clocks = <&clk_fusion_25mhz>;
+		clock-names = "refclk";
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
+			port@2 {
+				reg = <2>;
+				status = "disabled";
+			};
+
+			port@3 {
+				reg = <3>;
+				status = "disabled";
+			};
+
+			/* CSI-2 TX */
+			port@4 {
+				reg = <4>;
+				ds90ub960_0_csi_out: endpoint {
+					clock-lanes = <0>;
+					data-lanes = <1 2 3 4>;
+					link-frequencies = /bits/ 64 <800000000>;
+					remote-endpoint = <&csi2_phy0>;
+				};
+			};
+
+			port@5 {
+				reg = <5>;
+				status = "disabled";
+			};
+		};
+
+		deserializer_0_links: links {
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+	};
+
+	deser@36 {
+		compatible = "ti,ds90ub960-q1";
+		reg = <0x36>;
+		clocks = <&clk_fusion_25mhz>;
+		clock-names = "refclk";
+		i2c-alias-pool = <0x5a 0x5b 0x5c 0x5d 0x5e 0x5f>;
+
+		deserializer_1_ports: ports {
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
+			port@2 {
+				reg = <2>;
+				status = "disabled";
+			};
+
+			port@3 {
+				reg = <3>;
+				status = "disabled";
+			};
+
+			/* CSI-2 TX */
+			port@4 {
+				reg = <4>;
+				ds90ub960_1_csi_out: endpoint {
+					clock-lanes = <0>;
+					data-lanes = <1 2 3 4>;
+					link-frequencies = /bits/ 64 <800000000>;
+					remote-endpoint = <&csi2_phy1>;
+				};
+			};
+
+			port@5 {
+				reg = <5>;
+				status = "disabled";
+			};
+		};
+
+		deserializer_1_links: links {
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

