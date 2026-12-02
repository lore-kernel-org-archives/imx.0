Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248374;
	b=b+NnlZcDwGWCbQbc9sn/++WcfAzZrXu15LiClTLf7FiOLTJ2FwwC/7/qwRbHJ309ScKH
	 ypf2MhOkLaKp3f2ePlYmsaXPclMl3jEsQDjYMH0YZLGedK2tzDxyddB0mR2vvFrSSfo5j
	 5hNq9z+kz81tQ6837wRfIrdbh8S2zLdDCdJK3EiFXYJG7M5GkVV+E2caT+t0Cr4n4fI/w
	 0PbDuU7hz4gJsWyro+F8UFSAcYAoJAnx1eaZu6t4Q55fFe89XSyw+fMSVV+XBhukGW61P
	 SrRGoYI0UCQJI+eOkYPigg+OkBXjMnIkbhcLaKPVJp68K4YKRC4XsRG7P6L0Ompfsuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248374;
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
	bh=x35Bjp6xp1lspojsJYKLPjchTFLhXVgZEmlrCdGW4Gs=;
	b=V/o3mDOizE7Ey9ceyG05ViyNf/HxDTv4b4eBd0N4ch0vmTUBhELbkvmVJ51YmH7afcnD
	 jq+UUrKQJ+JztbZrojx4mxTKsDjWcOluCPI6r9X8UUSL+TzKK7dNWBBVeDDczENSXu8mD
	 X5gVNAPhmjBGRLG+xc3BrVWjO6+fy6msdpVDQDOOnZN392c4iPYuDmg9Rfc/k7pzLoefa
	 ceJkRHKe/0Jz1N6JV3YYJyVDQD131sPAdEVbfhELr+fXiCL9atek7I+pewvQr2rW7WRob
	 AzY+sZ57dcT9fEuj/PEKrpDS2dXrwTwGjESuEGcFKdBh4B+eGabVEFvRa1Ze0JiEeiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v6BPj1JP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012023.outbound.protection.outlook.com [52.101.66.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F221606A32C
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 21:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F221606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v6BPj1JP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ac9ZNME0V/JflgNg9kP8ECB8OkyUAUDX5DEbYIWXJjoNko/rHWg0A6NGftR6vylYxCHjv2oU3aNzPa00fNdGzo9cOODw/nJ6CY1urfVFb96CEcNpcOWPwpM9bI9CL0sDNXNga7xw1ciEUi1F5vKfMsJXq+ai/GsC6S1jCNj2yImCLrObbmEByWDgx9AQoRb4kNcuZFNDi2yOk2Pc7AIRj0cOnuPPYkenrR0I6STo/Ug2Ajglzgb4uedl8z3iAHCw/2XVBdqcX00Jwi6Z26tSGu8dzur/zQHpZm1lG8NUpt2HycZh0amX6s7ekDH3+aOExxPVR4DSLyQWM0XZDLbJYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x35Bjp6xp1lspojsJYKLPjchTFLhXVgZEmlrCdGW4Gs=;
 b=fWmTYwHGuMI7GWr0BvHCg3535ZQQn4aJYzOxWNjFbMv+fAMq/k6iHDAleaLd11l3htmjbTb3Mku+PMUmTBiiLD/dGQZ1Do/MUr1K2c8yQ28z3JbLUeWPUWyGgu2O97FUe5RKZ7tutLxcFTnAVUAjDkVuoCCYMLlhxuOoFzOKLfAACfMadpgt2Ucc6OEvDN8uvnggGHIMWXzfRgT1hN8/BoPZn4ZtioT6JoD3tiQB107bhe7uDGAOdNtIPgmCRwkjHv5i7Bg42BIrFjkuqz5koff6chtkR4P9pR9maKkiFC8esT69HRPHJL1Y4+W/l8jseTeavczFgs8X3fZUORHYyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x35Bjp6xp1lspojsJYKLPjchTFLhXVgZEmlrCdGW4Gs=;
 b=v6BPj1JPz4tjedQopaE/Fa+Mhzyp8PXFAfH9wTfzk1MwKmy+w3hptaCA3jZaLdPc4wbK6tOgGTFOi40+cLKWX4HQpcyY/VX8NTPikrn0jizxGn9PPYxa0Rgf8LDQCxwIrInPO5YZ6883M02FWL6Z/zeX0hAEPCu9MXpMOmq3qnTHqeCG5PlRSWMWHv5aabPLb1kVJQDu4FC4D4xgTAtlAnPBcGy6CIOvag/auCyY73oclCU+Mo91Q1+y6UntF+dSY/Y+piavVUrzoA8XTACDKEOyPsHxdH1fC4A+DKDW/zKs6uaKmcOTxKokTtDfo71NjxQYMhe2ZC2FEE3OM+DrgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA6PR04MB720532.eurprd04.prod.outlook.com (2603:10a6:250:53::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:52:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:52:51 +0000
From: Frank.Li@oss.nxp.com
To: Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrej Picej <andrej.picej@norik.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Teresa Remmet <t.remmet@phytec.de>,
	Jan Remmet <j.remmet@phytec.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de
Subject: Re: [PATCH] arm64: dts: imx8mm-phyboard-polis-peb-av-10-etml1010g3dra: Fix display glitches
Date: Wed,  2 Dec 2026 16:52:45 -0500
Message-ID: <179624836196.64645.13130705600517624608.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127093953.3541816-1-andrej.picej@norik.com>
References: <20261127093953.3541816-1-andrej.picej@norik.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA6PR04MB720532:EE_
X-MS-Office365-Filtering-Correlation-Id: ec086b21-26fd-48c4-fdda-08df50be9c97
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|7416014|376014|366016|1800799024|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|11063799006|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
 ofj5fwKn9TErYRWedBWDfQYH3a2GIrRt/w31JIaeIHPSix/N6TV9M5mv+hHlXAo0i0WT0hwRB4M4nLurr5is++vijZl4w1KKlQE5y373frMWAkm7kuAEVjvqcFhAm4jLw+ZkXFi4LfOAjfrjzRFrnulnic8uYgrrGmzEtu36tG2EKtG5MrG50MvcJ34twL6Fa/ZBFl0UhW2/ScsfGJrjlBURYuKYXFVf9JeM9YaWWRYJqypd97miEZ1hbX2sDf2YdomJHmBvJJxQPcycqjcVCpReMR+blbbLIvDYw2vu1ZUvibBRufGseAy6IghmRCE60ba/gjvNkMPZOpQoBCJJRiqeZUrEjsIXMsa9b8Yw1rokx8UT/kcr+3/mqOpGJUin7ju9Bm/fOwTe9MImSmlmMjhE1T4tyIkRiRKHuptBGBY9/l4slP5hiyq6khZRxdOqTIXRst57A2eBBXBeb5+8DNa8tWpoZiocXJHb4te0KpYJ1zSDtkWTpxYhUjk7kR4hjJQR53TIwkgjNm3QhYl3E6Mgct9gVlD6nmggrGE73N1/XQ7JYw7hX5pCszquKYUTtF3v1VFEgvlXfdtOJpfJYnnqufsRP/14s5Jj9Uzrdx48ej5ZAzvO7PV4hzmKD3nEqC8agm0XN2xTXTbmuBKVwcLGFfN3oia9HvkZhxd0R+Y=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(11063799006)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?TDk3OEh6dEp1MVhwczlHRWo2SWhzNzQvaWpYYXVGbEw3Vmk0dUNMc3JaaS9L?=
 =?utf-8?B?Qnp3MEoyREdUNjAzTVQzSjNOZWJ2cEs2TS9qOHZPMklEbEJqYXRRWm52WFN6?=
 =?utf-8?B?LzJuTFVRdjNxZ2I0LzNOZWtVcDRRdjJKRWZnbEdWSlVhS3FoRmF3NlVHUjl6?=
 =?utf-8?B?MVFWTWlFRUtxVGhaSkltV3JReVJHcDNxNE1SaUZMSHV0VnBvMHBDYzBrbXBG?=
 =?utf-8?B?TnNkQmRxYUFySlZpWFdCVHJ5TFVHOW9lcmhVY0Yzb1JZTWVDRlBjNWhqclFH?=
 =?utf-8?B?NW1PN09QdndNNWtRY2ZUZEFGRm5ONWdkZFpGcmpHU2pHc01UNVhuZ3hzMTNm?=
 =?utf-8?B?QXJhN2wrRTBkbVN0c0pGYmtWdjR0MW5PMU1BKzlJY0hTRlQvYWFKdGhxZlJw?=
 =?utf-8?B?NkI1RElCWkJVZEZsb0lHeGRuRi9LdXluYXhsdUN6Wk42ZVFnZlZabnkraVZx?=
 =?utf-8?B?bTgxT3ZNcC9yeUI1bkVpMGZtYXVzN1pzUWFLMFE1Yk5LcERwTlJuTDlYamI5?=
 =?utf-8?B?LzRtWk9nMXFvQ2RIVEs0QWtuc1FWYzdZZ25ZUGJPZWJjQjNGN1hXa3VOeWNG?=
 =?utf-8?B?dUFMQmNWK2ErRE4wZGJiMDJTMUZURCsyS1F1VkJaQ2kzM0tGQWk5MGRtY0Za?=
 =?utf-8?B?djRVZUlNRnBDTEdmblVpSEZnTWIzRTZJRitqMEtKZUlWajF5amRxRlRrMlE1?=
 =?utf-8?B?ZjlOeSs5bDdUNnAzbTBTYTFYRmhDeDZIbmlNM29UVWZBSjRFV0gvUllhZGpZ?=
 =?utf-8?B?YURleDVYMElLREpsQmdsWG5McUlKMWxRcmpiWXNxdlYrcDNCSU9FVzliTU4w?=
 =?utf-8?B?RXdiYU9VWW5SZ285NExBV2lzZHZBYUZ0aFJsb3k0ZjhuNG5pbFVXYmVQdXF4?=
 =?utf-8?B?QndQTGV5VnpUd1Y3YS9zMXlvdzlMRzZHRTJhQmg2OWFLVHJkbk9qdEpVZFBD?=
 =?utf-8?B?VE5JN01sM2tsQVRqc1VOZWxzTHpoUE5TZmpXaUc3MkZ6a0JiYmN6cDJzVlh1?=
 =?utf-8?B?YzR2bmY2RlBKeUVCQVExSGNOY3hoZFBQTXRGSU53NUpNT293Wko5MmxNSVh2?=
 =?utf-8?B?bG04S3lROEZuRGNHRllidnhTcHBaYlpiL29BZ2ZFR2NiQ2ZLQnFzTFh4N2Fk?=
 =?utf-8?B?b0lFVXZZbzV6Q0ZaejhjaDBaVVRBUm9WQXJRb1VwRnJWN3Z1a09yS3gxbXBm?=
 =?utf-8?B?c0VncXIzQmkvN0hjM1BFNnRSK1Z6VDk1U1FWemJrbFplZ1k5bjhmTG1qR0VD?=
 =?utf-8?B?U05qYzNJSWJ3Z0ZydTNkTmdHUVFyZHY0SnVkd3dwNW0zVXJSQ1hacSt2RUg5?=
 =?utf-8?B?b0Q0TUgzdlIrTjhNenJlT2o0UnZtdWNNTFZsNE5obVNoeXRUN3RmMEEzQjJO?=
 =?utf-8?B?ZnRSRmNHZXhNM1BFNDUrdGZBUHp6SFVOWTIrNnl5SVRBYnRlUWlTSnZlNGJV?=
 =?utf-8?B?bXJJVW5ycGp4a05XeEpYMHVjSEVsbVpiUWVCZCtPTnErZ0wzekFmOUhPM0pW?=
 =?utf-8?B?bDRzNitWc1J6akZyL0lJWjNRT2x3Qzl6NGswMHFMRFZ6eHFqZThDMjRCTkxV?=
 =?utf-8?B?WWtUeWNlTVdnWUtFekxWOHZVdFM4U24wMFFtZGNvWm53VlhCWGdEZUJKK2JM?=
 =?utf-8?B?S3Q2QnFwNExsL0xtSGV2UVM3eVRTTkNSSS9KK014Sjc2MXdkOHFJVForYWdu?=
 =?utf-8?B?b0NOWHVoWDBkbWVoMU9IczZJVUJBUnc1NUwyaUJ5d0prYUhCK0FsRGo4QytL?=
 =?utf-8?B?OUdOeVJ0UDZFcnhjNmVJbTdZalBOb1FsWkc5dkk2c3ZvaldBd2NOTUhEL3N2?=
 =?utf-8?B?VHJ3OTdXSmJQSm9oZTRtcGlxTktPeWgzQlFYYUxkajdJR1BWN3MyVFpRSlZw?=
 =?utf-8?B?MTRNUFhLcEFaUjJWRnJFRVZiUVJWbXBWYS9CeG5iTTRaUWlqaExneTlFVUVh?=
 =?utf-8?B?aFBOYzVsSE5VUlB6WkFLNWI1ZDExUXF6Qk1ocXdtWTEyeWkrTUVpMy9kTVVW?=
 =?utf-8?B?UDVRVXhTQlI3anFGNXZaSFRpUm4wNWlkOENwems0KzMrVGpBRW85eG1VdkJ5?=
 =?utf-8?B?NzE0TXFZaXZ6YlhVTlJkU2YrbkI2dXFiT2wxVVB4SWRudytOUjRpS3VZaGo1?=
 =?utf-8?B?Sk9TN2dFU0NtNXUySVptcGhudXhzbzN1cGlZREh0K0dEZkJNZjl5SnIvVzEy?=
 =?utf-8?B?bFROSmo4Y3NTZGpRZmdEcSt3NUhuMXozWVFFUkhFWUg5aTE1STVJUkJjYWZD?=
 =?utf-8?B?RTJhS1ZrRW5hNkJ1YmRGSmpaWWJzYTVnVlpNQ3NleGZpc1RNTThDeHNBeGlz?=
 =?utf-8?B?MEtvK2ZscmpkQTNBbmJVME1uVFgvbWUrbnYvT29JVGhwRUErbTh3bnBGRXJv?=
 =?utf-8?Q?sy3lKBlXnO+OQH2jOPuKkF4ev9PstAKmlBSq5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec086b21-26fd-48c4-fdda-08df50be9c97
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:52:51.1787
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iEDhXL4qLM7T80sYOYmSZWF/a3+U9lwLsNFqf8mU0RGPlGMsVHs2ErZV18FGqOUMoyZi7MxxGaT/+/7V1d8BnMzAeo9U4HovMWZhmrLwgiKlcMKz7gpdfAmVGQg0vKMo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB720532

From: Frank Li <Frank.Li@nxp.com>


On Fri, 27 Nov 2026 10:39:53 +0100, Andrej Picej wrote:
> The SN65DSI83 bridge derives its LVDS clock from the DSI clock. When the
> LCDIF pixel clock is exactly the same as that LVDS clock (72.4 MHz),
> the panel randomly shows line glitches after a display start. A DSI
> clock slightly above the nominal 434.4 MHz makes the glitches appear on
> every start.
> 
> With the DSI clock at the nominal 434.4 MHz and the pixel clock at
> 72.375 MHz, no glitches were seen in 50 display starts.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mm-phyboard-polis-peb-av-10-etml1010g3dra: Fix display glitches
      commit: e48b1154d47862dcd6bee3ec4fd07ed51d872a80

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
