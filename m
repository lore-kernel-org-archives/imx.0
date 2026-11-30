Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019389;
	b=oAGnJVN2Wmne4pSeCrgso9yNxQXVJ5upuzDLaiRd18E0DOJG5AtJqpz0Tgh/EfVubMSn
	 E0+tb4vA6EKivFF+2LJ0qWC2vkA6kSZrseBLoMP8YYMqkOUSk7E8W/AO0UeY9LTPN6DcD
	 Zuljqo7LGNLDIgKjEBoGM9xTIfYZZVZrsE0q6V2/+YZbrNZOewsmOEwgLOOYg/fkZzLMw
	 fHoBOCe5qEewMDG+7DhDg4ELR/qkJ6NQgnUk0yEhCayn5h/72mG/mE38JogsRIH0RCHQW
	 fugohdNpPzoeavghM7a4nnw/0ORYJ6DymY00aRVBmnLwJJE870qOeonXev/4T8K+ZGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019389;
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
	bh=zOmModwtP3njN628yPiObx+9bs9+EpWXrjrQ7NFvbjg=;
	b=bH6MNSIRhxfkJZTBbUVt5fUFk3AP6u/P10w+Yfpw1Bmu6hM6871twel3drbR2u5NNSFN
	 bj4MfFn3gjjbsZwfHxZFwziqo/WCJwuuFERPitbvHn7BzkGRAiJAzGsGVnBRCEzh+glZi
	 5XGjbrYUQ2HpAFbNdLvJIsRNPtQ+SmIat99GKWgK2KvVipaO+AL/C1lxoC4tJnMg6MR2/
	 oljap9OWGNj8p2ILXvW339KCJilSAQ94pOKW8MqN62lieTOh9mF7VUilY6q/XCcQ0b4MA
	 h4RAMx5XH9ghSNldGnHbT8io0PSCew8rO63WNk0CDj+4hljC6QF5PKkhjJK2DBA1siQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=di2esaFd;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IIglmuiq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A930606A327
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A930606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=di2esaFd;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IIglmuiq
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vfix551212;
	Mon, 30 Nov 2026 00:16:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zOmModwtP3njN628yPiObx+9bs9+EpWXrjrQ7NFvb
	jg=; b=di2esaFdNkfIoLNX9L76pLX8vYSD5hknk+SK+ULn8n18msi+ci9MIjC6O
	ETx+5pg5u5j6WVeS5eXv25/p1rJbMa9LYafeTmUHztVqsRzKVbliT3IV6NG6GmTJ
	KTL6JdLcg/cIN8sTbNo6IyqwG7xlP9yrhKh3qSqc6zOJpbb85OTHLecorpWgH0GF
	haOU7zkJoC0UoAfpZM48hroYMHSDvtIk9ZkhAK9o4FvpIl8DFRQIEoccrDftnWR+
	6lKycKIJ9Zi5JPYZDxp9CYY3NquDcEeBC31TdAF8xqgHJ6AFcD08ixSaLhZjU6oF
	/nlFNOLq1Y8fr7wOGvtME9tfy0Z0w==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013060.outbound.protection.outlook.com [40.93.201.60])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg36b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:16:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lcqsy7vg46LS/uRrKrPArnxe4HrkeJcoWaSxblYJLh7Dbhao+oHRPh31l71uci8LM9mo01FYRdXQt33PUqbBHPEtFWTjUOSKnn+CGYX1tgRDIBBLdQCbfor6NQszGtqxO7JXwVJeP4PoO7SPZvboE8q/DtF+1LtXSbuCEHZobzvz04SMYzhCUBF/UuesImEpjdfuKx0iNBFpMZL9KT2VjRXDbJoumQPfPTMQu9tOM1QCLmT/eOcT7OaZoaiRbgYCUftqqc2gHe8u/vqSZSFax103LHiMzKOjIR9ThBpzWMW1tNufs6liYZ5JSh0gpxMeFurhoOUUSL95ltv3/flKUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zOmModwtP3njN628yPiObx+9bs9+EpWXrjrQ7NFvbjg=;
 b=SvDdEje7TTm5KEEnL4x8ctVJhIdh1rCYydusMK7JyiHPfRDs+kQZHXSNMfkA7cpERbvm05bilfUoe6JlrKyxWL45CtKicUZ9Y0mg3XWelNE5Nr7OYiqKyOnbly73NLt8bxVTvblADdPx6OcO7vht29//O4wS5ZOw8hq3LtOzLb81hwn/bToNC5DU0ptbFFLjp7V16AlRWrCiSpjnGWfwaRXQXJ9jb1jwq0ARSQuInUAQ48oejXiE7pyR2GCAowPiTuGHzwJAD44ywF+1oY0i/T0OL9JWNzsmcaykFlYczkcxraRuBsBvLd0S+A3me0jz6ahroTb5nJYoc2CKdYdjMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zOmModwtP3njN628yPiObx+9bs9+EpWXrjrQ7NFvbjg=;
 b=IIglmuiqWtPE3c5faThdu1h72MpayU7F7W0u/9G38d4AzKi99xwdjCDHqT27EHN1nOOYae2COhBx7M7gPL91iTMR8OkkJSJn+I+5UP1PjLhL07uCB7LXR3EjMKUorQxxepiRJ3AygY6G5OoyD8/+/FfO409/OGzM1Hoitl07N8Q=
