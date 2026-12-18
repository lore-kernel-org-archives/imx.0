Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578906;
	b=PtxbaJf9u7Gd5xynDxgqVfXP86yszTAG0Om2LJqaK6m/8x7GAVSk9hqFWV7vedW2/uWF
	 xLm5isiSsFRkWxB5i+cZ+gp5zhPTV7+eNdhhT5bCjiAoDuOeaDoUs3ju1HvWZhXnQ5vjb
	 RT8wA3IoRzoBffBcRz2I3dTv3l6SiHFsf0ZLHFU1pB11lWMY9tIrO7+RXq+YqVf3L7s1P
	 vrk+U5nod0+zVPAZ0xSUPtzlv4Kj5a4LEXm/sW35axGgvSIGGApLkNBOwbIBruVtro9Fb
	 tjEX/d/1OaMePH6qtbqGavkKuKvIyQQQAKjHkYhiazXToedvo2sW6+7ScG7s5c6v2IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578906;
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
	bh=/T/8Lq2Htab3aVRES9zdUtRFEHmfFQX6mPXXUIAqsrY=;
	b=ziB2GgalmMpLsiCFPE6I88MRdOcafkfto+IHsi9ReZvsJ/CmRYKyVe7rwSYTbN6fzBli
	 3BB2LETHf8XWpUPUEqoupY2PmnfW4sOrGVV7X1p5jwLC2HAkLHFG76wnndwnGuZj5beQg
	 FIEDcMFljKe5y4/Kqd7BX8BI5uNcOHpatCrXJVjUfkAuO3YstSf3/470fYpF3bsjhFQuj
	 GHSJdLEa33pbgbxaoR3DGhRGtY3H/eYsUD3B5e1fR5jIXn1szoBAZdDNa0iXrWMKKJF0m
	 lnyuOnc8KNMkG/X14RAuAIyqvdIB9OeG5XkiNnxkkALTNqpfxXnR8aa7djtiCTZuINw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hbd9Igpj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.60
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012060.outbound.protection.outlook.com [52.101.66.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5FD606A338
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5FD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hbd9Igpj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IAGUdDB/fUccjuBv2H0Tn+NgZvlcoRMYdWWGL719foNut5B68LfYXIO6601HOcuhkw3EZ0CUF5+w/hQTfIyuOwpcR72sOE5psXxSEOHxSO4rzPVqxfTRVX2hSXFl1yJH2wWRw575aouSJuMd7wZ+IvW1BfcUFa3xFP5uw7vJWyL6b21nY9LS+xQnmzDxiC59ABvi4unPHLBszWDQvkVjjDI09xG5Hw4cOQmezYaViGa05QEGj+uLPaqrFSD1vhpJnDONVZRR9SvZTvOsvfLNTRoWvA8pqe2NSA4fJbWyr8NwbG5lAmkCO7uOFad9QO4CEt7BKsFRR+duuVumolo1Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/T/8Lq2Htab3aVRES9zdUtRFEHmfFQX6mPXXUIAqsrY=;
 b=aRPjehNoEPBav0OZnvpabBpa2XrCF/dKHi3XpnaP6MYw3NbosvtmZA4X1Xdj2iIvzByn3MAzOuQUy+f7GJpGCFU+qjFD/FFr4SuMC/NWowhUx+TA1gKWV7UsLf1nnH75umVuunxA6SIi8FbRtWHdAPfVFijQDGSPYEDwYLqXUHsHtTGdYUPjJ9PqvQeu8gTu0NZ/5sVjDPewL7GZjOYpvPUXed451dPwqp+9dHxpoQKeBodY3Nm0nm0p+6lkHJh2kaHi9QPIn38nv2AC6sz+6Co0FFdwCJaZ8KyMvnYVw9se/vH/vHWYIR23ndZ3sQfqbZ/pKq4wQ8oDQO3gItwV5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/T/8Lq2Htab3aVRES9zdUtRFEHmfFQX6mPXXUIAqsrY=;
 b=Hbd9IgpjFmrkVvbLe86U6iT+Y9vCXR4nVzeRxhwCaiFXIvsFBoWjAFBhE9wica+1vW0SEbLlWf71AMRK8i+owBY2iIG9rVtuQUnMTAX+YUpEDHG8V+2K7Fk+IJHT1gQbhe+FZ6PatqbnxvfrAO+An3bm8pr4D4NemKqWglFqrJkjgVO0j+ve5zgVJ6O6SfIsHz+kg+BxZ9p0q47/nkZkVb8nnkjb77kAE6/mWAzrw9jRwgCnaGBmQtVPRFbNegg3JU9PZe2ykrYcxXNcb+Lri2loxxkEPhbTodhSzWx1pokrjnM5ar7lSDkDEERxHg1oVLGeq0nCEYhXo6V4qjmSlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by DU4PR04MB11845.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:28:23 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:28:23 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Fri, 18 Dec 2026 16:27:10 +0900
Subject: [PATCH 5/6] media: amphion: Remove unused core shutdown hook
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-amphion-pm-v1-5-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
In-Reply-To: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0053.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::22)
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|DU4PR04MB11845:EE_
X-MS-PublicTrafficType: Email
client-request-id: fd8f63c6-0e43-4008-a815-b5745a415cdb
request-id: bdc7d49c-f7fb-43f5-774c-08df5cd87f9b
X-MS-Office365-Filtering-Correlation-Id: bdc7d49c-f7fb-43f5-774c-08df5cd87f9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|19092799006|376014|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261026140227099003|261026121527099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KsMd2jOlh4SUuACaCPgTVFT6wc4ZiakWnmwS1aHcb32iXx1ad/E+CN3p0bkMl4wq3jIipVxxdHzIm+nUqzZuyhGwsah9aqdGdApl7rEczAkqMiCfrWCszdSOTVf6hES2PJ1gip5OraATD1sc/ZmgQIHA9wLCTckJrXha61soTMX6Ic1etnqWEOjgKSh2xGPCtGtglnAQx02OKPf9c1NBQiBqTA9DxYdG5yLtv9q6GxCdIDfIjmr/jYp1Nj1QZQ1eu9oO4mQU7HFyfEDxnhAnDSDWhFk4fPP4VsxI0Fd6FhY02wjKoZHLBooEy5nrr9b/s9Poslz29uK2XyGG3GH1n6hbht02eNtcPkLn3zd1R7CiDH528bkkly2Jf9KSq7N0Ef90iTS9Vdgp3Tr0vU9TBatbuWK6b7fxT/r0sPom/Lo9FZ0YqDG5FBS9/MpLXoBerPUQdTRRJNhMoMHbOJaOPYjd8lskbgddvpEVJ/n/q/8gZcUA/1uVrQ4+cIyT0oR2P5KVolZtZjX69/tRnImP7VBHk9p819393gK2rX98/z73RwXLmDP3ptyQWrALVnRsMxbA6avt3vfwhuc37T7gPSDQLwU419zzJ4+07TJeogSRjAOoRhIcOFs59spXwzQkC8TJQxgLUbWipR3U7TGUDJ8ZdKS///j9svaGtY/Kbrk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(19092799006)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aFFMSG9mYWNwRmtKWlZRWFA0bmtXekVqbnRTUmN4eE9sWW1ESDF4eUhlS0M5?=
 =?utf-8?B?VGMva1ZIQjJwSXhQczdTQ2J1V3lIV2RQUTdDZVUwMytKL1FDVjFweVU5MC9X?=
 =?utf-8?B?L1k3SWFtdEg1MTFPbVp3MEw0ZHJaK3ppS0lJTm1ZV2Q0TEdJaGU3MWpNMGt3?=
 =?utf-8?B?d2hLTE5jMnNRbXR5OWJxNnduZ3dXdjF2NzE4d2Vna3RXc0dzYkFFRFcyZmg5?=
 =?utf-8?B?Y3l2cUhDbm5lc2V2cW9XRk51cDZJZDFvSkMrOGJlNVRwU2hjZWJXZWV6anV6?=
 =?utf-8?B?TlFvdU9hY0lqbjkxb3p3enk5L2dBU3czVlJ3OStwTWFBTU51Z283MGJnWDE0?=
 =?utf-8?B?aUFVUm1ua3FYTWoxbU00b25KUUYrR0FYaWRrRm9nVWpDU2l1Y0lpa0hySkgy?=
 =?utf-8?B?MWJvU05VbnJiN3J5aXFSYVIxbytwRVFaN1JsYklPNVV5WTB3dXV5TGFqZ1Vt?=
 =?utf-8?B?b3JkQXY0RGJqM09lUm15TXJtZUJGVzR1MEZYRU84UStMLzA0czQ2ZTJXWlUy?=
 =?utf-8?B?c2JqV3IwZ3NMRUtYL2tSM2NoZS81TEgwd0pkNGpaYVNzSm1RKzYvcFNrVXBN?=
 =?utf-8?B?SkNHMGJENExJcHRqeTZJU3NGWGpMYmRuRVdJNlhScytTUS9CNWg5OGkrMDln?=
 =?utf-8?B?aWQxb1JrZCtuM2VEV005ZEpFbVpIdkdwa1ZjWE10a3JPTnNxQmFmblhjS2FS?=
 =?utf-8?B?YThiMXhWTmZtWXVtdEVCYkZCRTZGOFhSVXNtOEQrRUQrUWZWL1RQTzhGejk1?=
 =?utf-8?B?cVFsbk9STEp5YzZzZFdUbWM1T09USkhRbmc3bTc2d09rOTB0L2loTVJjMjZJ?=
 =?utf-8?B?dGUwOFhObnFQL083dWI4eDhUcVdSdFRReTBWSnVUVW9zVERmeXNsNG1lek0x?=
 =?utf-8?B?bisrbW94U3RMbXMyQmRNTHcvUktHSVdMWVRzaXJMYUVkOE5rSVh3Z1grb2h0?=
 =?utf-8?B?TlZ2bnloUHBQbW9McWZXUjE3MDMvT3kyKzQ3WjR5MlpFTzlsd1FlN05aNkZH?=
 =?utf-8?B?bjlpZUJNQkZ3VW11bkVRYlhLdW1xeGlXcml0aDJKRlJDTmdGam5YRnVkTW55?=
 =?utf-8?B?RlJUTjViQVVGT08raExlTEhEMkgwL1hYQlJvd0grZExRUDQ5Y29rdTVRWmZY?=
 =?utf-8?B?OGZCVlo5Wk44emx4TVRSd1NYbnJkaHNQb0JaaVh0MGpQMUZ0STZwR05WanRS?=
 =?utf-8?B?WnV3MmRkd3ZRUi9XUnphVVBRZjZUZVRKZmxyOE1HWWpjMXNpYmZrRmNhcTVh?=
 =?utf-8?B?ajRzZEVobDJTS21mYzlSL0xkQ1FZWHp6OWFTQ2VVbVd6ZlloYy8xM2JsbVQ4?=
 =?utf-8?B?czNPTEpjbmc2VWhJM3picFg1RmtRcHpTcU9Ja0Q0bGFrdnpVSXVpeFg1N1J5?=
 =?utf-8?B?bmdndUMyUlVjWTZNKy8rZGVmSnAzVkdRWmtJYTRaQ1ZVNW05UW9hRldSblVj?=
 =?utf-8?B?VjQyM1psQ29xcDdwMmo1Y2x3RXl3SzR5Zjc0ZXVMclE1blR4VWJsaUJyTDB4?=
 =?utf-8?B?RUlCZDAwVHZhUmJiY05FV3AyR1VkeERaaDVPbXEzYVlmN01LL0NLQjFMU1Vz?=
 =?utf-8?B?cXg0NmQ3M0VBTGpQblJtSi81cDB6aVBQOHJCYVZ3RVg4Q1ZvQ0tkVjhnWkNX?=
 =?utf-8?B?bWpudTRuenlkYmJ1UXcwYzBGVE05dkJKNzI1S0h6WlVzcjgyelJXU1hnaEtl?=
 =?utf-8?B?UWVmVTIvK1BTRWZBMWNlWFgzTlNkZG9Rd053QjI2OVZSeVN4QkdMSmhxc1RJ?=
 =?utf-8?B?RXdlQkl4VnprbWhTdGpnQ3lDb2xMTklKRUczUGJZcmRmZGljNU00TWIxcXA0?=
 =?utf-8?B?aXptamFSZlIwcWtKTE5OOHVJUHhWbmprbHZ4a2RmSVVieVpucnZxOVBOaFhj?=
 =?utf-8?B?cGhLS3FOQTRpRklJMkpNQ29ROEJhNVdRaThmSTZQSE9wWlFraDZVU3FrWHhT?=
 =?utf-8?B?cEdtaGZ1ZHBQTVg2YXdvY3JnOEkyc3FqK3hSc0ZQaVBjS0R4YUJlS2pUSkZ3?=
 =?utf-8?B?WlNJVWk4VDR3SExNcTVkY3RESytIUkVQTDUxck1CVEhhdHdlbjlIaUUyaFMx?=
 =?utf-8?B?dE5aUWsydGlsY3R5b0d0VVQ4SnlDM1d2UWpveXBTcXlodzJwTDdDZG91RkJ6?=
 =?utf-8?B?ajg3ZzUza0hLcTNReDB2SjlGaU5UaUQwT0Z4T2dsVGU4b2NHNjhOSmpFODc5?=
 =?utf-8?B?ejNkQWMrbHhLUnlRc1VEUGRjNEx5cTlHZVcyMHhJRlREa3VhemZrQVlZYUtt?=
 =?utf-8?B?Z05Rd3A2SGVUeXVPL3BpZFV6eStmaStnWHBoeVA0R2E5TVF1ODRxY0Z0UVA4?=
 =?utf-8?B?czExYkRKRGUwVmZBZEZEb0JpQW1YN2R6V09YUGdkYTVkWk9XK3BhWWg5OTVo?=
 =?utf-8?Q?NfY/BG2UWFBZungZbPqTYuHEDrR8DsctqJMbj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdc7d49c-f7fb-43f5-774c-08df5cd87f9b
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:28:23.4477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SceHu0a8NKkIMu7MzN07NnRuHfZlYAyTmLAe25SKq/RsZLCbNs7dbQn7ACAyqlsvS1uCX3GruHf2rKK0UogJcQxEajdYyUAgByw8gNW8lJzKpbrDGBcDNAwqVsHyiiNZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11845

