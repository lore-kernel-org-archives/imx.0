Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821806;
	b=YPd+h98tt6QGBQ2GtQ9USSLwyOZJCwZfgCk7fmEH8bUtyfX2Ughtl9arS1E9DQZ7eWrX
	 pb6eerTn87ZpvLRNuGK23xRLgj7yVKbJo6Au49gLZPmdcWIW+IVs9vybgscMiUJ6ubKsJ
	 ypHawGVo+7RAzk04D+LSjijZm+6Umexzj+I9Z2JIJWgh53jm+BgyhPaRVj1jNZVLVcsCs
	 xqPufwnWK9lqSRZxNpmZAeXtqFwJCCr+WpBeq4dhZDhLT0PeB4dPeCnkmzbYm3+OyDiHp
	 n62PmA09Uz4nkTe/GgqUnXOd3l2tNEIqBqiDDBwcwnL0n+MBxhNFTP9K2yfuN2lUY/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821806;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=3o/v4RvHS+83gKrE6OF0x2eV2IdXL1Bbp5tl3L6K4a4=;
	b=wEeN631/X6U/qWucXb8wpyjZREW+xw5lN9NQ3/oJ/Shvobqu+2/SSHPAP607nnTTQrL2
	 693nwi5YzJwZDUWSUKpbAEg+fYeft9U6LQFv5lDbAl2l3CfTSF2x+oowWQ7fWjESJ411C
	 2aZod4uGxWXetLrLjCihEseM9uMR874sDSrzUTPNlodinYOaR9K4DY3X9kHRJrDk7zEt9
	 J0sj/K+MaS9eFbBVL4c/pAOSOMY1aO157XoUIDs9gVYFbTwCb3bR8Ha1humpjHUj9jU17
	 YQk9zs9hvGwcY68D7ifde8/AYNyE1Q4JwjiOpouRK6/M0uJ8wa715orTMrclebMkLtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GfgC0n+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013023.outbound.protection.outlook.com [52.101.83.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8926D606A332
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 02:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8926D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GfgC0n+R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VRs0clQBA6tcQqElxIXa6sQhVS4yhRI6T4azA3YXIXfic4GXZmoDyigHu1LDSiAHtiX+wFEW+3TGNxCJv9BmEvenjv5qbVr5/6WTnwIdWgHNPDlXeAVEI3TWACzFplcmOtk4DD2ll/XEdwoY9Q3xAE7xLvl2MBkDP3iyNttfLxEZUyQ4qHidYCh0HD+T/jRjJp2EMBBexkEU6U6mhIWt0VJXSVqPdms89d0BQRbJhb+GDe4FFgdEdm4hAlaYLATaN0nz2knPhzfDZLmfpKqlhqx+fMf3reOygYSS6+ei7Byjzg9r1tGeaGNO6MoiZVI63aLGnnoZvuwL3eiLr0fnfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3o/v4RvHS+83gKrE6OF0x2eV2IdXL1Bbp5tl3L6K4a4=;
 b=f7p/G0IztGf3ZZpsUtyTFs7TWO+c4LS2vYH08fFr2ScIpRvpm1R2CK2CO1qov0t5H9TRYct7R/QAEkt0IKNqkLPMAkJjrMFIjqsFtf+7sDWQpuXnyyGK2qi8BYhJTvSe+r4LZAkkYo1BDyDk4zKXJUZtW1muVJU218/McwEXLkVLlyqkpnQ1N93Esy8Vvao8xY3LX6WmwdDLxaA9TdI0NqUK1s5+sVtkMrucRzFmzq1g5xI5hWnQpSj78iygZqBMQEnz+GxkwvbyRuwUeq19CE/F1FhG8NEHyWGDhOZdCcFOSNKFGAMFu/ZmKLmvacSw0W3Gug8ZASBUg6PBCquxIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3o/v4RvHS+83gKrE6OF0x2eV2IdXL1Bbp5tl3L6K4a4=;
 b=GfgC0n+RbcZG1iaw86qf9TZImVVRMnemU3C0DihLV9Tem9drAMBZ5G0CK3+nXZhgiVdlp6NBzcZPQMWh/v/lyJMF0aFCuY7QP3E01OuVio/FBCjluMBj8Zrr6G63Ujdki1j35IP6aVHbzFn8Zr+SmglNIwhy9HWLDzLWVJaKlWb3JqGtJWSVByZrr3+czMSHmrcUyVmm3cOIv3ri9r/UbSq37S0xhrOJGybxhbcq2jjMvIfQi3cIS/eqyodPlkG0KrvJxvNJDowuYRTSGB7nFRWFpcQA34hjHKJVJTX/4YZNRLxQbD9ETeHq9VHUilrX4seUhHsBfaxdrFOVN53L3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by PA3PR04MB11202.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 02:56:41 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 02:56:41 +0000
Date: Mon, 21 Dec 2026 11:56:31 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, linux-imx@nxp.com, 
	imx@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] media: amphion: Power cores before checking state
