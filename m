Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558948;
	b=C1sUrgVmfLPbJCyjKRcty5OTw88vPiakPlA/jchzu05aRzi6DnAs21r0DIeCbQEpPWLG
	 JHW3Tw5CSks5Hgfeim2BJpr24liYUydXNL4cu6g/WNZV6CCziI1BcrgHTjFuBwAghz6KX
	 mspUknlMA+AGF/xSTvlZniK0jVox+C4E8dz9khxj6X7ZPxxoYFgPTvpyQuy1r789uxdFw
	 vQjbMPEFy+JvxvM/IwBOGxT4CLqmXIApaQCg3+0BoX8yRUJN7QM52XqLcMVw6lEomINku
	 zpzOEhkxHugd3xNwRh+bUcRDFAABrlwPdKCwNBrQ35SR88ywIdJKKtIZXnm2aomn9xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558948;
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
	bh=0gOU42lyqL3GFEMFfW5xo+sUQw3QOC8BSelPkNPk20c=;
	b=vlWx89Syk7/jqJQUWPwHUyN+02ZN9xXX/rQUlRvywK1r9hst+f1OnPMcr3yrvQMmwBON
	 cnWVVSF5naQGK9OFuEjBC/bq9p261DRNyU51pA8EuTP7rqIkUWGYTCSHJZTJS+HHJ7PYR
	 Jo3yCaS4uaiclybWnHnlwyjAiMjFS9GGGEqtrdk/gpJsqHC7OCYmCj0FMg8wJygGgeZqX
	 bchPm5nt1KIfDcnQFokye6viqsF4NBZmNBcctqkMOX0t7sKFNMxZLG1r4neM6fFyCBS/i
	 Z3218KE5S6sPAShizsqEeLeM6h9FgMX9mtD3vO7v+M7njXkSNs1+/Bt5Tm06ru8cJ6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rUXlxRUB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011052.outbound.protection.outlook.com [40.107.130.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583C7606A687
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583C7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rUXlxRUB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tLi74TYOTfA7NnDNdAJp13l8GowAUiy7FkpDLoxecIpi3e8e8pER5Z4L8d7jT2rjmGXUPK2bh+Y7TH3zU22NLxXH6sqzaLjzOgjKxgG7O1RclVFcecFZVLb7xbddk9bRmVa02yefRl3UXYEV8h2sRQm6SKgKNGDQiX9JqQYY99BYhnEjrJv3w4+RaHpuHkSRJfZFcTZbkgmDqxR0Nnxz+Lv2Q2ubQcSroU63jAi7qBufliT04Wd+H2WrW5g85Go51HC4HPqK0zVemWhNNn/d1b8gBgNThllZnHYdHadJhHYO2SPgezePDxYyYviTI3PJJ1i8qH+4fZRaRQIS+n1gFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0gOU42lyqL3GFEMFfW5xo+sUQw3QOC8BSelPkNPk20c=;
 b=t0JRjL1nZv9AQIWltaFyPFDObvLlKK7+0wzru7CCaTYGIeHuCEImbW+Zsue2CGN2czUvUBek3WwBWOAEnJ4jpihzH714o+LxTHJkxssBqK67h16vkNaOVGhC1lKGN0OZMF55HdV4CO4ftve/1jmyqF4KoR0GDfG4rbz2haNWrTd3Vr4OclonVMRaUNl2jn6o+Y5Ojo9rU6M7UWM2/49uJBKBCLJs7XfBc3eOXmethsF8cNImHxljvb7bakYe5NBDioisJmWzFDGiO99LrZLKing9fEywG9YYpbeereKqp7hfUvGAHwEfJQltzxrO97qf6ZcrnUbQuqb5uNPrKonqJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0gOU42lyqL3GFEMFfW5xo+sUQw3QOC8BSelPkNPk20c=;
 b=rUXlxRUBggsUVG0WpVKGKEO0qV+ldPWsNzcE9KORXmq/FF3mXBk+Ny8VsEH4Mh90zmSe1WfYEBjhfkfCkdAuEh4n47OPCnzedo5fjvpD/xb03Vqko1100zHqIRBg58u9N3tsN95lPKaL5yYhJJce/DzsymK2iyo98d8htrXGLTItIOwWwQmbRTr9Vc+K8r8x8dziOAqxC4tzX8u9sc//ulOwwhkbQWlEdbKzcIhn4YNfhTRKrF9bewu5iosZ/cVkzcoJUz7FfC+REDM2TVWfoEf+YccWdYuNhx7YLyNEcdt44cumuY273IWnE7fbwzWNvzlHKymqc84CmS5hAy7ezg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by DB9PR04MB8447.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:55:33 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:55:33 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:00:47 +0800
Subject: [PATCH v7 1/6] media: imx8-isi: Apply RAW output configuration at
 runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-isi_imx952_v6-v7-1-f745c3c4864d@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=10298;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=KVR2L/aOqUNMayCs7Q5B8AuUNS/wzV/nSiSqaTMOet8=;
 b=W5pRWWl7nsvmq1IVoDYZNaWCm9kenYxTpNaIYUxen8rd1BDNgNngBxh1hscn4aWr8BcSn1HFH
 nYdaLy7ce16DMrcwSxzsqUH/bTocwMmSV9Knsiq8xzo99IEsc7qRHgo
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SG2P153CA0036.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::23)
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
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|DB9PR04MB8447:EE_
X-MS-PublicTrafficType: Email
client-request-id: ef9447d9-4a3f-41f2-a43a-5bcd66f6014b
request-id: 899566d2-3741-45ad-6ea5-08df5caa0068
X-MS-Office365-Filtering-Correlation-Id: 899566d2-3741-45ad-6ea5-08df5caa0068
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|261009223027099003|6133799003|3023799007|921020|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5ybP9Aj0ZYjfFFt6paxGTyQS3O/DW5aUMZrAi4a5T29c4i2eHAOBShYG+VdxlfHVc66601JMHe3wK/FhlVJEwlsFMC4fdjhyYRi7jmt/XT14ld9C5aHdXNUwF/vvwIIyfrlMeuAOoInsKjiNbAthFkd6oHZWDzZVKLm54Fy+O16XDto0fTua3jxRjyN3RbX0SO2iWL5o1PT5PGfrxcBCR702LLQCTYozDMOykH39lhii/w+mkolqTDdCDIsiL+xnn68e/bpakDxeeMSBGzUpKf0KaXx+i6NcioZHawpZMsrtQ+TD9djXqMYsSWZXUtb13VEaCLYnWgE8NOwUrEMQR6epRzOVlOItoyPu27oUB3GvhrKr2uUi7CzFisgwWMnT5PNd+ppgTrO1iXdjeofkoOw4N9u0SJ5Ku8Szhg8VnCWD20Chs68mJq3FoTLSBHPbE1bQFv9gHoQTviihd/S+gycAPd08sMxu8IQovzH79ssrzdWuzrIXmRTtF7NoFdOiAPeK/IHpa7KsCppzBvIO9LweFXaI+16t7YP3UHkRovZ+lsoW+FAhpL+AUwlryzARMGu8gDGYPZJqtLz89LeF5G+y4G2+KwIolxTEZLA1fawGabsISc7UJA0qn903+sjgb/MwseQnIocUuNqjIKx/sEhOEqtibJuL1yDyfjSDCMktM/lbqvmqwMnubzmD3wWQ4FxaEEL6OdmOMckkivT44g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0xxakEvbm5iSXdJN3B2WXZ0VjFhQW9XYkhUSE94MzRublZIMjQ3TU5WaWFp?=
 =?utf-8?B?UTNQRVRPMDlZQmNyUUNEdnBCZjlXUGNUSlE1V2ZIUjZxTEdHWWFhK1VkK1B4?=
 =?utf-8?B?eHhWN05IQmZjZmtmUmFtNFZ3OTExQjBpcDJhUWtNaWpYMVBIUmZyemR5bkFJ?=
 =?utf-8?B?Q2M5ZGRmZU82N1JTYVc4a0hKU2RDM252WHVxTklHVGlFZHJkdlQ1WVNySXdP?=
 =?utf-8?B?bnUvSTl3Zm5kN0MzOGp4SVFoY2lBV1pONXhRNGdFU1doSWpoa2tNMmQyZ01T?=
 =?utf-8?B?YThPNkN4ZkVXNVZiUW9EMmNtMTlybjBkQUNEMkpzMEE1NElJK1NtNVE3cCt5?=
 =?utf-8?B?QjZaenhvK2RFdEp1d29jaHd4ZHJnZVRQV3NVUlBBdU81T2gxMGJURlp6UFBV?=
 =?utf-8?B?c0dlZzd0TXgyWmQ3K1BRTVloeW9KbkdQYThmWHM5NmFXS3lqcDBDM3M5M1p4?=
 =?utf-8?B?Tm1oZXkrQkZocE8rY3lvTVNCeURHcVV6ckxtRDJKdmtwQ0QwQmN6NzY5VnNT?=
 =?utf-8?B?SEQ2b2k0MVJHNG5MOHRvM09nbmQ2RDgwUDRKYVBKV3VFTGV6VlZYbCszQ3U2?=
 =?utf-8?B?QTYxNXplZVkwTVkzaGVGMmpZcml5MDhTa0RYOXR0UVZkc0taVkZ1Sm1aQ2E3?=
 =?utf-8?B?YllNWWFlT3hQazROM2ZuR25YZ05mUjlVRG9ySHZKRlBPYTc1bVpZaUt2Tzk2?=
 =?utf-8?B?ZVVqcC9obGdubHFQZEFFeDFFb244RGlXRVkyeE1kZDVXY0N0eURmeUxKeVRk?=
 =?utf-8?B?RFpqOCsyRDNHQmYrY3NLV0VqSWcyRmxqK2hWNTJkbWwwOFU1Y0d6SmEzRG1j?=
 =?utf-8?B?aHJVMmRmbEJTV2RQUUp6RmdvSFhuUktTQ01rVWhnL2lJUTY4NERNci93Sm8v?=
 =?utf-8?B?WnpPLzFBUjJYRXRCTjBPU04zUTZNZ3hDZUpVNWtjQzZ3NXM4SzNhUkdjSDcx?=
 =?utf-8?B?bjNuM29ncEo5NTNHSzZCSDhQd01wQUhoU0twYUVGZFpyT0hOd1lqbEM4cm5F?=
 =?utf-8?B?Uyt3WmQxMlNLZzVLa1dUbW9ESE9MOGNGQm9qSGJjeEI2enR0czZYL0ErMG12?=
 =?utf-8?B?Q2w4VmhxRE54VFdvaTJFUm0wdTE4V3BteDh2TXZGb3EwWUc5MDI2WnhXRTUr?=
 =?utf-8?B?MlZKRTE3L0RKWEVDamdrWkFQZzB5MG9FSUZxREd0V0Flcy8zbjYvRWlwQlpD?=
 =?utf-8?B?U3ExZFVpWXQydGtUdGg1SHZvU0IxaWFadkgzbGdOVnRSdXhseXpsY2tsMjFG?=
 =?utf-8?B?b2pSbXNBVzc5cDUwSkFERXJENEVoYVQ5YmI1Ylg2b1ZrSFd4OHJsUHQyeVZ6?=
 =?utf-8?B?VWtvQnVBcThZM21tNTBDSGJ1SDUyZ1R2ZzJING5kNjRnZFFWZnljYW4zb3RL?=
 =?utf-8?B?SHdhZEFaWTduWC85RERHZW11YzV0NHJEMkpxVnl0N0ErNzFScll6K1RFR0cx?=
 =?utf-8?B?cEtLSjBaSHhhVVBSY25zOStOeE9Gc1FodWxjeHR1RWQrVGVYL3RGbE5KMW9C?=
 =?utf-8?B?cTFDMmxoM21xemQzcERSbzZMNi9KYW5mOVNUTTI4SDRNYVBKbGkzbk8wcFVP?=
 =?utf-8?B?cjhuSnZ1NzdKeDZhNnR5RW1aeG5BNXp0SkdhTUl0ZDk1bHJ2akRWb0IxV09v?=
 =?utf-8?B?ckpOVHVCTktIZmEwUStITWlaOVI5L0xhbWoveUdlZEVhdjIxZUtqOUN4UzZm?=
 =?utf-8?B?MjlmcEM3QkkxTmV6VE1vZ0gzK3p5WVlPL3VtQXN2VGZvcHRudzBSNDErcldO?=
 =?utf-8?B?SnRyVzV6NEFGdFJUR1NoR2svR0xhQ0VuOW44MFJ1OWRMaVk0WlRvK1M4OUtG?=
 =?utf-8?B?am80OWRaSCtpMDdRSGNYeVdrY0tsR05kQTJLVUdXMEg1UExKZURwaU9kRlMx?=
 =?utf-8?B?bkd5NW5qdlN5V29hVXBpTHg0TnJJS2RsNElvalZQL2FWVFVlS05YMVdacXRP?=
 =?utf-8?B?ZjRUWkl6M3BiVEg3NnhHRFp5a0hxaUhZMGI5MVFGekc4MldUYzRZZVhQamkx?=
 =?utf-8?B?YVRMV01BU2dNdFNtcXk0R2JoVWZQcnd6TTBPbE1HdHBEMXRPZGpmd0ZNMTVu?=
 =?utf-8?B?RnJneDdOMmZqMUVRVkZPRjhiWkpueGhON3dLUTZtUkRBa0JPcU00NHNoaG9F?=
 =?utf-8?B?ek5ldFFZUkVJTXNXWGlQMlFkcytqNmVrOWJSOVNTaFg0c2c2ZGVkQnNDdnFY?=
 =?utf-8?B?QlNVSFNudksrMEhxcjRrSGVlTm53WDJwSkdwSWlnM2cySlQvRWllNmliT2NU?=
 =?utf-8?B?Y0JJZlBuQVFJQ2l5Y3I3OFFKeUtobnRaUUFhdEV4ZHhodW5IRmE0V3YxdGg5?=
 =?utf-8?B?bHE5cU1OQlBORXNSS2taZXZBMnJkS1BlMVQxUkh6Yzc2eGZUSUQ2N0xFSCtT?=
 =?utf-8?Q?BRmTHqoxuEWkODKI4U4r5iYtC35DZtvrU6Xx6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 899566d2-3741-45ad-6ea5-08df5caa0068
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:55:33.2367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lqnU7JX8xNUKE6f95lbXA3cRHKdrp0WidlrjowCbE1wg2qrNjF51EiKW6qkDYVB7k11OK/Nx2Z5tRVxCORBzhJV1rFT65ZNjmDUkTfUuFlv+rqN224Sk4WgPpcwbJijl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8447