Core removal can resume a suspended VPU just to call shutdown_core,
which neither the i.MX8Q encoder nor the decoder implements.

Remove the unused hook and the runtime PM calls made for it.

Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu_core.c | 11 -----------
 drivers/media/platform/amphion/vpu_rpc.h  | 10 ----------
 2 files changed, 21 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index bf090fdc753f..0734d731480d 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -122,11 +122,6 @@ static int vpu_core_boot(struct vpu_core *core, bool load)
 	return vpu_core_wait_boot_done(core);
 }
 
-static int vpu_core_shutdown(struct vpu_core *core)
-{
-	return vpu_iface_shutdown_core(core);
-}
-
 static int vpu_core_restore(struct vpu_core *core)
 {
 	int ret;
@@ -721,16 +716,10 @@ static void vpu_core_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct vpu_core *core = platform_get_drvdata(pdev);
-	int ret;
 
 	WARN_ON(!list_empty(&core->instances));
 
 	vpu_core_remove_dbgfs_file(core);
-	ret = pm_runtime_resume_and_get(dev);
-	WARN_ON(ret < 0);
-
-	vpu_core_shutdown(core);
-	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
 
 	vpu_core_unregister(core->parent, core);
diff --git a/drivers/media/platform/amphion/vpu_rpc.h b/drivers/media/platform/amphion/vpu_rpc.h
index 7eb6f01e6ab5..1e1684086343 100644
--- a/drivers/media/platform/amphion/vpu_rpc.h
+++ b/drivers/media/platform/amphion/vpu_rpc.h
@@ -45,7 +45,6 @@ struct vpu_iface_ops {
 	u32 (*get_data_size)(void);
 	int (*check_memory_region)(dma_addr_t base, dma_addr_t addr, u32 size);
 	int (*boot_core)(struct vpu_core *core);
-	int (*shutdown_core)(struct vpu_core *core);
 	int (*restore_core)(struct vpu_core *core);
 	int (*get_power_state)(struct vpu_core *core);
 	int (*on_firmware_loaded)(struct vpu_core *core);
@@ -153,15 +152,6 @@ static inline int vpu_iface_get_power_state(struct vpu_core *core)
 	return 1;
 }
 
-static inline int vpu_iface_shutdown_core(struct vpu_core *core)
-{
-	struct vpu_iface_ops *ops = vpu_core_get_iface(core);
-
-	if (ops && ops->shutdown_core)
-		return ops->shutdown_core(core);
-	return 0;
-}
-
 static inline int vpu_iface_restore_core(struct vpu_core *core)
 {
 	struct vpu_iface_ops *ops = vpu_core_get_iface(core);

-- 
2.54.0

