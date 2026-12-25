Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186868;
	b=SFLp6mHNz4Qd6FSoTWN9A3MyaEm6aFotPg1pgyfg17hQxUsx6wMM4AjiWst3f5b4sL5h
	 wQK+dDDYlIJ28a3Trycm2Mxwfs08KA1MP4ggR1RQxLIVINXI4Mcsaej0xY89fEWO6+oey
	 OcBwT5iwrBZg62REoHVuJSWekgQX/w025kUZjA4wIA2IrI/aM5NYsd5nMbk3klDDQ1mTE
	 J2p7+ouHDMELz69lwOIOv8ZsWF6V3CGjQ4VRGLwto+inTK7DwQgI1VxCPPVcqsaR2QefC
	 3D3DQJF3bH1HIV3yDO9c55TYtkCkkQ2wEcXk+Lb7BdsYM7NZ2aBNrCx4BnL5dLVNJEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186868;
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
	bh=AXwnK0WOyrLlwnR38oJiP5xTc5k8DTvUqrYXFNDIfv8=;
	b=wOuoN7W8lLCHtP+kdxDSMynrgXENpYFH5TZGUEkGCgyM+m3oGiHE8oCpVidPvZH60fce
	 6So+Udmf2i/6f20o8GoBn7tjT/K0r3Lze/6nBnFcL4m76lg7jmdeu22G0PgPeyRm8n0PP
	 e/sb9TfjQKkycL8OTIwbivlygCOLFklsSdJ/IqsbeyASGDgVsHjGiMw8UwE77g08qURno
	 bvvbogdB5FArZWyv6kbZEN5Z+buEOTTtZwmqFWEsHdrCcRZDo4Ymx68/rsqVBc667TA5w
	 9dcYwgwPDswD+IuFbxSY9/BI4jN8VBHGIIi9kqRpicVcc+DuHTmpqarNaABILT0bMEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RhBCD4gN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010041.outbound.protection.outlook.com [52.101.69.41])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EB1606A31F
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 08:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RhBCD4gN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rffYg4rWJnjOerifLgOcMxHu88srGxSJ/Ok0hgn6a3vyXM35QiXDcKUy6mhJH7vQ/dqe1p5wFyuDWhBNszZt1I0RDtAKvbdNURaNR+Lz7J9xjwFoOgHmPEDGH3Wyd654vTQMbn89kVwmCuMamQEZSA5FMAace20ufRJdPqAggCujRYEUmkT5RdoDvAjmlHooqOrlzrf5xe3gReeiwiAJR0tf8SpOR8p3PtYLJCE+EWCDw2Bbp0309B9VUy5bTUKkEJfwu7VFatT9onSyw0UH+RI82eixlfF6YPjyLV2ZDfu6XOcxxdx72dUl/2lDrF/PkHKHs0tiGptT/8FjL+yVCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AXwnK0WOyrLlwnR38oJiP5xTc5k8DTvUqrYXFNDIfv8=;
 b=zVLj/WJzYXnVgDxPP8EQ8+k5gBmREdFMlBDaft+1j7q9spServ0p4ZXiB80vHlf4HwUTamhTAe5xF7Q0xxzJo08yt4avQUPjn1K8JCF1TopuWTJv4K6VN3mYii3e+8iLeF9VOBOB3pQGXU4MS7VHF3Yyof5CjiKGGpf3CfyeSg7vBcJTQt0O5gRJzsC7BOXAXQwzTk9Kt4RXhGaIBwU9ulXhMDLKGVrtLqYjECoQK5liX9ZaH/K1KqdEnBf9228zkNKZWanLZsoR2HizU/n6gM+qm0JuVwa1rLotKM9XRgVvs+riOZFiEnDH+qs9L1tUu6CNdjYay/D9xQFdr4GxBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AXwnK0WOyrLlwnR38oJiP5xTc5k8DTvUqrYXFNDIfv8=;
 b=RhBCD4gNBU2uHYbW+8Igsgff2KGFqjrlOvg3TdajSp44GbGdO05HDTjTxFp9Xl+zBys+9gPtdZ/FeTwXYqwXN9fJg46ekqlEbmjz3Xl3FXn3F+OuKeHo+nCKvvXVNuBW04JrMXVpPMC9dmVUgipIsf5aPP2DdvCiqdLOniqSIYbizMyATHG8Ft80xA9d8vQeL+TLvlj1S40wNRcGt/Hwxc1V2JS4iaIF/cIWIW/vzV3qgeKtJI3bvFve3dWO/eaEPPjt/oDtCNpkwBodKNmYZ63o47H83lPiVKImrqGqi/A4uVAd/dNGfKLFHQN/jfTRuQ3WCHFCX7YQpG9SAgHmyw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by DU2PR04MB8710.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:21:05 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:21:05 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:20:02 +0900
