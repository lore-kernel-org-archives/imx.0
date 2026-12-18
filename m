Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558958;
	b=BkArpXj6Ljk47KLFDdnVZOsY7cFJ+0+YkqFrXb477OTYRWmypNMBBrlnwPlILgmLxrAI
	 cHkNLRR1TBWjJNF9+LipSgs+RSVS4eedvMgdFmGSE9OVswx7WIEIPdmwQX7yMfLQo1sU5
	 UaW7TLWNk1yJ1fdYTB8GW5ecHX3PII1NYk8/7a6gSH1By8MrTtOHcEE4ebaOk4Fzwovku
	 NzT7QluFvhOMe8hFbeuFaHev6uZgtKn+Rpadv1gtcFKYYtFSFeskFuQG8bRS1Xg94n8uP
	 oUnQA4NzVpvKGCmgnjumpK38UVQ9ddLpUDk3PiQS89MfQ6qR3/LQWRzNDaM8GqVnMrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558958;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fmJy4wb941I7fAmRnhqffkktyilj6mJQfp+EVXiCHHU=;
	b=w1qOP0kzF6nZ3ci8HDrTU7l3XsyHTDUqFDQhssGjpnmLdkBA5KrA/K0so9ZARiKKh2N5
	 etfnEOr3HY3MSeYn9e14IiVla+5ZO4jp7GKoxJ6aoPA17xAjCmfGb//vMgX2OAvhC59bP
	 /ZDAx0AAcIExfKX+xfz94H3nZ2vhUmW3ZR0lH7fCRmNDR0lTzCbqSNqFg3Fze7fPhMEgF
	 rPm2CWrbSPeBynJogkDKjsgOSd7ApuPEALQHzfGPfUUIFW5a1pHYysHQfhooNLnUdrpkr
	 Po3P8duO21EWRuwYbkjFJJAImQjvcCI44NEGwCah3Q9ryt5AGwPl5TwiXOWPiIh+XfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d4G4R4Q1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.45
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013045.outbound.protection.outlook.com [52.101.72.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACB7606A687
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACB7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d4G4R4Q1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F13cbNeLGFwglHsqp03Rlc6RqfGbXo/8WCVypelkwwzWpmF/lusA5/Rl9Qe9C5Uer0SgPJeNo1ju1HlZ+zrjkMD4oj1nNmPUxi0QUn29gshaf2DeAUjdi+KK81mswHWWoEX0IdQfZjYq0zcf5ftiVYhGwMajjndyv/4e6lwTmv3w6imGYC/3ZZDi3F1F92YKXbiN43WM4RUhmFW/y5ABBQwWaQwuLQrIHJObsEJL5vcTDM79KW39v56N1QdhrOetJTP+xPjtIDR6alDofQOZnLb8Wv0acnRz8zBz7AkBd+MkkShHkfQjPK8f6KTyX25OB7EgC+JZp3fMVRO9n9N3Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fmJy4wb941I7fAmRnhqffkktyilj6mJQfp+EVXiCHHU=;
 b=cSLBlzH5PS9ay8wd0wuvTdyv/aSnTkARjvg/XUv+PEe8ycUABNOPaPSkw4rI3VKEL1/3w5OJsumi2AfQKebjIgqiNSjqWX4l7EMlOWOhzOgS7/820zTKV/rO5FXNmpbGQPxt6WRf+TZ1UdLtff5PquVkM0k2J9dnnREKr0W73+AvM6drjtG04bz/NGEw6u4uG1wEYEFgb5ntMAEDDo/dGPMmCsV7v+KeT0UpLzaifuy/bM82gXkYSj+52F/LIpH0M9tVutoyNs/Bo0TvFlJBBIo+NKZiqEJpSVo892nyJtxgoCUBuqV/z5EMCIrb7L1fBNuzoJmH/EIDbi8F9Au/LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fmJy4wb941I7fAmRnhqffkktyilj6mJQfp+EVXiCHHU=;
 b=d4G4R4Q1V8YPcu2oiP+GFgOO0apeFQt6dDOQncPFGW8PUN21M/VMec9GnIEc4Fb7bxIPA0/VlhvMYfxLB9ZVMZLcr1PIMdS++b+v4fPQKlSCZcK3TygBZrOO8wl7kZF6RIHfZp4m9htJA9T6OPseCdBleeAsyNgHBg0P4wuXqXFO2Iqy33WbCaSrmniuSxJvzs7lXqshqw8YTigTEoiJOP+e9dUpiD1SZjJuA5qhoMY5Zk6bb1EnyJHmKg56wUAKv3ZMPfZ3RfrQ7DQHOfre8N09CNWjZ9MBVOeCK1ragH6qSf7VzAoYP+M/I/0Pb4IhEz72GoLkK90j8g5fRa6Nvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by WA4PR04MB080239.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:55:47 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:55:47 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:00:49 +0800
Subject: [PATCH v7 3/6] media: imx8-isi: Select MSB-aligned RAW input from
 pixel link on i.MX95
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-isi_imx952_v6-v7-3-f745c3c4864d@oss.nxp.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
In-Reply-To: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=2468;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=7zIsHnn0WDZLw9rZQO9lKrzvphfUvDzf6rtPnew3u/Y=;
 b=jw9CW9d88s4Fi6JWZulsIcz66/4woRzh8Na87usVeYOoexRwJipkGHGVK8CTRc+aR5KlznKVI
 ijJY9jDRmnLDeCNnld5N1NOiDxp+TlaKjXfFTGiH4jeqbdMokT3EZVr
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI2PR04CA0009.apcprd04.prod.outlook.com
 (2603:1096:4:197::8) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|WA4PR04MB080239:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73f421a3-e9dd-4ce5-8a2c-e2d9f2812fa5
request-id: 37994471-7c23-4b7b-f30c-08df5caa089e
X-MS-Office365-Filtering-Correlation-Id: 37994471-7c23-4b7b-f30c-08df5caa089e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|376014|19092799006|18002099003|22082099003|921020|10067099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	uw7G4USmYuQnsRg8hfTdchHIIKwZYQ8pti18sstiA4X51+id0L9bvefdaF1/6WmxpPHnkHdXS96v0R4ImJ8YFKJy7XhF5yjh/V3PkiJ+rw6DRzvwUY2FmTzhSTlwpJSapVTgb9L0BoMyPwy32c5vyN2KuHuM3YFnoLBdCrpjI1De8i3zcaBtddhIdVH0plSyY0sXgbrq7QSxurVNwgrPqOXVd504ydr4DGvPEk+U4Uj7HO9/87L7fuL90Fg4GfTSjynL/6vAJDN/ge2cAlMEduTX64pcJGLMvgvEaUW809n9HMhPzUQ7CGQQRm0xtbEtSQ1PkiTKeKxFohOUmcCWC8FQA1djMSL80gnUmmAisZrqXbNLoS24qBL8e+Y8LSxu/v0EyO5cuixi1j7zk/Vafo3ObocMC4epOaINn3XYZIGZVfIP/MVEp2v80ywMPqHCMH6/XQ2fEeZ1adWSAzsfvRfwl+FZs4rbOIxeDrQt7ld51vaS9A+lQrMi0Xv4ex+20niJGLxx0YN+JqTv2BwKzS6Ip8KIQfM1Xjx+bBW8w/OX1WZk37qOUiqezfH4H4jdUC5nCyoloMIlxNCqURNpKup/NXMhbXfRgYgvzZA6lVoMl1VizDfi/zThgHwssOeCi/TuxoruxSjySrKC272Y6/jd6SFXvcnhtAMKVCyO8oP4sOn7acRE54Cn6j4JImnsztTjvLBSH7nuJF4XkqhFsA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(376014)(19092799006)(18002099003)(22082099003)(921020)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dWhZcEluLzZxNXZZL3RXVlAvbmJMdTMwOFZOS0IxTjR3VnVQV3NFNGxMaTJz?=
 =?utf-8?B?S1pOaExWNjdDWHk1T2hzMGZONU1nKzd4bTdRMk5DaWVPZ1V4Kys5Wk16K0tI?=
 =?utf-8?B?aGFKNkFpS0JwdS9YZUFHdCt5c29FMkxBejlHdEowUGd3bzdNZEZrM0xsWFp1?=
 =?utf-8?B?QklXWHZ4TnVwdmdhdjZJQXhiTTk3MzMycm5LQXF6WmhOUWRRU0YzbjFZcFYv?=
 =?utf-8?B?MFVvSWpwdm1aTGp0VTY3RGVaaTdGeGhXV2NPcVNwcDhGTkJJQ3dEQ1hsc0dw?=
 =?utf-8?B?VFh0cnUyalgrOXNLUGk2aWwrRnh2UDZINU9SSW1TZ0wxMXp5aFpHSzExb21s?=
 =?utf-8?B?SmoweE1Vb3BpT3M4K3lwNVlGVm5JRjZhZnRYWm80K2VoaVpPUU9OeW5JemRt?=
 =?utf-8?B?OHNyL1A4bm5CNXpiNWxHZWFOVGVrWWtuQ0VmZEJQdmRvYUJxS3hMVXA3L2Mw?=
 =?utf-8?B?aFVFSm5sRmJoS2hOc0JjYTA2UHpyU3ZzcHNlRGpOR2VCR0xKNmJaeDFUSjZZ?=
 =?utf-8?B?V3NvWHhaT3owWUxOT1F6OUZkRHJwMlk3WnQzS0lDZ3AzUDdMZi9aU1h4NENV?=
 =?utf-8?B?L2Uxek1wWnBUclpZYTJLdmxSQnh6TURhS2hDbzgvM3FtdnRUYVdvc0xXSlJN?=
 =?utf-8?B?aWJOVGdBTE9RT1FKMlpuOGQxK1JDVkF3bVo0eTJhRi9uK0pxMnNkK1F4M3o5?=
 =?utf-8?B?eWNyN3dtc01xMkVhTktyQ1lEbE4wRmZPMTM1aWNzYnNqQjN4REcyYkt6Qm8r?=
 =?utf-8?B?TDdGRGx2bkRWbUg2SGo2V3FMdlIxWjB4Mlh1YnZ3T0NDODJhc3plZENqTFRu?=
 =?utf-8?B?OTIzeFpKUnBzOVJxbUdleElMS3lBMWErSEF6ZStDbU9RMVc3T0UxTmh4eVJS?=
 =?utf-8?B?UWoyc29GQ29jYnZjaTJXOGxWKzRXWE12RDhZTmRWd212aDlrNVR3N3VCdHFo?=
 =?utf-8?B?ekRVdW1CbVNWWEZZbTVQeElXcU93dEs0MUErNnlSSWdJbkp1Y3A3aGk2Tk45?=
 =?utf-8?B?czZjRjM3NTBEMVZObFhBZjY4YWxhb1FHK0xLRit2RTlNR2pzYTZtOU5zQTlp?=
 =?utf-8?B?ckU4Y1lhWUxCRWtxMittSWJnNVV0Y1NiaWxxQnU2b0ZXS2h4YlpaWjhuS2pM?=
 =?utf-8?B?OTZSSjI0SS80dXdjUDRxRmJnR21xa3VnSGdwWE91TmVlRTlvOHNGejlWQW9Y?=
 =?utf-8?B?OEM4N3ozY0cvOVBsMFcxcTZpVmt3a1ZGNTVzM3I4bk9uOTNnMU5DRWFvWjBy?=
 =?utf-8?B?emxRZmVwejN1QWUxRmpGNWxJSXBQbzdQUDM4dmxBM1ljL1BkdUFWZUhZUGly?=
 =?utf-8?B?NHFIbFppUHZvQlpMOGRiajVzUzZ1VnBUSEx6elZSa0pOT1RsVFNpNzRXSXo0?=
 =?utf-8?B?N0V4WHNSTWxYV3VlOEcxT29ueU1ZRytSU2VzbE4xMXVjUjJ4dDk2bitVSndV?=
 =?utf-8?B?dEg0WTkwN21YUklVWUxRalZmbERJMHR4VEM3amQ0K2RtcWdyZE5JdG9GTXpo?=
 =?utf-8?B?NnB2cllrYlhMYVJPS2VCd0MrUUV4c1AyZFYreDFFN1dONWdpOGcrRXNVUThv?=
 =?utf-8?B?RzNYQm5TSG1vemZnQVVGcUpsalA2cTgxQzE5NGxzVldZa1l5UkNUY3RvS05E?=
 =?utf-8?B?VUtLZnNLU2IrSm9XdTAwUzcxaVd5Ujhnektua1c5WkJDZWJNa0lEdmFOMFJI?=
 =?utf-8?B?REp0U1dmMDZVTVlSNU5INks3UklEMUo5WEtSTWV2UTJCZUFDOXFRK3FKbjgx?=
 =?utf-8?B?c1IzUGd0TEp0Zys3L09pbXcyaUl4aUFxSDhtT2hRd09BVnZHZFNTcjl4Wjg5?=
 =?utf-8?B?TkpSUEw5bjRkTXVBWDJVdVNYb1JTOVVnTWZkZkU5WGRzZUVES01hM01qWW5E?=
 =?utf-8?B?Q2diVFp3Nit6dFkxajNsVVRDSnJkdmJYSzFSUUNVd2VDWmgzdVY3b2NqNEhD?=
 =?utf-8?B?NnVsb05WcXY3aC9VQ2I2MTRoUTN6MjFCTnBJV1kvWDF4UXMvaHduOHpGRFk1?=
 =?utf-8?B?RDVCV241ajNZaGFieE9TTjZCQ0FlZUxIUEhIS0tuWUpVT2k1dkpuVnBnUkVn?=
 =?utf-8?B?OUhxNmViVEN1V1dGMDBheDRiMzFsMFRYNTNYK2s5Zk04OUp1WEFUSEdJVC9J?=
 =?utf-8?B?SWZzeSs4KzlJb1d3d0FScm9LMzRuaFlFYzNsMmZ1cHpISmwzckRvb3M2UWw1?=
 =?utf-8?B?aWlzSGdxUUxsdndXUGJ2VTNGZHAycVR3VTRlNXVQWkJxUVhTN3VjbWlUUlh4?=
 =?utf-8?B?TklvQS9LcCs4TjR6WFdCSmdsbzREa0VnTjBaSk5PM2JEUlkvQU9ibnc5Tzl5?=
 =?utf-8?B?blkyVThMRHdGaVhEZ3orNUpkV1U5aXArbFVDZHR6WnBFRVlMZkpGMGV5SGFy?=
 =?utf-8?Q?kgRB98bjx1bB2IGPuutQh8oqzfcNWzmRtKCXv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37994471-7c23-4b7b-f30c-08df5caa089e
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:55:47.1978
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lf54+8gitKobFiITP/347toBHQiveyA0GDxkXgkPKgVHgkrFcEuBQBJQNjEE4pejJ0Xdz0LxbYQC/2lPitAVFNH9qsSBC/yL5zE5EulOcZIWKw9kHdIdXmoXMLvZnGfS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB080239

The ISI receives RAW data from the Pixel Link, whose alignment is
determined by the SoC integration. Before i.MX93, the Pixel Link
provides LSB-aligned RAW data to the ISI. Starting with i.MX93, both
LSB and MSB alignment are supported and can be selected via
CHNL_CTRL_RAW_IN_MSB_ALIGN, with the default keeping LSB alignment
for backward compatibility. From i.MX95 onwards, the CSI formatter
replaces the gasket and only provides MSB-aligned RAW data.

Set CHNL_CTRL_RAW_IN_MSB_ALIGN on i.MX95 so the ISI selects RAW
samples from the high bits of the Pixel Link bus.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v6:
- Move this patch after the i.MX95 RAW format exclusion patch (Laurent).
- Drop the isi_raw_in_msb() helper and inline the platform check (Laurent).
- Shorten the code comment (Laurent).

Changes in v4:
- New patch
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c   | 8 ++++++++
 drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index 8a4f980124cf..ddaf9b452663 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -357,6 +357,14 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
 			val |= CHNL_CTRL_VC_ID_1(vc >> 2);
 	}
 
+	/*
+	 * Starting on i.MX95, the ISI gasket is replaced by a Pixel Formatter
+	 * that unconditionally aligns data to the MSB. Configure the ISI to
+	 * select MSB-aligned data.
+	 */
+	if (pipe->isi->pdata->model == MXC_ISI_IMX95)
+		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;
+
 	mxc_isi_write(pipe, CHNL_CTRL, val);
 
 	mutex_unlock(&pipe->lock);
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index 08a70147cd47..17a7cc108f95 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -20,6 +20,7 @@
 #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
 #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
 #define CHNL_CTRL_SW_RST					BIT(24)
+#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
 /*
  * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
  * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only

-- 
2.34.1

