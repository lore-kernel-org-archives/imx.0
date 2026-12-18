Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580614;
	b=NqrKN0+8+od9wLqXWgbRFoxWzVer3CVP4BVhLs+sr7YZwUzlR/nViDdXY45kaQNv88Te
	 qxHzMmJ4inICZEbPYXwiWXWtBa6EVVPE2jgeKVvT5GZnV9sCPCujI/L/RFsVI/ZQw9tUD
	 JI9ZrUfBOpZxyWOCpFJqJvw4qCex//SmisZ/drKFmLoS2r1xa/ONauYOseaTG7oF2YQm8
	 VDNvOuS5CJrmQy8pWbII5HHVG4VfzEiaXQY/NxUTS3EfBTBxcCjjOrX+uGWkrQBEjXDNM
	 2v+8Lp0sYOAq6QjF5wHbgpOnim3ECH2haQPNPxRqKu2fWKPy/OhK+SwhjKeAURJbiew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580614;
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
	bh=iuzs+MI6i9sq/IDGASWNPYme+GDreZTHLFZLGPV0++0=;
	b=26BvyXEme7Vw9/GPV2kSQ6PfqzMuWGmM3kV3uJuTIK6a/HtrnrlVSrEvtFJ8OObAduyQ
	 qoPmKiDkZd4m2j+Gle3CotLa/6klNEU0lJQVERZuSM2mGJtnE7fbfAyOQD5wxdNHEWreP
	 ti0gT74g9X6NWC6gm4if8xGHA3uqQpFZWNNlVX3E+HMU7SU5Y8NKXFSnrbKqosNzhx20H
	 FzFumGpDhW2ZK8zc576rn8rgWkeNMdMyakiStMxMAO5sc6J0z3hJAiBCpQ0kn+Rlv/HFK
	 mqlH4xvkmm/FV+hjaocXuZ+qMubcJ1P5hASYIaKgUH+GP4eMqfdzUxBC4TIUd8kfl1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MxsiAY3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.27
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011027.outbound.protection.outlook.com [40.107.130.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C8B606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MxsiAY3+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CZylMkAGGeoTQkPxVQgY0a9MvG6hCRIDbQeJRUlexKlCl+DpNCcsg1bFi2b2imSKlZSY+EQlSFxSqUTwghVtnXiZvlBBPjKSpxFuCmoX7Nf79AJWu91oJfHYk6+iqHSPLH3fhFkXINkZ3JpwZrEUD8l4HUht6I2wUlZiNq0AevXbwIbfNh5/Twf4FjtuKe5Sj+T69ue2B3rgBTWN2GEpiZuh/+/23BCRVflbhwPTSSTbJaWJQP04wkWCsNdGXnAERKjJKSMOfwXi28pqP6unFyzxa2VxPtes2NM85C8SAVsh3gAkbqS4V4bbtN1yU+QyGmArDqZDBnBtHJ8AGP5fyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iuzs+MI6i9sq/IDGASWNPYme+GDreZTHLFZLGPV0++0=;
 b=vGJn6nKcFw36o8xBvIoHfQlDOz+VkaJqe+MbJNx+N7FzfmZ3PhL+nJsv6IuTAgLfbZN4H1iU6kD5J2rgtLZL22A6WkYl6PWOeESc+ORjrpHBq3ziA7gPZQ19TC5ZnCZLPmszcNXDoYIoA2ZbIn6RaVD32qTPpLC/nZq1DF29uWS33/Qo/XCMeDw3o/H8l0tb0xjlShKnaTmeAjFDf4YH12F2CRbYAmiK7zOJc3NsPXbgKq3LErgG16nUaznBKRqEwbH1x4z/1SQKH209HwUTiEmkD27PbOZc7YfK8IHlasEZ9ZCmIGwuueIAELEblY3fjxG08lGNBPYY+gE8TSpdGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iuzs+MI6i9sq/IDGASWNPYme+GDreZTHLFZLGPV0++0=;
 b=MxsiAY3+NFVbBzyX1XBcp07V8YsPXSY5Zzo24+avS86TpRMkvb0//BtNWlJXL4Jh9jBG72EQKV+c46vIIu4Zvi5HfKyd8KcEDgIBb45pC2Egq40UsvHQfz5N2F4oq14zawUlYX8r5KYB/GYQepn7kXNjwa873+UjFOHIknZWzUmdciTvcY3COQ2p5yb2fMj7V7nR0Z4N1CBPL14MZLPca9mVkutd/xDk7ktjaDVHs149EiOqp63gBBuoZRdEH4DccHgjwMjXE1CpEBPrNNaq9fTqtoRsBXf1qNl5qtBU2mVzcFDBxOkKyDneG7l5xeNwlkzfSEqIBz1YDaDiGXusoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by AMBPR04MB435375.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:56:51 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:56:51 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:59:05 +0800
Subject: [PATCH 3/3] arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E
 connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-imx8-m2-v1-3-f7607dc37f5c@nxp.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
In-Reply-To: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797580770; l=3122;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=muCSRyYrm8i1OZbj5Mhra1IBlhlseYADBF0dSrZrfhU=;
 b=F4tLS4xJCzjIr8ss/qkErEZl3FiQPic7KXMrg6GfiROlu9VcN+iqzM/c2Vf0VRHlMDaxrW02S
 YL442GM1hNgDTBX577mT51CcERKtNIjLWe+9CXdqv2eyB3bd4GcWgFZ
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0005.APCP153.PROD.OUTLOOK.COM (2603:1096::15) To
 VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|AMBPR04MB435375:EE_
X-MS-PublicTrafficType: Email
client-request-id: cdb9047b-3aa9-4f51-923c-e32278a6f268
request-id: 410cf074-0ade-4e9b-18c6-08df5cdc794a
X-MS-Office365-Filtering-Correlation-Id: 410cf074-0ade-4e9b-18c6-08df5cdc794a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261021135927099003|261102123227099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	UeTCfLwmjeanK6aXMEsMvy/2wIfjyhNA57cbhlSEO1Bb4D9QWxkvY8zUnNT7Frc7XRW0rSnpSdWfpLH3tgChluKyjsz3DL2vGNAto6QtNYR5CUN9iJzDTWD1oeICecZrV8S3gIbzZ60MNKaax5/RqLWOuEizooUGhrDlK8gFfj9qKBr/zTVe1rqMzxXuDH6/bGAiN83DBMOT8GK74+b1le/UZMWEGQthPlnbt6kP7UfVsqgEuCOBEsbfEOPGAN81nLie3q3NTYiN3hkLQ3+sAFbm1LshlnGkrKbpLYZIQMI56LgvH32rbuKaHveuPXeCJjSM20m7yk5uCR1k09a0aLavVBvaZvNS41+dXS6TpWxaburGj0KFPbFGtwq+UgRHAjhekzI66dlTWXBcj1DHJO8Q0l8agUhGMseph5Ls1dVxunROQP44g9winqDhubivpN8VqE7gGEWwfgClq6LjEXU0akkW8V/oxP6lxRxPGxWkZ3RMs87geLOv3+z5WKoFdRE5lGVHj5rnfdUoxYsk7AJRrI51GK6oS99uQSb5Pa2US7V/QodIRc7wiC6TO3E87J8vnEZHtHajtTYGhFPbKpKj+rah+A23OtoS4U5mI4lasbj7nGzQw4DA+m7D5/lbk1KGOx/MElD0PH9XNni4V8lfJ8OnXFovS2pFvgAcKI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261021135927099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SWkwUnBZemlyK2lkM0dJSWVLRmlRZzdxcEoxdDA1TFdNdjVFYlZMeEUrTS9K?=
 =?utf-8?B?WlpPbnZMbTBoZ2lSb05IanlmcTlwa2JMZWJKeEpCRGUrYnJ0NXpZWTM3bnZi?=
 =?utf-8?B?QnFjcndHOHB0MXQ4cFU4SXpQMXlEYTVXZUFpc1FvR0J3OFBHaWRqczdqTUFk?=
 =?utf-8?B?bVVLekoyOUZYdkRyZlBYRlEwZm1XQ1crekVZL3B5bUdjdUFRQ0NNbXZHdjJt?=
 =?utf-8?B?eVA1bXVJNmgzekVTU2Y3TFprRXE0Ni9tb25lOHNlMFIxakd6akZ3ZDVqWjBQ?=
 =?utf-8?B?MmhiUkJnZ010MlBKWm5uQ1BkbGd0djQvQk5YL1Z6SDFVazNETWorRk4xL0FW?=
 =?utf-8?B?TUs2R0VkZXR2UDMzUXorZU1vMS90Q082NjJBayt6d2oyQlMwcTJXaFpZNkhL?=
 =?utf-8?B?TzA3SzB6Q3FlYlArNzRMNmNyMUgwT3pRSGcvV2ZKZnZPcHp5MDlzZDBQaVUr?=
 =?utf-8?B?Ui9DYTY1M0hEYk1VdnZLNEY3NmVMazV5S3BObnpGS3h1OTZUVWJZcjY0bjFF?=
 =?utf-8?B?bW04eTFsN2JzTFp6eDBha1plbG4rL3BHeFEvcjVIZ2I0Nm50d25RV3hRZmV0?=
 =?utf-8?B?dXVrT3RSM0txZ2p1a3FjaGFjMlJKTEtIOTdVVnZhWFpKN0E3OFM3UWwyVlFo?=
 =?utf-8?B?ZlgreHRGdWlyN1grQllBSWZFelVXRXh1d2Jhbld5M3R2cjNRNHZFRTI3UEZ0?=
 =?utf-8?B?OUlXUi9VRGtlR0pQcjNtZVNCVS95SlhoVDR4b1AzNk9QWWl0c0pINFkvZlFy?=
 =?utf-8?B?MzFqUUx2V29TZ2Y2YWh1c3Z5b0dIL202Z2RpVk45c3A4eWhvZ3JhR1BwM0tL?=
 =?utf-8?B?N0ZMMlZPL3NWYnZnbUJIZEpPL0pYTUpSd1VhWENjQlg3dndLL1NQUlNkd1R3?=
 =?utf-8?B?Y2Q4OVovcWUyanhsOFY1OHJsOE00aVBvOW5rRUc5aE5VR0FpbkVZL3VOSG9w?=
 =?utf-8?B?RWhyT0Z3ME9pbVVFRjVIckhGK3NwWmc4akVJUmNRai9UN05uRGx3ak40bFFq?=
 =?utf-8?B?bVo2dFFqMngva2M4R3RJTW1oOUFycThRYng4Sm9kZWxIdzdFOXFtMWw1WGI1?=
 =?utf-8?B?OVh4MFljMGVGN2RBZmZHUHBZL3Z3WExERjg0TUdyd0tZYVJFWnVQZ09ueGhy?=
 =?utf-8?B?V1RVa0RSTmZKV1BVTUE0UVFpSnlVTjVaOVNEbTFNR1lYM3FLdWxHdzNLSHNs?=
 =?utf-8?B?WEJmNG10UVkwQzZVcGZ0WThYUDVHT2NGZ0F0OC96SGh0cWUwZG00WFFEUG1N?=
 =?utf-8?B?UnBXOG1LeHdiZm45SXl0cmJqR1dmczh1YmtVMjFnRkdHK3pMSXpZaDVseWE4?=
 =?utf-8?B?cU9oZExydVE3ZWxraTJMWkZrVFV3VldjUHJMRVJwaldIU2tUT216U21VSitY?=
 =?utf-8?B?RENTRUt6ODRPN2VvZkpERjRrQkVGTXc2eGxOTHBBVjZ5TXhlTmdEQzdUTFhI?=
 =?utf-8?B?cHk0OHF0WmsyTFFKTEFzWFZmY0NITk9YR1Vhb2ZsTWNtRkluUTZXcjR0cnhj?=
 =?utf-8?B?ZTJraGVxZHZHUWlDNW5mV0dXRE02TUdHSGQ3dGdreTI3N0huOGRtZ0tRYXE4?=
 =?utf-8?B?T1dnV3pPWXR5WmtXdHlwYy9OYy8rVHFrUE1sQW5VYjJnZjlmK3p1SmxsbWsv?=
 =?utf-8?B?elJyZ2JPS2dlRW53T0tWemFGK2grMGV3VUVJc1RWTmxkaFE2TjBZL0M1QnR3?=
 =?utf-8?B?NEd1V1JSc0FCNTFEMWhRWDFXL2hJZ0k4WDFxL0tFYmNFQTVCU1FUejdqVmll?=
 =?utf-8?B?RVB1NmZRY3VaSjNWMUxMbFBUWkk1U3ZlWTRuY3BVWVl6aUNJSmc0ejl3bE1a?=
 =?utf-8?B?WUIrS0E1U3FIeUxYY1pTR3ZKQWtRcWJEWCt0YTQ3WTM3SEs0SVpRM2Z6a3Jh?=
 =?utf-8?B?RWN6TVZEQjE2RllySkNYWHZpdmVacnZGZFdWZTJBbVpuWW4wVjdwMm5neFlq?=
 =?utf-8?B?RkxrZVFZNU1GMTM0SDgzcG52aDdPMFl5UzBxMVhLY3BnaHhFYTVabW14dzRp?=
 =?utf-8?B?NjdYUkVjcDU3aCtwaTlsTzlCdGFpZzNwSHpwSVVkY2FYdEQwdXB2SW82dEpy?=
 =?utf-8?B?KzByTXJhVnNSb1pELzIySW1nNy8reTA2NlVER0lURkdrT0N5YnJ5S0ppcXFm?=
 =?utf-8?B?Y0Urb0pCL3R0MTJiVFNZMHY5bFQzUmtRaTRpSmhIVk1PSlQramswaU01WnBr?=
 =?utf-8?B?Y2M5UmQvTkJtYVZLSlA2OTFPOTIrSlZpNnQ2RGFHbmE3cDVqQWxFSlA0b2sx?=
 =?utf-8?B?K1NiRVZRbjFXSkQvcERsM1BFQUw2VjdpU05nd2tITGRJTW5SdDJRODg1Rzh1?=
 =?utf-8?B?a3YxNEtXdEFXbWw5blNlUVYwLzRiMERSVEFwakVza0g4Smd2N20vamdHUFFi?=
 =?utf-8?Q?xsPHNejYrkCbXX59lXbgQ5g0ULG3iCkXyAZnm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 410cf074-0ade-4e9b-18c6-08df5cdc794a
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:56:50.9393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lykhG49u/RtW27birxTdEHUddwK0gjau/f0rC9L0Eepu2/uQvFs+lmuGM6Na6uUKXQif1klSmyWAvjot8oXo/W9Rt+j1NHdVzeXRIW7cuqvwY3ffN/lta57QKaae+/Km
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB435375

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8QXP-MEK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe b Root Port and
LPUART1 nodes through graph port/endpoint.

The M.2 Key E connector is powered by a 3.3V fixed regulator
(reg_3v3) on board.

The Bootloader like U-Boot doesn't enable PCIe for the i.MX8QXP-MEK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8qxp-mek.dts | 57 +++++++++++++++++++--------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
index eb994f3e2872..f7f1a0e99d24 100644
--- a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
+++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
@@ -40,6 +40,37 @@ memory@80000000 {
 		reg = <0x00000000 0x80000000 0 0x40000000>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&reg_3v3>;
+		w-disable1-gpios = <&pca9557_a 2 GPIO_ACTIVE_LOW>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <0>;
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcieb_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&lpuart1_ep>;
+				};
+			};
+		};
+	};
+
 	reg_usdhc2_vmmc: usdhc2-vmmc {
 		compatible = "regulator-fixed";
 		regulator-name = "SD1_SPWR";
@@ -157,15 +188,6 @@ reg_3v3: regulator-3v3 {
 		regulator-max-microvolt = <3300000>;
 	};
 
-	reg_pcieb: regulator-pcie {
-		compatible = "regulator-fixed";
-		regulator-max-microvolt = <3300000>;
-		regulator-min-microvolt = <3300000>;
-		regulator-name = "mpcie_3v3";
-		gpio = <&pca9557_a 2 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-	};
-
 	reg_audio: regulator-audio {
 		compatible = "regulator-fixed";
 		regulator-max-microvolt = <3300000>;
@@ -696,8 +718,10 @@ &lpuart1 {
 	pinctrl-0 = <&pinctrl_lpuart1>;
 	status = "okay";
 
-	bluetooth {
-		compatible = "nxp,88w8987-bt";
+	port {
+		lpuart1_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 
@@ -732,9 +756,6 @@ &pcie0 {
 	pinctrl-names = "default";
 	/* This property is deprecated, use reset-gpios from the Root Port node. */
 	reset-gpios = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
 	supports-clkreq;
 	status = "okay";
 };
@@ -749,8 +770,12 @@ &pcie0_ep {
 
 &pcieb_port0 {
 	reset-gpios = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
+
+	port {
+		pcieb_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &scu_key {

-- 
2.50.1

