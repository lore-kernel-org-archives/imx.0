Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921324;
	b=OZRObx/D/D20waCxba/JXnoC0CFUOYsHIviNZfb31EiFALUDe0hKBs/1N1kIzdTUT5Lm
	 K6Pf7SREbcDBbV/5d88r2+7OqY704LOQASQf7elK2Y3hTpXJvhoxmLdGw8h2v2615tyXn
	 AUsmScDSuwzzbvGCDMt0DTQsBX0w9Lpmj1Zj4Y+YW/CWRTsEUlV1VrEQUluimMsZhtqC5
	 sujqQRJtXuYE+VU2GvT5rxX+nZ5XZ29/Dv6SqXf3uS1pmme4kGElBMOTHp1DEBde5U1sn
	 i4J7Hr5SeeN4f045yw5+gCrXE8mVCxnE2xyDgdQSZcUfbLi+9aStqvOCfqRXs3TqaNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921324;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=AHjfD24YnSXEPyXXs5TwZs9QLQDylH+r1+OZIMcCJFs=;
	b=Gc8HvdcdS0RlMp/LiCSsSslSplLCeNQrIyrbe/yQMpLBonDbE3P0/VGFPjhZbAfpQvkO
	 Z1eGq/zTpGXxq6WhoCc5GDAYZRBtFUPVLy0FAwIIUw6dIr9OjRZFjoS6WQ4pNEU8TPWaV
	 iqzL/j6R9HolgRO2vtqkxT55aDkOLjYqvft5Cd4h7W7JA3lU7L6psKeafjCZiDvDSl6m5
	 OhBpHtgIUhgjni04MFWzoOtqFskbxHAYiaSkdU1gaXo25piZgZvWQ6qY5wpE61KWxux8E
	 APZjTDAxNVHj9wNZfxV0ZCoLnyyqd6Z1kBDDxGr5gZCAx/dpLRwjk9PN8bMbp6TVTIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="qh/9rKm5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC416606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC416606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qh/9rKm5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EonRpX+QxDRONAr8Im8ywHk5VrltJWPuY/fyItd1TSR92qu2CPR/VfIFmgf7kKGxZwC3ocMClnEJcZADzzoa+tGrF4hB32iOdkRIrI4GkVE2Lxz5yYvaYcN6+0JQj0FKD00nB24NbORGpkWWiD0LArFHxXlL5qaswJfC0wJLM+3lxoMEF46DQSyUeXwT68l8oLjWlW/WsFuh4Y3XIKXTfz70YPdRpHlWNRJ+NBYHfBeoImz9TtffkT9XdevWXTsJVJfwWh42hk+pkPE9DAKi8gl1Kufx2lpJ4hRU7Amln7yCcXjN0Ero+gnXH027K2jAox4GM02rzxCpaUV9Cy02VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AHjfD24YnSXEPyXXs5TwZs9QLQDylH+r1+OZIMcCJFs=;
 b=DhSIOYeIjNcS7+YyShXQQzDwtpsyxG+YrAE5sSN8i00ryLVpEBPS5m5nXo2178P4pslgzN98vumvGt/QULq9cS2WZ6c9QVKpl+4woAHoaSFmwVAU2NXjlYDh+q65S5y4l1izQhy2D6bvJff84o7weEh4Vwm4/qeZZS4K9xjPdmAqG/bbGWqLcKNG7GCwvvBRgGjXmNHnBRyFgB7HaeSPLdM3ybMoX6FzxYKx9VpI7uXCygPFMUx+R6MS287g6aWJnq2GIHd4YU6JC3z+xISAegYtynX1mNJGY0Eu4v8e9dTFrKltZJ2r6+WqHNBxKPAtqfkhPM0uYgDleUQkiiB61w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AHjfD24YnSXEPyXXs5TwZs9QLQDylH+r1+OZIMcCJFs=;
 b=qh/9rKm5uyI6ZzTAbQeAdjTr0cTr4PsA6h3rEjPIn8cFfIGf3WO6Lp2IqjRh4afVhG96lHH4hGPs4qHolexqxvrZMt7pVF5vZAtul/XfDs4FbaxhMfEwMtwRIJhZofaBRjxsMbh4Z7fcZBfenRG6GNatC9JQCCnmnGwPmBSkCBGzJ4yhqj9AV4aNlZ+4S0KGGmnb97fhVM7BigwfCVZoo8RPAfcAmc5CA3ex/If1qM2PBpI3XXBnu4rSjG8shsbZH0Q3FOdec7WRtbkN7iLDnp8NhI9ckzso8koDoTYYBKqBtTbse9JGUkY3zsz3A97xgi8tRhHx/PhBfirdsU9b8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by BESPR04MB12586.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:21 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:20 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Subject: [PATCH v2 0/8] media: amphion: Fix resume after VPU power loss
