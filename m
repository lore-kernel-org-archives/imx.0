Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143303;
	b=s1PzxnYUVeESVpbWeuj+zMbJydfyRcretQmF0ND04cSo1L0btrSDD1q49O1Wt3vTjunu
	 X1BCH6wb2hl5z8SGrGd1MikfPGEu0RDsUnW9LKeWkDGzhqRpSP2ajG+0/CQHWYAalsTmD
	 a+klGHZPEtftj1eEKQCcGkx3fhI7oZm3JBNYKSIzsayHamXQDv0B1mFxlUEB6wRQxBJBS
	 lz07Wr1OytluOgRSD3AHoI3cPFRpXFr0Q6fnCrEKjffo/SpfvH99PsMC73ULlWNgCNb21
	 4M47W9Zy0NUiL3R6gb9B58Xxb6QD5sW1pg1d+IlEFsPUMmZ9QaqTiOiEvyI2v19LtgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143303;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=r+y5pXIWPjuIuzuJ8lW9Vl/CgLotIL5dea7IaVli8cQ=;
	b=nzpmX9xzqGo4+dBZqmln/F8pt2OOHvwCwFPnkegaenp1b4GlsGvjM/HbgXlUZe+aWLEl
	 vMkbb2C+QvrhPLkdmO32WErumfw9qGJLVGWcYkei2aG3ClToCDa5KOKM9JaU6fk1dyBQS
	 TnBnvwfpF6Af/UCPLIkyGMcniPTodjyccf4q2RUCiYOhY3vxFf3C3GMrBGU2o+5YlURob
	 PP9Mz0DXbplpCPyrSdBGihwOk3QszsNMFthubs5jJ6mEop0cm+YuWeoeoyPZGJ3O3GJ/I
	 /iOsi1tPSqZj7XeK0NJkYnIm/j/5xyldTrrQ/bYB/dCNFvzmKTy/ARlMA++TEIYF2Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GgYecY02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013063.outbound.protection.outlook.com [52.101.72.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782F3606A320;
	Tue,  1 Dec 2026 16:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GgYecY02
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X9/z7eRcl7A2EdMtmy8jHnjMliTPAxbSyYF/LY9owsyuLpOwvzYLvEFFKTi/N+Gojs5ArohsfejmCuG3m+bPKAVQ0bXPaayk+eC5xuvuZ79hNO0p6faN4mSe0NvnAGsxTPQKAErNIaWxENoINssqxZXLIoCE1mcOPHLzH+HmxhcRL8uBPHok6uwwyJUlt+zsDPKE2v6Znl24CHuZxTaHs9EgGS/SfDgGSBr390lIO42lf1GUQyjTURtKJ5/9FwHB+XYfX7W1AAhBLaHFeKaZORpeE2Mtb8bAcU+QMsoM13gp7LjZptM5D3HVY1fW94D38ZA18BVp0hY7YHeZltaqjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r+y5pXIWPjuIuzuJ8lW9Vl/CgLotIL5dea7IaVli8cQ=;
 b=AbPxqYtYWjPoCgtAnGbdQ+MWLDgEgnZAxEOvlDnr8x3spq4T1HWFF+gA5xIMWIOhu/5Ebg0XwfAQR0I3qOqSDyUudmYXndv2ViFpMCEFcIWLMdAKY3BGUOXxT0iRgP2nTRVPURtFiQ733M6y0qUTM08NbIObih4sRTfdPVWJ6do0R1eTw0WqF1qTM9FxShfFtvHx8VMcG0zg6D2GEh5fy+aP91Scjpd9ECtod2JWjyDZtv/kaaZ5lnqxmyFu9ZdZNUZ6qAm59g3P2feZBR9YPDPHXTcrjO3vvPoLsjgEd8hK5j/VTbebFgFzdy7ax5KKjuqKqKVbG1BuOIF9YwWlmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r+y5pXIWPjuIuzuJ8lW9Vl/CgLotIL5dea7IaVli8cQ=;
 b=GgYecY02hKYod6SQU/nnzIGStH/y2W7JZlHNgjj4ndzhrQydXkwcISx9GeraBI28FiOYJKdA1LorgnsEJj2vtbxttwlPGPQppPqiLty7Pft7iZUbphZ0/bsDWwfL8RhNyl0mCDSlGg5DwSf6vZF6j7mGfwAuPjvPr+7kGgYAqj1m+TppjUcSdro+EOt2KNK+P5XCBRZ+zyboljkWec8xrNMrNmT4ISzB7EkEDtkbraOqdO+vs8cRily/CVxYvT1kEKGz7QPa6NszIM7TD9C24AjyjUxH5QjogOE5wd8ovEHyz/m/PwJwOp6HjnaNibOWF4Ax/IV2aY11CZlsLB5xig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS1PR04MB9455.eurprd04.prod.outlook.com (2603:10a6:20b:4d8::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:41:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:41:39 +0000
Date: Tue, 1 Dec 2026 10:41:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Max Merchel <max.merchel@ew.tq-group.com>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
	imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
	Frank.Li@kernel.org, linux@ew.tq-group.com
Subject: Re: [PATCH] ARM: dts: imx6qdl-mba6: Add EEPROM nvmem cell for all
 board information
Message-ID: <aw74u8_vMqPZyQnC@SMW015318>
References: <20261119102531.2995127-1-Max.Merchel@ew.tq-group.com>
 <sashiko-outbox-222965@kernel.org>
 <327196f2-9063-4164-a556-3093a649b5e0@ew.tq-group.com>
 <awSrS1rX359EgDZu@lizhi-Precision-Tower-5810>
 <dda9054b-95c5-4979-a6f2-8b4df6bcef5d@ew.tq-group.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <dda9054b-95c5-4979-a6f2-8b4df6bcef5d@ew.tq-group.com>
X-ClientProxiedBy: PH1PEPF000132FF.namprd07.prod.outlook.com
 (2603:10b6:518:1::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS1PR04MB9455:EE_
X-MS-Office365-Filtering-Correlation-Id: d9ca64ef-24ef-4f0e-33a5-08df4fc9f8d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|1800799024|23010399003|4143699003|6133799003|22082099003|18002099003|11063799006|56012099006|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	NFAg1tm/DLIrqlnZ/jhsNFGK3/gcVkWGK0MrUcqF+3ow1DgWo2K7ZAKT55KXPr6e4VtaR8oQuYIaGA89IMR0dRULOyHJgjNYdif3NQR1RDz7HQsOxsA8Rh+S7wvQy/Qjvc/iDszBIhdW6UP43T2PsGUCAhFeSCBh4cASKpVWpqxiSeOQmKX21tn4EDh1UXtMsTnz172T4W7eCHtfetfvXaF0KPFlZC0NrEhSoBnEwHcAMtRaZct0p5IIdbXqmSbNmLT84z7ayowXqRYsPiJ4jvN/9bSi3XogP5MztJIMAC0UBX/JMDPxBf8aU9or7AtWidlsPtuRlMQfHbSFVz3LayQTiI+/rMj8JicxWh9hoEs7Pfadrn/jbUrU2u7H5A86sBAjfASHKhnLNHmFR4JqcichazIrcLKJVypl7ob01ME82h13jm7X/5orhLXSuFSVuuH0+YyxLuSr1v+8A26SHHHddRxSkqKQq3BY5gJg/1vwqCIJXY5K/4g/eB35VcQp4UebH0Eb6khbLoN78E1q9yljSIqduFaKrgGVwTconeZvedbOA1ejD7cls7UzrcYjCXXYbpQypboLPoQo/JaIVkw3uzfR7xV1sowXtaJNhY+zXeGxmrd+SOcKpg3ArwI2vD4ITnlinpbvxTTivKncAVIlnqhWLbu13CPtlIKy97E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(1800799024)(23010399003)(4143699003)(6133799003)(22082099003)(18002099003)(11063799006)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YzJlM1Y2SXNLWXJsbkRKV0tnQjBOWEdCRkJuTWFOM01ORWh3bnhSR1VwclJZ?=
 =?utf-8?B?T2NPcE5rMkVZNDJDQnFmcmkrV0tDMzhOa3pyZlVqRW1mVUtJNDkyRU0zTUVR?=
 =?utf-8?B?cDQ2NVFyeFBzZ05NWWJrSUU5UUFFcTcrbkFFLzRXTEErVFlTVW1PQXJwc2k5?=
 =?utf-8?B?aWhwaEtjWCtKczhPQUR0RDZ0VjBxajZpaXZMWmhvbGptcDJ6a0d5WUEzK2k4?=
 =?utf-8?B?RVRDeW5qakVXNCtNc2UwQjdzZ2ZpYzZ3M3FhQXI1MUVzYk1IdVJta0hjWENM?=
 =?utf-8?B?aUxOa3VvZ2VtQ1NtUERHeXdJVTV6ejc0eW1mNFlTanh3WGUyRUNrSWhxWVJF?=
 =?utf-8?B?c2RXbThnQkg3bDB4OEM4d1FxaG5CQ0wxN3U4bkxpRHBFSTI2YmF1ZUx6Z25M?=
 =?utf-8?B?QkNmbEx5L0YvY3Jub2xvLzRrb1RCd2hyR3Z1MXo1MWxpSVd0c2VXbmJHUktv?=
 =?utf-8?B?NW9CeEtaUGNHaldDbDIxT3pBOWVkeDA3QzhFa0F5VlFwQmpMUGVYMG5TY0hQ?=
 =?utf-8?B?ME9XQVgwRlJsdkp3Kyt4cHdLWGYrQXJZbFdqV3c3YWxQQTNJUUhkUFVtM01Z?=
 =?utf-8?B?dnM4VXZVRFhUUUYza3FNZGdUbC90WXVPSUZXeXVGamdlQTI0TDFuMjlWUnlp?=
 =?utf-8?B?VHhrclBpaVZGTmVxZVJncm9ON1NyemVtdzRzdlFRaWNKVUxFRG9WYjJ0ZndL?=
 =?utf-8?B?ZDVSZDFtSjlwUWhHUmcwNGhVNEJhVnMxSHBZeHg2Q2VFVENsNDhpUG9ieXdl?=
 =?utf-8?B?NWxLdWdPVGJHeHd2OVdUT2JzNEhKZjNRaW1zd3RjcE1EYVFKb2lIYWRpWmIx?=
 =?utf-8?B?OXljc3NyN3JudnQ1VlV1ZlhKZ3ZZS2VCSWRibU9oUXpOUTFRM0lPa0I2eXZu?=
 =?utf-8?B?NGZqN3FGK1Fvdk5qWldrMXRsL3RtbndMZndZZ3lWbE1SYVczTU9od1djeFV5?=
 =?utf-8?B?WHQ2OGgreWxGcWVXNkJTSUhUa3ZEL3lyZzdNMXVKOVF5bU9JaXZacTJUNk5M?=
 =?utf-8?B?ckoxVy8zdVV2UlAramtXZDRGbGg1RHVZaEdBZEw2UGRwVXpLek4xVnFlRXlG?=
 =?utf-8?B?alhBa2RVeEMwbnZ2cXM2SlhLVU9Ea1FCUE5lbmVLaVFjWm5LeXBxK0xkSTZs?=
 =?utf-8?B?SFFHWjNVRVg2dWdrMGM4Q3RzZkRCMThPTXlqeTlzbzY5aXcrYzdPSE0xQmZY?=
 =?utf-8?B?QmlNaC9xMTRTb3ovWTNQZVdJVjJiQjdmUkpkZUtmNzdkUEc1M1R1dnhmR0JV?=
 =?utf-8?B?V0RYN2N3RGhpTUVjMHBIUXFCdXk0cEcxU2x4OHVHNnVMdjQ4R0RESHloRzdo?=
 =?utf-8?B?aGRuWmlUVm9WR0Yxa3c1aDdLVEduL01HaVJsNFcwK1dWOWQ0Z1gwNXRZS0xt?=
 =?utf-8?B?TXR3Yk5tSk1OREZuRW1GRXR4R2F1UHYzV21Bc1M1dE1pYnJjeFR4bTRJdDlU?=
 =?utf-8?B?emVpWkErdFBMYlg2c0xPOG1WRTUrWXBKU091aTgyeUI1SzlVNXhoZEJsRklM?=
 =?utf-8?B?bWIrMG9ZSE9KNVY5Um15dDI4YkRDVGc0UGdlRnJ1WWVQRWdLK3NiNmZpcHBr?=
 =?utf-8?B?SkhBcVRNTkMycWFtMmpMMDRrS2t6eDlBSlRRdFZNaGlvMnM0QVd4cHJIclZD?=
 =?utf-8?B?dlBYOERKVmtiSTZuMnN3RHd2ZDBXMnpmbjVaNlVsNUdSWC9VTmVrSExhUVFm?=
 =?utf-8?B?bElWK3MwMzRycUFyREdTbnFyR2M4c0RIbHEyajUxZ2lVOU9PUkg4NHFXUW1t?=
 =?utf-8?B?SlJJQ295ZDBCQXhKaDUvaWthTEF3M2J1cThSOU1rRFZUaWU3bTdjejU3aEM1?=
 =?utf-8?B?c1RaNjZ2RW5SV3dSVTJKdHE1aFNUcEVudjJva3VzY1VBbzYwVU1EWWRqckk1?=
 =?utf-8?B?TkZGeEh3OWhUa2hmbkp5ZitqNzV1UlRtVERpYkdQTzRMb3V2Y0tiRTU2eTlM?=
 =?utf-8?B?eXlVKzZUaCtWYVo0UDlwV3QyZ2QvWEVvcG1rcDFsMjU4K3F4WWJ1eldHVUVp?=
 =?utf-8?B?V2xkUElBaW5FaTNFaHJ1Sm5wMHh4aVY4c2s4N0V1eDVndDk5aXNiSEk1U3Z2?=
 =?utf-8?B?Uk42U2svS2dQZk8yOERHbXMwWDRnMWc0U0V3T0F1K3FJZnV3dHB2dHlBZzl3?=
 =?utf-8?B?cEZvYnpSdmJPMXl4a3FNWHZyRHdYNEZVK3NkZmdsamNGSTRMZXJUVDRuWWFL?=
 =?utf-8?B?TWFBNm5DRFRVQ3lRb1poTXNSV1VqUDFyVjRSUG9TeE5vcHdjdm9FaFY0bkw5?=
 =?utf-8?B?Uy9pZDhkaFhDcXBkZTFHSkJJWHFrWlNFL20zdDFRS3NScy94SlJpUXdOVTU2?=
 =?utf-8?B?UmY0ZmVvb09BVjBiQ3VGKzFZdzlUOEx4Zk11RjM2dnlreDlEc2l2MnNqS3Np?=
 =?utf-8?Q?Vqm2kkV8+hdwn3E6WBUSu/3FnqcfaTwVzjKCp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9ca64ef-24ef-4f0e-33a5-08df4fc9f8d9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:41:39.4038
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fqdvQMGAKzqyCTWgQvBLdhOYmT7xfwqs+NXRuMy9NgJNGcu6riV2wPFmipMyghCmmwASBL7nBAD3deJ+XiRvuzI78hFPHbJH/o3jHF3jbUMofR26fZdEhtPzKi+8WyNR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9455

On Tue, Dec 01, 2026 at 08:22:14AM +0100, Max Merchel wrote:
>
> On 11/23/26 22:08, Frank Li wrote:
> > On Thu, Nov 19, 2026 at 01:13:05PM +0100, Max Merchel wrote:
> > > On 11/19/26 11:37, sashiko-bot@kernel.org wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > issue to consider:
> > > > - [Low] ARM: dts: imx6qdl-mba6: duplicate @20 unit-address in
> > > >     nvmem-layout
> > > > --
> > > >
> > > > commit b5a0ac272fe3356ca3f0ff5cbf739f7f5d760dab
> > > > Author: Max Merchel <Max.Merchel@ew.tq-group.com>
> > > >
> > > > ARM: dts: imx6qdl-mba6: Add EEPROM nvmem cell for all board information
> > > >
> > > > This commit adds an EEPROM fixed-layout nvmem cell at offset 0x20 covering
> > > > board information on MBa6a and MBa6b carrier boards.
> > > >
> > > > > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi
> > > > > index aca320ee8f476..9b199b277c220 100644
> > > > > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi
> > > > > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi
> > > > > @@ -29,6 +29,10 @@ nvmem-layout {
> > > > >    			#address-cells = <1>;
> > > > >    			#size-cells = <1>;
> > > > > +			board_info: board-info@20 {
> > > > > +				reg = <0x20 0x60>;
> > > > > +			};
> > > > > +
> > > > >    			mba_mac_address: mac-address@20 {
> > > > >    				reg = <0x20 0x6>;
> > > > >    			};
> > > > > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi
> > > > > index c7bbd6195fef1..517913abbc66d 100644
> > > > > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi
> > > > > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi
> > > > > @@ -39,6 +39,10 @@ nvmem-layout {
> > > > >    			#address-cells = <1>;
> > > > >    			#size-cells = <1>;
> > > > > +			board_info: board-info@20 {
> > > > > +				reg = <0x20 0x60>;
> > > > > +			};
> > > > > +
> > > > >    			mba_mac_address: mac-address@20 {
> > > > >    				reg = <0x20 0x6>;
> > > > >    			};
> > > > [Severity: Low]
> > > > Does adding board-info@20 alongside mac-address@20 under the same
> > > > nvmem-layout parent in both dtsi files cause duplicate unit-address dtc
> > > > warnings?
> > > >
> > > > Because both enabled sibling nodes share the @20 unit-address and overlap
> > > > at offset 0x20, building the MBa6x DTBs with W=1 or W=2 triggers
> > > > unique_unit_address_if_enabled and unique_unit_address warnings.  Could the
> > > > fields be defined as non-overlapping cells at their respective offsets, or
> > > > exposed through a dedicated nvmem layout?
> > > >
> > > Hello,
> > >
> > > the MAC address is the first part of the TQ-EEPROM structure for
> > > module/board data (MAC, serial number, type).
> > >
> > > The function “nvmem_get_mac_address” in “net/ethernet/eth.c” retrieves an
> > > nvmem cell containing the MAC address and compares its length to ETH_ALEN.
> > Can you create patch to >= ETH_ALEN? Adding new warning is not good. and it
> > also doesn't make sense to use overlap range.
> >
> > Frank
> We have discussed this internally. In our view, weakening the length check
> in "net/ethernet/eth.c" is the wrong approach.

Does net-dev maintainer think so?

Frank