Received: from MW4PR04CA0081.namprd04.prod.outlook.com (2603:10b6:303:6b::26)
 by SN7PR10MB7048.namprd10.prod.outlook.com (2603:10b6:806:347::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 06:15:56 +0000
Received: from CO1PEPF00012E61.namprd05.prod.outlook.com
 (2603:10b6:303:6b:cafe::ab) by MW4PR04CA0081.outlook.office365.com
 (2603:10b6:303:6b::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:15:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CO1PEPF00012E61.mail.protection.outlook.com (10.167.249.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:15:54 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:15:16 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:15:16 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:15:15 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU93698465;
	Mon, 30 Nov 2026 00:15:09 -0600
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
Subject: [PATCH v4 18/18] arm64: defconfig: Enable DS90UB960 deserializer and DS90UB953 serializer
Date: Mon, 30 Nov 2026 11:42:26 +0530
Message-ID: <20261130061226.830617-19-y-abhilashchandra@ti.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00012E61:EE_|SN7PR10MB7048:EE_
X-MS-Office365-Filtering-Correlation-Id: 3123ed68-7586-430d-9342-08df4ea96418
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|23010399003|1800799024|261009223027099003|22082099003|18002099003|3023799007|13003099007|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	AznqpKYs0ulPjipTsMp0cYeddxheNqPTAptmG5EvRAqhXo+0FKY8Bu1MeOUJgm1PAyZ2r+opXwX3K+VU/d9n8hdTv/2q1jd1edFFiFl6T02rC0UHv++BxJ16cLP71CD1hhzCXsUL6x7Tj/9XljDYSIQMp9fGr3hgAKO34F6c1iOLIQUsf9uG+WV2COYXp4G8CetiH3k6uMAFmQd2mIQt1FdTek3FqAeex3sLHxBz1hgxrbxVvhY64F7/IpF0TfZyQMekQkIR4xBS1k2ifEaglRRengyldMw2yuI2FmxO9ANETC1cJEkbC1lDavKZGik3VffYrbSbvoG+r3/QDbEOUU7ucarCdVbPDiIhQuFlC3A2TvzW3Z3iTpd5TD1n7ShxSCznNb/+X0pzEUUOFlblKx+QL8+XuuWXjhbv260MKBrbMq6W1P7ccATaodENkCFrQCi9NImWk5durt9YWLbK5wIFbzXLeOhc3RL/+XGIjtiNLz3JvCuzk5PMbY8+u5QvaPCbuUrDnQQ1eDBZ6izkApN1rOlIGWJ+1l0oWgtEu9peml++SyCjOqY/6EWkwalSrGHiUZ8nTWahXSSCxsWwjqm7Ff8SNdKU47xxiQd7riMtB52yOS64m8o3LSorIMllRtpHgiiz3yVwpDMJYh9fP/V8QqYeIffouA4InCF8GVwy1sAlEdoQj7tVAW9o+3r95atpC+Io84uh1Pv5jxcZaQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(23010399003)(1800799024)(261009223027099003)(22082099003)(18002099003)(3023799007)(13003099007)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3vbLyZyq0qrhMVuaWzagoQNkEkdjfE9miNU5R9rKZIQe9ZUtQiIv/Txbj34l8+WnvnWRNllhLj4LL9kK8Siplf7IJY6cbXVKYe4wAEzG9isBvScPDsmWMO39Q8ytzUyEBvqtxI3HzYCHxAeK0mC8FpsOOW/kbEhz3QvriOOEs7Rbws3ahqCQjCwgJl1IleJg4U16ladB3SsUbgQCL3m3nqKOJ6jVOGqKRdMP1c6vztRlU8thx6Ln91vmQjJaJSv+S/n1X83TDI+w6JIvzTk1s7XUR2vla+X0d6IsK3lwwYrhY4cUdGajhyHXXv6CGIJCR5POFvNaFcmKBrt5RxVlNA8SL8PfwI0ZYCHwzqEKQp/3JmXODanmf36F5lypkH7jMoPxaiskdvRXx2u168z2pZTnH3vEW2Kj+pDz0PXZaqVx7jUjvf6JA3B5x7BjUdr+
X-Exchange-RoutingPolicyChecked:
	Z3vHNBlYJiIrcy4hxQBe5eVD8cJ1UZzEZDyDmqAvA1znMhM8D7k/+yGHgiSndB1L9YqyCBMxJLXis8cuokVR0o4faCyXwlXZC65qAYyIfLMfDbbZgKZgrqsvtvfC73E9vSJTz/47Lhcou2AM3Z6FSPaUD5fY6x7EfTjGuUVjyL+PocaQdWkGW/EXvlLp0TzSiRx0NkLYW/Wva0quRkfHZKVweFwlAThwgW4rs/9V+VTZm6UC+QOjFgWRZUi58VKU2SMZcbMReSq6ie2GAIws7zB3/ScKNWEQ0EE3JYMwUEYZjErgIclTXpyKpBdNvtEh+7KyPtZMVklk5pNX6RjAPQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:15:54.4390
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3123ed68-7586-430d-9342-08df4ea96418
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00012E61.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB7048
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d14a0 cx=c_pps
 a=7wCTOXyfr6KSlQaUtw4X3A==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=Y4Inp1xfyx_JXr0qu3kA:9
X-Proofpoint-GUID: 311nMH_hTt8wkELUESM0gv3CPSg--Jh0
X-Proofpoint-ORIG-GUID: 311nMH_hTt8wkELUESM0gv3CPSg--Jh0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX9iXdsw5DHJTk
 yxrKxTqrumGIUHTdJMmrYnJg5262KdaTAAZNWqfOZLWHB2JFTZBLO4tkMSD+jfdk15hujnAGwLa
 lGWzhNOv7CeCCp/3gXJqW9IpGOoEOxI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX1g6UWH8YADbE
 iNFlKSW1qsc5QNHtSEZ/afD3fdqZqK6851lOswpulJeM4hfyvW0dr0TNbRj0p5KFm2pJnPV2uDZ
 NwMOHXENm8ipP5VRuKLlb9shk8MPdL41/r93v5LogcckOM1LWQGvAiweO6TNx/WJUxLJtySDshI
 xpFW0o/WPif1SkfGrt/MZRbKvAw/v/b4olIm086mpWj9UhIZHJeeRgVu5xbAWVEpBpofxXqlx4U
 BZHQ8MrYqZCoA/FBfD6JAntdskEVuV9ep3Ku5SnbhSzXONTxl+bNprLiXWuJnw/DqCktsupVk4V
 f2smm3g73AswyOl2rs71mnpLBqI68lsM6K4vCNXm7443k2JN6vxT3iXjWq0aTGeeuAv/5zxggia
 CGADaqZ4vTHTKw9FI0dSPO1v511hRR4k7TU69yOFk7Op6CjCO35/zAbpcettOXdd68z57/3AbHE
 BkR/mZ03NH2UUHOPb5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300024

Texas Instruments DS90UB960 deserializer and DS90UB953 serializer
enable capturing from multiple camera sensors on Texas Instruments
K3 platforms.

Some of the upstream-supported platforms where this deserializer and
serializer can be used are the Texas Instruments J784S4-EVM [1]
(k3-j784s4-evm.dts) and J722S-EVM [2] (k3-j722s-evm.dts).

Hence enable building Texas Instruments DS90UB960 deserializer and
DS90UB953 serializer drivers as modules.

[1]: https://www.ti.com/lit/zip/sprr458
[2]: https://www.ti.com/lit/zip/sprr495

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 9c5b64f34a22..082f1c554e13 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,8 @@ CONFIG_VIDEO_IMX412=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m
+CONFIG_VIDEO_DS90UB953=m
+CONFIG_VIDEO_DS90UB960=m
 CONFIG_AUXDISPLAY=y
 CONFIG_SEG_LED_GPIO=m
 CONFIG_DRM=m
-- 
2.34.1

