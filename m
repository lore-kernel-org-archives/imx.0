Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796875833;
	b=GcEkSRjRAOFRh5/uvI2ZW5Wka1/LDsJCnk7JrZgzODb3gImHb3mXhyaK7xFTlXaJ1ZXv
	 UFFmpuBV6nhBeKc4csMrQaYSnPHlnp71vp0DcylY9USUveGNuVJ0DNKvoinUSsMafG6Ws
	 rHAURR8gmyUvelS1oLr90vTrNLucVt4L9J1Tf5uIfCMBH8CdZQY/SBNcGTOCWgEr2SysW
	 H311fpZZ4GgzAlSBYMTSVbcSFvxExrbKDf69ZPHA9MjJsYMk4mWrKFaZk/BYI+eRa08YP
	 IoVLmGYayGESKfErK5de/Pd+CzWIsdqzqIFANuc+RTsM2FEKL/6y/5bpZQlDJ2HaAGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875833;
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
	bh=khJrKFVDJckuLNY2GGB04fS2KrcKLXSC8f3dxvsOUIs=;
	b=T91+OzW9LKp64jjVhpH0E9Ty+SM9icXlfZpqu/CfcdVudCS04HYQ6NPl3tTy0bQvoG8v
	 MtBn0fJQrLz9SGkt12Oq7hPd0WKExys/fWAbP35FS6xzHhsEMlF/WskDTnPkSEoLCjbfr
	 4fbAoZ6pm9ImRxeiL3S2ZzVt+5sPFzDqWX71sRvOD/lfKOfSJ4JDVTKpRo3MpOEncF7S0
	 iSm8881Bus8UfUFkeX3whPfF57l+2LAh6IlhsawOC960iddwqGeTr2/7lDwNei+1oH16P
	 BHjp8s8x4eCUzThRK8QObQo0NtRmC+bL8nQP/Nh5evE+qoGA1k1AbuNjYz7BpFJ7DNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EsW5ohyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.71
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012071.outbound.protection.outlook.com [52.101.66.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8739606A31D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 04:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8739606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EsW5ohyx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ThFAkDx0Z9Y9FFs76aw4babDtLe0HNPvPLNZX4CBqVXHgiJFQk39izw+ce3knwUD+DdFcwwvw4/w13gFqJGZMxk9K6NHysRFGtmsC5EMg26p3EcTWCOiHXbIOhsX3VXJCDYOQN3VU/qJFNcRbh6djZEvTKaPCJYGGYMVOOZJpbZjFlkK2CwCl2zU/2rI4AixHthtD5E2dGYNmoGvyOAMQayoIrk1xejcU8iTydqCIRqDqt2K4ietw75KMYwdaLItzedRA1XGplUOB+/Xeps5b/7+ijVMKFwnUkHSYnEtEL14HDU9l1tfePl5XUN4rKK3UR2imZF/ShVCidxWh7IuhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=khJrKFVDJckuLNY2GGB04fS2KrcKLXSC8f3dxvsOUIs=;
 b=Vys5FGShIXZGsDg3unlqSig8PFn0qjUeQDTuF4ImrHvpqrd28sV/cfywRenY7hDC72NhpF3CIXBw/r5epKX5G1NTW0s/fPH5I4Qr9QQ8xzSI+cuQUkozfqzc27/FcAFxs3SymykWiVzLsipUrFWjurz/aDm/xHu99ySx6Xjh6edOW5BAfjbZP6aa0hvvYO79OOWGyA0yVjgHHqT5pIlTkGIv+hxWmFubWfuLcBpvJXAkP0MQqWB0oc9qnLZK6hasPrqGWPkTjMSWQopn2/HnLgHquWbpap1sZBlM7LApto16hBJeW1YoQctX8J8ZIqgvwT6tO7muyel6jm4AXQaQxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=khJrKFVDJckuLNY2GGB04fS2KrcKLXSC8f3dxvsOUIs=;
 b=EsW5ohyx8N+PiSgaAS7BVcUBZ6yaHrfXkxOmGg+9j8v+2sao6YsuSPRaeM1ewYg05DmL3uLcht6Z2zWJtPkCDCufbdR5Sk+73pb5fh+UQZbm4TOERKTEnprbgGILKdPlmiYqIJMSdgt2Ill6BhVmGIBoahtJI2+8jDMm2UydL6KbUJERp/p4KBgUnP5mD9CXIts3nfi/lhw3+LDZkE0Fx6wNecaXQYydPwlAMuyq8QT2NMXqR0e/R91GpFuBx53X8N4enSXp1gQwH+hEMPhNkOO+8hznOxADD+Uq0yScU7y2SVfCTjCjuh1WCLw9CqwCZTfPD+rWHDaqHT2XLM/3iQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com (2603:10a6:803:ec::21)
 by VI2PR04MB10835.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 04:10:28 +0000
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de]) by VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 04:10:28 +0000
From: Joy Zou <joy.zou@oss.nxp.com>
Subject: [PATCH 0/3] Add thermal management support
Date: Thu, 10 Dec 2026 12:15:25 +0800
Message-Id: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF0nGmsC/yXMyw5AMBBA0V+RWWtixiPhV8SCmjLilRaRiH9XL
 M/i3gscW2EHRXCB5UOcLLMHhgHovp47VtJ6A0WUIWGk8pTU1rOd6lElhlCbHHUaJ+CL1bKR87u
 V1W+3NwPr7V3AfT8Iwrv0bwAAAA==
