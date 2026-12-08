Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719672;
	b=ETPFy/5PBOmJlqUII0Z0mH7kf5r0BtZuH/DPMQHcKxkKk829PaVa0YyyrQZU8TrrgRHC
	 fFTiLDRGVqHfH35weKPL1jETOsquxae9cKxV+XRl/npWbmr98I2RlBnvdp4XYAgg2uOYD
	 HlgUogShqEJXPtm+I7xwwcSd+nFghpvYaIpKwY1t57YHcfnT+T4ZDD0Hr2i3HVkrGoFkO
	 qRG+m0V+MGImrMXS5oL5yudxN7FBkHoOBxumpq8A3rqWlGwEf9nzJ0kY6bmXtVdq/CLwB
	 Q6KbegrGTRn41Pl3YFIGmvgtLj+PE5q26Dqg+Va4MsJ0OApoEn/lcVth7uIG/e9GEmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719672;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=L3wV4EKA6E0fJIPS4+y/3zPHQfR/vuReS2j5zdCTa1E=;
	b=z06NzAIYrWBIAyOINtq+MnnFWLjSrTsShNd63y6RS+qzms9sFxZ6CcgGnN1Q0CWcL9o8
	 //4P2++ECDsIQpWaSThW8j1mrt6JZs7sHNXBp0rrQmWtWah/kZn3bmfXDM+YFHL5i1BWC
	 GSaPvjXQLTVHYA7MeQxucsfdE/Jg4FYjOrcPOEwQzEeYAkZ/1DTkwW1JiwVbfPQRLk2H4
	 qsE/urGzGCwgGsbCPVNEuRxtwHc5laEurZX98XYVfyueJx92pr7uSoLGbQcyWQVLLOEwo
	 7l51lEe4qBUjmLl4DME1h3Aau8gxjDfbJDo07skcQqfmMtSgZVG6BYIaF5smIf93rNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kontron.de;
	spf=pass smtp.mailfrom=kontron.com;
	dkim=pass header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256 header.s=selector1 header.b=MLOj+yDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.139
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023139.outbound.protection.outlook.com [52.101.72.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1C606A333
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 08:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC1C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kontron.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kontron.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256 header.s=selector1 header.b=MLOj+yDF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DDmHFW0Bju77l9/JYXw7skvVYexLnAPEI5HvgO99rdQsPUXJPidu2oJHFO6E9PlFARZyEiIWP5Qa2D9xGaY11KWAF1DXroOIkq2X4fTPp8Oo07vIVhriu5hXzekKN76ZsFbA+7VTVDBwmufcjyo20ZvgtwiXKX9X57roTtRg5PeoPWb87MJjVLotXkIAFoXYO/ih+wSXZ8MEe6RW7/lBv5/sEY9991g+Gbk9PhMOMrFUqINXiUaHKxPFVk2tvQcpakesdymEASom92eNPJ8i9/h+GAxJXOzrYtN5ta+HEYdj2a+pfKqlOKsjStqOM+mrfct2c9pbzX3h5bVMoh7wXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L3wV4EKA6E0fJIPS4+y/3zPHQfR/vuReS2j5zdCTa1E=;
 b=VyTSpkeZMlPWU7pjN56dyGT9VeIIMcwdFjt+cE3TaOPI7L/rPmUJWtfx0ndBHYk0H8qJnP2eROJMrbNxl0oMPP2NagIbzAUvUf9kwWPkqcKoh4vdT6SdQGysHjx7AQNe7eE+dgKzN7Uj0+LkbiLw4PToYjtG8gJcvDNiFi794lTdyVcfAIDiMmyeF2qZfMuVEPoJmr+qypj3uhcMu0xQkdLl3WsGudrYPRRQpCzqwrzmzlm01xdR+gO4gWv/fsdmrQ15BtZLnvMADkoO3dIDfSUX/QJYeQbihRZu8n8sZSRHxefjuDQw49hsgAYyVBVTYtSijExCh2UaLFfxsRagjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=kontron.com; dmarc=pass action=none header.from=kontron.de;
 dkim=pass header.d=kontron.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kontron.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L3wV4EKA6E0fJIPS4+y/3zPHQfR/vuReS2j5zdCTa1E=;
 b=MLOj+yDFgeuPWRIFUPI2yxz+RYUm7zSB7iB9Apb4HNiAudvj6a9jB4fekYiS9taxbWFZL39BNyt4YTbKTdIkWUArUqjUIjYvbSVh/qcj9YTYo1xsn8mkLtdZudo4quVvxWf5OFKj6RcfzWU8KD8Lwm6JZns1W4BkWqSS+wDKTg0WzJM2jJcEJaI6fNNTvleov6OlBugpq9l0EMIuHa7AAA7ZMbAEAd5p1YDqvgvKrq/udfJoukKmZxb4m8eMy/StJJfAb/RagRrE43U3YSNRQH/zlnEG5JesSXO7SfWyK/XK82JjU0YYabVd266mOvQs4b0orIQzfpiHeRCYW3LEPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.de;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by PAWPR10MB7769.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 08:47:46 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 08:47:46 +0000
Message-ID: <cc58bfca-86d0-408f-aaba-c8f3f2d6524d@kontron.de>
Date: Tue, 8 Dec 2026 09:47:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V3 0/7] net: enetc: add i.MX952 NETC v4.6 support
To: xiaoning.wang@oss.nxp.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, daniel.baluta@oss.nxp.com,
 Wei Fang <wei.fang@nxp.com>, Rob Herring <robh@kernel.org>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Clark Wang <xiaoning.wang@nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.de>
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0149.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::10) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|PAWPR10MB7769:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7f4fe885-78da-4fb4-b2f3-bab6ddf39d99
request-id: 89467658-c236-426b-8f0c-08df5507ee1c
X-MS-Office365-Filtering-Correlation-Id: 89467658-c236-426b-8f0c-08df5507ee1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|56012099006|18002099003|10067099003|261022113327099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	tgTNVehRyICzj3yZM1PeFozv2mqjGL59lWTbCYzE6uAWwkl8AL3vvW3fN+Sfxvc5xEEd1iNsjQanOEvU3/vn0TGLtpbYtervwA6UZU2w0CcYsUhnQrGZ362zqKl89uauci6jzdv171mCP1EBKfRSHLSRR2j4ltveMT1BXZrGl/gcsCbvXKEsX1n666k4DruND9IP5GIuE4Zv3Hu+tzf5qOi+iiVGWCfg/N5VdFwy668otX3OnJb7KjY3bcjtmXBLKMmhINhkfveGDkjVz/vd1maNPcyy2UEkEIzHAKyc/MWRjvJRLz9+QdnGJ/pX0BosSPivCFEEne/DJNdO85mBKTO4/wOcdjJWB9znTHNNnxGlp7kXU6x4iu6LQyLZbMKvJ7c/jHm4bd/IkxTaOLUFiBGxFdleEQaFofcg7//OpU+WEgvABDGiMw/413rGnEW1d7YRAiKR6SsNA1QflIGGpLibiCbfZ9sADFM/UG5O2yv5qNqL35WpPFonIcP8kwUXba3yxMXzAyqH03GR95Gw3jZCZCMCVN9W1CN/iRmzUpk12CK5t5VsC0qNfU4rbEtHohVEDtY7UXI0UuwaVQ/DwL3rJ2zbBnDOn5BRdh3nZmD8QZrapy3/UoXxkp7dlhTAosxdJ0JY4qvKAd956JLDD8t7Ri1ppo55I7FkR5yVja4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(18002099003)(10067099003)(261022113327099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VDYzVE9FRFJ0cnovc0FVWGsrOGUyc0ptV3pmRkwvZUljME1qR3lXS0N0U0h2?=
 =?utf-8?B?M2ZKM2VCY1FVQkJyL2o2QXBXc3lxTEF3ZnRIS2FPYi9jT0JMYjJYcmpyUm5k?=
 =?utf-8?B?ZnFOSnFNcVJXcU5mRnJsSXROWGlUeWtVZmFPMDRXSlpzd1dIN2Y5KzdGQnFl?=
 =?utf-8?B?ODgwUnJGdFNMS2JndzB3bnUvajJDKzFEQUtFeGs0RGx4blR0VTVNN2RES1cx?=
 =?utf-8?B?a2ZHYnA0ZGhIaVZMSVV1QUtWcU4yQnNkbnZqSXl2Ui81R3RSWnpNOEQ2d0I3?=
 =?utf-8?B?bGplVkdacHIwUFMrSVl4bWQ2TkVBZmQ5VGcyelBSMWlRdDNoK0xoeGMwZUNM?=
 =?utf-8?B?VGFtMHhMck1sbENwNlNtUWsvd2dOaTBQTk5KRVBpYllxT0NiNFNRMzlFMGRD?=
 =?utf-8?B?L3dGaVQ5ck9JMEtWY0FmbmJTbnBlcFZOOTlMSXgxckh3VXFNOFo3UFFQRXl6?=
 =?utf-8?B?TkRMU3NGOC8wdUNtb09BRXBzUXlJNm5UVldlMVFzb2VUdGR0Rzc3WkRjN3Fn?=
 =?utf-8?B?VDU5eHRzMzdiUE8waDhYcVBlQUlXcmFaK2VXaStrV2NTTGs3SW4zRWZmbCtW?=
 =?utf-8?B?OE1tOTFScS9wTTVnRmxYYVBIOVhxSEwvaXhqWDdGcUUwaXhaVW9Wdyt5ejE3?=
 =?utf-8?B?ZERmTDZ5TFhxWkRRQ1IydXRJdEpCTjZ6RTlaUXV1c3pmMGk4VVdacHI5QXM0?=
 =?utf-8?B?bFNVSTEwUkYwZE95cW1QaFltVW50OWduMmNtbXNlYnQwZnFONGxISXNmUzhF?=
 =?utf-8?B?Y2tKLzNNY1NFNVloc01nS2dsZ2lBTmRHc1l6Q2hjZ1NPMDBUR2p6cVkrNXU0?=
 =?utf-8?B?Nm14dERqbnFjL3pOeTUzSEFHZnBycm0yRGhaYlZzdEgzZU81Z2hpd3poUkZL?=
 =?utf-8?B?ek4vZUpFWURIdnF0K2NKN0Y5MkxWSkdKSEVTbGZLSjNNMS9QV2ZyTlRZTzRx?=
 =?utf-8?B?eGg2OW1nSzRpWlB6MVhtUTF4YTJUL1hTQTc0ZnFmV2FqcjFTRlRjeEtIL3RH?=
 =?utf-8?B?UGRmSzZxTGpZTEZQSmhLd0RGc1pvQ3RDTkE3ZU9LMUU3T2hESTUzUGdlVU90?=
 =?utf-8?B?OXJGakorSFo0T1BHbWhNU3dxS3A0YzZDV2xudEpia09OVytteHFYeW1ZTkxU?=
 =?utf-8?B?d0xjcWtndWszV0ZNT0hqWGdJV1NDTHlzQ2ZNYzdKRjQvNldJYVpUMUdDYlJK?=
 =?utf-8?B?TytuUU5iUmtLRFJ6RUZkc09PNGtVeVM1em51VTZQaS9hSWNrZk1QU09TWkRP?=
 =?utf-8?B?Ui85UzhCb00zZmp4QVJvbjdoSFg5ZDR3TEFLL2lEQWxIRTVGR1psTGc5L3ho?=
 =?utf-8?B?YlcxS1EwS0dCTnIvWktVa1Vrd0xVRXN3ckg4czNMZDJUZk1raWNCMTBvTyt3?=
 =?utf-8?B?cS9vbVQ2aS9HNlJCUk1GZ3BsVFFtdmVuVFJVL0tzNzlvY0J4QzZJVW1MVlRz?=
 =?utf-8?B?UEtXYWFqVFBjQ09IS0NYekphTThySWNnRmZEMzc3cS9GZ2Q3MGVwcjBMVHZW?=
 =?utf-8?B?d2svQ0kvczg2MjB0NFVlek5nWDZ2Rit5YnU1YVQzNkpCcHlxWnR0SkVqUXJM?=
 =?utf-8?B?OWlEWEt3K0F2YjN0Y1JZUTRsanNOZjNFN0FSZ004R1gyU3A0K0IyUG8vUHZH?=
 =?utf-8?B?a25ZbnRDRnI5VUlGemh2NkZwbUx3Mk95OTdhaUVBS0xEVFA2ZW1qd0tBRENE?=
 =?utf-8?B?czgxeG1sT2NrNnQ3RnY2TXc0ekhub2NZZFRHUWhFV0tJOFd0MmVWdDRFYndN?=
 =?utf-8?B?Y3ZDcDN6ak1oOGpOSHJzeDZnQWFnTWMwZDJnWmx3VWN0MkZ2SDgvemdUNzY5?=
 =?utf-8?B?cXdsblV2N3hiSW85dWFUblhEY2EvcXBXOWpNYXlFREYvTzFha3VtVGJCSHUy?=
 =?utf-8?B?MHNLcVdmNjR3RExpUVlXd0lLWnBlV0pYVzNOdzN2VEZKL3UzWlpadnBzY0lv?=
 =?utf-8?B?MzFxZm1PcjhVQ2p1dUFOWUlXaHVNRHRuV2FUZkJ2L3ZPbndVNHRibVlLQ01j?=
 =?utf-8?B?R3pZUkVsUXJDK01mSG5MRGYrZkJGL3htekVnMTVYUHVWdE45bVNqbVF6em80?=
 =?utf-8?B?RFFheFA3S0VMejlSTXgzN3c1QkU3YWxodXpvWEpsWUpRdmVyYVlpZDJPU1E4?=
 =?utf-8?B?cTl2T0xmaFdDVEg4aHVjSTFWS2FDeXVSS09nN0dFRUR4bkk5YmNSZVRlcSs2?=
 =?utf-8?B?YmVMMVpMbVpFSStPUVN1UllwZStHbE9aejBtZ2FKTnBkc0RGWjFWN0IvTGpq?=
 =?utf-8?B?andxTXhxanM1SElqMDI4VzRncTVZUjZJUU05UVZlOXlSNnVmMHRvMGlvMkpy?=
 =?utf-8?B?czgxTXQxamM3N09GdGN0cnllUGVmNWtOSVN6Tyt0NlVhbDJxWkxCc0VTOUxo?=
 =?utf-8?Q?SJofQVxyZema4Pls=3D?=
