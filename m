Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796244875;
	b=zfx/K29Q5ijmSrPsXsEyCccLVTVGwM3oV6tuPCjd6QRpiy4uwp1/LBMw1M6t1ZhReuMp
	 mfmK/qb9A3RQNQ277sWKGKVYaGU1JD+MLNIqX5ix2d9Ovry3MzdZD4hYn7BctW6wnHtGU
	 G1/O3x+FSrsoHi3YFbxS0S7iRvJqU9JfawA+7Gv3MxhcJzORYUmz+UvmRwJUcGoy4PS7T
	 nbD9LHsN3n9rijWbLd2d7iXsg9+Cm3F9+Aa0BQbl34CE8SEjhLiZe89fPza0S9Ohqkd6O
	 ImqICYtSxbEgmSS73gjpM+XPZbVM3LM6uj1TBtCPBmzB0DfaMW1GCqw/tEw5kFEmQ1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244875;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=0IG255IjHjS1gOEdJG3GsksrbcdcEO3xvJVBX7vZrgM=;
	b=XFQhe00fmIo2D5E52PgoqJQvv6g9N0a4Y68+U7hwq57JEx8dRo7SdHrfqL6ZRaDERfEs
	 5ZXHDvQS+7QZMBxOPoSWufHgc5xV9o6TL4iDBz1dvDk7CM9byOAj5I0DTBBbbyqsPV8ZQ
	 uhog/2kbABLONElI/JrZULWfJcLZCBGVrx2/jG15Do6aVHH58+5tFjl6pW2B1b+MIU905
	 mxmtXyA52zPU8MWcezH8pzzL8T3mvHSORABU+FyMAj6TDdhwONzANFUdcn8s+CnuBs6AB
	 UThAuMIIDGc/PhNy06TKkVNmQpPQIL/Vaq7AMd6dOUHcNsTJdBhK2Zd5XhzEKjXrdng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nOVOW3yZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.1
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010001.outbound.protection.outlook.com [52.101.84.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E8F606A32D
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 20:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nOVOW3yZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ax6IYKWYTh1rYXZDVHffUlpssRgHyu552AEkym+cKnpc40l1+A1DtizO7C+7fM/SMcMIFXFl13za1K+oAaGmGRqfAjAwU/LkiHoaro9NVxSqxe22Eu/vpHMl+kC5Er9u69fn77oOUoeatie1dQTSV+c8DJI3AcYIv6qSlcffJw0d+t6yqE8s5bw1Qtx2Q54RYqcCmHTH6wuhZGpWA4rGXps8LZMDdpBrCa9iWNJxm/j1S9y9I30fdBvTx6XkeBsPvtHlvYHtJPEZYesUdQ7IuxNTs8fIEpwD6H7DmTkzLL/GylTfn09KZJL3u0ao1hhrUC/0ZBulprL7E7OIyTpaqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0IG255IjHjS1gOEdJG3GsksrbcdcEO3xvJVBX7vZrgM=;
 b=QIDL/DTjDWXNIDn0iGafTL2cNY8eJnRNj0z8f7DzlZj85l9hjoxGbJSouhlYgVKsUnRJvbpgtsOExCj5BoSXt3n+P7iR4LBVJSQB8ISRDVfDABn/vuxJkZzi6njSM88iC9QYyv2n/IMTH1oEgc+fGuvTltUZZERzGS4zqHPYWAlvIhMJHHG/V6Q4KlUOvq2X5VW2dAwxB5aUL/B/XhXK+Kqrxgd+o24rneQt2GJcWkTfMVidA7+m4MPtPTZwX7zPvMEfdqOCWqchhe8Il7bniX6l5f5nkMYrl+WFtIRoUhJ1EtAyj385YBwuN30Q6zh56m8cJgojE21racZw6pEfAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0IG255IjHjS1gOEdJG3GsksrbcdcEO3xvJVBX7vZrgM=;
 b=nOVOW3yZSTKIcyr1gPIXNSM2Cb0Q++l6Dja04yd7IHzLTkQUb+ZQ4OazfRgCtBrVcpyO4QuFIrPmhAxAThWPD5wKCugOt5U0rOo/vLF/9vvG9cCez4/nhSs/gNt0j1gFR93lDFcMqFIlI34DgChzI+RyiMTvRU4Glg+hTCPhfW+q3aFEmLDbYiyXAJn0zaxuioaQ6ca79CqyBDevKUL2wKqyHOzKwfRcJ6gvSFE7aHBf0V5RgpjeRy4Hp1izjtETcxSV+Ct2VcJOwTamk8ud8K9PSH47Kvn8uYRqEasMF8q7ONnJof4DWENh02C21z2gWwMzEN2/wY/ENRloK3ihxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM7PR04MB7046.eurprd04.prod.outlook.com (2603:10a6:20b:113::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:54:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:54:31 +0000
From: Frank.Li@oss.nxp.com
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Leonardo Costa <leoreis.costa@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH] arm64: dts: imx95-aquila-lotus: Add internal voltage monitoring
Date: Wed,  2 Dec 2026 15:54:23 -0500
Message-ID: <179624485519.19748.12018924964552324207.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-v1-aquila-imx95-lotus-add-missing-nodes-v1-1-162c7ad8c302@toradex.com>
References: <20261127-v1-aquila-imx95-lotus-add-missing-nodes-v1-1-162c7ad8c302@toradex.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8PR02CA0004.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::26) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM7PR04MB7046:EE_
X-MS-Office365-Filtering-Correlation-Id: a7c9373c-c7e1-48f1-f122-08df50b67671
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	0uEdjIs/7sFGlQtIXTbBI0NT9TuWsOyyh9pFhv6HjShjcW0K5dLmLM07NGKnD9eCLKjQQScpbVKTosEJooF6HL6J3Q24WslUZfzQ1tG5IrQpta6vxYG1w9oXLkwEjuYmuTRRdf05k7TxpFTzlLSWxaM49I6a1GO/Syg2KY50Q3IIV5C13DMLTCIzIlAiW7Ti6C0GtKWvMOFki0plpZX6cGR4+yeVfzHfvh07Xv+s09L2980U6gdTIseTcrn5tdV2mGEra60UpHqBxUWgBaSVf8wJk0sQjyKxwwtL+3p1cquNtcfeQN+1+Z0JkKsj/le7Q6vqjgOdMMYrBPSmbxrANZz0v6/Tf0ZwxWB4QNr8Wdc1ggbpHyGTzPG4/QUO/K3gV0B4HR/jx2K4+1Hbm8kdRHzYWK18mhLC1EAD5NReOfFazv63/iQcxy0X/nlDbrLHUK43zBdUceFUMyX40V2Rd2vlQGTxI4yM4HK2sT+EKPdZWXQZiRjEyuLfN+Hl8fF0udGviIGKFLzNpsVAKVqzwoWgDXiUi3ndo0y11JjG8auuVk4et55YDCzLOO92VkKQqSF/NkiXgAJy5bmVVcszpuThLvnGszH2EUoywELSe5KudYu+l8Ia+Xpfe2Equ9iJ3GSVmgA2UK4kcLPmtaMtmWNE281T+BjM/9M7+/XPUwM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SVdBbHA0ZnRTdW5ndXRhWFVEdTl1VHQ4blQrYU9RWHZpYUxtemd3SENzTzUv?=
 =?utf-8?B?WjJ3bHgyUEdRendCYWJzbS9IVWhKRDd6QmVkc1hFWERwYXVhM3pGQ3F6MWsz?=
 =?utf-8?B?YTBTY0I4UDhUenNSZENDRTcrWlZqTlJUM2xEQ1EzVmNpYnllZmEwTmJPVEcy?=
 =?utf-8?B?UW0zTzlTUVV2RFF2WjBHeG9iaCtjcHVkOTNsbm43K3MwbEt3cWU5WWdJeith?=
 =?utf-8?B?R0syK2NLTHB4ck5vVVdyR3JwMGJOKzl2Q0d3dWxuY1NXaDhZMy82N3VFL0xw?=
 =?utf-8?B?RldZaHRZd2lPV05EbVhRMVNLTUZpbmVwWjlpdzd5RU9oZlkvSVNxTmVFKzBL?=
 =?utf-8?B?OEZaR1JEeVhlZVhKa096R1lVZ2lDRjN2amdhS0xNSWhEVlZxMVoxaWpMRXpH?=
 =?utf-8?B?KzRKUWh0cWF5N1RMVVpQcDlKcHdjOGk3Uk5hQUdYNjRsL0lDSzF6bkNWN2p4?=
 =?utf-8?B?VFY2UlZNUFdJbmdKL1Y1QmdzZXdwcnZkZUIyT1R0L0QvNXVYOGFMdDlIdjdm?=
 =?utf-8?B?Q2RIZlAwZ1BPWXlWRndiblZSWDZDRCtpbjJPWHY3amZxQUtDMXhIMDFVOXI5?=
 =?utf-8?B?TGlrd3VYb2t1R0tkUGxzb3dhNDBzZDZUb3VwRmoweFRWaW5YbzNhNVgyNDZv?=
 =?utf-8?B?VWJ5UE9XRkVkSVMzZER6NE1pdkhMYStHVVBhR202YWhaaGQyekQvT2JNOHJm?=
 =?utf-8?B?NHl2S3MzVHhsTHhNajlEQW1mczZxVTRvd3JEaFk5YlRYdWJna0RGUkttK2xn?=
 =?utf-8?B?dE8xeWJVb21OYkovakNycjhCYVhoR0hFMC8vb3dXK013aGZ3Vmlha0cxK0Nt?=
 =?utf-8?B?WmJIOE1qRUQrRVprdnBqSmNPVzhoR1BMWjh0VmZjQjR6cXhMZzcyc3N1czVz?=
 =?utf-8?B?RHJQU3JjbEFlWEJ3Z0RnS3d5RXY2Y0txREs1b2hwcFRWbDF6dnlCMnJJckxI?=
 =?utf-8?B?cWRJaHM2T3Vha0VJU2pIVXJBb2d3V1lJSXU3RUE3aDcxVHJoeUVLSVBKSmpV?=
 =?utf-8?B?Z0JLcGdoNFE1K0t4NXVBTEVRR2srdHNacWVncEZMVEUvSWhDVnZGd2J0N0FD?=
 =?utf-8?B?R1hHeVNiYXNyMmNhS3JoODlGbE9aSDNSRTFUZGMwUEphMEh1MnJqWG9teGpN?=
 =?utf-8?B?NWl5SE9nOTB5ZWVkMzc2dUJMdXF1YnhWeDEraWY2Z0FYUlBsVXlYM01uRWVX?=
 =?utf-8?B?cDBqWkhZOVpEWW10NTMrMm1MR2NPWXZCeHRwMlppU2pqZWw3WmJsQnpJQ1R0?=
 =?utf-8?B?UlBLanlQbXdMZVRzcldNZnNocTFBK2ZOSGdLU1RlRHVSM00rYlhoWllQYUhw?=
 =?utf-8?B?aWpYWlV4ZTIyNGRRbENzOE43WkNmQWNFTHl2SmJmTm51cTRoYW1ZSHFqNkJX?=
 =?utf-8?B?TEcySWc0Q2N3THFLaHNJdzd2Uk9XUlllR2VQQVhWa3d5cnB0N2dwTVV6bVNJ?=
 =?utf-8?B?ekNLdmFiR2xwSml0MUkvZk1OdGpMWkdkTWFoTUE3djlwZ0hnUU54a1lvZy9M?=
 =?utf-8?B?dDZDVmZicjJraWNHSHZoZWtDWjZCbmVDZTROMWw4b2Qrb2RDblljdE1Ud3Bq?=
 =?utf-8?B?V3ltb2ZTMUFhNzYrKzFuVEVpRWUwdVdrNmUyQ1E1QnQ4SXFVRmhNZFR0NVVj?=
 =?utf-8?B?TEh5aHNCQUZyWTRXR2tHTGlOcTNZbDA0Wi85bktpWkVXZHJpY094VW81Z1Rv?=
 =?utf-8?B?M0F3S3Vtd2x2N1BmdGUxVUJZQ0xINWpaZkoxdXBqcy9jejNMeHFBNnBEeGVU?=
 =?utf-8?B?NGg3RGVBYVZsRnMwbHpqYkIwallVenhtLzdoeTJUWjR2YjBsNUcxcVFZZXVj?=
 =?utf-8?B?aTFYK1lvUzRhTTNzRVZuN1A0dTY3aVcrdWFrbXZSZzgyNXRvZzRud3FONDNG?=
 =?utf-8?B?VmFEZFFWaHVCbklKVTYxa0xrNXdWQ0VKeGpkczljdlA0QTNFZEpyRkFxOU8y?=
 =?utf-8?B?WU1TRUlmY2g3eThBM3dHci9QRStSM3JUNXVlZG9lbGJ5UkpKcGdnbWp5RVVH?=
 =?utf-8?B?ZGVUWTZBOWJoczA1ZytLbTZWbkhRVEtycjEyaHpMOWJYbHBXT29aNDI3ZllS?=
 =?utf-8?B?Q3hVK3owbktzWjB4Skpydi9OSWw0azNGdkFqdUsxcVQvM25TK0dPVDRYaGJ6?=
 =?utf-8?B?Qkw2VWEzOVpHNWsvZEEwVk5QMkFiTmduU3J4dDRRaXFCMDdYd0g2c0JNK2pD?=
 =?utf-8?B?MExxSHVQbkZlcUR5Z3RJemJNNmswTHZvbDFyN2NNVXh6dDdQaWYwa0Y0WCtT?=
 =?utf-8?B?UzB5N0pWdkpLTWkvWk54SGg1Y3JYWWNSRVpwNTZZQkpyUTJ1SzVlS2VjdlNK?=
 =?utf-8?B?Y0xBeXJYNlYxamdSWk5mYVFUVnUveG9ld1ovQkVYcDlDS2NNOXhSNDB6YlQ2?=
 =?utf-8?Q?bREzpz73QtUJ4IAo3aNMSyHLd7bGTUEVujdsv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7c9373c-c7e1-48f1-f122-08df50b67671
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:54:31.2144
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3IrTqcpLqgTehIMYLRknnY9cYgjiGpdnQhc0+Upyk4drZ+mRguAdbpCfPPyiTdgLF879Kw+cdy0F2vkGaWs1zzDj2kh0Umsb9hSON5a5Y13CoP3b74sjWfYgE2ogOx9F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7046

From: Frank Li <Frank.Li@nxp.com>


On Fri, 27 Nov 2026 14:34:52 -0300, Leonardo Costa wrote:
> The Lotus Carrier board routes its 5V, 3.3V and 1.8V internal voltages
> through resistor dividers to ADC_[123]. Add the voltage dividers so that
> the internal voltages can be monitored.

Applied, thanks!

[1/1] arm64: dts: imx95-aquila-lotus: Add internal voltage monitoring
      commit: e546866e7a01cc9aaa0f6251452c87ac814859ca

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
