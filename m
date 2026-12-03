Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796268335;
	b=5HGIyOot9FVp6YiB+ECHBXfipg+gIy3r0v5TfujOKrNddCyK5+++qPyTGcensthxqQQm
	 DVlyx+leuLL7I6nIRRi/pinmTUvcfKwwQgBsPQ5EiteP3F14q9dCwM5BzNrQGYYV8m429
	 NJNP3FDSvMmxtJ+YmLUsqo8k5jvY3XO9ssijg0R1zmIvfItoShe2/RntnBbKiOlgam0Sz
	 XLj2qDTJEBaqkuT2qv+f33Gtr8WiXGKHJH1VuAfQ4A9uIkXAMvPEhvLHBQS+V/gOccHlW
	 cnUkZ4KDH/bL5MzWRwDPClGQ8zOQtFWipLmv0Zqe6Jg7OKE3vTc6ZbWPkWX18XhIj3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268335;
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
	bh=8XgGDYoDgt4xCbusaQIcz4Rng1vCr3S6V5bRF4nTv8k=;
	b=hDZKwiwBkwzbL6TKimtudS3+xgo2kXj/KUC7agk3HNCfvt7FKrJnjkaRmHP+33xVIMlk
	 9ZPl+38svB8p8LeGkSPcedopdY7vJUrnOCRXxrDCSqwW2uIzEbTN5xbE208ndtxy+qX84
	 vqSHOVRnd5w79IKERfMo3eFdnatSO5hksZrHYezNhpUDXGmpUFEw+v2eRceXJos//3jZE
	 G9tlxe5SoA0bs/qCRWL93LADcCz4fmz1cVYPKgytb5GKWkZ5NfukvRFYMwIt3p3R7g5iG
	 riXraXW0h6pBil3RqpB8O4Kdpkzs8EGi2TZAESG9NRu2kj+ftyOa5GHe8851ybW1fDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D+0I2jvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013009.outbound.protection.outlook.com [40.107.162.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2575D606A335
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2575D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D+0I2jvm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EqwIxsc2eQjmeyYusC3L7MwgnAsbCpWK7/Cj+he19AW2FSqN5ep9wQce7NmVjP+qGxsFLlZa3GRvWk+qpC38OgOSC2N45I9O/TV91VnLn+KkcC56n+g1DqhahCSfIw9xRrbG/N66NdaZJC0Ztnl11PS4kY+UQ+M0vok1Y7pVtgRdJsakoBJmt2LY2bUSG/d+8Wyk/OhtbbY6Iuff5SLN3Jxg1vlzvBuSCfPBQcCADNNRLwDTdUXmzY9zDdN3+a6DxAOFcAYsHkKRluAeRiWanUXRVehzYMfwOM14ae3FG9bmBckideYqjrU0vV+Tsb20SU+LDdU4NEl7SSJQuZNL9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8XgGDYoDgt4xCbusaQIcz4Rng1vCr3S6V5bRF4nTv8k=;
 b=NvPtmhAa8Uzvtb7OVFVzMa0iNZWhln/B1pTBUtpwQJHhss4OtNsj4B+3ETVzwo23s0fKP6wEK9vx8bwJ6jN0lMIzgoPst7int9By65ArSPBJZ+W8nGuM4eB0KFEicFM4p4z5+t9V3Z5FBIHUptbOfjPtHJ/Fw4s0izu3g5Q2bO03/rVSxY0UBP7Cu0B0/SuiwxxHNFyR8P5F6o4UQ/GaBMnVZtqzolvLSz3xXvy287Zq+O8fvW4fTmzDmk3IvLhLnp7Qj/MoyORNrrp+0ddsczd39gRC7eKiWjoqnaaYw80ShikEp7s8Y3jLdebULASYHqgUK9vAVpIAXa2cfjUKoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8XgGDYoDgt4xCbusaQIcz4Rng1vCr3S6V5bRF4nTv8k=;
 b=D+0I2jvm/cXAeylImc7uqgn03tzoamEkEkPvCoLaG/ytU5l43ts9/YBkoUJ8WjIvfXIIVd0n5dzUAA9xWu6VjiASfucxKIoYASemREOc2FVuEXWC5wsMISG4F254p/iho99AEdAs4/n/0tdJcB3lkUUVAL8u07mlROQOtCl0Rva1gEm1WbB4qy3ApUSdLMLKvir/jIU6OYUzmQORtFYH2Nm6pNFNYBD2UwbRL7LManrGGaQ6xb12mVAwQF40okAq/puVfp/76184DsUsE9VgmBHl6ylUOXxsGTjJgznSaYi+KwfRmxPJG1G4G+yIZMBzabTm2C14/lnG8UgsUY4eBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by DB8PR04MB6954.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 03:25:31 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:25:31 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Thu, 03 Dec 2026 11:29:54 +0800
Subject: [PATCH v6 1/5] media: imx8-isi: Apply RAW output configuration at
 runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-isi_imx952_v6-v6-1-ec7be34825aa@oss.nxp.com>
References: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
In-Reply-To: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268633; l=10731;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=j+5FCDlaCfejBprEFgSowN0aXbVJV0MDYDb7krh1vCU=;
 b=pEGSOS1ACiJyVggNknnk/4wqMtvmAsC1SvcgS//7YxygJDPo7fX5b9FSQE+Yi64UWNsBEvVeq
 jlZ0I9QveozAaMqgLTWldy3JpdJPkk6N9qzcDsbO3K4jMvA6zHjpPz9
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SGAP274CA0009.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::21)
 To DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|DB8PR04MB6954:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d8e0156-94f7-4ee7-b91d-10ed702c12c9