Date: Tue, 22 Dec 2026 15:34:37 +0900
Message-Id: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP4ZKmsC/02NQQ6CMBBFr0JmbUmnKhZW3sOwKGWUmkCbDhIM4
 e4WjInLl7z//gJM0RFDlS0QaXLs/JBAHTKwnRkeJFybGJRUBSo8C9OHLjki9KIojcXWatSlgTQ
 Ike5u3mO3+sv8ap5kx62wGZ3j0cf3/jbh5v3C+j88oZBCaXnCo2nkpaWrZ86HOeTW91Cv6/oBM
 42xObgAAAA=
X-Change-ID: 20261215-amphion-pm-69ac1dc8189a
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2P153CA0012.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::15) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|BESPR04MB12586:EE_
X-MS-PublicTrafficType: Email
client-request-id: a4258ccf-c63a-41d0-8914-b1b1f2f17f8a
request-id: 5fa9718f-9270-4348-007f-08df5ff5c025
X-MS-Office365-Filtering-Correlation-Id: 5fa9718f-9270-4348-007f-08df5ff5c025
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|18002099003|10067099003|261009223027099003|261102123227099003|261021135927099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	EuK+9Bj7h/aU1oq0k3LhXK9Ei21iTLzyrViENqVlnYeDYXtI+MUPz7qT69v+hLgXEA7I7RZ4CvcZTpwRgeHRQETk8ehfucMy25+ZX/tKARiyqCHe+6Dzd2sJ/nQIQ15HJqTIRIPLqo2kGxOjwfkc/z6XLEvxEbYBVHCCS4XHquC/VfQ/SSZkqRFdgVYmy2T+d1qmBY1d+OL79Dib2gtcBPYE0kKl5ygcMbs4EguD8jmanPyDbMZyGWnTwBCbfJR5yNxnZy6cmWAG3kN0AStfRld0f+t/84D7dsz4GnsiXcnjXDGf7VvhfbNO931V7j+Iyxipdic6FKrE6/Alv08rWqjD1lLkYZmMsNqMlUi/fd2kbZmkRYqKtnL5DR6eF8J8/ZIyncUyLO9EPncMFGM/WikOpj3iQVmalW93v5Kr1KGupEcTFI30PRGHlkWWyfK+l6mbBi2WQcnGkAfmEE6nM37zaADUtkRsMEq+hIx1UZte3BqE+16VpPUiscKQiS2Hz2Gaos4LeL5XZdGo75fZeo9Ms92JNVOlj1O7iCnO6dYAIHJXd+HfCS1+vXVwcxykbgbPGV13Zv4fNxP0QEivyzaAcSZkGlujps3fX2KjKkIHURCXA70TH0x4ohIBRHyt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021135927099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Ri9yRml4aFVTQ1grNzYvOElEREJHQkc5OEc3VDBKZ0YrcWxRRlQ1VkRvM3Y5?=
 =?utf-8?B?aUJMempzcTVra3djanByTkYzTEtnbEt2VW1KYzQ2NzE3WStaTkdJVmQzT3lr?=
 =?utf-8?B?bHBoaDhUcU0wMTFHMHkrQXpBVG9DT1F3YjhaRGxBVVdMREhhOEx6M09menFY?=
 =?utf-8?B?ZWRRQVl4dnRDclJLT1hXTkZKT3NEYXBWNDlqMlIxODNPR0Q0OUg2UWFaMEQz?=
 =?utf-8?B?MnNOSDhSQzVkcDhZVmFHY1QwRFgrd0VBUHpacnJpSzBZamhwR2VIZUo2enlw?=
 =?utf-8?B?cHZ2MzJsYUcvU2orT2lSZUxnM3V0TGRZRGFNWEFRRVdyM2xGT1lEaEI5ODdH?=
 =?utf-8?B?eVBCaWYxTXhhZGVDVmJLQUpGOHNETDJFZ3lSckVPK0loWE95ZklyY1Z6V0Vy?=
 =?utf-8?B?eHkrZFBKNENHeitXVHR4dkI3ZnZVWEp2ZmQ5cFNBNzczNGdFT3gxSGF5VkN2?=
 =?utf-8?B?Qm5KQ2EyZXJpTjlGY3FCdVFiTGpwcjM0QUpja2FvN1VNQVdIYzg1VmdxR0VV?=
 =?utf-8?B?SlBDenFLWXp3VTJWaFlDdjVXajFBYUtuSEszc3JCa0NpdGdBdk9ibEY1YnpQ?=
 =?utf-8?B?bGRMWHJ4eDZLOThSYzdLcyswUHNFeXNGNEJtMncwTmNEeERobTE2aW0zMVh1?=
 =?utf-8?B?MkM2QWc1eE12NkVMQVlhM2RwZW9SWVZlTWlBcGhXU2thZmw0WC9GN3o2UUJz?=
 =?utf-8?B?V1phWWRNUmE2TVZaaXZVVW90Y2R5UWhiTElpNGp1ZjZwd2loTmtlTHV4eVJa?=
 =?utf-8?B?TmJ1VDZpYU1HeGZlQUhDQUZPaDFDcVNjNjE0Nnphd3AxTktIc2RFb1ZEcGJ6?=
 =?utf-8?B?NzZjb2tDdU4xK3dTUUNEbnQ1SVpQcDN1S0p1OEZMbHNxZHBUT1NXM1hlRWxY?=
 =?utf-8?B?N05IU1l2V0haUUdtVWVZL21mV0FiNzFwbEdmV3FhYnNkZjZNN2dRUmYyZlFu?=
 =?utf-8?B?RGc0aGUzblNpQmVrTzB1MTBoc3g0eGxqNnNvWktXNXlqcEZjNFd5djVLbTJW?=
 =?utf-8?B?bUtoczczWXhpK21icUYvb3N0d1NiRktwc1U2NUpsVG5xTysyUHNMbk1GdUtF?=
 =?utf-8?B?clJ6Y2FUZGJheDNjNHpwNUNlTERZaDY3ZlJjYWt2WWRVOXNocWhEY0hFM0k2?=
 =?utf-8?B?bGM1bURpMGNtVWY4YjlpdldxWjF6YWl0ZVM0dWs3anNpc3ZCR1JDaXZhelFi?=
 =?utf-8?B?S3VHcEIyWXZwREZpMHM2OGUrT3k1Skw0ZlhXVkRIL2pPc2hxN2dlV3NCRWRN?=
 =?utf-8?B?Ti83ZUNTU05zaXlkUzNTam1CQktqdXc5eXJKZ0w1ek41cVBhWXlFWmt6Qk9G?=
 =?utf-8?B?ZWpaUkhvKytUTjJRYkJ3Z0dnWTFCNEY2RHpoU0dJS3ZXNC9ub3dnM0E2NCsw?=
 =?utf-8?B?elJ1eWNlemUwdU5PL2xIT2ovYjhsUENubk4yWmRRNjg3eGZvdXB5eVc0KzRR?=
 =?utf-8?B?YjVLdysxV3huM3JVR093ejBZL1hiWGU5RGVGSWFlQ0VJTTJPbUgzV21ydzA5?=
 =?utf-8?B?NnJHZVJxMWFaN1lXK1hxU1hadU4zdHVDTkdhZytlcStLWWJpQ2FjaUc1aEth?=
 =?utf-8?B?V3pCSSswMzBZN0RWWURIMXJyaGY2cllweFJvcXBnQk56andKa01KT3BmU0pK?=
 =?utf-8?B?aUJqNnMvTUJnaGFaWnJFMDl6eEJueDFGVk1ab0pLOHk2NFlnWDBRb3RKNHhw?=
 =?utf-8?B?MmQ3cUJRazA0Szd1NHV3Nmh3bU8yZlpDTVl3aGpOdHhIYmdnaXlvbUlwZ3R5?=
 =?utf-8?B?b1c3OERWZ2JoTVY3TEJ4anNkY1B4VjVkdjlFVXE5eG44dzV0ZUNrVDF2b0NZ?=
 =?utf-8?B?UkI1T0krL2ZGaXBtSkNsRUI4VW1ycUU0VTREVTQ1dVRGRFV0SDd0am1XQ1pp?=
 =?utf-8?B?K1o3TzJER2lxOUhGa0oxeVh4VEhRbkF1cmdzUWV2anlaanpmL1FwQXlqRksx?=
 =?utf-8?B?c3FuLzlqVUJ3TlJlTHMwZWNrNkpzL2x1L1FmSFZFdnBFUzN4RXJNY3BvR0FB?=
 =?utf-8?B?akg3SktickZsUHRkNlEvSHFpN0FvNmt3RUlDNkRsN2RUSjVXS3R2U0hiME5E?=
 =?utf-8?B?TklVcHcrQisrYzNmUFpIZmZMNkJHNUJHRE10Y3ExdG5ucy92UlAxcS9id2xv?=
 =?utf-8?B?WUh3NDlzZkNmd1lNcnZ5U0JHZmVyd0laT3N2L0lBV2lGNmY5aDFpVUI4NE1J?=
 =?utf-8?B?RzIrTzcxUWNWcEtvOG9uSWpUeVpqNlVxcUcxSHpVVmk5eHlJVHpNeWY5dEoy?=
 =?utf-8?B?bkpLc2laZGlYVHBHSk80Rys5TFpjNERNOEk0VXlzeFNkZ3R4WHFkMVdiajRB?=
 =?utf-8?B?NnJ5YXhaelEzK0hwSHZ6Rk1sQU1EdHE1clZyTjltTUFvSnhmdzE4STE4UWJl?=
 =?utf-8?Q?y/gVGqmPgcBx6kW3iGZUzgwpJXT+7CpPUyRtF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fa9718f-9270-4348-007f-08df5ff5c025
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:20.8405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MzVWc30VW1eCfRCTy/aquVpmSAXbUEXS3iktdZtvgFKWRWVXLFJ+m4tasCQ73UNT/9tSNRTTe9/YrW8X9kClHF/Xk+k2mRMC5NBE4vZnWJ8RXB4uZQdpwwb8HCDTKnV4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB12586

