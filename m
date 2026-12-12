Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797044506;
	b=jA8tAyyQUrsQjn29bUmo0dMkneVXD+2MFP/HLE8U4kYe6sOI1jaSOPaxuVblMo0BFQxg
	 yl6G+gNDHDolRaXvHyx2uPnq5lu/qIC2RCRA2S0SSxOGz2qpVfIL5SsRof7UWh5ULs9BH
	 ztEF6/6qTIhFR2WFprkj/G2D9qnXS4y0DmjcGa6+UCQGlkZmMuUiJRtQRmsx1BD/gRwq1
	 LQte1vZeFjZFH4dzCe0VeqoVchODRbImEgzolP0h/MqIWg5PymmxYNkQN9Fb3s0arypIj
	 P8HFEE6MmwIpmlGS48+rSgrEFaptTlZ4JgOvm0sqUq0mFVbvRNpeyh7OiiiHANex6FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044506;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=kH5xPhy5IDG857raUhitIT132z3ovFwJgiUkF5wIvzQ=;
	b=IL/3QOc3xQ+Jg9yK4CLyV/T/M51N0xdRRPtehZWhZzQWUbzZ1cpO9gzb6vSgBEmo90rV
	 XTpmkV355IlaQHdPUijsS6vnEDn9ONQB8xuyJ6lt9ifHHvYOhw1+p4z6V2Xu68Bns40fu
	 OIFPJDRbaANDXc/WhMCcYl/0ByDAyaMEd1Mp3zmRoM5tUeQh/QylcnIZTr2klHVWEi/4K
	 HSXx1HxglyQCpVXaNEh/UWhGc4DL9qlW7WlpAp9wxWieUmuPkLhmatfoQCrMExCuVj1/s
	 zaz0Ir1xcR8yq1gdh7ZxVfS1qginzUr64ywlC9Wv9WF7Y6q/Q1rK3yGliuEUgYBflkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WjuXrR3d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.47
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013047.outbound.protection.outlook.com [52.101.72.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371E9606A31D
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 03:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WjuXrR3d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g9G/uVi6Taci7cNORYI1RuEwp/T+RmYrADdXUToMZB2T5F44Lc2iHkensFnK//cM/QHPW9HhEmkqW7Ehq7C1Tu+ME3xu9Oq/oq43yktA2k2beYMg6rHuNReDHojmoRq/KHTP649n0BCgv8sns93AyZ/qBgLET7BGELm7ldcLYflg6AZQaEwdBZ8ah0PCBKifQwESDsuTvHNG4l8x4uBXhlQK4vch0uNpErXQCVHxowjQDPnSfmpLTVTmitOfFY2V+V38Vq4CPEGCJSx9ZGaFRRDi8+Y6nJRQCQcn3Rhr+wyHdCFPnYXHePHU4TtfDq77jfFYtUoopZlqwkrAjUSXsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kH5xPhy5IDG857raUhitIT132z3ovFwJgiUkF5wIvzQ=;
 b=xkzmKQsLAmrSpVOwkE3IdHtuCdgLd7xGbQKFET2t5GX/HJ4AocZu2c+h11qHAiwJgaDMgIl/WkyfQMcFTSgZSIMFRLMpK5zo4Htc745G0MLfPU9aL35Wxj6CvxnBr+3pG3N0F0jKX5mKS2siYDDsLO2lalL07aoPRQYL1WgfUR8a0nZeMuDZbimILx5jCSeiJtzsQKm9OTMxHwkTtBOpfUEbW0vnZcZTZfx4WQvPGkyaTNisA7I3nuG01cU8BMpAJN7nS+6IXDV6ZHP6LNPK47pLx5FEQJmXPqINschCjpt57iKECx+Dju8zQceav+6gtUiMZgS+5r8UzB4IykGDOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kH5xPhy5IDG857raUhitIT132z3ovFwJgiUkF5wIvzQ=;
 b=WjuXrR3ds2RLcW761uC4ZohuEKHbyJ7yslTnEq2Gf03/wfSb5ptr3NDIFS+kCnNgGkUB3Hj4CJw3HfqUINh1VLl/7Tnhd6sovA3BcBQFaH/N5lSk8++n6OIyMfS7fxi7E/u1qT4m1lq5hi5vLiEt/Zi4BheJ9ma3tedS2W8AwXjDcENMJWadLjR1owXhhWcivMqgW46BnF8mbPakFRk6Q2ChBIcHltwdxiMJWTmjlWb0V7vgeRmVOxiFmN/Rl7EL5v8E6IRW51OUpyLtYF2QVDPlAtoNEMYrL0TQTDjknYZ04uxVk5ST7FW7mfMXt9vKkMAkTwKLN7sbm5ToP3q+Iw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by DUZPR04MB9822.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 03:01:43 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 03:01:43 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: sashiko-bot@kernel.org
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	"Fabio Estevam" <festevam@gmail.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	robh@kernel.org,
	conor+dt@kernel.org,
	Frank.Li@kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
Date: Sat, 12 Dec 2026 10:58:01 +0800
Message-ID: <20261212025804.1479473-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <sashiko-outbox-263922@kernel.org>
References:
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0023.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::17) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|DUZPR04MB9822:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3a2d59de-5a68-48e3-a42a-7a6a4d75a7e9
request-id: 3b74e238-810a-4484-8e52-08df57fc3f3e
X-MS-Office365-Filtering-Correlation-Id: 3b74e238-810a-4484-8e52-08df57fc3f3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|1800799024|376014|18002099003|22082099003|261026121527099003|261026140227099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cZstGwIgiEQpbQ9B55ysjkVtFgcM8dzeefq1/5w4ulSBahE7PX7wgxvi2mBzYy1v3+8ihD/kzyn3414SLw+vf9SwkEXs1AKCwSMfOgIBveuJ4D+fCr9ZW9WoBzyrhzg6HgcARIB5ERaqvi+WADzIg5+Rpy3a/pNUKKdVHaXcWn5mDlG3Wr42exUfgSZsAxB/4MpejqJEliXEoZ3ChFZtAU2nPhYGSLAmRdWEgeyeIo8dZc8YkOLBkwIWvwO4te35awt+m0E2c39OMmt/N53WVc2UOqL/mGgLxxLL5INFSHmNdLKFnPg16SwaROf3oIirh3EuiwgNjeQv+F4GFcoxMEK4aVX1G1WR6YftTBdDYGgnRsWE6dmYvGJgN5rvos9ESnvCJuVleEyfUbKOTk4uaHZ1B1rKXzHsyxqRualkJFaKeenUoqLdyJ1qAtZVGIIV1EaGy3QOC9Ca6w074POjCeSUABt1DwmWtVsG/OBKwlwKf/uaGlHDGNmPzFFgj6X0MtiQEYsXp7uyt9eIP9sqCi/c372XFv26lNlubZgdCgVXBZBg6g/yX/P21v1EKhyJzEzvrXcwkQLYAMWLVOl7UfZQi6J7uuhfMMlMm2AFHXQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rmp0ajdXNk9ZSGMyRk94WE1nSXVSWW9XZWZIYVRjMFoyT3Q2V2hSY0NXdVE1?=
 =?utf-8?B?Z3hSS3VXUEJMZFAyWE8wWTVSVHI5L1NMc3A2UVp0aDMxWjhxOTJGbVZwUVlX?=
 =?utf-8?B?M3I5THIwaWg0RDdJaXBNdjdCaHgrREptNlZ2Uy9kWDE1ZnlVd0xSb3l3Uk55?=
 =?utf-8?B?b2xnK3VtZ1oveHBzYXZQOVlwc2huQUZHcUltMWVZellHOENySHlhWFBmVUFl?=
 =?utf-8?B?dk8xWXBJWmVFUVY4eUNsU0pyV3dRMEl0ZUNJYXg4MDBhOWxoLzhSQUE4ZEV0?=
 =?utf-8?B?SUZYd21jRFgzbXp6Y2pqV1k4b0YweElyMVN6Mm5QSDFBSElXRklUVmJNUUhQ?=
 =?utf-8?B?VHNoaWVYYVh1aVg3aldCVS9JZ0RZdkI1blVnVWZ5UTFGK3kzTjQ3NnNhVjJk?=
 =?utf-8?B?anUyRUlsdzE4bVRxYS9CV2NodHpkNjFyN2ZuQVFya1g2S3k0d2E1TmdJU2tU?=
 =?utf-8?B?ZVkrbHFGYk5hZzNCdXY2R1drbWNvb0JlemJDaDBEQ21ONmFuWVFlN2RLQ0dO?=
 =?utf-8?B?WlJJb1NFQTFUNWRmKy9QbXZyd1Vqb09XMExrUjF2S3R3U2pOZTJnZGdHRldZ?=
 =?utf-8?B?WUJQWE9Nc1BPSmozWXJ4Yk9lNHZraTNrNmF1QWVISGE1anQvMW9KaG1lZGIr?=
 =?utf-8?B?M1FPSWVLZlk5SUFYdjV6NHdVd1F3R0o4UGpTTnFPMm0zOUlyMkRrbUQrR1Vm?=
 =?utf-8?B?ZUFZc3hFWTlHSWZNL0UvbVZPTnlMSUN0RDF2RDduOFU4ME1oUWhTWUo5N2ti?=
 =?utf-8?B?MXJESjZqVjVJY3B5ajl4WmFCc01tUXVUZ2RIOFZTYXJuY2VzU1ZZQ0lOQ3o0?=
 =?utf-8?B?alRvMjJubVdQT3pBNk1QUGt0RGZ6WDdsZHZpVTJoN3A3eUlDbkxCNHNzeVZZ?=
 =?utf-8?B?YjBBUmZvRmVOZnFRSllSdDJYZ2tMK01lS05jVmdjVTVnNmVVdW9lUTR4dndY?=
 =?utf-8?B?ai9MdmkyalVadko3WWVCT0MvNm1URUphc20zcHZTSTVrbW93WlhHR05Bb0lH?=
 =?utf-8?B?dVd1SmRSK1ZTUU1sN0NCSkVSR2tJcm5kRkJDbjJnbXVmZjRLYU1Ea3V1eEpr?=
 =?utf-8?B?SUJmZHFvd1ZTNXJ2WFBiRWdHOWFNeHdSekYvWmdrcXc1NTBXSm9HTHpTVFAy?=
 =?utf-8?B?YVl5em0ycE1wQ3A3K2JUNjVDdHgyR3hLL0VwWTJvQjVPMTNPSjR1UGEreGV0?=
 =?utf-8?B?UnFmMDdlSnBqWTJKR09MbE4rNnB1ZGhHR1Z2RVArMURheVpjNjBBcDNLeTBH?=
 =?utf-8?B?cEYvakJjeXFYRUJPeHd2bXA1YkZjNzBya3JsQ2srZEY1UjNOK0hSTTlHa0No?=
 =?utf-8?B?U0NrdUI1MCsxTk1SZFVLRWJ6UXB4SzVtbThWSzVZZXBhUFdCM290QXZNcU5U?=
 =?utf-8?B?MXZnUGdDcDlFRk11Q1ZIYnBmZE9XbVJoalJNQW8ydmg3SHZXbGxXalhWWTZq?=
 =?utf-8?B?aXlXWjBSOExxRzNYbW5yOFhNQTk5alRNZjRaM3NRWUVMdkpYYS9HWGg2QlJo?=
 =?utf-8?B?LzBmeGcxenl1SCtmdGFOQldEWkNuaGZlU21lSWZlS2RwNGYvTnVKdDl1MFBH?=
 =?utf-8?B?Qmx2SWR5dmN1NDFlZlVucGR0ZTl0b2FvUUQydlhxNDBxL2szY01YbDlrM0hm?=
 =?utf-8?B?aTU2WU1hWTRuY0dkMS9YdE9semIyY0FVTGRCWDc3eVEwMkJUS1hwNGFxMnVp?=
 =?utf-8?B?Nzg5TUJvVXNRT1ZramNIVHBUWi9LSFMydWY5Rmx6djNLUWdHOUtsRDR0Qjhs?=
 =?utf-8?B?dm8vb2JkY0pRbmtvZ3gzSnFDRmRDUWhKQVlKQ09lRS9JeWlZWTBHR1hCcHZ0?=
 =?utf-8?B?ZVFtN2o0eUg4VVR5QTdVZGpqSWhLbDVyMENmY3F1T0ZXUkNVQmtBUk5oTVIx?=
 =?utf-8?B?Y0w2UUhuYnFlb0l1dDRDWXUwQy9BSzRMUFd6WTRYWlFacHFIK2EwRTZqaGx0?=
 =?utf-8?B?eTZwSytBcnMxVno5MnU2cHd3bUhMODgwS1A2bkRLaHJ4d1IyMSs4Vnhjd21X?=
 =?utf-8?B?VTkyRDNBMVFuRE5RT0dxZy9YVGtFUUlEQWFERmRvbmVtN0R2dEhHenBhNXRR?=
 =?utf-8?B?M0g0dVArcDhoYndtRVFrN2ZmaTV5cGxoTFdLY1FEU0F5VGpLSVdGQXpzUmxI?=
 =?utf-8?B?MmZ0SGVTV3VDWWZndnhkcG9GcHFUOWxsWmVCcFEzRW03bEx4S0dJTXAwM2hO?=
 =?utf-8?B?dE1wUlN1ak8zNmVRS2V5RndPcVp6VUVHSE5Mb0RpbFA0K0NNeGxqWjUyWldU?=
 =?utf-8?B?TFFUQ1Vnd3pXTW1RZXpWUG1TZVNvZitNMnJsQjhIZWVtdXBuTHpadkpjL3du?=
 =?utf-8?B?OUpKMDQ1SktKa1N4OVM2MVdWNFZNWFVUWjZYNnRRVktnZkljdEF6bmUxLy92?=
 =?utf-8?Q?2S7Uj1yULJ9YVPvt2So5wQJtmwMSesyHJPfim?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b74e238-810a-4484-8e52-08df57fc3f3e
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 03:01:42.5367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MHb6pffsshHuGAs3SyletDBVe7qrvC6CxMF9UKSYCORqbv32ZOZT0u0OIKyZ2im0CkZL1E+hltubunx2znBLZXXfHQZbipvILZJq+RI1VnAIslze5/bHzUXdTv8LiA6c
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9822

