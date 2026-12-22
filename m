Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930789;
	b=E584tnr8j/4bneaITSDJwWDFnKtfl7APTgLLgqAQoEuL/PNkXkSW7DKKQvViCBd8UTVi
	 ZZP1bUsVpoUv3ovxfC46Ql6GX5kg75OKouha9mnut3p2BkMqkGXKqG1DbTrhZz2n1ZZ+1
	 twywZDdD8jiMl0Ns1H1ivKd7QYeNCT2T3BjBRlXknxbgzdLAYMkfh4KZsE1DSgwBJQaNh
	 5sbCWkwqkKlNH7YQHAqQmdenJlnmVtqGRmMaBbM2aTvc5VKLULBwvrMuMuIP4l5hFtCXc
	 WK2Sy2q2iFetKvjqdrudRFciwZ5ZJJvX4Li2gcl2HM9Kg0obJ1wP+8V64UOM13ftm6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930789;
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
	bh=vJYNpAvQUqn+AG38Wl8OfFp0T9PAVKkEWMlU/Naz0DQ=;
	b=2s69X78x9FQsZu4GnPVZibxqD9pu3EKCQAkKXz82PN4aoY/vhqM/zR5Z6iVs1Wm8IBUC
	 y/NmEdj9LpxyO4kAEKuJEs357nhWZVhCcKfk01zVSK95tMHO2l2F66VcZIP3CPHzVd2L6
	 OJq3GepMGOGl+F5hJ2+b8U/lBL4VTRi5SY71L47e7f0qhOTJ1rKY6L9bHctgbWUF2jSIl
	 dTqSX6rnX75LMNCJjj8C2v5fRq5Chg3PO662O+DSucs/JtrncVcIPxd4Thg+ay2gY9/Ne
	 qobbKqJP+4UKQLT4kCVwLbz9tuScz0F5gAOrSrR7BQkY+M6zFPy4GSI9LpBrADkDc7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZEwnzU1L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.13
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011013.outbound.protection.outlook.com [52.101.65.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2AA606A338
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 09:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2AA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZEwnzU1L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JpzN+IeP16zDRUDbI1KsHsfDcUiNhJFLZUdJSZno0O4xvBL5QTmyy8NOa2S12STEF2D51sAy/byMNdrQ95lhDB71iY0Dv3ts/oK6Vd+C51tghhnpkNCFVO8mYuADbvXKM5wrE2o0kOx1r1yuutGLAYx4V4p8dQ08TjAirLG3h+58AEnqhbWytmJWdsHv3pmdKXnjtvzBK+78uFrAXaCWPzb92dvqVHkV1wfquB4+5q5LFJ2G0h2BzwF0v3oo/8ImiMy3AdEBmjEvu5+5u2j0OwQC7o4doM2/lTO1m3R6rz8lJEFFYRc+/FiAsEYeKs5pyqdvNqU1gVf70DSAsOvVIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vJYNpAvQUqn+AG38Wl8OfFp0T9PAVKkEWMlU/Naz0DQ=;
 b=jqRfzJQUQ8ZsEqxeEoBikv9E7fyigFtNEv9fh+zuWQgOKXb8RzgNadBrfe39rmfty4NCi9qh4SgIwHdp4r3fBMteP0ZG7D7wr6SKWnmkfXy/4WGSCCwIbBQxvV5f5KSQYg93hd8uDX8QPF4GFTTYpaWx7tymEAEkwv7X1Iifxcb0JTMTCqp5g+coKHLIwDzilsieWErkWLAS1/B2QfP3/ruwzkdynxGXagEprGuSaLujk3pnYy2xkQrxCCQzRimkJpD2fYus5WZ1ArBlNAF8WKLIVgqqPX1pPEe+2KhYaAapVjkxxTlQ5DnQMf6ZE+izXS11k5VOChrY9/p/a3L14g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vJYNpAvQUqn+AG38Wl8OfFp0T9PAVKkEWMlU/Naz0DQ=;
 b=ZEwnzU1LTHwOSKbd9SjKvacxQEBesXobTP50aXNG4qc+HlNqyQOaxURk4DSe5l/6/C6YfzkfFJnPIdlqK3nTWIp3tTNbExcQAi/EqLem81Zev1jp+RB4iOtWnqEID8AdvR/nzc1DyoM+i86h2iKOIIc0ah/l2AA/RDSowQeevk3FswQyekv+h0c4Ri+t8wBuWrtj+dKA+XZQEhEY/SJayyIJTRctJsmg8zdOt5tw6M/cv87YoLpM7Z0EllXfb1KbQL1dpU+xxhG4JmZv/Y2va4V/vUttQ05PFTNcwIL4Pypk+D/xN829lqAR8outSuMjcUZBCzPWED9VUXbwOLrvKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by AS4PR04MB9649.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 09:13:05 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:13:05 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 22 Dec 2026 17:14:58 +0800
Subject: [PATCH v2 2/3] arm64: dts: imx8qm-mek: Describe the PCIe M.2 Key E
 connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-m2-v2-2-32493e4070a1@nxp.com>
References: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
In-Reply-To: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930928; l=3227;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=ex2vFVHJLTdC/o4UzkYSok6mmyaJIt0n1UTdyxTMp+k=;
 b=fuvakV1oPg95UtYJLtYiI/cta2DuQ0NOZ9JWwJV94Wr09EbTw7PMU8e88SGid0Fry0mgmHpMM
 LaXgRRftH2qA52Y5mR81wDeJF8KU7HsWqam+qT7+iaGMuLVmlKMZZPC
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2PR02CA0172.apcprd02.prod.outlook.com
 (2603:1096:4:181::19) To VI2PR04MB11276.eurprd04.prod.outlook.com
 (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|AS4PR04MB9649:EE_
X-MS-PublicTrafficType: Email
client-request-id: 13863bdf-9a12-401b-a56d-153a88b08f18
request-id: d1d1d0e2-03b0-4ca1-d91e-08df600bba7c
X-MS-Office365-Filtering-Correlation-Id: d1d1d0e2-03b0-4ca1-d91e-08df600bba7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|22082099003|18002099003|10067099003|261026121527099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	xwwkSfQqmKwxUztycaWgT81WvudEjbinA58zDRULB1tol3pNtX8o7nA/6/KqmhBzXY/w68IcejAYR4nsbChDHMPnSXNala+DaqogGtdIAjraBZFge1yIfa4lkuHx4B1Gzcb35idVxLlpVkDmLk2IO9MGFtd+Ht3PmAjR9EMLHS4uPQjKnAWm4c1w3ejY++VhfHYTUvgDdItEYWpj4Zn0SQaZNtghBpVO7NVonVOTYHCZ5pMscMkLyme1cvFdkPK2tXNaIVJtBqDzlDHJUj0Sy1HmnW1T/xxkuBPyy4PoF8kUT6LrOt9oBxpVPjY8Kf9nM8r82ok5afTZA8CD1DVmtCfpot7jjijU9m0SbaZYHjKkzZX8TNMOV3GVQwlepsxqnDVgxSIR++ozTcw/dDen3p+4TZmQy3adJdENuL4376ZYe9QUuMBs6wV63LRfOE7yMoTzm4Js5mzSGle20fGubIrmKnpfa+voUTDtUZGdbKj2CVVHl2xiJUoF3Ep9GVoO9xuSs5BFmqnBzr8WR9ZtFVbzsIx3tdwMEevDlGYKzhwwlhuvbMIdR6JL83b0Q0btSd7YQP3uGj+2U/0jQrxxZdRsgNLmrjJ6n0Mkm9XGtVhdd5F/qgUYHqAR/Eri7XPQAU9h2dfrMCpVtiGM/7JOYW7I7F0I+5f/7Ui9SKG3Ddg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V084QVljcnhGbmJzTVROTFAya0dMV3FhWCsrTUtzblhHY1BBaTF6LzFqMllG?=
 =?utf-8?B?K1IrK0FtY1VpTk12Um5pYmFyaGdobVQ1bDQ1SENiNXYxY0w5NndWd0g4TWRM?=
 =?utf-8?B?YnhSWW5iVlFPdUl3aFRrdDkrb21waGZydURiN0Rlb0NUNSswYzMrWUV6QmxC?=
 =?utf-8?B?aFZrYVpsckd5OGs4bUhrNFFrUzI3YUQ5K1pCM2laSFFzK3B5SWJaZGU4U3B2?=
 =?utf-8?B?dS9heWMxZEp3T1A4T3lsbWR2czc2aTM2emRNKy9rbXJ5TXkzbnlVbytTbUhM?=
 =?utf-8?B?V0hlWlFOaDF2OG1EdkNiMDg1Smozb3JsamZlaVduR2hrMHFLTDl6QStOZTRU?=
 =?utf-8?B?YlVPZ0hqWFllS1JPYXFOc3Qxck9jNVVOZi9lMXZ6c1c0OGh6aXhxQ2J3QTlW?=
 =?utf-8?B?amloYWZRY0tlM1NnejJadXpidlByUUF6TWNvVnQ0Zm5TbVFMWlIwNlYzWi9W?=
 =?utf-8?B?TkplY3FZMXQydzVwdEtldFFKNnZkVkVaQ2txYmdyVURnMlNRblppU0p2QzdW?=
 =?utf-8?B?NnpjUGl0MGpkbmVQai9NclNBOHFsd21SSVd6Y253bW4xMnBMZzdhWVZyMVVt?=
 =?utf-8?B?amJta2lKOUZFSkFNV1pxNHA0MmZXeVhFK2RhcUVNOW1ReHF4aE45OWROR05R?=
 =?utf-8?B?d3RsU2EyckgwVjNKNUVndWJhWGY5bGMrall6WVhRcmhZeE9PZGh2SlZ2aXAw?=
 =?utf-8?B?WDJIWTNhZmdMb2h5b1hRVStQdDhsdEUvcEppenBIMHhIM2NEUmRDZHdoSkJv?=
 =?utf-8?B?THNuV05hc1JVYjhXMUdtM25IYjRRTWlGRFI2QTN1WVBsdnY0UTZ5K0lRMkYv?=
 =?utf-8?B?N2ZzZmJYeHRhd2wvaXM4MnhMa2U1d0ZCMW12S3hHRmRhaWo4UUttTzA2WTBV?=
 =?utf-8?B?WjNkZlJXUXhhdlc5ejI5bFR5em1jRFBKTm03ZEhiMkJ3VDRtRlhvY0pWMzVG?=
 =?utf-8?B?bTZncmtlQXhDRGV3QU1jY2ZzVzQ2enBENnFGSVpWNVE0dWRNbFV2QUdJSFVZ?=
 =?utf-8?B?STh3VUc0UVVQdEVVdjI2MjFJMkdSL2pyMVZweTZsR0x0elJOc3VGMktENTlK?=
 =?utf-8?B?b3BScC8rUXlOdCsxUDdFbHQ2VFMvWWdyMWp5WUY3ZDQ4eVBIZk9saVBYVlUx?=
 =?utf-8?B?Znc4N3NZOXpSMEFrVVZLK1NXdURPUThPc3BCbkU0M0RFVUVOdDQzc2l4cnRN?=
 =?utf-8?B?L0ZiZm43eTUzQlJYd0UyQ3FuTCthRkFpVmlLaUZMbkFlYXJwNzVsb3E3NStF?=
 =?utf-8?B?eW9HUXJXcWVxdThhOVROUGYwM3FVU1ZiNXljRGRCalYrUlRWN3phaUJZTU9D?=
 =?utf-8?B?MEFGWXROYTVySDd2QUozdE1rTTVKZ0hpNXppVzQ4TS9LdDJ3V0JaY3FRMzMr?=
 =?utf-8?B?MjdNL2xLOC9Tcml3dDQrREtXL3BPYWtPUnpQbklMSm45RC9NTFpTRDI3S3NN?=
 =?utf-8?B?aVBzaTdzRnZoQXhsQ0wyKzRvRkgwRENocHZxUXR1SXR1WlJBL2J1TTg3bDNo?=
 =?utf-8?B?RVZFVUx1YVBOOTlXU0RIRkxtWHd2MUFBNldOZk8vUkdyNFdqdnoyVm92d3J4?=
 =?utf-8?B?dHN6SU5UcTdBdmtSbXIydEZhSlFNbzFJWnNla0ZTTHBFdk4wWHBsTVZrbVVr?=
 =?utf-8?B?MWFCbjB2V3ZYZUxxUW1GRnY0cVNVYkFkNkkzb3hWZXh0dEtodCtEVjZlbjBh?=
 =?utf-8?B?RzQwdDZGSHV0UFN3N2Y2a1NEUkEvY25FS1piMk4rd0VrSTN2bE9QOGs4MjJB?=
 =?utf-8?B?QjRnT1B1VlVQcXlQVm1tcjZJOC9CZFJ4ZVRhYUMvaWNrU0pFa2F0R3ZsZUc2?=
 =?utf-8?B?SGw2MnpkbnRaZ1lWSGFFV0JKTWtGcjE4bmpQa3AvYXBJclJiOVJmYnlGSHo2?=
 =?utf-8?B?MTJYMTg1OEpaMFBpOU1jMEtGVk9Kc2Z0dHNLallpbjdjYmF0blRRVHdkZWVM?=
 =?utf-8?B?Y0FJNjhSN21jbjhzd1IwU2hSa3hqcWd3dDVIZEFNY0xwQklUeUZvNC9PdVVN?=
 =?utf-8?B?NUdFdW5BYWdlbE1zVGV6M1orUzVrenVnR2xNNXpBTk1RM2FnVHdnTUxoU1N1?=
 =?utf-8?B?VDlHUjRBNERkcEdtSytJaHRuOXJ6cnN4Y21MWFBxV1RaMFoxcjNoYTRyYkdY?=
 =?utf-8?B?TnViakNxcU4rQ0UySnVWR2V0MW9oZ2dYMXNJY2h6K2hHSzZDQ3AzeDlqcGJZ?=
 =?utf-8?B?Z2lNa3Z3ZUszUGY4eDBMbmtKVGpSZzF2TzNIQ0ZyZGRicUVDeUxVbVdzVjdW?=
 =?utf-8?B?V282aTlZbVB4eGZBMllmbGY4WWJJY0hyOWw5M0M2MWpPOVUrOTRGbkZlTjcx?=
 =?utf-8?B?Vk56ckdZMkhraEVMTkYzT3NNeHozNS80bDJDU0JmUTJGZXN0RWdsbFZmSzFs?=
 =?utf-8?Q?TtXtjEc1K9SP30o9eLCVGdwc8eLsGEaZS07iw?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1d1d0e2-03b0-4ca1-d91e-08df600bba7c
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:12:40.2142
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Tgh1+ZzIYu7fMMgLAKguM1WTn6/K5/gx+eYxHvaDywue/uqtnGwux/5ZQ6B9mC/Ft8daxt0n57mvbzweaQpPqDxr/AXXZv31m1QC0J38JKuKa0EZNPVOSrTy5b8A+G5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9649

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8QM-MEK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe a Root Port and
LPUART1 nodes through graph port/endpoint.

The M.2 Key E connector is powered by a 3.3V fixed regulator
(reg_3v3) on board.

Known other user (U-Boot) doesn't enable PCIe for the i.MX8QM-MEK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts | 63 ++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek.dts b/arch/arm64/boot/dts/freescale/imx8qm-mek.dts
index 613130cbc847..2f1e2da32baa 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek.dts
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek.dts
@@ -22,6 +22,41 @@ memory@80000000 {
 		reg = <0x00000000 0x80000000 0 0x40000000>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		pinctrl-0 = <&pinctrl_pciea_reg>;
+		pinctrl-names = "default";
+		vpcie3v3-supply = <&reg_3v3>;
+		w-disable1-gpios = <&lsio_gpio1 13 GPIO_ACTIVE_LOW>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pciea_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&lpuart1_ep>;
+				};
+			};
+		};
+	};
+
 	xtal24m: clock-xtal24m {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
@@ -310,17 +345,6 @@ reg_can2_stby: regulator-can2-stby {
 		vin-supply = <&reg_can2_en>;
 	};
 
-	reg_pciea: regulator-pcie {
-		compatible = "regulator-fixed";
-		pinctrl-0 = <&pinctrl_pciea_reg>;
-		pinctrl-names = "default";
-		regulator-max-microvolt = <3300000>;
-		regulator-min-microvolt = <3300000>;
-		regulator-name = "mpcie_3v3";
-		gpio = <&lsio_gpio1 13 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-	};
-
 	reg_usb_otg1_vbus: regulator-usbotg1-vbus {
 		compatible = "regulator-fixed";
 		regulator-name = "usb_otg1_vbus";
@@ -708,8 +732,10 @@ &lpuart1 {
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
 
@@ -802,17 +828,18 @@ &pciea {
 	pinctrl-names = "default";
 	/* This property is deprecated, use reset-gpios from the Root Port node. */
 	reset-gpio = <&lsio_gpio4 29 GPIO_ACTIVE_LOW>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pciea>;
-	vpcie3v3aux-supply = <&reg_pciea>;
 	supports-clkreq;
 	status = "okay";
 };
 
 &pciea_port0 {
 	reset-gpios = <&lsio_gpio4 29 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pciea>;
-	vpcie3v3aux-supply = <&reg_pciea>;
+
+	port {
+		pciea_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &pcieb {

-- 
2.50.1