Message-ID: <ayiVBSjryYmYtbnH@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-2-280413ab07de@oss.nxp.com>
 <ayUva2pDgYPeCrRN@SMW015318>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayUva2pDgYPeCrRN@SMW015318>
X-ClientProxiedBy: SGAP274CA0020.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::32)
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|PA3PR04MB11202:EE_
X-MS-PublicTrafficType: Email
client-request-id: f0616ed6-8922-41a0-85f6-73e2b975e3df
request-id: 24664665-cf9f-4bd7-0f9b-08df5f0e09e0
X-MS-Office365-Filtering-Correlation-Id: 24664665-cf9f-4bd7-0f9b-08df5f0e09e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|19092799006|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|261026140227099003|11063799006|4143699003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	6z6IF5MRcJ60bScq+9LnEXai4zmBu9ge9Z95tf0cLt9Zw6IQ1V0mjxp5BHdudZL9Vy32gi51qZzt/r5uIHU96qTZHzKG10Wi+DsG5PaWBtwmNXrigtc/UyNqT3U3JUnYkEVuKGP5+p5dQSZzLwTi3PejN69ebQb39YRjJJFRXXJEsnFGCRou/p7y/5cWqXqAUCrM+gmDadMjb3G+V2o4EAa2OO+vkTn8Ql4aQX0Tu5JZAeoGAhQ2gHYoTcm3A/gN+DybdnMSEnQcNx4387xeWbV3suUoeMyzHFp/AUXiklhSKMDIGjEUVjtxTSwk9yPdi0Ke1/JRlaATA9zEJu0xFzKAecjGWaStKekWj3vABOm713C1DLVv9U2OF75T29fsP8wiXxX0fA1gBlztx5/NqaMlr7esOvjd9neGBRPgwJUcsbKsOFm2hsThkvc2XlL/ZAvfQIIJYbKtTZH9xSC/jKPnI+hz+4HVMDRns1QXRHBLxTzSyHqBpsGOEJ47P/gYF/4wwv5WYqJxNZ6BQLJ9UCDnawzl91masjkn56B7rGMwwpCKLy7Wx5B09zNcQE0qGMf8T9Z4w01atjNRCdsRYeFVbBA80xaDlbxRffe+XN2l5F5j/C75aip4+fIvI7NnFi2tUOSdfqy65Su7FxNXNTKoMkXk+ksj3LfDCgxxAr0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(19092799006)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026140227099003)(11063799006)(4143699003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bC9tSmoyczZyRUVDNER5cUxpdXE1WHplWGJWWmJJWmIvTmZTakVxeUErNWJU?=
 =?utf-8?B?NjJQNUVGZHlleCtlQ1ppdGZCOU1mcU9Xbi95L3RhZktyLzVoTXo1RWI1RkZ6?=
 =?utf-8?B?ZFo4ajFBREVzZnBXMEg3YzNTVTJHVDRZWVlmUWJ0L0VkNSs5TERKY1BpMzg0?=
 =?utf-8?B?VjB6TDd1anFWeG5rWm12RmdSNHQ3TWVmQW9zRzlrZlg0RzF0RlA0NmI0L25M?=
 =?utf-8?B?RnBkYVlETTJ0VnFlc1VSU0ZiVkgrU0wva2NiYlNGazh3QUIxVnM0NjAxaGtR?=
 =?utf-8?B?em5NclQrdHF0MXBkSGI0amJCMlAzMktoVEc3Mk9jMTZMUGpDM096c0Z6b3Bl?=
 =?utf-8?B?ZE5TMHNVcnVUV3U1VnJ0QnUxYjhweUtJZDdaSlZ5Ym5qZ3pVbmFxR2VacjdL?=
 =?utf-8?B?c2dpSUtmSXBFVDRlQ0RMRGxIMXZkNVFFV1lHSDRwbDcvak1yWkkybEtLck4z?=
 =?utf-8?B?eFNwclBDQlZRSDBxWktnRXhhZ0F6Umk3RlNLd2hXekwvcnpFY0VNQTQ5Mkp6?=
 =?utf-8?B?TXV3UTVXV0FoWXNINHJkVVhLRW9DZ1BIWTRSeDFxcXk5SWYvTXlEeENFODRG?=
 =?utf-8?B?NnNoR1BNcXYzaEQvV2ZMUUV3RjRQbm1xQ2VuSm9tUS9NN1ZIclM1Z0ZldDln?=
 =?utf-8?B?WEIzWE9Tb3ViOXdrNXV5S0RBNXF4UTB4ZFdUbVc3YmNkS2VLWWZUM2tEbXpp?=
 =?utf-8?B?dGNFcHZaZFI0VVlBOHg5a251emNBWlBZVzg4Z0tLSHE5RG1PblNoYWVnZXBB?=
 =?utf-8?B?aXFRMWdxVy9HTjdiSXBhcHlGellaN050aFZUSEk4VFZWM2ZvSzhhSy9UWjY1?=
 =?utf-8?B?YWllWjM1M3NDKzJuV2dzVHhiT3kyMjVWbjByMG9BK3lBUGdEcUFmWnVtYkQr?=
 =?utf-8?B?NUxnS3p5Z2thSVVGU3Q3SURiV25Ic1dMMlhsZE5XUncyaXZmOVB3bEc1UVp5?=
 =?utf-8?B?QU1zRGhXUmY5TXdGWmt5bDR1eHhHcTg4OC9uZi9XMVQzczUySVZDL05aYmcv?=
 =?utf-8?B?bnNDRCszTzBHaWRJMmEzYW01YW0vZWh6cXFlTVAxVVptRHBZMHp5V2JIRC83?=
 =?utf-8?B?TERtYW5FRGN5aGhGZ3MwdGJjbk9KU0RVRHBMYlZ2TkxUbTEvbm9mdWszU0VD?=
 =?utf-8?B?eG9Ub3RUNnNQYkYwTFFSRkhqamYxcUVpK3JURVV0QnQ2eXJ3aFoxSU8zbE5k?=
 =?utf-8?B?KzBUUGFrMHhVZ3ZzbHVoQkRPUDVxSFB6RlBGaW85cmpIVVAxcHhBMXZkOVRQ?=
 =?utf-8?B?WllLaDBGOEwvSHZhU0R0WFJlUGZxR2o4UVI3MTE4RXNUVXhGSWZkN2xSeC9l?=
 =?utf-8?B?R2JMSWpvaVdvNXQyU1Via2lObjA0T0RLNGl2RFdEYW4vQ2tNR1RnR1owdDMr?=
 =?utf-8?B?aFZhcWtzQXJObmFSMnNuMmh2S2FYSDZWS2dkb3FFYlF2T1NtRERoTko3Sm16?=
 =?utf-8?B?TVJVSmFNZEZkUFlsKzZsRS9zK1lDQ1c5RVdXOGZoNWdBNTVBeFk5TDdnSlho?=
 =?utf-8?B?N3lIZnNjTEhEblpZRkJFaWpHWVlBZ0I1ZlREL252TlRYTEYwSlR2bGUvd0Vj?=
 =?utf-8?B?bHd1cDlVMnJxalliY0RJVDJIQUFNQTRzQXhicENDL1RSZVIydzhYVXl5Qndw?=
 =?utf-8?B?TGptTVpMSzJLUmxCdXhaMGlyTy9JQzFlTFRxbzZsOFNwcXJTT2EzaXc3QTRY?=
 =?utf-8?B?dnNkY3dteWs2RE9BejNuMlVxeG1sVDhpWEU3NkcyUWFZQVJDQm1KTzdndUxZ?=
 =?utf-8?B?alVVM2tGSDBadC9WMERDSXAvTjExYnBIOG82N21WcGZ2dTRwTnlDZU4vOHZS?=
 =?utf-8?B?Q0EwbDdzOXNPNXlOaWpsbnRRYmpNWnBWQ2lSOStmelF5UlNNS01NR3ZoWWsy?=
 =?utf-8?B?ZXYvSE1xcUJ6VWVHdTBmL2pyZVlBSkRYWWZGbW9JenRBU0tBazJhRUpRZVZk?=
 =?utf-8?B?MXF3Y0lqRElGSFhNNkZpanNXRzlwWGl2VSt0NjVwWVJlNDFGSUgreE1LdGll?=
 =?utf-8?B?SlVUZzRGWHVLWTR0NVVTeHF3bkpsMUlFakFsd3dqeDRldEZXR0xDdHU4Skt0?=
 =?utf-8?B?cEY1NTVrRFVJc0phcUdtR3hVZmlzaCszS3QzVjQ0WHhJanlJZG5xc0N6cmFT?=
 =?utf-8?B?TGxnbVV3UGplNWlYVENyNkJCbVdQOU9IcmdxNVJxN2RuQVRMNmRzU3pIYXdD?=
 =?utf-8?B?bXVoWDZYbUFSTS9GUVFsVmh0NVVSTUZhdy85d1A3U2ZQcVpiZWZ5bXg0b1NM?=
 =?utf-8?B?UUw0UUQ2YVUvL2h4S1RaZ01JSVNnZGlFNE1MU1ZqYU1HRUxqQ2liUGUyY2ov?=
 =?utf-8?B?Z25uOXNWTVJzRHlpSlpyL2J3L1lYdlFEaUZ3c1VDeVQ4aThOZEZWOXlZdmR1?=
 =?utf-8?Q?4sdxBGLox49bhhZFSTY3bUhnUpvGmyNQuiLhv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24664665-cf9f-4bd7-0f9b-08df5f0e09e0
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:56:41.2005
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M51UsCRTMIidqZCbTkbFYKiNH928rGnHCtCO7Epq2cHa11V/ILorfs0arAFLnb/ZobcB8wSiRuSjyt9VGwR0Jr+C66c//ETmbx3eiPp22tfFKwnRl/yPR1F7xoQkM+sk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11202

Hi Frank,

On Fri, Dec 18, 2026 at 07:04:43AM -0600, Frank Li wrote:
> On Fri, Dec 18, 2026 at 04:27:07PM +0900, Ming Qian wrote:
> > Core selection reads CPUWAIT before taking a runtime PM reference.
> > The register remains accessible in the default low-power mode on
> > i.MX8Q. With full runtime power-off enabled for testing on an
> > i.MX8QM MEK, this read caused a kernel panic.
> >
> > Resume each candidate before reading CPUWAIT and skip cores that
> > fail to resume. Keep the selected core powered through firmware
> > boot or restore.
> >
> > Fixes: 0202a665bf17 ("media: amphion: fix a bug that vpu core may not resume after suspend")
> > Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> > ---
> >  drivers/media/platform/amphion/vpu_core.c | 34 +++++++++++++++++--------------
> >  1 file changed, 19 insertions(+), 15 deletions(-)
> >
> > diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> > index 3d71442807f9..8bd546174705 100644
> > --- a/drivers/media/platform/amphion/vpu_core.c
> > +++ b/drivers/media/platform/amphion/vpu_core.c
> > @@ -202,23 +202,33 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
> >  	struct vpu_core *c;
> >
> >  	list_for_each_entry(c, &vpu->cores, list) {
> > +		enum vpu_core_state state;
> > +		int count;
> > +
> >  		dev_dbg(c->dev, "instance_mask = 0x%lx, state = %d\n", c->instance_mask, c->state);
> >  		if (c->type != type)
> >  			continue;
> >  		mutex_lock(&c->lock);
> > +		if (pm_runtime_resume_and_get(c->dev)) {
> > +			mutex_unlock(&c->lock);
> > +			continue;
> > +		}
> >  		vpu_core_update_state(c);
> > +		state = c->state;
> > +		count = c->request_count;
> >  		mutex_unlock(&c->lock);
> > -		if (c->state == VPU_CORE_DEINIT) {
> > -			core = c;
> > -			break;
> > -		}
> > -		if (c->state != VPU_CORE_ACTIVE)
> > +
> > +		if (state != VPU_CORE_DEINIT &&
> > +		    (state != VPU_CORE_ACTIVE || count >= request_count)) {
> > +			pm_runtime_put_sync(c->dev);
> >  			continue;
> > -		if (c->request_count < request_count) {
> > -			request_count = c->request_count;
> > -			core = c;
> >  		}
> > -		if (!request_count)
> > +
> > +		if (core)
> > +			pm_runtime_put_sync(core->dev);
> > +		core = c;
> > +		request_count = count;
> > +		if (state == VPU_CORE_DEINIT || !request_count)
> >  			break;
> 
> It is not easy to understand the logic is the same as old one.
> 
> Frank
> 

The patch keeps the original selection rules:
- Stop at the first DEINIT core or ACTIVE core with no requests.
- If neither is found, pick the ACTIVE core with the fewest requests.

The change is when we take the runtime PM reference. We now take it
before checking each core’s state, skip the core if resume fails, and
hold the selected core’s reference through firmware boot or restore.

I'll make the DEINIT and ACTIVE cases explicit again in v2 so the
selection order is easier to follow.

Regards,
Ming

> >  	}
> >
> > @@ -372,12 +382,6 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
> >  		goto exit;
> >
> >  	mutex_lock(&core->lock);
> > -	ret = pm_runtime_resume_and_get(core->dev);
> > -	if (ret < 0) {
> > -		mutex_unlock(&core->lock);
> > -		core = NULL;
> > -		goto exit;
> > -	}
> >
> >  	if (core->state == VPU_CORE_DEINIT) {
> >  		if (vpu_iface_get_power_state(core))
> >
> > --
> > 2.54.0
> >
> >
