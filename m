Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578915;
	b=QvjvbidnrwwqNid/e3N03GrPEZqBq27rbZbjvNmGcKj2ougZ1Qo+B2KgaVCzHWLpM7Fv
	 n/vYmr7IQncUi6+OtX6Zz3lKg5Zad7/075hPuCjhuYfVrRbY2xOB9nu4Or9J1bTdHjUjC
	 IKVc2ORKiim6Qpd5GlIJi895rRJBLgRS03q5MBWzLA8ryovBIAGys7cypXQWAD1xKAuS4
	 CznHWQDvWw81q40Lsbo69oVpjXs61eqwyQ061rfEt+Ns3cNnsuzpDU9tyx9C5tCGqAsSs
	 5eguhx3d6HlHFmIMo4XnzAV27h38N/gYGem/Ay3R7fOCEgXLvma75jTl2ZAOsMxVvVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578915;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=XYakM0FXg1MB7LkAmjjlKwow5xOlCwEVrSlywJjvw2Q=;
	b=Hs8WpJo4ib909YncBUcFjAjlDbrWcCqyYIwoyjCpXov+4o2fUtPp5CToTgPKmhkNrVbu
	 Ky6MN93RtxVWXjqpPzXbRE+13T6X4jEg1+JVmFZWOiS3wc5qPoG5NeZPudloeLUnqoqpE
	 GMm2NETiT7MDymMRw2aV9mcypNYQbjDKOafSW3q6G9A8XkkSoFJRcCBnVEwr2uzyywZ86
	 Thc4IRJKydH7quo+zOnyBIADzN1P0cqG8Zr/JW6ZWvU71WKdCMousv4bvsQm9a10rS7Xc
	 Z3uMPnB3ZsjdTSWpkUzKnQ68nfaMmMqEZB2oTBJ1qU/YpsrmOybNhGpiWlHOb5Mmevw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Sui43GwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.18
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013018.outbound.protection.outlook.com [52.101.72.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A364E606A332
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A364E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Sui43GwJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k+FJLZx8iP/JtpImbiEhVSbzc2maDRwVEyRFgtn+fSV+PBJAFN+NQ25CtOHgp8efftLQy54iM5z27rGLDG+XmAx3NX9yPeHQzQY/WJvyp/u07KD76sLyrFTdNc/XXvAdIm9Zi4AfxhO604bqgP94J4gvFSM0T/b9ubKfQsPwHpnIDpkC2GPg/pKZZ2F1Wuq3DlNd2jFucyqD1J/WEEWCwhyLbG/uRqQt4J7IeFDqD2c2Z/8aGNhcOpgypITmV8mo3K4YgYPBso7UeWN/JwOk6bD5S8dwz5cz0Pk3E9QHpiA4njbERSMJ6cskupbDG08/SrVFtSLN+hPKY12X69IdXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XYakM0FXg1MB7LkAmjjlKwow5xOlCwEVrSlywJjvw2Q=;
 b=SMTFplJazyTPIIfEFaRCgD9tGqmlPCODcUNepK3VbRayfvk8Sn4fzZ2YpYc2TpGHhLAiI9+gonpPdfFWhHnjC8+XMDDGGpCMQe61xgF1y8JBOtRHYjXv7SeY1n64W+nF0eedDx6A1cDEmwI5vF3ntei5wwi8gptwuYpLov+/n5Dbywu0BrIz+kx5eq2evFqQR7RRLny6CEqfhirBj+1g+uLtPcXFgckzkUnZP27Z/HuhVqxlireQH+AyHOojZuTbF0Pk/QM1rCfA/CLZZwaVg+Ua5x92MY1fGGAVNcruobjBx2Zgh4nRXAmulZ9k1mqelCb5qJQQtK6l8uMCHmnH/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XYakM0FXg1MB7LkAmjjlKwow5xOlCwEVrSlywJjvw2Q=;
 b=Sui43GwJ1fbJ9oyrBcEVYWQqgp0Td5ccm9/VP1MTjedxRN0IQDHGlY2KIlL12M/K/vHMe3Wt43nmvsZnjJtMJB26dm3gXYczRl0Dr0A6Si+uT9HpkoyWz+nB8czKWpDCarYvpidWYYe2E9A6/Q0HPSkUHgT4gZifvfERJGRBgN5rDerYx7mNWxDAOnBmCnkbkzEDP/x9wu4OPxdlZu3F1QmGNExuyWvo7AJUMfBef42Pt/Ww0kehg8qRJhFH3R4n2zKnq3941opMZgnxEi8Ysjg5OTtc2r05Npv0hFTsAn7EA/H+Ydy1tQ8BRqnxXJXOR2PjAvQ3J0LDjnUpZNoPYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by VI1PR04MB7008.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:28:30 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:28:30 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Fri, 18 Dec 2026 16:27:11 +0900
Subject: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
In-Reply-To: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0048.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::17)
 To DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|VI1PR04MB7008:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4efb1b56-7707-4122-b4a0-2d09f408b88c
