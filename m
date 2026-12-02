Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248618;
	b=Ld7WiX+gypUnTWC2WUhTOhlqpU5JWtEpIwR2zHLtP8EhwO/DA0TRmhrG1Y5F1iA1gmu6
	 TgLgKgJhN2RHoYhZGdKjI5SCEiq/2rO2AVOIAkhrHY57AK4wQznj5ogNZDbQHnY/iiT5P
	 DngODEDZkk/6eblMGaahtfV5mtsTzituw58Z+hXCeYQEBaleu971cnNcD3A0Zy9v9QOda
	 JW35kWWjP6H+osdcgKbiALrAeSEbRV8s/diIKAc+S+YbVtVig79Me1b3J+lwQCN9ihkRz
	 2J4O2SbgKhxfK++KdA+T+UmqVWjaB/3QIObiWDTHI9TKQQBMTe97530bazEvdLTuomw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248618;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=QSnba9Dio6NdpAQgXk+EZ3uQD1/mI4TjV4AcEtxBumI=;
	b=sjRlpdT/fwJQwxxnNsWoXxEXIom9yyFJPZyiw7D2PxDrhzxYpyalNhVFbgy0IeuokYQ9
	 XphnIbJzbMNfgtKZQuxZroqSDQ5dpZLbJ5mm/uA9OTE5gUx0RnSzwOtRoEIa2aj16bKaF
	 dp6CKCJM0e5odzTbVjFdOGUYsNWgqnr2cHRv1ksE9/mSNhuXGFDAviomUCode4H8j/m2J
	 8GKtZaEd4VvBYEt8DS2+celxzX78Oo3h5k1EDCsvEchduieMlsffood+Pcnf2em4Zynbe
	 81tlaZwIEkPhRZftmJhclxgzGUYZYH/JXElk5Y9DS3W8sFxa2Sa3QBGr/cHY+GAoodQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wZkz5oSk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.48
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011048.outbound.protection.outlook.com [52.101.65.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A6B606A332
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 21:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A6B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wZkz5oSk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kk5svuOBNL93dtRZ60keHDAS7+L37zdnwAtDuHPQEY+oZVBGGBbPk6e0qk1euT/WB0/l54cak8qRCspnkODA6it/KO3R5OFtD91HOiMe7E63/Ij4a5dx6V6lJlA45x1mzZ3lIh7QO/JhMZdrWwzpafYjjTE9RDehFUHZkz4B5ui3ENjjjH4kFF2zHHbnmbL7HlPk91vzuVk78j05SldfhQmegyXDmAg5bkr1N+TyoV2D+Ix2YMnRDlkcogdt0rIv5BZ7coYwZEC1BZvecG55IeUp8MQPBLKVEBRiumXzDr60pfKvv9WsNIemeeW0SIHxGpnH01SdgA25M+wxZqPOXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSnba9Dio6NdpAQgXk+EZ3uQD1/mI4TjV4AcEtxBumI=;
 b=SvjtZT7AjPH5JA9/hf8kw0ornquGHayf3XAkUd/tV8O09wN25+WVKQSl3AiqsHpG8WkyptMQ7thVr4tAQ6kv1w5M1Nds/tivSEJZMUjdnfCnSjQniiQXyh/wSFLzpUbQI5A4L+zRrJ03xMSxL2bJvYT/BmgkUr7GwU9AS24AciFSlHzucdIKEOZmj5aFA95qk0ipnZDFtd7uIj4mfLiHSCpzZnFORcDFk7YTHoNK//bq0FhkBN1UAOy/HSFbgUeWohmOrdMOBsFva3Y55v3A+XOi/KYTUZ1vWpKnsr2CdQ9w/+Pz04+PZwob3xASXH8o5KV8kD64osMSxcRvE8O4zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSnba9Dio6NdpAQgXk+EZ3uQD1/mI4TjV4AcEtxBumI=;
 b=wZkz5oSkmdRrPCHQnjR+J3QRSQDrh5f15Gk/tkwVtRutqR4L3/YCAXENtFc52DtE5jYld480gkSvkWd3gqXTVl7n6py4mFnybDB3N6zDCBSJ8GWv8WdDHQitozCbi49wq3NLvoUG2XfFzT/w3lGCLbBgqtveETfxbSyZauAmjKlRab6yMx7m8DUGq8ZoXVvlc1+gl6Ozp+fC9mgdQqI+pPygb2Hg1O3hezOdqMv7rn7f/6jCYkpuBiTsgyyDZ990/TIWK81Q0v06tjVSsJ412fOQVHgJK7mYuWhTfTir3DLcPK2FFFjAtpOVY+lW2rWQqF5kaQraypPJ9TtdgPDNuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA9PR04MB102108.eurprd04.prod.outlook.com (2603:10a6:250:101::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 21:56:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:56:54 +0000
From: Frank.Li@oss.nxp.com
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Vitor Soares <ivitro@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
Date: Wed,  2 Dec 2026 16:56:47 -0500
Message-ID: <179624859438.67673.6852430442798821308.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201083839.25423-2-ivitro@gmail.com>
References: <20261201083839.25423-2-ivitro@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH0PR07CA0059.namprd07.prod.outlook.com
 (2603:10b6:510:e::34) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA9PR04MB102108:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d4b7ca2-45c0-4e8f-c6a8-08df50bf2d87
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|10067099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	GHpRnMv1jC1rLhhD/4IzE8RNZLVBLqfFJRKLKRwS9szaUYJcXY40vqmtTVbWQZSman/Zqj0l6PZMAxuzTBcuKaTHOBLsr24MPJdANyAkDzpM64bkCVTWxXGRkS2vHy2t+1uVI9WX15eiAlrdMcFlbYAHpCG/ivBBN11Nvi+hmXxAd6+X4ayASHwIxTd6AoxGBEbdDDyeFtupSOqu/OeUtGz0UcK1AYyG1PB5CPON0K+VCCgKxeC0Cbk1HYOmz+zJiV1XEz93sjaxFaDFaAG9WiXRZJ5O8/n1Ft8uRAHDB4I80+Rq+zSDMfi0Fk7Edgeqp7IMBczdGto3lk5xfpmkCMNuQTdV2+tueC3fuyG8pUVNmTj6a00FTceOCCsJCgbyfF08jVhXgssWibbc6KpFEeBP+OhpFYIUM/bv62Kwp2w2svepKLGoGK6ynNKq+/jFXr4LURsBz2K+Jsmxh9gyDl9XirVyEpW2evEKhZTBi4SJFaAVnyoyrBv8PxmqP3lpq3f/VZBBc42Z47WudKzZM4YkqnR6BOFAALYl9/E3TO2k8tr3hRXociakc1xChTQ400ekRgdEi6/g/AP0UPMu5AiU3tEZZUr2oVNq8i+4zQWSRCJJyZp0TxUjspoE84FrjY6TjroclF4DETkSCcuIDg1ODtshcSF2M0ds/NY5PHo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGV1L2YzY0ZOVG1mSzhpaE9HSmxDYi8yWHpsc3lnWmFaMnJZRk9HK2M2MTZO?=
 =?utf-8?B?U2JtcXBsekNoc2QwOTRoa3NSVUM4bFdTc2FLOXBsQndER0wxMlJlazlyOE5H?=
 =?utf-8?B?eFJaZ2ZIVGdqalM0QmUrNEMzY3lFQTNNS3BhT2lyWi9KQ1BQZkoxNkN0b2pZ?=
 =?utf-8?B?TVpkSTF2ekhacy8wNlM0WDBVMXNTYnJqSG9QVEhpSEJuRkx0NEtjQ2VmQ1k2?=
 =?utf-8?B?L1k0cXVTRDBOYktEWmhSMWJ3VmVxS0FmZ1RpV2c0eWJweE5EbXJJMGhyNG9O?=
 =?utf-8?B?LzVWVWhkSlYzbmk1c3lhSXhhR01sbU1KbUVtT01Vazl4bEltR3RvRG9FRnBI?=
 =?utf-8?B?Wlh4TGtQSVZvS2ltT0lLVkJiSzFKVjhya2RaM3phUzFKaDRRNVJ6b2RkbkE4?=
 =?utf-8?B?SGdtOTlNbHJmbHpLV2lHTDBZRUNsTkNiam5LaG1yS1laSU9kRFdFK1ExaURz?=
 =?utf-8?B?b0xXbUJYdis2VHdFWnZLOC9JMlpocHI0QXo5M1FzeGV2azhTTHRuOFR0aHNO?=
 =?utf-8?B?SE90S1liM0JFakQxektiU0ZPRWRnZG5rOEtYVHNQVFNxekpoeHQwSzV3NWNE?=
 =?utf-8?B?WWtoQWtWakJ4ZkYrVzgvQkN1SGJKUm03MUp5aEdmUW9Fa0x2U2Z3L1VJT1dx?=
 =?utf-8?B?WVU3bmxBRXIrRUQrN2ZNZWNqeGZ1TW1hNVdPTDhWWkhVSzFQK05scGc2R21j?=
 =?utf-8?B?bGNKTENXY0xTTzg5TjlmbXZ0UFlkazRzZDhqREVjNUU4VEVQUWE0WHRlRW12?=
 =?utf-8?B?L2FTNDBMTGJ4Q1R3SUh5aUt0K005MHBPSCtpRVNCa2xIdENGS0lqRW9HL3Zy?=
 =?utf-8?B?Ryt6MkgzSmxzYzF0UFdiVnIwN3BSdXZpb3ptYW0rd29Nak1KZUFjeWFmNmNh?=
 =?utf-8?B?ZC9DaXJoSlJjK3NNUGo4OWhqNVRpRS9Rb3BYcnFCNGZoNk5Na1ZudzJ6Sy8r?=
 =?utf-8?B?VDl5cmMyb1lCN2J4VHR4VDB5RXBmb1BYQ01TYW1qUHNjanliZ0hVQU1jWkJ3?=
 =?utf-8?B?cndIbEFiV09NMHJmMU80MWJPTHhEcmZuM2dTd1dFVG5rWGZ6b29pTzBuREwv?=
 =?utf-8?B?S292d3A3dzB1TUhKQzZWUzdONktLS1JKSFJYNG5UWmFDV1lmUCtKSkxxbjBG?=
 =?utf-8?B?Wkt2SjQ2TmFYcUdoaFlSWHNrWkJPZE1OdCs3WGZjODlkUDNxdms2ZUh3d1Fh?=
 =?utf-8?B?aWtCd0h1RGIwZ3poRkNzbkduQm1nV0o3NWozMHZ6eGt4aDlZaGxjWE9IbzdW?=
 =?utf-8?B?NytIS2ZqcUVlUVM0czdrVkJrbTlTaHh6YVJScGNvUUFMeC9hMzdyU2xlNWZW?=
 =?utf-8?B?Zjk4dVN3V0plckZ6VUljamh1WUpkQmtqU2JTeWRHUXhma3dQTlhMa3hzWDN5?=
 =?utf-8?B?MTFWZlZGS0llQlA1YjNXVnlMbC91ZDBHbkVJVUx4eFFXSm9odEx5Y1JiOE1K?=
 =?utf-8?B?WFk0R3dVQXJRZzlOMjBmVTQ1dEhTendxNXNTV3hvRWs0WlF3REQ4U3V5YlBE?=
 =?utf-8?B?OFBPbno4Nzl2alBsNThXYkxtOER5ZFhENGhuYlVVNWZvYVpCQ3pCNm5pa0lX?=
 =?utf-8?B?a1BZUUFFcWdrd2hjTDc1NXFIVC9XOFpJNGJLVithU2hVcXhHN1RSc2QyNldT?=
 =?utf-8?B?S0NvekQ0OXhsWXJNc3hOYnR3RmI0M2F4ekpaVjRROVVRcW1yVE5NYm8rTkhz?=
 =?utf-8?B?TXpFTnRWV3dJM1pmZERPc2RqcDhxeXlrRElXNGFzeXlxVjcreDlPZWlsRFdp?=
 =?utf-8?B?c1NscUpMRGRWVlo4Vm1rcDI2aVRUT0I5SUhsOTZNWHkwbmJBcCtXbFVjS3ZW?=
 =?utf-8?B?amdBNUxVYzV5K0Z5NXYrRmZGM3RGMUJRVVJPdmVKbFhJaWIwRkE0b1hFRU1I?=
 =?utf-8?B?dXBGN3NyWk15eFhFRDBmb3MzRUJPY29CZTU4V29wU3ZlMXNSZHBHM3NhQ3l2?=
 =?utf-8?B?Qlc3YlBacU1Nd3RlU3RETU5tZGZpSTZaUmJOWEc2UURBNXlTdWpRYnZlNzBN?=
 =?utf-8?B?ME5naUtCNVhIMlZJU1RaQVVQV0lETTRhcS9EVXNYaGg4djRIZEwza25vYVo0?=
 =?utf-8?B?NitmR2NuYWxmazVaWnJ1enkrVmNBaTJHeGp3Z1duYTVKUDI5MVJmQVREOUJa?=
 =?utf-8?B?TGt5OUZqN0VvSG1xb2s4RmVWWmNGNkpnQ0FoNElwdXpBY09JWHp0Z3p4ZnJ4?=
 =?utf-8?B?VUxzSUNuc2FUdGxyWjVaUENaY09temdZTjhkUng5K2E3cEo4aVdQaFY0QnhR?=
 =?utf-8?B?NFR1NjEwME1rbXhlUnVRMGFyRzA4NGF3bENzWWc5UUVzOVBHNUJuVmJ2VHpV?=
 =?utf-8?B?YzJoWXcwYi94ZFcyRjhHN2lUc0hxSkVSVkxPQ2huMWdmOG51Yjd6c1Rmb09H?=
 =?utf-8?Q?gAH9Qr98BdA6BqeqLcGpetUyojIlcByriYnQf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d4b7ca2-45c0-4e8f-c6a8-08df50bf2d87
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:56:54.3535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J8t//yuN5593LRJjdT19uG03Tr8q/t0J17/AtRZxPHDLnX1o9OPHzfLGZuNXb1p1/3EuWTFRD6BA5+WonA1A8fdhtxPhgH169oW0F8Oq0X/+4wnEaySt7c/lWbpd9EHj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB102108

From: Frank Li <Frank.Li@nxp.com>


On Tue, 01 Dec 2026 08:38:38 +0000, Vitor Soares wrote:
> Add the wake-gpios property to the pcie0_port0 Root Port node,
> describing the SMARC PCIE_WAKE# signal (S146) routed to GPIO4_IO00.
> The pin is already muxed in pinctrl_pcie.
> 
> This allows the PCI core to use WAKE# as a wake-up source, so a PCIe
> device can wake the system from suspend.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
      commit: 531bed7a02b8b640be04d0672f6e5214e722b71d

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
