Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558965;
	b=r8Tdv7uehpNJFtYPMhWfyMtSpGR0ueW5KgKLwnSsJtidP7/LSrX08YUK/gBwX9/hlunA
	 TZRUUigx2WTUu4KZfc1j3joUtvF353eHwbNFh35jYY3wAfHkYM4rwWFwOBi4GKVwS2kj1
	 UjadTELyqE6Ew+8RDpq2KfOWDwY3Pd+0COtTfyS9M04wfl5Xdv0TFBfOeDcgiIJoSmKVC
	 uCRwOvRM2Egh5Z3fUYiKvAhxpK+7tFfXgMYajrRMLk9miQQrsSY9SOF7j/x1hieJsQXIk
	 h8PksE7HyVwZ8kA51KHQxhet2h7jpD+GEOUVI0U3B0cNY+MqOz4L2aSRI3EYa0lrMjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558965;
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
	bh=rmq/IaAQxRVyRIzJppjUTtwRs08Fq8WAjp+YibmxQq8=;
	b=htnjhDv4ZMM4w7T73HRGXDLxldthjXL4BdyqtRvjK36wsrF0YNwDKuT3HnW0DrEJAu2x
	 XUqZ2+XtCw7FIENa7ZESJHOjB3fcj2NMR6u5fWBIBtQkr9YGPUBoYcpzS3vh/XBuo5kVC
	 HnIssm90Uz1CNCDePfa4H5I9cdQTjovSBd/erhFQ8b+YnMOYJ9a9bN+jKqr7/wgeo683f
	 fz0Y1EBoxizBf3uBGSbd6VYBknU9x8NNmT6TPTk5PQOdSvwo+ii4UVW7J2ntLBWRenkg/
	 0zNRjFOHUZc9lNWyYkDLaqJpGeVnt1qIPAoOC6J8Hj+RJYdx0IAKI2QsWOTdmaqE+hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nEVFL8x4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.70
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011070.outbound.protection.outlook.com [52.101.65.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EE8606A6AD
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EE8606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nEVFL8x4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yBogPpCHTkxzAttq6xtd0EHJ1RcmK27nngjIFh7a0TswmDKaIBjn2DwXw34Z2CEklAECLFeBtIIg3JEX4aKaAthPmjwdWaNniNF5h0pGP12cbq/RYTYDlHIvFt/tuq/0g7Jvz6ty1M9frg+bBduDMekEbCpKCiCaNAGXQg/i5SsqLkm2msdPAo7LccRCIJKn/SsFA4ztMdeWgWF7LKD3MFb1KfbfJU2qxsyAlAneZ/9KIeBUQM8GLDMFDlL7QBm0PLmof/iqiHb5qv90bYyit/vndcRdBnYhG4gOcIIu35jBvLCa0KiTRl2XTwzy03/ZgYyCowHWRfYMeMt/g4bvsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rmq/IaAQxRVyRIzJppjUTtwRs08Fq8WAjp+YibmxQq8=;
 b=lZQ45/fKGscCKE51UxfAguMDm4t+6NKdHfBCa/oer0Qr5M2NpvlYiEcRrpTiFVUW2J7ZztIcE3hNxfnBa9iIRhyBcuwpMJ2dU7AUkXkOUd1JiDKJ770Zrmfivsy3MYZahCnk8cW61ICxwnyRr/vEvdytGVTm03W3h9IvwyF0Y4rVt3Yq5B/xVFe9nLQEFvQtZQ79OpAXmvEF6Vp1RpKKqGZszgQOPHEttwqjbZTFqaDSDbNu8Nr8a95uPzoTBz8e04m7zz9JQf2e5qCBdUzbKMobFbaYSyMUD0DScpxlqxc2IKk+E4xWj3zZT59m6aUQUINZAaqX0sU5Nk/Y157r2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rmq/IaAQxRVyRIzJppjUTtwRs08Fq8WAjp+YibmxQq8=;
 b=nEVFL8x44sdOvVUANI8NzqJnfPFP7SCvo9ZnT2xd9Of61Gmu4vYDwBI485si8wikfOvI+RiUtXa31/VRqXX+FZ3//q6vY0d7gFU+yo/683iVJI9wtizOJTD1QYlkJehEtyhRsQiG4ZWosAcR1xeNS9lsdC/Nyt405ycCrNQveS/I/gjBdg/SnmnmPOwTusuPlK476A+eZjap54KADOMonuac3HYl39+R+7xjtPk1Khpkdw/Msaw0fW5VYjYBOCpeJcbRyaVNjS/ksr+piAEoHRICSqKpCtmRTy6JX3JtRifdmTROp6JDMVdH6KMxYnDpCyZVBdSiNx+SgggPSSZzrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by PR3PR04MB7340.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:56:00 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:56:00 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:00:51 +0800
Subject: [PATCH v7 5/6] media: imx8-isi: Add i.MX952 ISI support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-isi_imx952_v6-v7-5-f745c3c4864d@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=3889;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=jXVe/Qog7OGbu3gdnEgt4QSVUkZUPidNegOu7SpCa1w=;
 b=DSucs3438knBEaTUYJLAhUZ0GCbl7qQdSqL9EqU0yC7XvEe/JnPX9hIuwdCMMauhHuQc0zR/0
 roekZ68CM+/Aym4ikW4RQmsRdfDRQK6gqx0eh99ijq3x/TjSc5t9fAe
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI2PR02CA0025.apcprd02.prod.outlook.com
 (2603:1096:4:195::21) To DB8PR04MB6667.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|PR3PR04MB7340:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0fb1d976-ef6a-4ed9-9742-f3eefb3ec545
request-id: 092b1333-1dfd-4606-dc28-08df5caa1074
X-MS-Office365-Filtering-Correlation-Id: 092b1333-1dfd-4606-dc28-08df5caa1074
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|22082099003|18002099003|921020|10067099003|261022105027099003|261022115727099003|261021121427099003|261009223027099003|261021123027099003|261022113327099003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Adq9NgWKfUrQlhjENtQQwgqPpuJnwxWs5rEMprpW9qOULSKp4eTCh1/IdvVtgwvRO4oLGJvbM4k7HUrvK7SAsUBEo5BZeC0REUZQepJ259/7nlKTA+HaIOBKO59DPCPv172VOCzr470wQX6lCrj5nXsk8IFXfCR992pOEdVXl3xU7CTAkRBJk6K+EM2SJ0qbcQ28FYPbJIgyB1WAu4voctDKQIS9MzpHfu+U6J/QdbIC59Xng2sQ4FRnqIcbPKB9TIV5EypnPnrjK31UanZ5O6YArFahGeKjO3ufNUgSETFUxH34KTw5kv84sMOt17MI5O+5vK61S6WxbIVfEOlV6MH5sZa/UEJoWlzii9A3iRDheu45TaMlXWDXEF26gAsGwwsEaHtYtdeGN0pDoDVsBy/jMYz8/P6WNLCQR540mtazOlFWOESH4otjHgxiVIn8OiRTf5ImKV65BQEAM4nE182xHNsnAvVU315J2bd+vzZ1SWmsIxTHb3P4P5dqyb9S70bgx+6RJSugyKPtFxJWDmz/iNWCzpryrYr5LbndPEyqwyAXKsFt6VJcNCigeVhnQ6ufyouPHNjG26BKLf9ytR3vd8HvJxjxPtVjUpFxjx8YQWdrHtJwAMMRgYrnEqgi7rqd9sKBtMnzTd8VxqaLlaDkCD6WoktULpmu0gVLwtTxI0lusHCPZUjq8TfxbAe68OGD5+9FUrYO/yCWC8wQgg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(22082099003)(18002099003)(921020)(10067099003)(261022105027099003)(261022115727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RW1VVDN4ME11MlR5VFFoU0pLNENGSjFjZGc1L2oxOHlSSkdxV1VGTzJlbEFQ?=
 =?utf-8?B?aWJMOHNCUk9nOXkyQnlYTUdGcHZmTVpLR0VhZHRKeW13TEdzdmFDWVF3dTJu?=
 =?utf-8?B?cVZwM3lueUpwSFFCUkNkb3cvazYwU2orUllNUVQ2TU9KcU9VaTEzcTJlRWp2?=
 =?utf-8?B?bWhtNkFYajhVNlAzNEpTQnpiZ0lBLzF6VWhCM2VoMUIva0ZwRU5mVDhvNHlq?=
 =?utf-8?B?QjJGdjF6bHY1OTdsWSs4OVR5eTcyV0tobFcwa3lVdDk5RnFXcFVERnZNY1M1?=
 =?utf-8?B?cWZYK2dxOWpNRlU1cGlFWTljRVVEUi8wbVBDT0pjMzdGRjR0YStNRnpLSWpQ?=
 =?utf-8?B?d1IyaElpdzdqZFY2b0Z3UVZUYk0vQkQvdS85MDh1Mktzcnk4SW9RQkpVOEZH?=
 =?utf-8?B?YXhlWitFMzJPWGhXV25GOWZQQVd2VWxXamUzUXVyR2ZSYzlwOURockIwQ2Fo?=
 =?utf-8?B?SzdUNlp6RS9MUmFKL0RLazltaHVNUWZCREFsVXZSbVE3V3Nid0FSbFV4Sy93?=
 =?utf-8?B?MjlpckNCdGV6ZWdEVjFHVDErV0xVYU1HWUpzYXJLdGJsd1lDU2p0TTZDUGp0?=
 =?utf-8?B?S3lXakZCTmhQbjRYZnowWEs0V0pKL0M2b2hDOFZEcm5HSCsyaktTdXc4N3RQ?=
 =?utf-8?B?RklNZ1ZTWXcybDRXeTBGOTZ0Z2xRS3U4NUFVUUx5Vy9mRGtoMEx3akxsR1Ey?=
 =?utf-8?B?S3ZqMnk2bkx3MG5ycGF0RHBJSHhGckhjVE1XYUFOTFRxYkxnWGhCVnU3VDFl?=
 =?utf-8?B?WUFIMTdYcDJRbWM5ZkFxdllkU01JZ1Ivd1gyd0VVUTdtYlNiL2dCMXRlcUNs?=
 =?utf-8?B?QngxOXEyTy9OK1hvT3FkV2IwY29HcVNtLzhTM3lsTnBXeWExQ2hCblhodUw3?=
 =?utf-8?B?cDJrWjRwcHptMzV6OEIxdlNIOXBIZkhuMStNTUNzZDBGUWlMbzdPQWM4eW0v?=
 =?utf-8?B?cHdiWjhOYTRmN3ozRUl0dklPa0J1MlJmaVJ4bVlmNFg1WU90dEJuR2ZiVU9S?=
 =?utf-8?B?TXoxb3JDakg5N29XNWZwSHBBY3RNbWdlNW80eDBFcmcya2ZUOVR3L1UwejZ1?=
 =?utf-8?B?MmppWUdwMVcxSSsxLzJoOXFHTWtPcks4eHdPcDZ4MGQza0VhZnhVL0VPMkY3?=
 =?utf-8?B?MVFUenZrazd3RTM4M1l4bzIyaG8wRW5Cam1YQ29nYU12Y3o4N1RpMUdVbGlt?=
 =?utf-8?B?WWgveGRaeEpZOU9jQjhEcHFienJSWDZDU3Nla0R2dkR3eUN5MEtTc0llVDNC?=
 =?utf-8?B?MFNTWnNhalc2UVVLMCtma0NKVTlxR2ZlTHlrU3AzUzk4S1pya1dhOWYrU2pl?=
 =?utf-8?B?U0FDcDJvcTB4cGx6NUxGQWhoVWxGRnFTTVJPaDBJak5wN2hieXNGSWJibWdT?=
 =?utf-8?B?RTVqbnRzZ0RnUWVPL1pxUGNwSG5oZGtVMThyUysvc3ZHS3F3WlFwRkVjYUdt?=
 =?utf-8?B?b3gzNnpPRUovSTVyc1k4VjlzVlBKb1Q5VGJJWFZtOVNQanBsS1lCWFp1bVVF?=
 =?utf-8?B?VWV2cHROMC81dzBHeWtDQjhPUE1jVjcvcWxyTGdmMFh1UUN1VGYweWRBWUFs?=
 =?utf-8?B?Y2U2TDhTNmVvVnZadWphWHl5WWpYekNqcnZ3ZHh0Tk9vbmI5RHViRXh6dGdQ?=
 =?utf-8?B?SmhCY1dQWEx6TFdCTjNNWG1uV1l3MzZCZXBMaTRVVXlHV1ZlMEpZQ0NCdDUr?=
 =?utf-8?B?d0RzeWgvbVlrZHBNd2o5RUExT2xYUnhQOHhUN3F6U2xBRkh2SWd1RFJhU2NP?=
 =?utf-8?B?V1pnbHUzdDMxenptVGhrTFgwUkJ4cTNpUE56RGl2dkxOakJRUDRBOEhyS2Ji?=
 =?utf-8?B?L2NkZC94RUxtbzVwb2pYdkhuMEVTTElqV2lMWXdZWWRBS3Q4bmJSRHRQY0M2?=
 =?utf-8?B?RVdTdzZ0OGhJN0RwTStxdkVadHVWcTVDMGVncWdsd1BQZzJoVlNvN1JObUlv?=
 =?utf-8?B?NkRrc1cxYVc2SS9FVUowdW44YWFXcXMzeitPS2NHYUZJOTRIOEw0SzlMZGIz?=
 =?utf-8?B?WUZKVUNmN3NKU2txeE9mZG9zcEgvOWdOMGVuN1hJajM0ZDJldkVtYnRkSVBD?=
 =?utf-8?B?K01tRC9UNXpIQmU4YVBxbjNlRnJjWWhzeUVmR09jMnF5Q3ZsN21aU3d0Z2lx?=
 =?utf-8?B?NUxBYS80YUtIS1FSdmlBMFoxSjFYaU5EVFdja0ZFanV6YXBMWXUrZzArNUZk?=
 =?utf-8?B?eFpnSitXbzhiVE42S0dVU3VYcU5iMHgwQmZNeHpUN3AzYVdkOW1ZWVBGY0Z1?=
 =?utf-8?B?a1ZDcTFKNm5LeEdDN0N3TlF5b2hzbzVPZzE1U2x3d2IwSnN6VVFIbVJvQm9j?=
 =?utf-8?B?ZjdCYUxQdGxVSEtFYW1TanVrWHdTUFBxTndOK0ozQ2xXaGc5L3krNURmdXVa?=
 =?utf-8?Q?YaGXbYnNF1pcwQJNSVS4KwNvit4Lm/AVrgpEx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 092b1333-1dfd-4606-dc28-08df5caa1074
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:56:00.2733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nL81FnjhQ4ryTuItqHTwoQWIqD0cLMbFW2FB4hwyw/NVCPyJMkRqEvXWFp1Q7rbEBjS8F+TA6U/hr0Aq/ainxlub1Gog/qscmCJg3ZRNWheQz70mv86wR6rtpve6oGZW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7340

The i.MX952 ISI is reused from the i.MX95 ISI with a minor silicon
revision. It can process up to 8 image sources simultaneously and
obtain image data from up to 4 pixel link sources.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v7:
- Restore this as a standalone platform support patch.

Changes in v6:
- Update register field comments to include i.MX952 support (Laurent)

Changes in v3:
- Extend mask globally instead of per-platform (Laurent)
- Add Reviewed-by tag from Frank
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 13 +++++++++++++
 drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h |  1 +
 drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h |  6 +++---
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
index 5effd0917fd7..645d3e357aba 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
@@ -384,6 +384,18 @@ static const struct mxc_isi_plat_data mxc_imx95_data = {
 	.has_36bit_dma		= true,
 };
 
+static const struct mxc_isi_plat_data mxc_imx952_data = {
+	.model			= MXC_ISI_IMX952,
+	.num_ports		= 4,
+	.num_channels		= 8,
+	.num_vc			= 8,
+	.reg_offset		= 0x10000,
+	.ier_reg		= &mxc_imx8_isi_ier_v2,
+	.set_thd		= &mxc_imx8_isi_thd_v1,
+	.buf_active_reverse	= true,
+	.has_36bit_dma		= true,
+};
+
 /* -----------------------------------------------------------------------------
  * Power management
  */
@@ -575,6 +587,7 @@ static const struct of_device_id mxc_isi_of_match[] = {
 	{ .compatible = "fsl,imx91-isi", .data = &mxc_imx91_data },
 	{ .compatible = "fsl,imx93-isi", .data = &mxc_imx93_data },
 	{ .compatible = "fsl,imx95-isi", .data = &mxc_imx95_data },
+	{ .compatible = "fsl,imx952-isi", .data = &mxc_imx952_data },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, mxc_isi_of_match);
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
index c5cceff67dd6..250e9d929a47 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
@@ -164,6 +164,7 @@ enum model {
 	MXC_ISI_IMX91,
 	MXC_ISI_IMX93,
 	MXC_ISI_IMX95,
+	MXC_ISI_IMX952,
 };
 
 struct mxc_isi_plat_data {
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index 17a7cc108f95..d8684bfd9ce2 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -20,10 +20,10 @@
 #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
 #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
 #define CHNL_CTRL_SW_RST					BIT(24)
-#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
+#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95,952} */
 /*
  * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
- * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only
+ * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX{95,952} only
  */
 #define CHNL_CTRL_BLANK_PXL(n)					FIELD_PREP(GENMASK(23, 16), (n))
 #define CHNL_CTRL_VC_ID_1(n)					FIELD_PREP(BIT(16), (n))
@@ -90,7 +90,7 @@
 #define CHNL_IMG_CTRL_FORMAT_YUV420_3P10P			0x3a
 #define CHNL_IMG_CTRL_FORMAT_YUV420_2P12			0x3d
 #define CHNL_IMG_CTRL_FORMAT_YUV420_3P12			0x3e
-#define CHNL_IMG_CTRL_FORMAT_RAW14				0x41	/* i.MX{8ULP,91,93,95} */
+#define CHNL_IMG_CTRL_FORMAT_RAW14				0x41	/* i.MX{8ULP,91,93,95,952}, used on i.MX952 only */
 
 #define CHNL_IMG_CTRL_GBL_ALPHA_VAL(n)				((n) << 16)
 #define CHNL_IMG_CTRL_GBL_ALPHA_VAL_MASK			GENMASK(23, 16)

-- 
2.34.1