request-id: 0bf7bcf5-4cb8-4c73-f8e0-08df50ed15e9
X-MS-Office365-Filtering-Correlation-Id: 0bf7bcf5-4cb8-4c73-f8e0-08df50ed15e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|7416014|6133799003|18002099003|22082099003|3023799007|921020|56012099006|11063799006|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nhFidf9DX2Uerrn4tSp9XdQwo6C59WDM7lrlgHiv9TX6/4177Vky9sJkygWRsYCPDopFoZQ6mllgnDXT8oIXUatx6G7dZvYsHPhZgeZz7m6wMtr9WH8rA8LlF1D5BuCF2xPhlUJASD8qvwg3Z29Eim9Xytj5lDKW3d4l6jpj0KHHLZdZBR3+C7LRZQGBNrUl/VoAvlTkjrSQCQQ71QEjkni9Jl+6GsDOhV9I1KwiHaPvvI9/doumS0s1bUsqLR2dNTz41dWVKjHnUqyuS1pVUGJLjJ9H7rN/N8JHi/Olfn8scEta8br5kiWJmZs+kLjP1K5yxhGoG9XJBAXRK1dwF6ezkBRWhJrvxQpfMVlZMeeYOW3hsx1u0iI60TLaQy3LW89EVYG/PtJraX0wzPSAabFOBhWXIovsRmZbFCmpH+fk6pVElbo+7iStz5xDuhvEkD6QroDYcqFjISK+lW0OqZxY8VYjgynwaJTUh9bGB7u/XzMZGzeVZdwugC9ggEut0Bxr2+Bxt54JlECk52gOtI9o5n8sCU9B+peY0/19xamlqClcdaAALtRYgJnnx2W3BiNBLeOvD6YBSjwHu4cYDgMSQq5t4qh2OZVWv5JxtgC32ZpItfDdufBl8dbazVbfecRZrSZba+rvcwVq1qu6DkA6/VDZvj/bJdknYMw08RPeiwV2so4jsGjikTsVisfQd421HKnLWhH9/NrDl+Lb0A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(7416014)(6133799003)(18002099003)(22082099003)(3023799007)(921020)(56012099006)(11063799006)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bW4zSFdPcW1QY211NXlqbmk2ZjJqS0NFNjZlNCtoTVNBU0tKYkF5TE92Tlpw?=
 =?utf-8?B?Rk5kRlFnVDhXSVU3emNpVVNaaUw2Y0RpY1lVNno1aHdnY1ZlSFNPTU1CWEI4?=
 =?utf-8?B?c1k2VlZNTmxtc3R6d0RjTWhHaW1DTXlWN1RMTHlFRTZMQ25IY0FxQS9RanRS?=
 =?utf-8?B?UlJtUi9sK1pIUmcraFpnQlZhRm9sUnRHUTY3dVZxeHZLcWJNdXlMcUZ5QXhE?=
 =?utf-8?B?WDBBN29DQlRKOHI2MHFwNVBQczZDQlNTK2xTejEzeS9yYy9taUJvalhSYTVs?=
 =?utf-8?B?N1AydlZiQWJYUFNmZmxLNmwrWEhPMDIzWDZ4WWNnK1d4eWxhNWRKS1JUWTQ0?=
 =?utf-8?B?SGtQcnREVEtSdUpPMStpUVdaRjMvZEhLbFZYWkRoYjVzdXpSMElpYkdKUWZU?=
 =?utf-8?B?OUcyT2U5Y0Q0WlY4T21TeXhmbW44dUtYbDZWT0cxdU55STF1R3hzejY2NGVt?=
 =?utf-8?B?dG5UZnFxWTZNTUx4akFCd3Z3RXR5V3VmaHlFdW1VUjAvVHV0bmlKVDh3S21Z?=
 =?utf-8?B?YlVvdERUQXVlOWp6SGtjY2RmTDE1Wkxrc0hKeEd1bVlSZ29XcFlsOHJZNFY5?=
 =?utf-8?B?aWNIeFludTN6R3FDWEpZd0s5VjFBdFB1K1VFbGo0Q0I4WWUzWkZ3V3VKNjhj?=
 =?utf-8?B?cWkzZmVWUVNvc3IxM3d4NCtqZVBiZzR6WElzYi90Q2dxejV4UjFaRDNEMHEr?=
 =?utf-8?B?QXhYWEJGQWR4aDQxczVSbkVhSWpvbXVJTk9nM3VIUzBGS2UvcXJZZm9vcWNz?=
 =?utf-8?B?VXlwaUFKTXdkWjRML0N6TnBWRDFZUnNXbGc2OGQwV2I2Z3BOZThQK1Rvajln?=
 =?utf-8?B?aHNHWUluNDdZZ1IxZDl0bzJTOVloaDZrazh4RHlndWtrVGIyRnpta0hSY1RV?=
 =?utf-8?B?dEdGMklxUVFocEVsVDQxODdpSnd3ZHRnMVhMYjRRMXBtRVNSL2hpME5QZkNv?=
 =?utf-8?B?c3pKU1FqQjg1M3F6SENYNG1QVnFXOFUyeVlkSlJVdnp1WXdYSWJpTDBGYUdF?=
 =?utf-8?B?alpZK05hUnhoZlUzV3RJU21BcW5xQkI2MkJNWVhSZmtLUWg4SjVmSzdUTW1G?=
 =?utf-8?B?czFzNXJXUDUvSWlmenpUVjhad3dTaCtIa20xNVJSOG11cTN4YnN5TEhRbUZK?=
 =?utf-8?B?VktZejlManhKUkd2dGkzQjcyaEZabDB1RU1sanUyR0QxcHNwRWZYZTI2eXJW?=
 =?utf-8?B?UGRyYkQxM3hSMjMxTHdvWVlReTNiU2RHQWF6L1U3WFFPSnU2WGVpcUx0WE1X?=
 =?utf-8?B?RjFUblArTjd5UHVISjZiTlpHdjRmMlZEM1g2a3lPb0tGTEhCdk9adEV4S3Zy?=
 =?utf-8?B?WTRycTFjMW5DaXdzSnhLQmtkYnY5V2QyTHl6cmw0QWwwRy96OHNFdjdITXNZ?=
 =?utf-8?B?bStGSndLa3RjMFF4bWljeWdJZFBHSXdBRWt0dTB3c1l5bWhGVFRFRjdqcXhy?=
 =?utf-8?B?a2VxcWp6Ulc5cHRDZy9vY3BFYXpveVpVSjhMZndMZWRmbUc4QkZRVVQrbllk?=
 =?utf-8?B?cnpaN0grdVNVdlhFS2s0cndKZlhKaE9LRVdHWDNZdzNOTnVLZ0lPdHNnQWJy?=
 =?utf-8?B?TlhWSTVOcHBnNkpUNWRHZlBlazY4Sk5uZnZ3ZURvalBUV2NEQm40emRRWkdS?=
 =?utf-8?B?SytETnpCSUVONUkwUDJoVWRiUXlGaEROOVQyMEJrVGQ5b2s4NklGYyszSVhn?=
 =?utf-8?B?ZDJmVkVNb2hkdTZiT1FKUFZTYjdlUm5iOW16Tmpvd2l5YlJDaHJxSHhmWTlN?=
 =?utf-8?B?c1RITEg3ZHBXTUxWL2QxOXhYcjA0U09ZdW11TGdZaXlDSnVsY0d4ZTM0a24r?=
 =?utf-8?B?YTBscEhqR2R4UysxNFNtMnI2bjdGM3RDTnI1TFdySEpoM3Y2Q04wTHBtMWR3?=
 =?utf-8?B?Mlg2eWdGbTUrMWpBYXljdU1GSzNxWll0WkhIY3UyeGRpb3VBZVdZRVVabm5C?=
 =?utf-8?B?dGZtU2hKa2ZlajluS2Y2b2xXNjZKaGhDdnRzRElWa3hZc1NEZEl4eFlGYWdh?=
 =?utf-8?B?S1EzajRqUTQvU2N3ZHVOMW9LZlZqeVJYdWhSNkRWT1I2N2x3UEgwUFNzRG1y?=
 =?utf-8?B?QVRSendiS3VrWHFxT2F1THduM2JQWWhyczA4cWZVaWlwakFJY3BXTTcySEoy?=
 =?utf-8?B?QkpIL3ZybUU0SzA5NThGdC9hR01DMjB4MFFNVUFtS09ubWRRYnprTk0xeUha?=
 =?utf-8?B?Y05mT3pFWnJ2Sm9HNGNKN21SelJWSkpLWXI0ZWNhRW4vSFZFak1xaHE2NEQr?=
 =?utf-8?B?Zk1WT2o4Yng0cS9sRmw2SVYrTVdqL21tQVZDTGJsdW4vUW5ZeG04MzZxUkpW?=
 =?utf-8?B?T1V5WXZpSWFhT1hGeTU1RmdZVXRXZVhUNEhzN3dRZHZrSTZOaW0yWFBVanAy?=
 =?utf-8?Q?6pshsmU1wmnhLvinb0QLa9KrpwvVGtN5OTvnN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bf7bcf5-4cb8-4c73-f8e0-08df50ed15e9
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:25:31.6522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IYDdLC2CHo3QNovUFV0xSlmcfdQjVC3WSFCzr3NT2gLIhZOT3RQZB73rBGM8tBtUZDZnllOa7YXWq30VfY5EXmEbF2jyUaz8uAMAy0+ZkAGIT+7lbcFkoO6fvWDvUUc1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6954