X-Change-ID: 20261210-952-thermal-4f21cf91c534
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ye Li <ye.li@nxp.com>, 
 Jacky Bai <ping.bai@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
 Dong Aisheng <aisheng.dong@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Joy Zou <joy.zou@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2PR02CA0134.apcprd02.prod.outlook.com
 (2603:1096:4:188::14) To VI1PR04MB5807.eurprd04.prod.outlook.com
 (2603:10a6:803:ec::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1PR04MB5807:EE_|VI2PR04MB10835:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8a31799c-8e65-4f11-890a-8127c782927f
request-id: 5f5f323f-f7c1-4da4-9b79-08df567385fd
X-MS-Office365-Filtering-Correlation-Id: 5f5f323f-f7c1-4da4-9b79-08df567385fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|261009223027099003|921020|18002099003|56012099006|261022075727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4+CeLYmxkr/gESHfzGD+zgzPXe6NgPxVMhQCOTGjMTRDKfr+70jE/IIEzvPSUmOjirYoKVpeYjJsgXtfHt2K/iNGZrjnz9oOe8aG3C1g0jFDC4WEYgae6ac+1bqs0ioYI8u/j1aXG6V0wKJIrKuQsiNfOEMz8kdIdSQs0wuGtiP9VnU3ghZ7Htx3gInuuEp6vST6S+PamLPG40qRQPRRP6YAx26Bd1ceFoINup7K4AayMS4CDZWfteOwE+XK0rese3JGoT7Zr3CiUY9yN7dkEb4tSNS5ZGcCMr17NCsLryeGLBE3w6yDueqUf+ULfr7U9/YNts3kF7G7Lra37ksup6NknwB9VxZERUzbWqMyMFR62lBa7P/4RB0zyiTVOGQB0GZSzEBGGSt9HIuFREMwLpvwxhjLxGVzPlUkSQ36yL2PeR0lHpsMRLDaeRIATXZoLhyc/4Oy1TTNu5l1lMkuXn5VNR8PLgKIf+3Hi0KvsBFuxnUJxU+RmnKh5uyTtt9q3tpgACi2qOPjUrR/ZakxU0sqrxKsIpTanKgYWCLOawrKHFgH/pehAjYmpDAOhVxNIoRVqIzEmBnFrrScy7EZJ3qbek7RtdCtjGKTENHZ6Gj1U/1l2rfhVICX5Lzo+8hvGzrd8pXgrUUW4GTBtmeXGeBfwv1UAQcPLE5IV7tMSwg2+ktzUtY1gu1snl8LW5LRcAXZeu8stJeBeZWnw6LIzA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(921020)(18002099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R1NrOURtZktObzBLMzg0M3BRZDZsWnJXT0JIV0hZSWNRbXcwcEFjaEkyYUta?=
 =?utf-8?B?WkhnaXVTV1hFdXFVVnN1bHhIRGJHb2k3a2ZpejVrVXY2NFNsdGZsUGtiUzNC?=
 =?utf-8?B?angzbUZZZGtIRjlTeE91R3BVM085YWNQc01oNXdERHBrcHc4UG84Y3dBaW03?=
 =?utf-8?B?c2EvMnUwZWxXYXBST2Q0d3NwZXlpdk0vd2h5R2tnQm5RbWtjTXExZ1ZDK3NO?=
 =?utf-8?B?Q3N1MzNFNjgxcTg5ZHUvbUxQV2pEWEhQcmdMalcyOXVQd0VEejFLVWY4Qmhp?=
 =?utf-8?B?TGhaNitFNHVYT0s0ekdFU2lncHNxTmFYaXJGS1I0ZUVTM2N6anc2dHptRFND?=
 =?utf-8?B?eTNody9wNkk1ZElsL1loeHBHTGRTN3JBb1F3Z3pHYWY3dUJXUGpaSm1jbHdp?=
 =?utf-8?B?SjdldWUvaExLMXJhSTQwbVUrdk1zOER4SHVndjMxZWVoeStSWmE0TWRweDlB?=
 =?utf-8?B?SmtUcnBIYWhRUFJ1MEdlRDZLbGVYN0VkKzFkYS9hT2hrOEw5UGljMTJUNUw2?=
 =?utf-8?B?V2lRdnhyU2JYNWpVZjBJS1RrdkhMRFEwTWpxZEFOcGtTQmNIbW12WVpHcTJn?=
 =?utf-8?B?ZTg4TVU4R3hCTHl2V0o2TW9lZ1JYbXdRRlZJKzQyeWxQeFowZmRMS21Bam5C?=
 =?utf-8?B?ZmdEVDdFUGlOc09qNWFYYnEvTWRVSE5FT0Vvd3dLY0ZLYmFEdzg3UzV2QWFr?=
 =?utf-8?B?OWl3R1Z2bGhIMjRWRkZiOXl3aFV6cGhBK1hWVTNsWHV0RE8zcDVqTW1FQi9J?=
 =?utf-8?B?aHBsNHZyTmRBNmlEQmxrckhSU0ljUFg4bjl2UlhSdWo3dzlLemZ1NFVHSnZv?=
 =?utf-8?B?OFZ4SThBMkQyUUVmVHJpUGlReVAzakZaZlhwUGt2T3FUSzdZektlZVMyMmsv?=
 =?utf-8?B?VGVKZTZZQWxtZ0dGOEZYdEhEMW45S1ZvUUlHMWd5MWlrQmc5VlQyTmloS2t3?=
 =?utf-8?B?c0dnUGhscmRObHpEdytGbSs4TC9MTjcrRWlqS1U4T1B4MUxjOHBJWGdPQnBW?=
 =?utf-8?B?MDRsRnhoSFh2QXZPTTV2TkZpc2tHcDg4VHQ1NXV5dkdPT21neUYxWjlxT1JJ?=
 =?utf-8?B?alRaazdiK0Fxc3pzOU1Ma2RWbEY0VWduNHV5b0h4L3cwVU5veFZzcjgyeUlj?=
 =?utf-8?B?akVRMFp4OUNOaks2aVBQcDVBU25ySjhTU0ZURU9pY1hCNm1tTVNON2YzUTc2?=
 =?utf-8?B?Zks2MVRvWGE1SHZSVi9TdTNITlorbllmMFhUWks3VzFJUi82TEFmZGVpdVhF?=
 =?utf-8?B?ZG9xY0w2bXNCTWhwMkl3dDJXSzJtYVhWaTdacU03cWpJNFlzTFFnYlZBUUZt?=
 =?utf-8?B?dC91ZWFsdDVhUHl2aVRkb1cweEVNeEIvZ0NsSTY0aldQTFhFREtXd2xDdUdE?=
 =?utf-8?B?UFZBeXAwb0xwRkt0Y2tFNUdFVmJZVXFlUGUwYy83MWgvRGs5Y1NKei9vT3di?=
 =?utf-8?B?Ym9PaHdHRGxGKy9BakxBYUJxWmxMMHBoanRjRE5BTlRsUzR5dVRGRDZqMjdv?=
 =?utf-8?B?QVRrOVdac3BpdFlrNmJFQUFUcmkvTWVjbU5uYzBPVC9TOGlva0xLaHEvaDRB?=
 =?utf-8?B?TG04R3Y5T1doWWxtbUVjZmtET3Bld2czRUpBMEV1QjlWTkNpbzBXdkZhcHZJ?=
 =?utf-8?B?WVk3TFVId3I0RitDQ3pGUVZEbHo3ZnI1RDBHcE56azNkcTRhclg0ZFlqUXVZ?=
 =?utf-8?B?a0tuMm5LZVFLYjJiNEtpQkt3ZlFka2NxaHptY3E0bzdpcnp1a0gyeHFGM3Zh?=
 =?utf-8?B?dkhXQjJERlplcExENzJ3RGVNNDI4MlhKV3UxUkF6TE15SmJmK09WSmhQM1Fk?=
 =?utf-8?B?QzVReTZaajRWS3JHZTA1SjFxaWg1NUhEV0lXZTA3aUkvYmI3TzFqUU5Gb3M2?=
 =?utf-8?B?RFdiNmh4TlllamRJcFE3NkszOUlLTWRFUTJlZ1QvQTlUNlMydDFETzE0THFs?=
 =?utf-8?B?bXBTamJMU3BoZ2NwZzY1aGs4OFllelFmOTN2Z0pZYzZBVVNqeHlzbEdPYytp?=
 =?utf-8?B?OGx0RTJrOXRHdlkzeXVaUmhJMHRxaGQ2enhpVWdMZjlBU0Q5bVk0aG1aVmJx?=
 =?utf-8?B?MkovNlgrN3c0Rmg5VkMwck80WjdSSHlrWnVRUFFCNElBMzVMK3dmUGhCWFlX?=
 =?utf-8?B?UU1hTVBvNmJIZkRDRTMvckJPb1BNOWQ4bU42RkNpeTJxYjlQU3BWelNjQ010?=
 =?utf-8?B?RmlOZTZJdWc1cXA3bWlDOWtKZkZUTDJIZFpxeG91Y083MnorK3VqWWR0MDBR?=
 =?utf-8?B?TWlxKzVDU0IwMGtnWTQxaXEyTkxjbEtzaTVMaFJIeTR4K1R2K3RBbmE4Y3Z5?=
 =?utf-8?B?cVo0NnJKdTJGVHI5bnpTZG1LcVlzdm4zTWs3bGhJLzd0dXEwSkhBMTBrbDYy?=
 =?utf-8?Q?Mxf7M3zHwWWByHwT8+LYvTJ7ZAxkYlDbnk0Dp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f5f323f-f7c1-4da4-9b79-08df567385fd
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5807.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:10:28.3528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ao4G1ezCST7kNRcMBxzG4u3D+9KDCOIaJf2PH2DcFcm8E9+C32NpiSkj7nQnUzmZ0bHT5nnCOS3T3QVbFXKH/cD0/ZDgdwhofCoJKiRCLuE8us8kYPr8fQHK0I1tT+nn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10835

This series adds thermal management support for the i.MX952 platform using
SCMI thermal sensors by introducing thermal zones, thermal trips, CPU
thermal throttling, and PWM fan cooling.

Signed-off-by: Joy Zou <joy.zou@oss.nxp.com>
---
Joy Zou (3):
      arm64: dts: imx952: Add A55 and ANA thermal zones
      arm64: dts: imx952-evk: Add fan cooling support for the A55 thermal zone
      arm64: dts: imx952-evk: Add PF09 and PF53 thermal zones

 arch/arm64/boot/dts/freescale/imx952-evk.dts | 79 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/freescale/imx952.dtsi    | 63 ++++++++++++++++++++++
 2 files changed, 142 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-952-thermal-4f21cf91c534

Best regards,
--  
Joy Zou <joy.zou@oss.nxp.com>