On an i.MX8QM MEK with full runtime power-off enabled for testing,
opening the codec device caused a kernel panic: core selection read
CPUWAIT before powering up the core. Once that read was fixed, the
firmware could restart, but the decoder produced no frames because
power loss had cleared the VPU hardware configuration. Runtime
suspend normally leaves the VPU in low-power mode on i.MX8Q, where
CPUWAIT remains accessible.

Require runtime PM and power cores before reading CPUWAIT during
selection. Try idle hung cores only as a fallback, avoid waking
suspended cores for debugfs reads, and remove the unused shutdown
hook and its wakeup.

Restore the VPU hardware setup on runtime resume and reuse the
runtime PM callbacks for system sleep. The series leaves the power
domain policy unchanged.

---
Changes in v2:
- Split out the core candidate checks before moving runtime resume
  ahead of the CPUWAIT read (patches 2 and 3).
- Skip active cores with no free instance slots so idle hung cores
  can be recovered (patch 4).
- Handle BOOT_DONE and SNAPSHOT_DONE without queuing message work
  (patch 7).
- Reuse runtime PM callbacks for system sleep through
  pm_runtime_force_suspend() and pm_runtime_force_resume() (patch 8).
- Link to v1: https://patch.msgid.link/20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com

To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Zhou Peng <eagle.zhou@nxp.com>
Cc: linux-imx@nxp.com
Cc: imx@lists.linux.dev
Cc: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Ming Qian (8):
      media: amphion: Require runtime PM
      media: amphion: Extract core candidate check
      media: amphion: Power cores before checking state
      media: amphion: Try hung cores only as a fallback
      media: amphion: Avoid waking cores for debugfs
      media: amphion: Remove unused core shutdown hook
      media: amphion: Skip work for completion IRQs
      media: amphion: Restore VPU setup after power loss

 drivers/media/platform/amphion/Kconfig    |   1 +
 drivers/media/platform/amphion/vpu.h      |   1 +
 drivers/media/platform/amphion/vpu_core.c | 153 +++++++++++++++++++-----------
 drivers/media/platform/amphion/vpu_dbg.c  |  11 ++-
 drivers/media/platform/amphion/vpu_drv.c  |   3 +
 drivers/media/platform/amphion/vpu_msgs.c |  10 +-
 drivers/media/platform/amphion/vpu_rpc.h  |  10 --
 7 files changed, 112 insertions(+), 77 deletions(-)
---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261215-amphion-pm-69ac1dc8189a