The format table currently stores RAW10 and RAW12 formats as
CHNL_IMG_CTRL_FORMAT_RAW16.

This matches the behaviour required by older ISI implementations, where
selecting RAW10 or RAW12 output causes samples to be shifted to MSB
alignment, while V4L2 RAW formats are expected to be stored right-aligned
in a 16-bit container. Programming RAW16 therefore produces the desired
output format.

However, this RAW16 selection is a hardware-specific configuration detail
rather than a property of the format itself.

Starting with i.MX95, the assumptions that make RAW16 suitable no longer
universally apply. The ISI may receive MSB-aligned RAW data from the pixel
link path, making RAW16 unsuitable as a generic solution for representing
V4L2 RAW formats.

Furthermore, i.MX952 introduces native RAW10/12/14 output modes with
selectable output alignment, allowing V4L2 RAW formats to be represented
directly through the corresponding hardware RAW formats.

Move the RAW output format selection to the hardware configuration path.
This allows platform-specific RAW output requirements to be handled at
runtime, while the format table describes the native RAW formats
supported by the hardware. This separation prepares the driver for newer
ISI generations with different RAW alignment capabilities.

No functional change intended.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v6:
- Update commit message to explain that RAW16 is no longer suitable for
  newer ISI generations, where RAW alignment requirements differ from older platforms (Laurent).