request-id: 8dbf48ba-d04b-4162-3191-08df5cd883c3
X-MS-Office365-Filtering-Correlation-Id: 8dbf48ba-d04b-4162-3191-08df5cd883c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|11063799006|56012099006|6133799003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|261021123027099003|261022075727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	yJOEuxombWuI0Ku2iHXHQBnYfrZdgjXh/e7TqLBLTmK3ZcKc4JeqpIF0+UiKIFcFEHBCVhj3sIs5JjhR9AWbDKdlBV50WonxHhBatdDOZFyVRK9gCbs/4vUjQm4DkmDorpLnMu0Cz61ljnCtzZVY88qdLwEXiCyEaIS8oIjY92Kb8u/kT44JfxOL+GDEueJyq8oIZY8BkNfI09Ld+DL1CJ8zYs7VURbrvPD/kEsapZWCs/dPbDaFatHauBe4lftVQ0Xd4+fRmP/MQprBWtB2zwyQyTLZkxx6C0InLcW/AC1CP6AUH0uZnCtW96tsnZzR0wzrstX3sRS1zdJevEbUNEgCNzBygIKkEp8muAL5rbqWoF1HeO4zZxGP1dnK/DVFqtA1KU1n0Nfm2Hn84SqXyNMFLa7VmFuY7YXELF+FYsKWaFCkPQIaB8opsVPj2cSVBiSWVKTbkAXXJdwWhCt13HQgsyxNwaJBypSu+Hr/dy4c88gQD/n8u5t+eslMV6rlspvMJCNkurC8klbM4JHjYPZkLSmJT/kDgoYAVnzGrrAAacJe+WIxgTpTMFK0C3L47r+HXtf5asPmj6ZIgNv0cdXLQpkHfTK61rAH/QQfK92xWkTq2doXpH37WMW8fm/Tj99uctKaxFoHrXhxFINNw7XTyOTYQfBGS207nVmZ11k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261022075727099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3dZN3Nmblk0WUgzNjZxVzNxMWxWblhxZUVaZXZpQVFoRFU4ZEc2VXNnVnhQ?=
 =?utf-8?B?S0d5NU15ZFc2dXRMQmczTFVJTEpzRDJYa0JCMVRxU3BhZngvR1lVMW9oYXJq?=
 =?utf-8?B?TDlJc3JCOHE0dVBOaGF4a2ErOFpYTXdnM2JIWVJ6NEU0Y2FiNnVRb05sOTVS?=
 =?utf-8?B?dk9OdGFNREROVmxydE1qaTZvZnByakpld0pYaU9hbnFtbERueWJCejhCUEFj?=
 =?utf-8?B?NmlMandZSUR5Qmp4eUtTMlhZQVRlOEZaMEhVNDdlTzd6eVlOVCtGSkFGM3o4?=
 =?utf-8?B?OWg1UGZwU2NtZlhMVlFlNksza0lmb1pxUVZmNGpFQ3lQbVk1dTcxRUt3T3BD?=
 =?utf-8?B?d3VaeGpGcGFCdUcza2NFMDFlczRiV1E4QWpsQnR5SlZXVFI0Y3pRY01GZkY3?=
 =?utf-8?B?TmRDdzNXNWJHeGlsRUxxOWJYUUJ0ZGFSZEVsVEJaUG5VNmJ1emlrM09KSHVY?=
 =?utf-8?B?YUtkSjRNZDdtd2tWVk5sYUIra21vdERRVlBBRmVvUEYxWENVbjhmMyt0Mml3?=
 =?utf-8?B?WU9BOUdETEQ1OXZXOXpFOGQ1OU80UWk3dlgwdWV6WmJmZGwzY0NMUDVxV0RF?=
 =?utf-8?B?bUlCWnBuQm1waVNxRTJ0Y1BUQTVUbS9BbE1Gclp5STIvR2JEZWkzekJWUGJX?=
 =?utf-8?B?b3RPdHlxcjhIK0NXaGpkTXpIZ1BEY1R3ampXSE83b0cyS1JBNUt0SURlUGFz?=
 =?utf-8?B?LzFaR1FPSFRqdlJ5M3hKRVNGdllwemp2RnlWMnVaY2JUTHZjQnY4UWY3K3Ni?=
 =?utf-8?B?c29RaE1HQUNrZ1lxOHRud3NmM3VPeThhQ01kUVZ2UHB6ZlpHL2JYVUR5dmI0?=
 =?utf-8?B?RUROTWh4Zk5tK3RNZVlUcFhBTnhucEFiT2NWMXVOMGFaRlhWZ0gzVm5KYVh5?=
 =?utf-8?B?bDZhYjgrYUhlczRIT2QyQUlGTE5YY2l4b3dDbVEvWHo4eVovbVJpcnNtaXZY?=
 =?utf-8?B?elMrSjFhUGxWTTBZWVRHTkR6SlF1Z3RkR09wYTNsRFdER3VUVEQvSjl5cTk2?=
 =?utf-8?B?aWViWmcxTEdBcG9zOXBxSW1RbXloWWlFZkVIN1ZBc28rWXpuZ3QxMGRsOEY4?=
 =?utf-8?B?ZllLVEQxU2FlbE5kanh3MUcyOUF4bE1JL2pZbUFxeGVzYU5wZktDV09zL2J3?=
 =?utf-8?B?bnJwZHlqZkRNSGg1UVIxSmZLRDhGdGtZT1RSYUYyUHFQK1dxVXpnYVBsQlFk?=
 =?utf-8?B?OEc2MHMyN3RBVnEybGNXZDJCaEc3R1o0SGdlZFZJWFFVSDc3VkVlTVp4L0Ru?=
 =?utf-8?B?aGZiVXpYQS9XM0tGc1RTekhXTnRpK0d5WjNCY2ZiMnNoS21aeTdDRzhITmF4?=
 =?utf-8?B?eXZqYnk1ZTB2RDg2V2p6c2ZlQXdPeFhoK1gxN3lBckwvS21hR3ZkZWZESFU0?=
 =?utf-8?B?a084d29tVFZZMkFSYVZkb1Y0UkV1enhiU1BVT3BRc0FheWI5RTExNzZtamxO?=
 =?utf-8?B?Q09rRUp4RDVpdFZDYzQ1WGdRbUhTZ0FaWVVLN0sxTUlpUzNWV09HSVJ3WG15?=
 =?utf-8?B?RmhkMTJXQk1wR05zbkw2Sk5UVFJFVDNPc0pycGJUN1Zod29aR2lNZi9OWnJH?=
 =?utf-8?B?cjZxNWErMmxHUk45SWVOcndZV3J2dXpJc0t2RVg0ZGdUT01WWmliREFQUnBP?=
 =?utf-8?B?LzhNNHZRMm4wbXl1bzFGNmNkWmFUazhpTnNHYXNpK3BKS3M0cVBYZERkL0x0?=
 =?utf-8?B?eFFjSFZIcTRGL09WL2haZlY2NmxDeHFrWFJUMnk1alp0alIrRjdaTmg2Mi9M?=
 =?utf-8?B?QTF6NzNMRnA3TkFJNXFGamxveXVrYWhxSllpSDllR3QybCtHak1aU25FUHVq?=
 =?utf-8?B?TEx2OHdZYXg4ek8vNnlucVMySEVFQ2JNcUVCV3FHNnFaenA5SHRkUWFkczRL?=
 =?utf-8?B?RHdURjRkcWpCQ1BaWEZLQ2xrcEJGYlVyZnppZVJRR1h6dSt5WUU5QlVXcDFH?=
 =?utf-8?B?MUdQUnBHOXRiRm1mOWZYMEoyNXRxbmdwL2Y2Y3NGeSt1U0dkcFpLdGdZQ1VD?=
 =?utf-8?B?cmpQbEZhMjVBdVUzNXM3eS90QW9PS2tQdkwxOXhyTURRUmVoZXo4d2kxeGxB?=
 =?utf-8?B?VW90dFd1U1ExUERISWVtbXNOTkdpNS9wYm1SMFdYK2pGRmF1aDUyN2lMMVRY?=
 =?utf-8?B?VjJEYVZaZ2hURG1SeWlrNDQ3QWNBQ05ZN295bW1hZ3BYL3ZsdnBmYlJtTkZP?=
 =?utf-8?B?eUJMV1dWREpraEwzbVc4TjRiaGRMdzJwbThBbWlrRW0rS0pHYUliZ245eUFW?=
 =?utf-8?B?NlJrdkZxeXNKVVo0M3IxaUlKRHl2Ri9yS2hoNWR6eDJ2WmMrcmNRaDNCTDNH?=
 =?utf-8?B?bGVUYmVTa0MybHRlQitUc0hxQzc0K2I5aERwaVZlYWhNWEJIZDJGWXd6ZmRO?=
 =?utf-8?Q?T/IEhIwRlrbtpcfmkNIHgpUeGVyDI+JWJ9s1B?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dbf48ba-d04b-4162-3191-08df5cd883c3
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:28:30.4157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1d9wGXr+ThE1Q7t5fgdpgC0CYQPENOBTMOI45bM+y4ZQ9teFO+hkkaiAgnA47D75wNbHBzjcf/jTDRPXveNdIej+ifY8ZaXvS+VQx6ML8hQGVeI0aNJdSCpCfo8beFmo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7008