On Fri, 11 Dec 2026 16:10:40 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ARM: dts: imx6qdl: omitting phy-handle exposes fec_probe()
>   dev_id leak
> --
> 
> commit 244aea896ddc139ee8443b6236c8e6fb40361f47
> Author: Fabio Estevam <festevam@gmail.com>
> 
> ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
> 
> This commit moves the Boundary Devices i.MX6Q/DL FEC MDIO PHY descriptions
> into a shared imx6qdl-boundary-fec.dtsi with candidate addresses 4 through 7
> and removes phy-handle from the four board devicetrees so FEC attaches to
> whichever PHY responds on the bus.
> 
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> > index cebfd622df688..409fc889fbcdf 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> 
> [ ... ]
> 
> > @@ -181,34 +182,12 @@ &fec {
> >  	pinctrl-names = "default";
> >  	pinctrl-0 = <&pinctrl_enet>;
> >  	phy-mode = "rgmii";
> > -	phy-handle = <&ethphy>;
> >  	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
> 
> [Severity: Medium]
> Does removing phy-handle here (and in imx6qdl-nitrogen6_max.dtsi,
> imx6qdl-nitrogen6x.dtsi, and imx6qdl-sabrelite.dtsi) break PHY attachment if
> FEC is re-probed?
> 
> Previously, phy-handle caused fec_enet_mii_probe() to connect via
> of_phy_connect(), which ignores fep->dev_id.  Without phy-handle,
> fep->phy_node is NULL and fec_enet_mii_probe() uses fep->dev_id to pick a PHY
> on the MDIO bus:
> 
> drivers/net/ethernet/freescale/fec_main.c:fec_enet_mii_probe() {
>     ...
> 		/* check for attached phy */
> 		phy_dev = phy_find_first(fep->mii_bus);
> 		if (fep->dev_id && phy_dev)
> 			phy_dev = phy_find_next(fep->mii_bus, phy_dev);
> 
> 		if (!phy_dev) {
> 			netdev_info(ndev, "no PHY, assuming direct connection to switch\n");
> 			phy_dev = fixed_phy_register_100fd();
>     ...
> }
> 
> In fec_probe(), fep->dev_id comes from a static dev_id counter that
> fec_drv_remove() never decrements.  Because fec depends on ocotp via
> nvmem-cells in imx6qdl.dtsi, unbinding and rebinding imx_ocotp unbinds and
> re-probes fec through fw_devlink with fep->dev_id set to 1.
> 
> On re-probe, phy_find_next() skips the sole PHY on the bus and falls back to
> fixed_phy_register_100fd(), breaking real Ethernet PHY operation until reboot
> or reloading the fec driver.

This seems valid concern. Current fec driver use a static dev_id
which is not good design. This could be addressed in a separate patch,
I think.

Regards
Peng

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261211155536.916824-1-festevam@gmail.com?part=1

Sent using hkml (https://github.com/sjp38/hackermail)
