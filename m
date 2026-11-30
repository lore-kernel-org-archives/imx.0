Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019312;
	b=OBi4yjUFoUqEyQUwx/IBpnNxdiTMQ43Ezsu8mRF5HmzButT/LBzf85XMWg43MZ8iXD5S
	 0GkEOZlIk8kKU65eHVd4V8yMwAR7MJf6lrfEnCmg7t1sJfs9/9nAzW6B6tWVSd2PDfIUr
	 lxofNMlLiX6/PrM0xugIYY+szFcb1AOw2uHEEjRrWZSHXHqItTzWKoLpO0iPqALuLWNsT
	 S1fYBXo+fcDmOB85g9lPzbm8Gla3WqdlcchYcgwjTheuWHz2ZKo3ESXkV6R1f2hrCz581
	 +X+jrphoXsyz83dl0yqsun6peHk4wTKY7Vz5LRctmXaedG50nUpWd9avkKHOx9FrCCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019312;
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
	bh=dSOFxaToji+baO767k6ufjtksn3SAmMNyX78zAZ8NmM=;
	b=VzFlDGKP7Uiqdk4xftSLIqJU9tD8jnI5od5zGtISwSIL/mHRSAin4/162VcBTibP4/3r
	 QzAffzY3bsAwFrcnbxqf8/8p7BcmhQzHoX+XlZKQoEQXUJlGj50XHr5uME1cjWdBHq3Mi
	 K5cCQiA+9zCx2r/519uLNxx87/nsB3Vk8HcL38Ss1yFwiR6W9PSyHydQIxlcW4Wc0uCh1
	 tU/FSc9Vby/9WENytuP5lpCFpBdR0EmjB1sOs0UBJcW//wVxQUJ7+nVsIxhPf+daq1wM1
	 uWnacr6sYaNmYp4ONaxs6NRn72xcRJHAq2sE5LzfW7m5XlX7F6254C/6m3ySRGBXcVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qbRzgh9h;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lrnSKA6r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BD4606A32E
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BD4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qbRzgh9h;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lrnSKA6r
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HTGt754798;
	Mon, 30 Nov 2026 00:14:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=dSOFxaToji+baO767k6ufjtksn3SAmMNyX78zAZ8N
	mM=; b=qbRzgh9h+BzCo5POFaIabUKsiUwBNSW+/2s3nsLrrJa+Als/0dGm8shGA
	thzY8ZW3kB8QLoWb/98KdHiPrvwyVOjAo3qERjtDMckEqE/TG67MaQup4KOPaffk
	EV6VxA7AiQTOy20jzsUYvZ/BMVfn8pBU22OZMzlHrBUagHUcmP30YH9N0E3MSoVT
	8dCdB10h3A1ngI5JfcsB7av/ewNqvuxbK/2ReLf1WHPelTiwe/wrcTUlxSYNWpOJ
	E5ACdRUuuKWIzzwuxxWG9uriy2H0EVklmzXMQeZixtMn8a+4JIHsONjem6lmTKRr
	z4pFKOLKxKfVHsvOdCglBOz8U6HyQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010026.outbound.protection.outlook.com [52.101.193.26])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j8gusbqgp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IQfUdPJfkb1u7JLPz8LLLtW9o5h0QZc/4AT8DioHrIEyuLkn4mwMfBbL2fkKH2MUo2VbbwWkOmFKHAIb35aFthqhhkU41sF5CGZ1P+t8ulNIh8P62TWT1KjBIpD+GV+E2gmOC1ilsRNDTEJ7WfPQhLjTQC7enY27a9sa6xnez6bkpeWOV0rWZ+VrOt3A+euwz032n5Yi4MvryVOtf0c8ky3pFYxDvuCEvT0thI3CNqvL1O+8AfTEbxlx6oeojlj/t4fxPge06ySLaGEjbgBpbFBniXzKh6g7C/4IrG8ki//CH6euZbt4r1RY08e3DrE6qQOm2tvWS6KKX6yq26uPUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dSOFxaToji+baO767k6ufjtksn3SAmMNyX78zAZ8NmM=;
 b=AtFRGBtcbCRbS5lyonHV9kKFz5n62ct/3aQEOoA6aqYtnCmFqnjruz3SpovrQs0KUOro8kwpG6aIVYk+tsPFlC84i2drixnHiarReGyOzVpGAxpl4YBjx7NLtt7GM0E/0wEYtySyGuTLg0XPq94OzpiJtqAGoqhlXQXa4KzKcI8TCx+ziLdvgm6KgXrYqbDDoILoeDwkHPftRU9ejkAV4HUsIZkCa8n6GxKMCciDQAEwdCAh2adYMeEnugsK2UEZpMh9eFE1APCTEpRu3UVqGvCjRDslDW/IaW7lBpjQqik2xSojwj4pic1hS/OixxOegdgtIepjkjYl52Tru7NIog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dSOFxaToji+baO767k6ufjtksn3SAmMNyX78zAZ8NmM=;
 b=lrnSKA6rVFp2+2YIwnpcF7jeXnKAs20hf5KJsByuG84QI+5ESYnERzzKYPVfq8E+KU/ElekVl3BFdXBG/3i9ZypABnkEIEazVAR3MZdPYzQDn2jOVhtxGCOxBaFpSP/PxegpLvkUnh9PzsbLmVGYP0vYdyw7ZWGqkvMTfPW/cHQ=