Subject: [PATCH 7/8] ASoC: imx-rpmsg: Acquire the headphone GPIO before
 card registration
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-7-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
In-Reply-To: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SL2P216CA0088.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2::21) To GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|DU2PR04MB8710:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3b9be6bb-ceed-4752-a027-2024b53ff5fa
request-id: c78c8c9c-a348-4f47-0d3c-08df626004e9
X-MS-Office365-Filtering-Correlation-Id: c78c8c9c-a348-4f47-0d3c-08df626004e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|921020|18002099003|22082099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vCa5EDGEN76LQEknT2qEkebD7pIUDK6he8fse4I7t7V86PlnaNs/hP53gzqrRMxhxQTdGsMzcPsmBDxIv6BVAbs0XrM1j8ZQ4UrlX6iFksN0lO3a89yBb9t1uDKJebP321yAPTgOhyZuCgM8wiFVKcVG9eNdcmRSHyNf4v6Q+d6QxM4L1GYAwgiTQnFW1QTfc4OfBgi40Z52anEd1KwvZxGs1qNRBjejsN8/MS8K4rn5X8d+pc+dEx8lHOxgULN5pBxXaek5z7a36XG+UrX6VC2IStkcFVK3hNmM44rwEhrF/IBurjWg9CsadvOlUco10BMZ6P1hzuML20nsjzsSOGQlKZTztp/6PaQPLLBymqV5L5rKhd4Zhi+3zThDZ1jEqTbv9GjtYJiZ68zkKnt+0QWDxVJoRB23tkG3ko2S/C/a4DT1Zkc/JlkB5hGHvMt0apFdCqs0V1VSFYLs47LF0KNW4jCInrv4nm6TrUsyBN+AE5u0Egkwd/767CpVi0o+uWRv1Jy1o3arp1Z11P2H0TKLBYtfeuLD4ohfUtCiieUWtPbnfEYf5D+y1ABnF+Vr74+zKNyxbNUkrtNOf0j7doLMjlEQSocG+ZBeQ7RlBaWyUSyVSG+izUn4gA3+Ioa8B0WOwgWxGM1/AuStMBsBNq9+P/lWqj8lL8UMShco2B8BkuLh/E2cmheDsMHCfyqTC2A8t3N9gwBB/DXTGSYdaw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TWQ2MmIrL3BLK1FqSzh1Ky9RZFJqdGQyRlNNVllhRGZ0Q0J0K3VUUEtDOERW?=
 =?utf-8?B?d2dKbGZFb1VpVXU4cTdYVUZMME5YaDJsR2gvZVd2VkZSWGl2bnY5cVMrbGUz?=
 =?utf-8?B?bW1wbEQ1YjF6YTZsMGV2b3J3ckxYOFpkQkRGTDJLZ2dPNjRnQ0FSelNVZVV0?=
 =?utf-8?B?cU9MSzhQcEwyVldmZHNxUkJvOG41aTNlL2NSbjUxM1RZQ2lGczNkTFVnanBG?=
 =?utf-8?B?U1ZQd3hJeEFpazRSaVMwakMvSHFCSzZsenVvUVRiL2dyRkswc3lxemhiaHZp?=
 =?utf-8?B?YlJra2hUQVNVYVZBbGJIWUFZZEFuR0pGNEo5cC9PbE96RkFZamliUXUycnJS?=
 =?utf-8?B?eEg2c0JqT0pnRU5VVThqbStjMmJnWjF5VmRFU2lUSFcvWUl0RHlMOUFNUGc5?=
 =?utf-8?B?V3dtdU5JSXVEUDQ2SUt6WFY3UllXR0gyaFBrMlBkRm0wN2MxbDNZZ3hXTHZC?=
 =?utf-8?B?UkZQdys3cUVCdVZWYU5nbWhnRVhMVTdodjRNQktySGQxOSt0aWQzRU1GekYr?=
 =?utf-8?B?dW5KWTMvWlRSK0NZUjBaZFk5M084Vi9Ma08xUXlhaXB6OXNTblRSM2FDQXFn?=
 =?utf-8?B?aTRReFJ2aldJV2pVYTZ3NXRGNlRmM1dxSG05VVYvZ1JxUFRjSyt1S3FIajF3?=
 =?utf-8?B?ckJQd3phZTZVTyswY2dicy9uQUcrbE9XaG9FQzZNNFNnc095L0l5ZzdPVEJq?=
 =?utf-8?B?N3BiTjY0eTQ5TCtNdjYxdHZZbEdDZ09GVTBSSFE3VnUrL3ZKVk4vL2hjWjkv?=
 =?utf-8?B?djBDRW5sRnluRTNlcTZlNEVndEdZanNzeWgvRWk5T05zc1lMZXYvN1NSeHVS?=
 =?utf-8?B?cHJEaitWRE1CMTM4RDBCbzc0T285d2cyVWpVSWxZcUFpZUFGMXgyQVcwRVhq?=
 =?utf-8?B?dnlNWkJxV0IvNEI4YkFLUWZhbTlibjFyMTNmMmlSZDB4a2t3MTU2YmdqdUJW?=
 =?utf-8?B?UEw3bG4raWRDNXoxYnBKUjAxTkZ5dVkrUVg1bjUwRnhiWFdzRUwzVUFUUUQy?=
 =?utf-8?B?OVR0YkZLa296V2NwT083MlVFMkJKTFRzK1ZOYU4yRTVJNkoyUnNwQ0ZnZU9y?=
 =?utf-8?B?Qi9JK1gwQTlJazIzS2s4M0lSQmVteUJlMTY2dzFYbkxFQzhUdTZuQmh5ZlQv?=
 =?utf-8?B?SkVQWVorVHo5UXhCL002a08rVVdNSVpNYTBqNUxoY0l1U3VYQlhmUDFKQ2FB?=
 =?utf-8?B?SFlpU3NXYlJGSGNlMUVENTY2WVhKdWxpeWM0Snh2S21hNXl3L2xoTHBtVXVk?=
 =?utf-8?B?QTFhcU5QREJrZGREaGhCVjJRb01vNTYycWRockNTN3VleG1sYk9KVStNdWNv?=
 =?utf-8?B?VjNuU01iM29WVmQrUllnRjRQenBreDdJTXMzRDFRSml3R3hvVlBFV040TGlF?=
 =?utf-8?B?aG1ZWElPWFNSVU13cmJWb1ArY0tXSW5zeE9zVDZWU29TK0hTaGpqRVU4Vzd5?=
 =?utf-8?B?MzNFT1ArMXBmMDl6b1hweVQ1ODNiLzlCSzIwYmJOaFp2UUd0SE5hU1piTnVq?=
 =?utf-8?B?TFhheDkxcG1ZTitaTEoyNW1TU1VnV3ppZTY3d2dZR3hNZDNqR0szR0lNMkth?=
 =?utf-8?B?UGI4SzhEdUFrcEVlMDQxdDVjNXlrTHJLRkowU0NKY0g1SXJiU1FKN3JsNkNP?=
 =?utf-8?B?RHc4K1hncDFpUk5ZMktISEJuZ1BoOW9xUHJRbFVnK3lSMEg0c1NFbHRYTnZ3?=
 =?utf-8?B?QzdKNFFxQUVIR3YzNE55MTV5WjFFcythZzU3MzBsMXhDQy9hVkljK0JId2hN?=
 =?utf-8?B?K2NWckNFOEtyVGVqcFltRXY4ZEFxYUxFUGltWFo0Q1gyRy9CZmM4MkZ3MjNP?=
 =?utf-8?B?RXBpZ3RGY0pKaWRIRDF2bE50OGlsRHI4aUpIWTVCaTAvTWpHdXgwN2RGWEQ1?=
 =?utf-8?B?VHFRTmpnY3ZvNzVxYVJYaFkxMFZZK0JUZjM3eGp1bk1HRzV4Z2Y5K1FJN1o4?=
 =?utf-8?B?eEFQWWx6QUduUWV4cEFiQ1ZtT3prQTFyczB6WmxwVmN2RXE1T3BaY2p6SklD?=
 =?utf-8?B?SHByUGZGb2Z3cVBhVlNKQ296VjRybTNQNnRjOUluZDI1by9vd0tyUUJhVWhU?=
 =?utf-8?B?QzY5Z1FiY2sreDFPcy9MTll3MjBlc1FyZkYxeHJYdVhvVEc1TXFyRERUc0hs?=
 =?utf-8?B?K0FEdDdLNHpVaHR5czFzZU9zKzIwaUc3MkhXOEZRcDNvcmF1S3NsWkVrSDRN?=
 =?utf-8?B?YnVMRDEvL2RYbXZEOUMweSt5MUNiVzdKVkNMSjVhdSt6VzNMOWVIR2pGTjFh?=
 =?utf-8?B?MG9Hd2tSWmZSaU1aZWx4RDhiSmRQamw5eVdHc01zV1J1U29XMEtRMWNhWTlK?=
 =?utf-8?B?WU4rQzF4RitNbjl2ellrRHo2RlhQdExWQWk5RUs0TEdXelN3bFlpN3p5NWRI?=
 =?utf-8?Q?/J11ia6oTKIrnkpbBqCdld5B4NpnjdHXbR3EP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c78c8c9c-a348-4f47-0d3c-08df626004e9
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:21:05.0178
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zCU9FBalB+vmDnxj6jlY7kor3IUI1ZB/JsmaDS8rY/+5og4ivucj6bn20DOjYmlFOt5Ll2WxI/nkxYi+LvD47clIjiKftc3df15clRmxiisVPKr3WjIuVpct6EYG0Q+Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8710