The format table currently maps RAW10, RAW12 and RAW14 V4L2 formats
to CHNL_IMG_CTRL_FORMAT_RAW16.

On older platforms, the Pixel Link supplies LSB-aligned RAW samples.
The native RAW output modes shift these samples left, whereas V4L2
expects them to be right-aligned in a 16-bit container. Selecting RAW16
passes the samples through without shifting them.

On i.MX95, the Pixel Link supplies MSB-aligned RAW samples, so RAW16
passthrough cannot produce the right-aligned V4L2 formats.

i.MX952 adds selectable alignment to the native RAW10/12/14 output
modes, allowing the ISI to produce the V4L2 layout directly.

Move the RAW output format selection to the hardware configuration path.
This allows platform-specific RAW output requirements to be handled at
runtime, while the format table describes the native RAW formats
supported by the hardware. This separation prepares the driver for newer
ISI generations with different RAW alignment capabilities.

No functional change intended.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v7:
- Explain RAW14 handling and RAW16 passthrough (Laurent).
- Rename the RAW output helper to describe default MSB alignment (Laurent).

Changes in v6:
- Update commit message to explain that RAW16 is no longer suitable for
  newer ISI generations, where RAW alignment requirements differ from older platforms (Laurent).
- Squash the former v5 06/11 RAW14 format definition patch into this patch (Laurent).

Changes in v4:
- New patch
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c  |  7 +++-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    | 13 +++++++
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 40 +++++++++-------------
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index 6aa760ce3605..8a4f980124cf 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -411,13 +411,18 @@ void mxc_isi_channel_set_output_format(struct mxc_isi_pipe *pipe,
 				       struct v4l2_pix_format_mplane *format)
 {
 	u32 val;
+	u32 fmt;
 
 	/* set outbuf format */
 	dev_dbg(pipe->isi->dev, "output format %p4cc", &format->pixelformat);
 
+	fmt = isi_out_raw_default_msb(info->isi_out_format)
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
index c704be882705..08a70147cd47 100644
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
@@ -421,4 +423,15 @@
 /* Channel Input Buffer Extended Address Bits */
 #define CHNL_IN_BUF_XTND_ADDR					0x00b8
 
+/*
+ * Return true for native RAW formats whose valid bits are left-aligned
+ * by default in a 16-bit output word.
+ */
+static inline bool isi_out_raw_default_msb(u32 format)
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