X-OriginatorOrg: kontron.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 89467658-c236-426b-8f0c-08df5507ee1c
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:47:45.9437
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p/OSx8nmq9cNeSaMCccJrWraFYtGjJe3r9Jluj3dNQDTzAHfHBalzkU2yMPDLZZx4adln7D6HYxYzlKMGTCctryRVhDXdqKYIoTrCTRp4jM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7769

On 07.12.26 10:27, xiaoning.wang@oss.nxp.com wrote:
> From: Clark Wang <xiaoning.wang@nxp.com>
> 
> This series adds Ethernet support for the NXP i.MX952, whose NETC is
> revision 4.6. Its NETC integration differs from i.MX95 and i.MX94 in
> the following ways:
>  - there are two standalone ENETCs and no switch: ENETC 0 on PCIe bus 0
>    (RMII/RGMII) and ENETC 1 on PCIe bus 1 (RMII/RGMII/SGMII), plus a
>    single IEEE 1588 timer;
>  - the NETC system clock is 133 MHz instead of 333 MHz;
>  - the reset value of the ENETC 0 Tx byte credit registers is too small
>    for jumbo frames.
> 
> The DTS patch set will be sent separately after this series is applied.
> 
Tested on the i.MX952 EVK with ENETC0 (RGMII, RTL8211F). ENETC1 and VFs
not tested.

Tested-by: Frieder Schrempf <frieder.schrempf@kontron.de> # i.MX952 EVK