The driver keeps its hardware setup references across runtime suspend.
If the VPU loses power, it loses its hardware configuration, but the
driver still treats it as initialized. The firmware can restart, but
the decoder produces no frames until the hardware is set up again.

Release the setup references on runtime suspend and reacquire them
on resume. Serialize hardware setup so no core starts its firmware
before shared setup is complete. Keep mailbox channels allocated for
runtime-active cores across system sleep and restore their hardware
setup before re-enabling runtime PM.

Fixes: 9f599f351e86 ("media: amphion: add vpu core driver")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu.h      |  1 +
 drivers/media/platform/amphion/vpu_core.c | 67 ++++++++++++++++++++++---------
 drivers/media/platform/amphion/vpu_drv.c  |  3 ++
 3 files changed, 53 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu.h b/drivers/media/platform/amphion/vpu.h
index bfd171a3ded4..bf6415195609 100644
--- a/drivers/media/platform/amphion/vpu.h
+++ b/drivers/media/platform/amphion/vpu.h
@@ -61,6 +61,7 @@ struct vpu_dev {
 	struct platform_device *pdev;
 	struct device *dev;
 	struct mutex lock; /* protect vpu device */
+	struct mutex setup_lock; /* Protect hardware setup and its references */
 	const struct vpu_resources *res;
 	struct list_head cores;
 
diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 0734d731480d..e0c3ae311694 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -250,11 +250,15 @@ static bool vpu_core_is_exist(struct vpu_dev *vpu, struct vpu_core *core)
 
 static void vpu_core_get_vpu(struct vpu_core *core)
 {
-	core->vpu->get_vpu(core->vpu);
+	struct vpu_dev *vpu = core->vpu;
+
+	mutex_lock(&vpu->setup_lock);
+	vpu->get_vpu(vpu);
 	if (core->type == VPU_CORE_TYPE_ENC)
-		core->vpu->get_enc(core->vpu);
-	if (core->type == VPU_CORE_TYPE_DEC)
-		core->vpu->get_dec(core->vpu);
+		vpu->get_enc(vpu);
+	else if (core->type == VPU_CORE_TYPE_DEC)
+		vpu->get_dec(vpu);
+	mutex_unlock(&vpu->setup_lock);
 }
 
 static int vpu_core_register(struct device *dev, struct vpu_core *core)
@@ -288,7 +292,6 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
 	}
 
 	list_add_tail(&core->list, &vpu->cores);