Received: from DM2PR03CA0004.namprd03.prod.outlook.com (2603:10b6:5:385::23)
 by DM6PR10MB4345.namprd10.prod.outlook.com (2603:10b6:5:21a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:14:26 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:5:385:cafe::93) by DM2PR03CA0004.outlook.office365.com
 (2603:10b6:5:385::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:14:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:14:26 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:55 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:55 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:55 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTx3698465;
	Mon, 30 Nov 2026 00:13:48 -0600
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
Subject: [PATCH v4 08/18] arm64: dts: ti: k3-j721s2: Add overlay for fusion application daughter board
Date: Mon, 30 Nov 2026 11:42:16 +0530
Message-ID: <20261130061226.830617-9-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|DM6PR10MB4345:EE_
X-MS-Office365-Filtering-Correlation-Id: 14ccb165-d333-48f2-73a0-08df4ea92f68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|22082099003|18002099003|3023799007|13003099007|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	Va9crkd8NSRFYUbsMYRRkrnHu8pph3OquIk7WhvRjvFQK6hJnJf6mQPVXZbdocSMGbDGCGdhu1fRgnT9we3KZau98gvRS11XqPw/8WcfRle60wWMqV31pMZG2o0HczJwY9S9cO/61S5YyPW892LsNebjkgmuTN0HXSd/lgyEZnrU3U+XBp8Iy5XcyrfpMOA152ubum++1jj3TvOFaZHg5YQpfPzXaSkT3sx7CS0esYnOMICPyb7LyT5vk8CsKvOGlqKDOlAhiTA+xrBU0Q9xo3zDOGGfRrSTAbdqo3Ou5HPwVhp4vpYu2oizk1KLNzJRbyHohg0uACA+x0uCXDcNSEzKKvJ6/rQrBiUqjFKw2YYjKAD5mZR3Fv0rRpdVKRk/l4dHA+0ppT5+dcswL2qQMY7EZZgOWP8Imlt0XOW3v6bp7I+wcK741XcSy+ar9vcFnDb0DWzZXA1bTygorER4csbdSe3UF/K7o28PTugJEcT0PNsnkConp76kh1jkxZK3SBxX5wO2UIFhCAqp3adsNBP1m94923Ow7yLI9r65h8Cv8vvgAcGxspQqwiiBgl70XqX17hP1Yc50yHr+0tS+C8s46OZvczdoD00O405dgjZ7W+tSJ9sdjMmPE6RKe9pKBXRKFr4Go9qJWWuXgO3AyQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(22082099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BTIdc7DxtqSUjykLlTIRYPvmJQhG5UhZ6sMTu8mnziE9fYFnJxftdVYv4XWyjTXEeE8r4+RCJuiNceQrgx5uOjbR7EZ/YcB9gfbZSHYgzb8fJA7aFxA5VS9jzfgO0eBpENs/NGCoqW148g+QDVMYh5tfnEo4jHmd5ahbNV93GCgxb22nR/oMw4YURSBAup7QsyfnRAhLyXqsojDzyTkBwzJi656GSbi0RektcMc92aPzAgUexR9Y82Xgt/2J9rUfXeWR+uvvsIf1qtEzfwQmjh6xyaWuQIe5IHC4etjp+wskmMSwBCP9cxjF8NPdAOXGLXv/gM751OTYLT+6KtyiV73exE3v23ghemY+6Ju8+k6o9HzpbU5tGWWS/m4pDZMlRbyMmeAa44HB2JYlMrLZZbKKPFEsHo0W8/b5LgNJMhsn5P4PCnc1k2jCo/v4x5Hq
X-Exchange-RoutingPolicyChecked:
	o+dD/46AI2dOFvto5wC66L4yWL+XSZFgWAuahfQCYBV4QNrCo6m+hdSJq43vsNybWuZftcVM1uHwoPiIu3r/yx2FyYyHpbqzrrwn0hRE/qz0+9Hk7j2JKzrZg4NLX+oLSI+RJvyble4EZtrJLRWoJBbU212HmMLoUO/IXPiR2MRLurxe/NzRXxNQoX60n6ENKgM/W46nUc2+kzagLVezMVXAZ2CEDESKJcd0yIlb3Uls3S+ovc4EPusUWsBlMXl+J4WvL9HHPpaBNODrTiFMljRvc93KtKg02S2PxbIW1P2E6+ceoisWJ2VHhbKH/EFUlY3e7nvylp3ZaKWglrZ/aA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:26.0705
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14ccb165-d333-48f2-73a0-08df4ea92f68
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4345
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX6fcCek6Kvmkg
 XsJdQMfnOIiFx1GJJh6jwY9xPeUf/5pR8WqQ7lHGx4ojzMBP+m1319k2EuOljYXN88Rg7frFh2g
 9ffVCzRkWsLGauzDmQtFFtP6MoT8Ln8=
X-Proofpoint-GUID: RsacOLolnrljDg1sBDqXiTUTFm92Mk2i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX6LV5eTT3aMbN
 jw2cJTEfg7mBgBvJbI11ofEfhlBb0EYzZ20QxFd/lt27jdRyDz8tn3D+K73Wd5dNLgsK5gM0Uow
 jykx79ZM8E0yip2vtIQorqT8G+n/zbVaoPRDGjRf343Q4LKNTI7sFpLD6l1B8Yo/8GPacsMHyrG
 vLTRi3y/cPr5C7dxkKNNaa1sagJYEqnPpbgoUZpneTB0JiLn1PL0BT6tKBDrDlDdpthLrTINSWV
 OdjmkTIz0sDTG0P/Al7BY+VfAvZsL7IGYxqxtPSx4bwHDHYRQU8GCpd65OQTDtcIi0t62ESFfIv
 o2UPFdA80jBKKQpYFRO40o/F8zYRTlbTuTQwnEN5rMBR8S22A9t05YDL49zRbYP2Bc4oqsAXRyA
 OkZap1JbbLIPhsmP4qgOHzMOJH9HPzRdKzONj/BGQicnIpNzDEqXr96yIM9hZ2ZqVuIYvgPLO55
 OHXT36oDB7ijYhB7BeQ==
X-Authority-Analysis: v=2.4 cv=a66lZkSF c=1 sm=1 tr=0 ts=6b0d1447 cx=c_pps
 a=3NFNipLq04N0pvkhkOyhzw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=iY-8cndAAAAA:8 a=sozttTNsAAAA:8 a=6Gx5YW5ajZytYw55i70A:9
 a=spcmYsBHvreeK_59bKkA:22
X-Proofpoint-ORIG-GUID: RsacOLolnrljDg1sBDqXiTUTFm92Mk2i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

From: Vaishnav Achath <vaishnav.a@ti.com>

Fusion application daughter board [1] can be used to connect multiple
FPDLink-III based sensors to TI EVMs. The board has two DS90UB960
deserializers, each of which aggregates input from up to 4x FPDLink-III
sensors. Up to 8x sensors can simultaneously stream over the two CSI RX
ports on J721S2-EVM.

CSI2RX connectivity on J784S4-EVM and J742S2-EVM is the same as that of
J721S2-EVM, hence the same overlay can be reused.

[1]: https://svtronics.com/product/fusion-application-daughter-board-evm577pfusion-v1-0/

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |  10 +
 .../boot/dts/ti/k3-j721s2-evm-fusion.dtso     | 172 ++++++++++++++++++
 2 files changed, 182 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 813d4111e307..88d76d979451 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -196,6 +196,7 @@ k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
 dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board.dtb
 dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-common-proc-board.dtb
+dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-fusion.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-gesi-exp-board.dtbo
 k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-board.dtbo
 dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm.dtb
@@ -416,6 +417,8 @@ k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtbo
 k3-j721s2-evm-audio-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-audio.dtbo
+k3-j721s2-evm-fpdlink-fusion-dtbs := k3-j721s2-common-proc-board.dtb \
+	k3-j721s2-evm-fusion.dtbo
 k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-pcie1-ep.dtbo
 k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
@@ -424,8 +427,12 @@ k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
 k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
+k3-j742s2-evm-fpdlink-fusion-dtbs := k3-j742s2-evm.dtb \
+	k3-j721s2-evm-fusion.dtbo
 k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
 	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
+k3-j784s4-evm-fpdlink-fusion-dtbs := k3-j784s4-evm.dtb \
+	k3-j721s2-evm-fusion.dtbo
 k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
 	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
 k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
@@ -514,11 +521,14 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721e-evm-pcie1-ep.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtb \
 	k3-j721s2-evm-audio.dtb \
+	k3-j721s2-evm-fpdlink-fusion.dtb \
 	k3-j721s2-evm-pcie1-ep.dtb \
 	k3-j721s2-evm-usb0-type-a.dtb \
 	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtb \
 	k3-j722s-evm-csi2-quad-tevi-ov5640.dtb \
+	k3-j742s2-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
+	k3-j784s4-evm-fpdlink-fusion.dtb \
 	k3-j784s4-evm-pcie0-pcie1-ep.dtb \
 	k3-j784s4-evm-quad-port-eth-exp1.dtb \
 	k3-j784s4-evm-usb0-type-a.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso b/arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso
new file mode 100644
index 000000000000..17ddd325cbb4
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * DT Overlay for Fusion (FPD-Link III) board on J721S2, J784S4 and J742S2 EVM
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
+&main_i2c5 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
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

