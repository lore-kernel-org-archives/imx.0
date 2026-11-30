Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037985;
	b=TGWAsEkbnL0GsHuMz+A5T5zoNb11lB9ydAU3gOPf1A6V20jQfyGPcOq/97LlnXNL2zf1
	 WUUg6FjDcJd/ckguzvAvN8/yI36STTs7m2o5o8Bnh1q0ACrwMhONjB1GyiOC3+4Sl71ym
	 AQMF6bMUhrnRJvohmlfGAIB2q3BN2lse3crkhL+qz0wSxS22ZpdfDJXcVBJRYMKqFfL2Y
	 ivBMY8DhlmPS90Zsamx4vIvqcygLunVXyWn+OQx6jewjUisZyLFlsQcX3RVk52CoTuuiC
	 0RRRu0qEYJy0BM13OdKfk4k+9Cote546QDOThDzFFki8ufyklV30Kbnlaw0SWR9wpVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037985;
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
	bh=84uwDdqjjAZvls9uENQhUEzOpZsV8XIWU+1KsboIqDU=;
	b=pCScsQxsWhOZ0z0o57PSMWEteRzdMbTbB8mshb0bpNRKKLCPV0qMP43eQCA91xBzdtp8
	 yYpFpEWVWEsCJY5U176s19NNF6uotsXP7fKjHQ/u8oVr2mXZ73ApUsC2Ldf9sVNPBCw2V
	 6eix8Wa1SmzxoX74PAC3rYOoNA4xBotzFgZhFnZZELrKfxJTiqKkzT5DPse1wtn7YcdE/
	 5N8bi5VIqAuaKZARx5+3ijC+ry4mYlZg8rTih0G2FFZKMmkciup+N0HgLUa0SqQcnidGf
	 AN0zXtcW8k4drzvvVcVAt1CpC+GcrMDHH/wa7pbnfWZjdhGIPtlpuxxsvHeHZ676fOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gu4DdwTH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.50
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013050.outbound.protection.outlook.com [52.101.72.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A20D606A31C;
	Mon, 30 Nov 2026 11:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A20D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gu4DdwTH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YoZFYOPa6l5OhOMo7/UGS3bQTzoCu3TsNAsRiODvdzYIVzUEO380fVU8IAt/5UMywpd2FrPLjodMmmXI4VfpKq9FY1dANYRhslOGro4RiJOEuU0BJfMW1p6vj07VGsI2x3qQdxwrgMebBQTPUZ9nAuevkr28fhL83Fes7Ee1QuTN5HRmHSSJpb2CNYn1g14MlDZ4MVCggFZ3cScaE5wL//6PtRU1iZwndeiJeg86Vl9UHCTd6mPy8RN4z3PKHkyXTIYvfXqY8TD+qQm1skxEm0VCsgTs5W8Md5dOnaUSHa+r4vFgQxXn3962faalWrHJjM4bIVSdnlEcSQk6DsULhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=84uwDdqjjAZvls9uENQhUEzOpZsV8XIWU+1KsboIqDU=;
 b=a4ATAppRFaq6ohAKliZFTM97qMQ5oE9yMcM96nl0hG1MkywH7MnWpNEGxrHpNLaU0XRyLGX9HgUjE84jRr17+RuPubzFReUNXC6JqS1yREdauMXlLrYIoQJLFR1JzIGgxxXDdkzPpn3yphCCN42y4ud2lZGyzh82W6XzVkmJMCQ6xC6bmhe3MEN1bjK9UGnfxAeAWs+fQ0jQQYsMSxF8Eq6CW+1msYwbhGlKbmOtTevoRcwSxsP7Qfs6IjeRx/4NhanzkhsjjK1Htm2inAMzoL7a+UHW+cRUalxT9uQHD5BkYmiQ4+PZ9+px/6+VcLxPE+1jnt77HM83rQrtQsMy2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=84uwDdqjjAZvls9uENQhUEzOpZsV8XIWU+1KsboIqDU=;
 b=gu4DdwTHvOm/bkn7iN0/lR1oB5p8DtNPl8OThOvOzTltb2RW3OJgSzv4BACBjk0gTgYy5Fc86CBR0Rz3tD/m3c1gXk0jcvf4udrxOJz/18+Y8lNBnUPnlu2U+1kOUViP+fT048lJSIcSAtT2ED30N/TmUNit0WPIikB1Va8T86xEvKm8+f0UZSBlX2ANKvephPDB0pS43pO+p4fCQA/m5TGgtcHei8Qj4jxsUUN4ZhrM2AsYnjqtVXbUX9NhA/rmPepfE/n0wHcGdMmd8p3g/LrfmWSH5CHit53NqIqGYIV5Ev0qyutMIaIfAtP3Gr7A8Rk4kZxVB0DP2HbBPkIfGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by VI2PR04MB10189.eurprd04.prod.outlook.com
 (2603:10a6:800:22b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:26:16 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:26:16 +0000
Date: Mon, 30 Nov 2026 19:31:25 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Mark Brown <broonie@kernel.org>,
	Liang Yang <liang.yang@amlogic.com>,
	Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?utf-8?Q?Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-mtd@lists.infradead.org, linux-trace-kernel@vger.kernel.org,
	Frank.Li@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH RFC v2 18/35] spi: nxp-fspi: Consume dummy cycles directly
Message-ID: <20261130113125.v73uwhnmr2p65crc@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-18-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237610@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-237610@kernel.org>
X-ClientProxiedBy: SI2PR02CA0034.apcprd02.prod.outlook.com
 (2603:1096:4:195::9) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|VI2PR04MB10189:EE_
X-MS-Office365-Filtering-Correlation-Id: 234d2585-5703-4993-6049-08df4ed4bf93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|7416014|376014|1800799024|366016|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	5zc0AdjiZx1lyqKb3hvA1sA2LqjXDmZCng3kDr41HXJ2eA8zTG/xsQaR0OxIS1Xl6e/RulAiUMvAqXFQg1LinoI7KkUgLsemn2jgf9QYoAuLS2Chh1FjWCOUjCjUJuNbK8nHRTslDGTL5jSV52nfzoXSZ26oLh7uoGrAO8X4SlqlfJZWEaYuPBcpk1yHVkiv+Lh6C0rWp16i8XCOL97a229XrS8wDbB0ivsmSHy4ZYas535NfRP1cYVk/7FUfS5FAeh6OelbCaHdPEJGC+yU1nzoc4pGdb5pekjODeOsarO+vSmLOvVsfd8b7lzcIVmrpgZN4xcT85D2jiu7XCTGCQt4aZsE/e6bUb9BLznyR9Hlihzwgbj4XOEKmtzCTzVApD4MyX+98NT5bddm/ytUUUlBbv/NamBi2ruvcUd2gReOFWdl1oH3tZ0U42D1hN704aP3Fc/VAMCh769IQMbcce23c4Gid3Rcg6TLtUTJ0xGOhiVlXeKWawnj4Yc1jL9Ng4BPYqmm/jsJlrEoV9B1IsNc27z6NLwHrQcUwWEDt+qx1eMyChm/HETuzTvBvX53Sl5LUOYu805ShqeSCBGctenByNKhpnh2yywNQKTIT5c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(7416014)(376014)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Yk9SK3RnelpucWZhbEVFZTk2YlFvdDl2QkRuMk45dm5relMxNy9nTnFLZ1F4?=
 =?utf-8?B?SjhoY3RPcW0vSHNsWVB4WUY2LzR1R2lxcHBKZVUyVjlOalhlS1NYU3kweGtL?=
 =?utf-8?B?cEVsQiszdGpUNHdMMndnRjNBdTlkMnNLTmZ0Z0tEbkVobXlvM0VjNDBvczZS?=
 =?utf-8?B?YW90bGVIUitvY25Wd0RwOVVqVHc3V3BGNHZxblZMQkdlcUNCVUhaaUdTMEdp?=
 =?utf-8?B?b3h6OVBZeEFOM0tRNlp2UXc0MVQzaXJTK2lkVEo3WEhyVmFZZGh0RGlPckZa?=
 =?utf-8?B?Ykxoc1pRRzBwUVZ1NGg3WVowNG01QVh1T1F0MnhyMFQ1TzRqRk5TUFE4T2xv?=
 =?utf-8?B?aGp6djErNDdzNUhabnRUY0g2aFRlNHQ5ZTRaZTAzcmFyVlRDMmJrODA4TVVE?=
 =?utf-8?B?RG5PYndsTmxDdlNvZm9TSkdmazR5b1VyeGFxMHRsb0J3TlVMZ0M2aUpPMW43?=
 =?utf-8?B?NVFBVWFXdUdMd1VHQWRhMVNDdEc4bjhsSGNTMFZFblo3ZGhzcmtYTE5oSUhK?=
 =?utf-8?B?WHp6dXRWTDFUaG9CaTF1ak1kdVZyN0orcHMrR0RUTlhoYnJTT1dFeHBxZFUr?=
 =?utf-8?B?SVlCdnl2bXVuUlRIUXJTTEdQVTVuMWZudGdTSnZHOWI0bVJ1RmhTZHd5ZzZx?=
 =?utf-8?B?MWlYK05sYVFhMGhFaHFPUFREd2wvUTFZNmZiREQ4N0hKNkJlakMvUUU5cS9M?=
 =?utf-8?B?Z3JsaGt6VFZFWm5SR08rUFRWVTNxam52c0xnTmQrSzNJd0haQitNc2s4ZUN4?=
 =?utf-8?B?N1h2N1NXc0VVRHVZbDQvYTQ2QVJZRHJnZTZPNkVBbDY5R1JwN3JxNWxOdHIw?=
 =?utf-8?B?TlZEeHltZnhYR3JVUEw4V1BKdDZpNDZNVXZHam5JNVcvWkdBdUxFYURDRHhL?=
 =?utf-8?B?amFaOHlkN0gxMjBWM1UxSDBNbHh5YVhaTkgxZzN5RVg1WW13cWNZV25UOWw4?=
 =?utf-8?B?aTdBTnRSL015UytKZ2F3UllkQjAxVlFBNWFaUzgzSWxLOVNZWktGbTgwU2Ft?=
 =?utf-8?B?NTltWitzb3FqS1FBcUFwdVh4b21sWWU3dTREUGJkZ2NGa1ZxNm9MUXNic2Ni?=
 =?utf-8?B?cXliN1Z1bEhCOEdoUExlQy9SRnU4QlRZNGFiRWJLNFZybk5VWE9EYi9lN1p6?=
 =?utf-8?B?QWMvbFdiS2l3NTE3bEJGR2lYWnZGWWFRK0xMckwrWWlQek9IZHhSeW5JL0FF?=
 =?utf-8?B?ZEgrbjh1dGdHQkszcEh1aG80YmhUUlZqcUNrTzhVbTl2VHdsN1djUnM1SFBL?=
 =?utf-8?B?QUlqbDFFMk5DYWZYL29ERTZVcFdHVXdmTDZTS1QvMWR0bElpa1VMQWxFRVBH?=
 =?utf-8?B?RG11N0ZYZ1lpSGVIc3R3MkJROExzLzJ2WjZ3dTNuVEZqbDd4cDVzb0VMWUZK?=
 =?utf-8?B?RHU2Z2RKMzVjSE1mbzNtaDBpL1Vzbm9OQUo3ZVJYNTFDaTV2ajVkaFdxeWd3?=
 =?utf-8?B?NzBwamRPd0VpRGVIZWpweWRGaVBwbzUyU3orVFB4RFJqNmhjL2w1WFNtS1Fy?=
 =?utf-8?B?c09RUkJLNzE3RTNyT0hhUGxzLytFWFNlN1MxWFdMR2Z2Y3A0ejRTQytLR3FS?=
 =?utf-8?B?ZWVvVU9Ybi9EM0NnSTdvMitpYktvZG4xM1JpaVcvRHNQUXA2RjBNZ2hyMU1s?=
 =?utf-8?B?TjluKy9Oa3pqQ3ZlRHk5WGdpbWthanF0MzBGaDFhZXNGZ1VpYlV5WFNnYXUz?=
 =?utf-8?B?TW42cld5WVV4QllLb1F4dFZvWEZxWTRzb2hIeTE2dVdXYWlDeWJYS0FOVnR4?=
 =?utf-8?B?cmFRaUtXUDFZL2szZHFxUTVObG5aZ3g2U2V6OXhhQWVYUklERk1PTjBRYTEz?=
 =?utf-8?B?bmkwSFo3V3lyTEJ2dmNTOUxoandma2N5U2VieSs1M2N5RGRSejhuOFVBdmxM?=
 =?utf-8?B?bGlpNmxpU2NoNXQ4NnlzNTQ4c0Q0MzlRei9UVXlrUmN5TUN5eEZLdGdkVmlU?=
 =?utf-8?B?Wk9TSk5ZR2JSeFB2Rks5WG9EUVhRVnF6ZDI2MGx0UGViWmt6YUpNemNDL0ti?=
 =?utf-8?B?OVpzbVkrZHBMbWdQc1VHejQwNGJydHo0LzFFYjJpcWo3QW1oQTZ2MnBKQm9l?=
 =?utf-8?B?OStBMzQzUE4zMEgwQVA4aU5BNGw3Z21Dam80T0tFbnRmL1dGdmxPemNlMSs4?=
 =?utf-8?B?MFF0UFFoZWhyaEh4Tk95cG15R01WTzk5c3pCaFJYUGFMSE1DUFRoOWhaQlFM?=
 =?utf-8?B?blhyN29lYm85bXZ2YVYxSTZ6SXh5aWs2L25uZy9LQ3V1MHFtenJmYVBSZTdt?=
 =?utf-8?B?Qk8rZzRiUzRDWWFKWGFVVVhNYURxRjEwTlVFQlozaXIzczY1N2tsMzUxNmI0?=
 =?utf-8?B?c280L0g2Yk0rSjlTWTgzVFgrYmhhSXZCcFNTUlFlMm5UaWpKc0hZOWFMbGtZ?=
 =?utf-8?Q?J98qEKDZeanpFOuKb09+aO2uyMy7+RMxgMX+a?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 234d2585-5703-4993-6049-08df4ed4bf93
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:26:16.7532
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7gNNXVqv6fxgJn0Bnxt3yqViudv3I4XFOsTfmpTTj0/OIZQ8BS66nrcb1Zfs+6u1BBKKTsjtu9iz0xbEukwZLbxynbVRhWMIDe9PdzXpIABuo6/BgN69uKZJKrKWk8/2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10189

On Fri, Nov 27, 2026 at 02:50:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] spi: nxp-fspi: LUT_DUMMY_DDR operand halved in
>   nxp_fspi_prepare_lut()
> --
> 
> commit 1599225157c651da7c372805ec30cf72cfe8b69c
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
> 
> spi: nxp-fspi: Consume dummy cycles directly
> 
> This commit enables the dummy_cycles capability in the NXP FlexSPI driver
> and replaces the dummy byte-to-cycle conversions with op->dummy.ncycles.
> 
> > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > index 66cb58f95fdb1..e6fdded67a00e 100644
> > --- a/drivers/spi/spi-nxp-fspi.c
> > +++ b/drivers/spi/spi-nxp-fspi.c
> [ ... ]
> > @@ -567,8 +567,7 @@ static bool nxp_fspi_supports_op(struct spi_mem *mem,
> >  		return false;
> >  
> >  	/* Max 64 dummy clock cycles supported */
> > -	if (op->dummy.buswidth &&
> > -	    (op->dummy.nbytes * 8 / op->dummy.buswidth > 64))
> > +	if (op->dummy.ncycles > 64)
> >  		return false;
> >  
> >  	/* Max data length, check controller limits and alignment */
> > @@ -652,16 +651,15 @@ static void nxp_fspi_prepare_lut(struct nxp_fspi *f,
> >  		lutidx++;
> >  	}
> >  
> > -	/* dummy bytes, if needed */
> > -	if (op->dummy.nbytes) {
> > +	/* dummy cycles, if needed */
> > +	if (op->dummy.ncycles) {
> >  		lutval[lutidx / 2] |= LUT_DEF(lutidx, op->dummy.dtr ? LUT_DUMMY_DDR : LUT_DUMMY,
> >  		/*
> >  		 * Due to FlexSPI controller limitation number of PAD for dummy
> >  		 * buswidth needs to be programmed as equal to data buswidth.
> >  		 */
> >  					      LUT_PAD(op->data.buswidth),
> > -					      op->dummy.nbytes * 8 /
> > -					      op->dummy.buswidth);
> > +					      op->dummy.ncycles);
> >  		lutidx++;
> >  	}
> 
> [Severity: High]
> Does passing op->dummy.ncycles directly to LUT_DUMMY_DDR halve the dummy
> cycles programmed in DTR mode?
> 
> In DTR mode, FlexSPI runs the serial root clock at 2x the flash SCLK rate
> and LUT_DUMMY_DDR counts DDR half-cycles (2 * ncycles).  Previously, DTR
> callers doubled op->dummy.nbytes to account for two transfers per clock,
> and op->dummy.nbytes * 8 / op->dummy.buswidth intentionally did not divide
> by 2, yielding 2 * ncycles.  With .dummy_cycles set,
> spi_mem_dummy_bytes_to_cycles() divides by 2 * op->dummy.buswidth when
> op->dummy.dtr is true (and direct ncycles callers pass full SCLK cycles),
> so nxp_fspi_prepare_lut() now programs half the required LUT_DUMMY_DDR
> operand and breaks DTR flash reads.

Correct, I double check the RM, the value here in LUT should be 2 * op->dummy.ncycles.

But the value here do not impact the sample result, because current flexspi use external
DQS to sample the data for OCT DTR mode.

I test on imx8ulp with one OCT DTR spi-nor device(ID=0xC2, 0x84, 0x3a), no issue find.

Regards
Haibo Chen

> 
> For the same reason, the > 64 check in nxp_fspi_supports_op() no longer
> accounts for the 2x factor when op->dummy.dtr is set.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com?part=18