-	vpu_core_get_vpu(core);
 
 	return 0;
 error:
@@ -303,11 +306,27 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
 
 static void vpu_core_put_vpu(struct vpu_core *core)
 {
+	struct vpu_dev *vpu = core->vpu;
+
+	mutex_lock(&vpu->setup_lock);
 	if (core->type == VPU_CORE_TYPE_ENC)
-		core->vpu->put_enc(core->vpu);
-	if (core->type == VPU_CORE_TYPE_DEC)
-		core->vpu->put_dec(core->vpu);
-	core->vpu->put_vpu(core->vpu);
+		vpu->put_enc(vpu);
+	else if (core->type == VPU_CORE_TYPE_DEC)
+		vpu->put_dec(vpu);
+	vpu->put_vpu(vpu);
+	mutex_unlock(&vpu->setup_lock);
+}
+
+static void vpu_core_release_runtime_resources(struct vpu_core *core)
+{
+	vpu_mbox_free(core);
+	vpu_core_put_vpu(core);
+}
+
+static void vpu_core_release_active_resources(struct vpu_core *core)
+{
+	if (!pm_runtime_status_suspended(core->dev))
+		vpu_core_release_runtime_resources(core);
 }
 
 static void vpu_core_cancel_work(struct vpu_core *core);
@@ -322,7 +341,6 @@ static int vpu_core_unregister(struct device *dev, struct vpu_core *core)
 		core->workqueue = NULL;
 	}
 
