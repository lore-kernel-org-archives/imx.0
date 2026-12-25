Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186854;
	b=oId/xx9cIXbiDvCVpxxZxYE76QOKKtGc/lkoOYXyiiD5CL/Oy/mUf5nt0h0BsMqqfwE7
	 USwYtKnvavxvnSgwzOXzvArW34GUKnVUc4E+WbKf6Ud+3EHYZ/f0qVYpWjzWWn5uGfVG3
	 D/NyPxUu8P0QIfItQH9xovOkmY/Yg0QBSwj+DH2dM/KKMc+xL6CQcb0EKgUbsf4A8a/2A
	 55Y6e8obHrbDM5rVtgICkHwQaelAAYKdjCSIPRZkLX/VSXJ6cEVqS8p0eH3HGYyGJjPoA
	 EQLgXsld0vO608CNzLspfGpn0hyZGIbSjLyWo4j4HQmmxtDXfd76O764QwgeGqQenaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186854;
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
	bh=JSC/t8Rhv337af2am7aDRy+Y0mEC2P69Rvz2KcphUPY=;
	b=VWFgQyxp7/xox5ZBSbG78QgFhgHCCx8aF9Nhpag+9oKx2eZ6cCHUXmQMI04dRdByRwCn
	 52gBZTX7oGOqbOk6XodmkeJt5nAD3dOcT8ZHCNt8gXEvKMKKAVj6syavJaJTcXJPTf3QU
	 MYMki68PRvi0QI6REgd1YH+aETgMSWxNEl9tFTltwrWCKVyahA3ORlIFk2nk/uht6+Bve
	 1Y3pqVYU02Pk6vkVHNc593cDJ9KmvT6y8mhq7DiyrAk2oq2pRQBXmx3FeatxUpIm1MY7P
	 vcG3dWFJ+2dxNWSX1e41uA+PPLjj1xekD4r70abfzLK50z1hOmYDNvQfHttUk1HiS5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="T/4UjreX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.15
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013015.outbound.protection.outlook.com [40.107.159.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAB0606A320
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 08:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAB0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=T/4UjreX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TlsH+VzWp/CpQ7rcdTC/5lyCGaXEdCVm559yiJRIE+FtbdSIz0y+vz45HzAkOdaeJpLY64stem+Zr9Q3lxdUr2etIEZX04BK52L83JpzXncMwBRXgTg464cwmkgK9EX2XN5aJ0p4vUjkOG7JaUiNcxmZl4yO77MlQWhI/4mO3y8ASw+qEkCxBsCd3cMq7CzWugXapkhbOKNreFsymgEO/8C7ATKruCCBzoklKoW8275vayZhhX4ChXN/x0Ph7L1QNynVDCvSiU0D+Srujv1dFRruoaewNq0TKAU8ov+LUyMHZiDi61Pg3YjMUqV5yOtbcASaqNc6Im5DqaHARGQQ3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JSC/t8Rhv337af2am7aDRy+Y0mEC2P69Rvz2KcphUPY=;
 b=OQbgVmyVjPYch4/MrOSc9AC3QDjhfOGRQCpSvOYXYN8vj3fAxaudgeJHBCk3qdFKW/MZBN/I8uPKO5IGmfx1klD/OZkhm2O3dpQs5WV6fmjTuKm5sskbqyjz8se/TIEjbawE7Q+7SaOfDltNzmTfTKNfks3lcqzCbhmfU93tenB5kfvuNfM5+zdpS7QiBa4qxOH3p7CG4+j5scPaItj3qofBMkW/bD1I4gK8+GGF+oSEQ82mxVxko7Ak3tIipZq4l5+xohqMbCvrFtqUSSBWQXiJFRoaDGji5b+1pEicpPzyGCV1D5S+7O84/exwplChTgjl4TzJhcOEHF2PvH1FOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JSC/t8Rhv337af2am7aDRy+Y0mEC2P69Rvz2KcphUPY=;
 b=T/4UjreXAAN2RAqU57ig8F9dgTAD332ISvxpXgmTTRDsaULcKuzUMwdIcHnf+z7Adw13Hf7at1+sm9n9LDyO5NsJ3BUIUVDTV8nSbiuc+kF/NqekuYDNs+4OVjaWy/oxlRRpkCtEx5S87cGSfOpOG6n6qxBskZAuyA1p76OyGGbCM6RHSMT1B0J5gJdYM1LHxA3TkNzWchrXyTLrZcP3SYJzdlvNj5P1jQQeChjkZfReUWp2JXuJC2YesBPKdQJxW2OtTGRyrcQ9mYGFNI2Ah4SDlca/VNIDZIW+CzhejKkHdIy3CEtsy6EyPlAqMhS0a9co0QIkSsZ/LvaykQiMAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by DU4PR04MB11792.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:50 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:50 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:20:00 +0900
Subject: [PATCH 5/8] ASoC: fsl-asoc-card: Defer machine probe for jack GPIO
 providers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-5-2fb051092f4e@nxp.com>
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
X-ClientProxiedBy: SE2P216CA0166.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2cb::6) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|DU4PR04MB11792:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89f924dd-ae4a-4fe5-b582-09050b74e727
request-id: 4c99edce-4fea-4699-4eac-08df625ffc01
X-MS-Office365-Filtering-Correlation-Id: 4c99edce-4fea-4699-4eac-08df625ffc01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|7416014|19092799006|18002099003|921020|22082099003|261102123227099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	GQNgWJsDmgWKX+K3LZ74Q/STjRzo8G9+vdh+9fuGbwBR98XE6V4hpUvO08+u8AyEESdwnmSA0pNIAeY9/Dbk+v8O/9KG6Ivo4KH0QsGlalEdoIeasfQuBeilBG2sWanWceZ7wK6NUN9AhxS7rqlWsSP2Ey15N7EnFJyEXeQb6fbcdGXtAvlmR2XulBObP8u7SizzltyC+v9a0F+IQlEhEeW4lpu9rA6jzlS0PdUnkjC95g3ZeoGmWSjETAv2VePUUGgqGAmOHaiP8RHo9R79gQyI2TxureZe1R/6ONrctd3NGS5ar28/bJ4k07GSywd7KoLWuD6bzRchcS5dE+AMcI05NzRtWzKxgM+xEQ28sPVDO7AQhFlVBJR67H5l5ElrZiwKxn+Z8mAU3Rnmidub163L+F9VOEogwl1u6w0LBvqb4o7eudf+E/S/hvOv8EpWYACOFBCWAV8Qfbur/C2qAzz5QY4WfgWmI0SOcFWJBKQtDBWIf3YBT28Ot6yTYeZ6shByj/V+oHhC7ZLhCYz0vBxddQ+k10vPFp7bzBXanvnVBdGlGkgl2Um1QECVUA3gnVEcabx60DhAml4df4YhlfI2YkxB1dm88fK1O6yuBn/hq6GxPqYRbOlmGOvrNtuojbMcXl8PWR8HOseSTla3yHD/k93YR13GqS6+rqqi0I8aI8Rhny5XJ9+virz3LtfPqCRrnCa10pf+DgDjxG1yAg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(18002099003)(921020)(22082099003)(261102123227099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V08wNzMrZ0xYQlJ4T2hLWW9ieWNMYWk0N2ZkQmM1V0poU0RNK3BwdjVjMUpT?=
 =?utf-8?B?YTdRd1JoL1dUOTd3WVpMYjcrRHJ0dndUYXYyRjdqNzlxSjUyc09lcnNTcFlD?=
 =?utf-8?B?VC9oYkNySU9paXl1VUFhRmg1eWlWVkFhL1pHNm0zdy9sRzJCSkQwUjc3Tlh4?=
 =?utf-8?B?VEc0M3BWc0NqQXg5OUQyekE5SzJycXdTMFgxNm14Snh5U25KZjFIUXhsYmpM?=
 =?utf-8?B?K2Rabys0V0F3bEVSSjZGNWxiWVBPRWkyY2V6Um5QTGZ4Q2NxTDJTaXl6b1NG?=
 =?utf-8?B?RmdhUWVjeHg2NnBGTWIrTXFYSXpmTE5NQjVNcWtESjZWRHREc3JXM0ZNeVhS?=
 =?utf-8?B?U3BuMSt1bFlDOFJJdEc4VFBaOG1rV1FxcFpXWDgwM1B5M2VpWGpHdXNKVGpI?=
 =?utf-8?B?TUpVKzZPYTRsS0dKbHMxak1SV2Z0WGpmbnRzdVl1TERQRENBV20zcExMYWs5?=
 =?utf-8?B?QUQ3bEhBcUViUkRTV0s3dFRvRHAwTzhxeDVoMkhESjl0MmNCeFpSU3h1U1VR?=
 =?utf-8?B?SDBXVHNFWmU2ck9HSi81Zi8zaUNTeGpCUUVxekhEREYyVVRaTmdxam1YbGEy?=
 =?utf-8?B?UXlRaFhjTVZieElmUDI5VXdsZzUxQlROSDBYWHJIWWdjdmVwdjV5MlNwUTZ5?=
 =?utf-8?B?R0MyQytJaVBXdXp1NHJ3bUlRbzV5SHczOCt0RnZNVUYzZVpDTWJrcWkxSTlD?=
 =?utf-8?B?L3NkT0pXTkVwY1plVncvaXZvN2VVUmY0Zyt5WDNqdlUreXhvR2daeklFMGdj?=
 =?utf-8?B?aHJvNTUvdWxQWTE3UG5wZDlQNnVCbzFXaFpyZVJpNExqbkZGMzN4QlVEVFcw?=
 =?utf-8?B?ZzVTSmJLaE5lVHhLaDczdTZuNkt6NGtwZlEwSGNJK25BWW9OQnRtWHdxakl0?=
 =?utf-8?B?WWdCU01oTTNwS1N2TkpMaG9wZ00xdWNmbDRMZDJYamkvckFlbkhoc1lBY2pl?=
 =?utf-8?B?T3VmOGlhREdvUkwzSWd0bHdFLzZlV1ozbUJwblpyZHRqQU5Mek5vQ3o4dURm?=
 =?utf-8?B?WmtJZE0zOXcrVzkxaEVOaGprRk1JWVpoc3Q2dUw5M0ovRXNlRXV6eVJpNVB0?=
 =?utf-8?B?d1BFQ3FMbW5LdHkreTN2cHEwY1lTYXplcGtXYVhLTGVTOThDRlZvYlR1NFZ0?=
 =?utf-8?B?cXNzQko2SktFbGNoNlpNNWtYeTdMWWxBRjEzcWZ6S2N3U0lreDlRNnZKSUNW?=
 =?utf-8?B?ZnRvRFNSaUpFN2xSbUlnK2Z4VlNRVGFRUmhzdXFSeldLTzYxVkRCdGViYk9h?=
 =?utf-8?B?TXI0ekJtY1dRemRkU29UVTBMWVpEUzd1T2M5bXNBdEt4T3Y3YTBHUzNDWHFl?=
 =?utf-8?B?THdDOTNPOXpZUThEaks3SEtHeUhFaUNOME12ekQwcUN1MlpiTjA0aGFJNjJv?=
 =?utf-8?B?Sy82T2ljdmxFV2UrWDFHNW5nZFdxL0xkNXErQVFuMFVVY1Frd050YmhOa25W?=
 =?utf-8?B?L3duLzE3U2U4MEhOTXlud0Q4S1JDNUdkSWdXWnFLSXBuU0pjSm1WbzdaMU95?=
 =?utf-8?B?YVo5VTA3Yjc1cDNwck9tNm9JSlZmSGE5Sm9SZmtpOW9VVVhEWDNWNVcrTkdp?=
 =?utf-8?B?cUFNUDV3SU5PMmczOWt4bkRJS0Q3cWtzMit0SjVnODhHdmNCc2J2K28wMTJB?=
 =?utf-8?B?ME9Mc1BZSVNZckRPRElXaitZakpEYkU5MkY2bU9oaHppUEN5TmIyYmZzSmJz?=
 =?utf-8?B?YjZXVlBkSEpZODErQmlxclNHM2w0YlNjbjByZlJoMnFRM2FERGlKZWVETldq?=
 =?utf-8?B?YzJqcVhqZDZvMnlRN3NEY2JVUUdxc0l3L3JoLzFaYzlMR0RLa0ZsV2k3L0Nx?=
 =?utf-8?B?TE9vSTBEdUtxS3h4MXFRejNWeHJrc25aWjJzcnhYSGdhb2tQRzdLVnZpZXhv?=
 =?utf-8?B?aWxEbWlqNVJSYnBhVnNQdVpmcy8xeHFIN0RnbVRKNTNOV2RsQ3JrZWxzU1B5?=
 =?utf-8?B?RVdtYzk4S3d2RGNEWGFuM1h2VURPZ2J2d25CWVRQUHJFbDB2ZjU5RWh1L2s5?=
 =?utf-8?B?RmpFL3d6QWhXdzFRQ3cydnBXSmpKRmlMVTdZK2FQVURHSTdrV3NXU0pmUndo?=
 =?utf-8?B?U1BzWUJwcXJ0RU5uanRPV2dNSGltYUo0dlFZRUxyR2FsTXZjK2dnUS83OXdu?=
 =?utf-8?B?OWRCUjVQWnNzWjQ4YjJYM2NLUzYwTjY0NUVSNVhjMjhZV1JTejgzREMwZ0dZ?=
 =?utf-8?B?UDE3OXh6eFowaUVSaWxBQ3EzcjlqdTZqcm9zMEVvZURQdFlPU0R6MUV0ZFg4?=
 =?utf-8?B?QkRNcW9LWW1tRGVzQmlqU2JPbnJMUjFNQmEyU2Q1WERBNTZsUjdyS1NMWVZR?=
 =?utf-8?B?MGVqZWJPRzV2U1FIQzExM3crR2JDM09sYmVHTkpqOHRRU0l1MnUwVUx0S3Z5?=
 =?utf-8?Q?T63kGBPFT86+E0F+VxFGAhsrhn9PWfDJ4idS2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c99edce-4fea-4699-4eac-08df625ffc01
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:50.0689
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Iy9xDtb5f/laA9W3ZKf3IZ7Xxzd0FjZKIT4hvpfsw6DcVDKHa8MO/3ZdO4luhLyDSoc6dYIPe7R6QBJFG6iWYTEVz8FM6WKtmxNUfmEM8WPEC+S4AFEGlSRcNLi2WSpp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11792

From: Chancel Liu <chancel.liu@nxp.com>

Looking up a jack GPIO in late_probe can defer card binding without
leaving the machine device on the driver core's deferred-probe list.
Binding the GPIO provider later does not trigger an ASoC card retry.

Acquire the optional descriptors before registering the card so the
driver core can retry machine probe when the GPIO provider binds.

Keep jack creation in late_probe and stop detection before DAPM
teardown. Use per-card jack notifiers and unregister them after
stopping detection.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/fsl-asoc-card.c | 106 ++++++++++++++++++++----------------------
 1 file changed, 50 insertions(+), 56 deletions(-)

diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index e0153dbc0b17..3f2228658798 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -157,6 +157,8 @@ struct fsl_asoc_card_pdata {
  * @dai_link: DAI link structure including normal one and DPCM link
  * @hp_jack: Headphone Jack structure
  * @mic_jack: Microphone Jack structure
+ * @hp_jack_nb: Headphone jack notifier
+ * @mic_jack_nb: Microphone jack notifier
  * @pdev: platform device pointer
  * @pdata: pointer to the per-compatible card platform data
  * @codec_priv: CODEC private data
@@ -178,6 +180,8 @@ struct fsl_asoc_card_priv {
 	struct snd_soc_dai_link dai_link[3];
 	struct simple_util_jack hp_jack;
 	struct simple_util_jack mic_jack;
+	struct notifier_block hp_jack_nb;
+	struct notifier_block mic_jack_nb;
 	struct platform_device *pdev;
 	const struct fsl_asoc_card_pdata *pdata;
 	struct codec_priv codec_priv[2];
@@ -869,10 +873,6 @@ static int hp_jack_event(struct notifier_block *nb, unsigned long event,
 		return snd_soc_dapm_enable_pin(dapm, "Ext Spk");
 }
 
-static struct notifier_block hp_jack_nb = {
-	.notifier_call = hp_jack_event,
-};
-
 static int mic_jack_event(struct notifier_block *nb, unsigned long event,
 			  void *data)
 {
@@ -886,10 +886,6 @@ static int mic_jack_event(struct notifier_block *nb, unsigned long event,
 		return snd_soc_dapm_enable_pin(dapm, "DMIC");
 }
 
-static struct notifier_block mic_jack_nb = {
-	.notifier_call = mic_jack_event,
-};
-
 /*
  * fsl_asoc_card_init_cpu - configure CPU DAI-specific settings.
  *
@@ -983,21 +979,26 @@ static int fsl_asoc_card_init_codecs(struct snd_soc_card *card,
 	return 0;
 }
 
-static void fsl_asoc_card_free_jack(struct snd_soc_card *card)
+static int fsl_asoc_card_remove_pre(struct snd_soc_card *card)
 {
 	struct fsl_asoc_card_priv *priv = snd_soc_card_get_drvdata(card);
 
-	if (priv->hp_jack.gpio.desc) {
-		snd_soc_jack_notifier_unregister(&priv->hp_jack.jack, &hp_jack_nb);
-		snd_soc_jack_free_gpios(&priv->hp_jack.jack, 1, &priv->hp_jack.gpio);
-		priv->hp_jack.gpio.desc = NULL;
+	simple_util_remove_jack(&priv->hp_jack);
+	simple_util_remove_jack(&priv->mic_jack);
+
+	if (priv->hp_jack_nb.notifier_call) {
+		snd_soc_jack_notifier_unregister(&priv->hp_jack.jack,
+						 &priv->hp_jack_nb);
+		priv->hp_jack_nb.notifier_call = NULL;
 	}
 
-	if (priv->mic_jack.gpio.desc) {
-		snd_soc_jack_notifier_unregister(&priv->mic_jack.jack, &mic_jack_nb);
-		snd_soc_jack_free_gpios(&priv->mic_jack.jack, 1, &priv->mic_jack.gpio);
-		priv->mic_jack.gpio.desc = NULL;
+	if (priv->mic_jack_nb.notifier_call) {
+		snd_soc_jack_notifier_unregister(&priv->mic_jack.jack,
+						 &priv->mic_jack_nb);
+		priv->mic_jack_nb.notifier_call = NULL;
 	}
+
+	return 0;
 }
 
 /*
@@ -1008,32 +1009,26 @@ static void fsl_asoc_card_free_jack(struct snd_soc_card *card)
 static int fsl_asoc_card_init_jack(struct snd_soc_card *card)
 {
 	struct fsl_asoc_card_priv *priv = snd_soc_card_get_drvdata(card);
-	struct device_node *np = priv->pdev->dev.of_node;
 	int ret;
 
-	/*
-	 * Properties "hp-det-gpios" and "mic-det-gpios" are optional.
-	 * simple_util_init_jack() checks for the GPIO property and
-	 * does nothing if it is absent.
-	 */
-	if (of_property_present(np, "hp-det-gpios") ||
-	    of_property_present(np, "hp-det-gpio") /* deprecated */) {
-		ret = simple_util_init_jack(card, &priv->hp_jack,
-					    1, NULL, "Headphone Jack");
-		if (ret)
-			return ret;
+	ret = simple_util_attach_jack_gpio(card, &priv->hp_jack, true, "Headphone Jack");
+	if (ret)
+		return ret;
 
-		snd_soc_jack_notifier_register(&priv->hp_jack.jack, &hp_jack_nb);
+	if (priv->hp_jack.gpio.jack) {
+		priv->hp_jack_nb.notifier_call = hp_jack_event;
+		snd_soc_jack_notifier_register(&priv->hp_jack.jack,
+					       &priv->hp_jack_nb);
 	}
 
-	if (of_property_present(np, "mic-det-gpios") ||
-	    of_property_present(np, "mic-det-gpio") /* deprecated */) {
-		ret = simple_util_init_jack(card, &priv->mic_jack,
-					    0, NULL, "Mic Jack");
-		if (ret)
-			return ret;
+	ret = simple_util_attach_jack_gpio(card, &priv->mic_jack, false, "Mic Jack");
+	if (ret)
+		return ret;
 
-		snd_soc_jack_notifier_register(&priv->mic_jack.jack, &mic_jack_nb);
+	if (priv->mic_jack.gpio.jack) {
+		priv->mic_jack_nb.notifier_call = mic_jack_event;
+		snd_soc_jack_notifier_register(&priv->mic_jack.jack,
+					       &priv->mic_jack_nb);
 	}
 
 	return 0;
@@ -1051,11 +1046,11 @@ static int fsl_asoc_card_late_probe(struct snd_soc_card *card)
 
 	ret = fsl_asoc_card_init_jack(card);
 	if (ret)
-		goto jack_fail;
+		return ret;
 
 	ret = fsl_asoc_card_init_cpu(card, rtd);
 	if (ret)
-		goto jack_fail;
+		return ret;
 
 	if (fsl_asoc_card_is_ac97(priv)) {
 #if IS_ENABLED(CONFIG_SND_AC97_CODEC)
@@ -1074,22 +1069,7 @@ static int fsl_asoc_card_late_probe(struct snd_soc_card *card)
 		return 0;
 	}
 
-	ret = fsl_asoc_card_init_codecs(card, rtd);
-	if (ret)
-		goto jack_fail;
-
-	return 0;
-
-jack_fail:
-	fsl_asoc_card_free_jack(card);
-	return ret;
-}
-
-static int fsl_asoc_card_card_remove(struct snd_soc_card *card)
-{
-	fsl_asoc_card_free_jack(card);
-
-	return 0;
+	return fsl_asoc_card_init_codecs(card, rtd);
 }
 
 static int fsl_asoc_card_probe(struct platform_device *pdev)
@@ -1286,7 +1266,7 @@ static int fsl_asoc_card_probe(struct platform_device *pdev)
 	}
 	priv->card.dai_link = priv->dai_link;
 	priv->card.late_probe = fsl_asoc_card_late_probe;
-	priv->card.remove = fsl_asoc_card_card_remove;
+	priv->card.remove_pre = fsl_asoc_card_remove_pre;
 	priv->card.dapm_widgets = fsl_asoc_card_dapm_widgets;
 	priv->card.num_dapm_widgets = ARRAY_SIZE(fsl_asoc_card_dapm_widgets);
 
@@ -1383,6 +1363,20 @@ static int fsl_asoc_card_probe(struct platform_device *pdev)
 		}
 	}
 
+	if (of_property_present(np, "hp-det-gpios") ||
+	    of_property_present(np, "hp-det-gpio") /* deprecated */) {
+		ret = simple_util_get_jack_gpio(&pdev->dev, &priv->hp_jack, true, NULL);
+		if (ret)
+			goto asrc_fail;
+	}
+
+	if (of_property_present(np, "mic-det-gpios") ||
+	    of_property_present(np, "mic-det-gpio") /* deprecated */) {
+		ret = simple_util_get_jack_gpio(&pdev->dev, &priv->mic_jack, false, NULL);
+		if (ret)
+			goto asrc_fail;
+	}
+
 	/* Finish card registering */
 	platform_set_drvdata(pdev, priv);
 	snd_soc_card_set_drvdata(&priv->card, priv);

-- 
2.50.1