From: Chancel Liu <chancel.liu@nxp.com>

The RPMsg machine device temporarily uses the CPU DAI's DT node to
parse card properties. If ASoC defers card binding, that node is no
longer available from the machine device when late_probe runs.

Acquire the descriptor while the node is available, attach detection
in late_probe, and detach it before DAPM teardown. This also lets GPIO
provider deferral reach the driver core.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/imx-rpmsg.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
index 9a0746a65dd9..eda2041b475d 100644
--- a/sound/soc/fsl/imx-rpmsg.c
+++ b/sound/soc/fsl/imx-rpmsg.c
@@ -79,6 +79,15 @@ static const struct snd_soc_ops imx_rpmsg_ops = {
 	.hw_params = imx_rpmsg_hw_params,
 };
 
+static int imx_rpmsg_remove_pre(struct snd_soc_card *card)
+{
+	struct imx_rpmsg *data = snd_soc_card_get_drvdata(card);
+
+	simple_util_remove_jack(&data->hp_jack);
+
+	return 0;
+}
+
 static int imx_rpmsg_late_probe(struct snd_soc_card *card)
 {
 	struct imx_rpmsg *data = snd_soc_card_get_drvdata(card);
@@ -88,14 +97,10 @@ static int imx_rpmsg_late_probe(struct snd_soc_card *card)
 	struct device *dev = card->dev;
 	int ret;
 
-	if (of_property_present(card->dev->of_node, "hp-det-gpios")) {
-		ret = simple_util_init_jack(card, &data->hp_jack,
-					    1, NULL, "Headphone Jack");
-		if (ret) {
-			dev_err(dev, "failed to init hp jack\n");
-			return ret;
-		}
-	}
+	ret = simple_util_attach_jack_gpio(card, &data->hp_jack,
+					   true, "Headphone Jack");
+	if (ret)
+		return ret;
 
 	if (data->lpa) {
 		struct device_node *codec_np;
@@ -246,6 +251,7 @@ static int imx_rpmsg_probe(struct platform_device *pdev)
 	data->card.dapm_widgets = imx_rpmsg_dapm_widgets;
 	data->card.num_dapm_widgets = ARRAY_SIZE(imx_rpmsg_dapm_widgets);
 	data->card.late_probe = imx_rpmsg_late_probe;
+	data->card.remove_pre = imx_rpmsg_remove_pre;
 	data->card.driver_name = "imx-audio-rpmsg";
 	/*
 	 * Inoder to use common api to get card name and audio routing.
@@ -279,6 +285,12 @@ static int imx_rpmsg_probe(struct platform_device *pdev)
 		}
 	}
 
+	if (of_property_present(np, "hp-det-gpios")) {
+		ret = simple_util_get_jack_gpio(&pdev->dev, &data->hp_jack, true, NULL);
+		if (ret)
+			goto fail;
+	}
+
 	platform_set_drvdata(pdev, &data->card);
 	snd_soc_card_set_drvdata(&data->card, data);
 	ret = devm_snd_soc_register_card(&pdev->dev, &data->card);

-- 
2.50.1