-	vpu_core_put_vpu(core);
 	core->vpu = NULL;
 	kfree(core->msg_buffer);
 	core->msg_buffer = NULL;
@@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
 	pm_runtime_put_sync(dev);
 err_runtime_disable:
 	pm_runtime_disable(dev);
+	vpu_core_release_active_resources(core);
 
 	return ret;
 }
@@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
 
 	vpu_core_remove_dbgfs_file(core);
 	pm_runtime_disable(dev);
+	vpu_core_release_active_resources(core);
 
 	vpu_core_unregister(core->parent, core);
 	memunmap(core->fw.virt);
@@ -732,15 +752,21 @@ static void vpu_core_remove(struct platform_device *pdev)
 static int __maybe_unused vpu_core_runtime_resume(struct device *dev)
 {
 	struct vpu_core *core = dev_get_drvdata(dev);
+	int ret;
+
+	vpu_core_get_vpu(core);
+	ret = vpu_mbox_request(core);
+	if (ret)
+		vpu_core_put_vpu(core);
 
-	return vpu_mbox_request(core);
+	return ret;
 }
 
 static int __maybe_unused vpu_core_runtime_suspend(struct device *dev)
 {
 	struct vpu_core *core = dev_get_drvdata(dev);
 
-	vpu_mbox_free(core);
+	vpu_core_release_runtime_resources(core);
 	return 0;
 }
 
@@ -774,7 +800,11 @@ static void vpu_core_resume_work(struct vpu_core *core)
 static int __maybe_unused vpu_core_resume(struct device *dev)
 {
 	struct vpu_core *core = dev_get_drvdata(dev);
-	int ret = 0;
+	int ret;
+
+	if (!pm_runtime_status_suspended(dev))
+		vpu_core_get_vpu(core);
+	pm_runtime_enable(dev);
 
 	mutex_lock(&core->lock);
 	ret = pm_runtime_resume_and_get(dev);
@@ -782,7 +812,6 @@ static int __maybe_unused vpu_core_resume(struct device *dev)
 		mutex_unlock(&core->lock);
 		return ret;
 	}
-	vpu_core_get_vpu(core);
 
 	if (core->request_count) {
 		if (!vpu_iface_get_power_state(core))
@@ -816,10 +845,12 @@ static int __maybe_unused vpu_core_suspend(struct device *dev)
 
 	vpu_core_cancel_work(core);
 
-	mutex_lock(&core->lock);
-	vpu_core_put_vpu(core);
-	mutex_unlock(&core->lock);
-	return ret;
+	/* Keep mailbox channels allocated for open sessions. */
+	pm_runtime_disable(dev);
+	if (!pm_runtime_status_suspended(dev))
+		vpu_core_put_vpu(core);
+
+	return 0;
 }
 
 static const struct dev_pm_ops vpu_core_pm_ops = {
diff --git a/drivers/media/platform/amphion/vpu_drv.c b/drivers/media/platform/amphion/vpu_drv.c
index 9c6f32c5eae9..e63147da4876 100644
--- a/drivers/media/platform/amphion/vpu_drv.c
+++ b/drivers/media/platform/amphion/vpu_drv.c
@@ -96,6 +96,9 @@ static int vpu_probe(struct platform_device *pdev)
 
 	vpu->pdev = pdev;
 	vpu->dev = dev;
+	ret = devm_mutex_init(dev, &vpu->setup_lock);
+	if (ret)
+		return ret;
 	mutex_init(&vpu->lock);
 	INIT_LIST_HEAD(&vpu->cores);
 	platform_set_drvdata(pdev, vpu);

-- 
2.54.0