- Squash the former v5 06/11 RAW14 format definition patch into this patch (Laurent).

Changes in v4:
- New patch
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c  |  7 +++-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    | 16 +++++++++
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 40 +++++++++-------------
 3 files changed, 38 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index 6aa760ce3605..cc52a90c2477 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -411,13 +411,18 @@ void mxc_isi_channel_set_output_format(struct mxc_isi_pipe *pipe,
 				       struct v4l2_pix_format_mplane *format)
 {
 	u32 val;
+	u32 fmt;
 
 	/* set outbuf format */
 	dev_dbg(pipe->isi->dev, "output format %p4cc", &format->pixelformat);
 
+	fmt = isi_out_raw_shifted(info->isi_out_format)
+	    ? CHNL_IMG_CTRL_FORMAT_RAW16
+	    : info->isi_out_format;
+
 	val = mxc_isi_read(pipe, CHNL_IMG_CTRL);
 	val &= ~CHNL_IMG_CTRL_FORMAT_MASK;
-	val |= CHNL_IMG_CTRL_FORMAT(info->isi_out_format);
+	val |= CHNL_IMG_CTRL_FORMAT(fmt);
 	mxc_isi_write(pipe, CHNL_IMG_CTRL, val);
 
 	/* line pitch */
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index c704be882705..5f66b7c9cd1c 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -89,6 +89,8 @@
 #define CHNL_IMG_CTRL_FORMAT_YUV420_3P10P			0x3a
 #define CHNL_IMG_CTRL_FORMAT_YUV420_2P12			0x3d
 #define CHNL_IMG_CTRL_FORMAT_YUV420_3P12			0x3e
+#define CHNL_IMG_CTRL_FORMAT_RAW14				0x41	/* i.MX{8ULP,91,93,95} */
+
 #define CHNL_IMG_CTRL_GBL_ALPHA_VAL(n)				((n) << 16)
 #define CHNL_IMG_CTRL_GBL_ALPHA_VAL_MASK			GENMASK(23, 16)
 #define CHNL_IMG_CTRL_GBL_ALPHA_EN				BIT(15)
@@ -421,4 +423,18 @@
 /* Channel Input Buffer Extended Address Bits */
 #define CHNL_IN_BUF_XTND_ADDR					0x00b8
 
+/*
+ * The ISI shifts the 10-bit and 12-bit RAW formats left by 6 and 4 bits when
+ * using CHNL_IMG_CTRL_FORMAT_RAW10 or CHNL_IMG_CTRL_FORMAT_RAW12 respectively,
+ * to align the bits to the left and pad with zeros in the LSBs. The
+ * corresponding V4L2 formats are however right-aligned, so
+ * CHNL_IMG_CTRL_FORMAT_RAW16 must be used to avoid the left shift.
+ */
+static inline bool isi_out_raw_shifted(u32 format)
+{
+	return format == CHNL_IMG_CTRL_FORMAT_RAW10 ||
+	       format == CHNL_IMG_CTRL_FORMAT_RAW12 ||
+	       format == CHNL_IMG_CTRL_FORMAT_RAW14;
+}
+
 #endif /* __IMX8_ISI_REGS_H__ */
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index af91bd65b2c1..ca8fe8782af8 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -218,15 +218,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.depth		= { 32 },
 		.encoding	= MXC_ISI_ENC_RGB,
 	},
-	/*
-	 * RAW formats
-	 *
-	 * The ISI shifts the 10-bit and 12-bit formats left by 6 and 4 bits
-	 * when using CHNL_IMG_CTRL_FORMAT_RAW10 or MXC_ISI_OUT_FMT_RAW12
-	 * respectively, to align the bits to the left and pad with zeros in
-	 * the LSBs. The corresponding V4L2 formats are however right-aligned,
-	 * we have to use CHNL_IMG_CTRL_FORMAT_RAW16 to avoid the left shift.
-	 */
+	/* RAW formats */
 	{
 		.mbus_code	= MEDIA_BUS_FMT_Y8_1X8,
 		.fourcc		= V4L2_PIX_FMT_GREY,
@@ -240,7 +232,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_Y10_1X10,
 		.fourcc		= V4L2_PIX_FMT_Y10,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW10,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -249,7 +241,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_Y12_1X12,
 		.fourcc		= V4L2_PIX_FMT_Y12,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW12,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -258,7 +250,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_Y14_1X14,
 		.fourcc		= V4L2_PIX_FMT_Y14,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW14,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -312,7 +304,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SBGGR10_1X10,
 		.fourcc		= V4L2_PIX_FMT_SBGGR10,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW10,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -321,7 +313,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SGBRG10_1X10,
 		.fourcc		= V4L2_PIX_FMT_SGBRG10,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW10,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -330,7 +322,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SGRBG10_1X10,
 		.fourcc		= V4L2_PIX_FMT_SGRBG10,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW10,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -339,7 +331,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SRGGB10_1X10,
 		.fourcc		= V4L2_PIX_FMT_SRGGB10,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW10,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -348,7 +340,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SBGGR12_1X12,
 		.fourcc		= V4L2_PIX_FMT_SBGGR12,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW12,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -357,7 +349,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SGBRG12_1X12,
 		.fourcc		= V4L2_PIX_FMT_SGBRG12,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW12,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -366,7 +358,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SGRBG12_1X12,
 		.fourcc		= V4L2_PIX_FMT_SGRBG12,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW12,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -375,7 +367,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SRGGB12_1X12,
 		.fourcc		= V4L2_PIX_FMT_SRGGB12,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW12,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -384,7 +376,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SBGGR14_1X14,
 		.fourcc		= V4L2_PIX_FMT_SBGGR14,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW14,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -393,7 +385,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SGBRG14_1X14,
 		.fourcc		= V4L2_PIX_FMT_SGBRG14,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW14,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -402,7 +394,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SGRBG14_1X14,
 		.fourcc		= V4L2_PIX_FMT_SGRBG14,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW14,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
@@ -411,7 +403,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mbus_code	= MEDIA_BUS_FMT_SRGGB14_1X14,
 		.fourcc		= V4L2_PIX_FMT_SRGGB14,
 		.type		= MXC_ISI_VIDEO_CAP,
-		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW16,
+		.isi_out_format	= CHNL_IMG_CTRL_FORMAT_RAW14,
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },

-- 
2.34.1

