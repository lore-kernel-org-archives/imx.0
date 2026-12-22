Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921355;
	b=zwjsr8VTlhiAEB+LobZlYvTxtyBmmcU/Lv5KgI1TYI8ZsrcR0NEQaoC5Oz8XzIR0mXQY
	 t1oerHP3JLqXZY8+7JB8XRjrLkqply0w0sKEZQ1RNDzTXVMMZ6pliIMnekUixN/7QPSkR
	 H4CKwa88Aqx1ESfRHdVBauvD4ko2CKdRHpY2xMKGF3zAKop0Xes/eyhmoS/OElcjcW6MK
	 RgZHSYzqECLgzlfynMkPzqoXiXQC5IdoFd+ZBL/KQhvx52rhQfV/x/C0qG1kg7f27fdjf
	 M/XaM8rt+Ap2UKHow9+rtzJKHbeo4Ibj8j6RVS/rLpeRC6oM4BppjcGFq5mj9OsstPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921355;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=kAv57M2+wyasGF5mtTPadPSinstWkLoNUMQgxTfz9C4=;
	b=D+AGu5Bdx8kKk/SK51YRpw0dS+xGKtBov0HRSrHrHQAqIQkx/gWum1a2WIxxOMXG5EqN
	 zd7HNH+FHLY7/OoPhFHpX6MuwfxkiRRN0aGOE/CuaQLsNJoKNxRRbneWAT4EZPgKF1h3a
	 GM0WbIJ9CzJgctctJdtyWMfQVwN8j0nGui1es8D6V5LyoAp9vu/4x+GALuGIXXFPxQ+ai
	 KunQ0S8meGKe/F+11kqvEIllQqRE30AnvW1o9OGqIbu8hTTAbF1LyOWF9Aj3I7Cj6d/tU
	 8oTuP91XR2tIhHqqRPu/m3Uxkj0nwA+TohCgnAHWD/9jpK4xFsJ2Tu4nzz+aFm4MDUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AWwAohpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.25
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013025.outbound.protection.outlook.com [52.101.72.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE08606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE08606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AWwAohpd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TAV+pePlM5eF+1Rs2wR7oNiSU17GJuWrqCDWtXBizHQFFD52xiSCxdybAKfWX2qCJveeusHL2zoJDtJgKX6Np68N/cnGEcnpc4VHrZ42yJ92mL5JDm/0NVF0zeP+RiCKQjYCdT2+JUmc3+wekDwWK+o8xFCeshxZw3HyJzEJPKLkhI6QvPL/VMfWI1Ykc5xHDIHHop9lRzePs+9Jqtqs4YaklLQiYBlssnMHnXcFylVs0r5SAsbIeGwhA+2PPHZl07sC77dHBqTwK3deM565boesmoOuPXBY4qsxY9NCTMHGGOj+GWHgEqYEQ4UMi71fhBKa418//PLjFq78kT1faQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kAv57M2+wyasGF5mtTPadPSinstWkLoNUMQgxTfz9C4=;
 b=m44NIOXVGcKIa5/uxmyLuNIoxHRp6Ihs9xWwqWiQJuvkhO2lHpziWsRSCXmYBvGAiSC7hjdSHwtwLH/wq/jRc030EO8bSmBDfdYrub3VET5CR4W9eK8bAgBXZ3Qg58KhkPZFbYPYAw8Tc3C3XRk8k3SbU0QGaecOTV16SCxbSVjEMkLWorFzQ68N8KRYq/v5W6lXUn1e9m48RkemqdtkfkPdwP/ZV9TjZkddLyJttUl6nxn88rlrfOBVfo3bGw2Z2splEd+VmG79XXWktLa6tHV82TqSYcq120U5xKbKvujo3Hs4ahw4xTIX6xp6vt2SqcRvtMkuj76QAfFGJ3CnqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kAv57M2+wyasGF5mtTPadPSinstWkLoNUMQgxTfz9C4=;
 b=AWwAohpdrNVFBPRCfzCfZEDzyIBISKLQAdtAZbK+bVbAeQEOI2K5Pu682U3uMRmFT66Fy/HAEOxybNedebY8AF5bAlS6Ku29Zhi7Fic3Qe2MKaAA6bf7QLsxvC6dN4s/ZfjAKE4L1tzycdrqQU1Py+BT/Q+VBj7Tnf7/IkGWZTAseFkc/u4iuJc+kdxqoifqkK5v0nO0t1Upu7127jJWRGoYKSpmx3Yk29jd/JdSQcqoNaoAi0diDPAra7JbUPAJGGaXeUnqR/5xdPjRatfq+nIp6TZIT6LCLvey2Z+6mBVqxsGOY76ENCDhEr+I0VgqfcMC++tTbfjKfXdlFVb/rQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by GVXPR04MB10706.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:52 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:52 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:42 +0900
Subject: [PATCH v2 5/8] media: amphion: Avoid waking cores for debugfs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-5-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2PR01CA0022.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::14) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|GVXPR04MB10706:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2ec72fe5-0209-40ac-b2f6-c886392c3240
request-id: 96cc50d6-ec9d-4628-bc4f-08df5ff5d2c2
X-MS-Office365-Filtering-Correlation-Id: 96cc50d6-ec9d-4628-bc4f-08df5ff5d2c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|19092799006|10067099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|261021123027099003|261022105027099003|261026140227099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	TbC2rDscTZmEe1fpQcbiIbsOOEanf+NeRaSfNgOmVUmXY4oCXVhnJMfUh0fX13GrhjBmlEmrgXygDdhv73CTNOVcivxJ2ZjokbAAk6CALbMYaznk6rLnCp6O29wQi84gclE+xIwKQznINSlxFVms6qlM+TVHcEV0898bKEIeWB4tSwKuAqRZyBaaCjWbm3D6LUoZGH1Wxwa4++p5huHMbFmsJLPOWJP3ZWx5CNhzsS6fT5HBjwvWv744spBNZNpjyu9tTVkIkCRRwycN+AZoNA59ltb7/GFI+pWqXflneR1Chv2/ZfSucTgnzVK0XwYv8MJmKypRtgXhfq46kUuZRuKjHL2I+ncLmnJ6hblaXKiQEO9IMdKmt6LjMtGQIE2fRbm3VnmYPndAErR7po0uLzrP06ecNfW32PrtgzN8WBiRQJKrxSf/u8syl/2qtcGZRwQOsruKFsyL3x8s4U5twleLXbHBd3pQ2oESBRQ6e0pWqe50tg6Ve9ZZYjNtlyDUmatRv8px8y3ze7DTAkm1KblAAxLch+fqPD1//xiuYrokHgLiqq6BJYfxTZB/aMJZ9LI0fT9FaPeVj1dSBaaR1+BASioQ63bqGiGHu+DsJ33yHKn1hC2U1J44CA3y40wQS+EWc+U9v/rRM6iTn81BMWAmGh0uwlD+Abbbab5+SYo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(19092799006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261021123027099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFBqY0NSZmI5ZWhCY0I4ZEtlci95V2JtczcrVHdPcjdPNTRwZnRldjRndVpw?=
 =?utf-8?B?THdIYUpBTkRNckVZa0U3K3RMWkNJRGtJSVdjV21QUkNUQysvU09yTEg0b3Bo?=
 =?utf-8?B?dVA4KzVhWDR4TTRRRHhzcGV4b0ZKcEpiQlFQZXlxUkxZNHZaNXZuSFJUOGlr?=
 =?utf-8?B?eGNEaDZ0NFVlTzZUSkhYNTVDRld6VnEwcmlnSHp0ekVVd082WG0yUFBKTk1J?=
 =?utf-8?B?SDdVWmszbmRxZFFIeVhCeXJOOG01OW5kN3hhYkZiaGhTTFZ4dktvS0hqUDJ3?=
 =?utf-8?B?N2xaV0dibzRlSnYyKytMbjAyVE5rb0hzSWtNeVdUQmRJZDVqTW9zS1JHbjR2?=
 =?utf-8?B?ekJCa01xdkpSWHV5SHJwRzNUcms5S1FBSk1ON0JBdFNZTUk5cFRWZzNtcDJX?=
 =?utf-8?B?NnEzanVkYTlIdm0yb3lUc1p0b1plZjBhZElZT3dBVzRGUjU1ZytQamYyMk4w?=
 =?utf-8?B?QXVhdTcyN1VUem1qTGY4N0ZNdTRUbFJUVzgxdWt2YzZRRHVtc1kybjFXS2xL?=
 =?utf-8?B?NWxpcndTZjhrV1BCclRxOU1JV213djIzMlBlbExDV1pieUwxT1FoZTVtbWZN?=
 =?utf-8?B?S1JWblB6YjNENmEyV1V1blJqcFpKZ0dOK0JxdjROa3B5T0pSNmplSnFQUFVP?=
 =?utf-8?B?K1pITTdxd2NrRHhOTDZTUkVZRjZMbnBnVEh3cjliejhnZ3AyUzBCT2xzWGt0?=
 =?utf-8?B?a09HZFZNRGZGenJ0Q05xYWdtUHphbHZRMk5CMy92Zlk1M0xxYVNyWFVvTHNN?=
 =?utf-8?B?RGhodWwweTBGQWVEVk4wbnpFM09kNlR0NW9wYm04WC83RE44QnM4RGpNTmp5?=
 =?utf-8?B?bzIvcU0zc0xCTDFOVTNRb2RvQzU4b0Z4TzM0M3JOSG9wNlA5YkpKaHNEZzdq?=
 =?utf-8?B?aVhJMDVrQ3ZzUm05ZHJhbUlpaVFWdWxjNGtSY2VZdlJCbHRtcTA4MnVsQ1dP?=
 =?utf-8?B?TEk4VFZpL0kyTFVMYW0rSU1seUNCNDVZbG5OdDhJekEzSXZKM1p0ZGV1N1pK?=
 =?utf-8?B?aFEyY1NhSlkxZnJNNE96NXhIbFllTmljVWRtOUFZUXhaMm5KNU44Q2ZoNVFu?=
 =?utf-8?B?RXp2enlSSGZTVzNxUy9wVDNHNnVHbG9NaThmb0hydFdCQmdGNDVKMDRSMGt1?=
 =?utf-8?B?YUtOK3hqeHlTRFNtNWxnblhocGYxVjdBcHo3a2RRc0R3VnR1eHZ5NW5OK3hR?=
 =?utf-8?B?eDQybTZmUGF1OExVNDFjMmZ3WjJjeFFYVWFwZDZnUlVwelVIL3kvMkgxT1Qz?=
 =?utf-8?B?WUtqeDNIdE16R2dKcndJWVYvK1BnM2tzakU5YXZwbUlWTUFVZ3RRVzQwaE1x?=
 =?utf-8?B?Mms3SWU0azNCR2lEZmRpYkwzQXZ5OTMrdk14cGVjQmNEMlZwVWVzR001SU5K?=
 =?utf-8?B?WWdRaVJhY3M2d0VkRjkzVjhDaDVtdHpYVTByZVUrU2Yxa2FvUS9uS1hsNzRp?=
 =?utf-8?B?NVNmdUNocUVtZ3NQSDR4dWFSOXRXOXJJczZ5WHkxSGdiSVJ4aE1nOHFuN20r?=
 =?utf-8?B?SzYzdXJWVXkrdFF6cWhDZExvWGhxUWN3RFpETkZxZFVxclNqRzF2ZVhSVlRD?=
 =?utf-8?B?anBnWmRqbUdYS2J4RU96dmJ0SDQxcmw3c1ZEMWdRdnlLUkxseXNzUDNaV0J5?=
 =?utf-8?B?MG5DQWc4TmJJTE8xRGlvdk1iMVYrNGdjdUtZcU0rcGgySFcyYzI4NGtPeWd0?=
 =?utf-8?B?aXo0Ukp2ZkZEQ0ZOazF3SlcwdzlEOTd4TGdmV2FiNTRQOG5KejNrWloxVVow?=
 =?utf-8?B?WUhqZmFjODBXOWdJOGlzSlJzcFJsTFZVcXptYXc0ZFowSmNTMjFNSzBrVEdm?=
 =?utf-8?B?bVNTYWNSRUw2RHd1cjh5WWJ4UTJkKzVIbWJXR0NRdEFkV1VlNFVOZW9scnpO?=
 =?utf-8?B?RFE4aENzRTFSSjBMc2dLSnVZNnd6dnJ5TFVxWXZVYk5TaDMwNnVyQkorejVX?=
 =?utf-8?B?bXR0cHFFOHNtbFRaOUZuN0R5UDFuYVpKWlREME9xd2NBcHNaL1RQSG15OTA2?=
 =?utf-8?B?WjRnazA2K2NSNkltc1FNYVRXejJ3YVV3cmFWdmNrdnZHcDF4YkVUTE1oRnNS?=
 =?utf-8?B?SENuSnNoeEx0aytQa3BqalFaQ2l5bElrK1pVdTV6N0haTVFTUTAzRXJZOGZD?=
 =?utf-8?B?emxKeUVzUnlPMDNaWEZ2YlBDMDZBWFJnTmdZY2p3RlAzVTk2cHV2akYyMjZz?=
 =?utf-8?B?YnRKQmk2MGpPeU56K3RxNDRnS0kwMXhxNXIreWdJQ0h2d1VuVjRSc29kWFlr?=
 =?utf-8?B?dUM5dkNQOHJWZlhqV3VGNk5UeVpPbHBjM0NYNmdSLzNKdTgzMEdJTmgrcEVj?=
 =?utf-8?B?M0svY0hueUdvTXBleDZMQ1ZpS1d0a1dJQkZCZkovKzhSMUpndUdMUmNoYUwz?=
 =?utf-8?Q?SYcaNx4puYIy78MtEW4yWp333VExVIUWp5Qaw?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96cc50d6-ec9d-4628-bc4f-08df5ff5d2c2
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:52.0280
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H0UGEssXbWJgf/NQUd+OcDThvboJb6N15CF772ZitvXfk84eZKmiFPaoR72+/eTkIIDz49Tt3LuJ+9IqXaYmE/lzGSY4DYCmN6tpNFpOO01x5nFvNc5yFnfFn0mOhNQY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10706

The debugfs status file reads CPUWAIT without a runtime PM reference.
The read can fault if the core has lost power. Waking a suspended
core just for this read would request and free its mailbox channels.

Take a runtime PM reference only if the core is already active, then
read CPUWAIT. If the reference cannot be acquired, report the power
state as unknown.

Fixes: 0202a665bf17 ("media: amphion: fix a bug that vpu core may not resume after suspend")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/media/platform/amphion/vpu_dbg.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_dbg.c b/drivers/media/platform/amphion/vpu_dbg.c
index fff4df4f450c..5e7a3c087e81 100644
--- a/drivers/media/platform/amphion/vpu_dbg.c
+++ b/drivers/media/platform/amphion/vpu_dbg.c
@@ -248,8 +248,10 @@ static int vpu_dbg_core(struct seq_file *s, void *data)
 {
 	struct vpu_core *core = s->private;
 	struct vpu_shared_addr *iface = core->iface;
+	const char *power = "unknown";
 	char str[128];
 	int num;
+	int ret;
 
 	num = scnprintf(str, sizeof(str), "[%s]\n", vpu_core_type_desc(core->type));
 	if (seq_write(s, str, num))
@@ -268,8 +270,13 @@ static int vpu_dbg_core(struct seq_file *s, void *data)
 	if (seq_write(s, str, num))
 		return 0;
 
-	num = scnprintf(str, sizeof(str), "power %s\n",
-			vpu_iface_get_power_state(core) ? "on" : "off");
+	ret = pm_runtime_get_if_active(core->dev);
+	if (ret > 0) {
+		power = vpu_iface_get_power_state(core) ? "on" : "off";
+		pm_runtime_put(core->dev);
+	}
+
+	num = scnprintf(str, sizeof(str), "power %s\n", power);
 	if (seq_write(s, str, num))
 		return 0;
 	num = scnprintf(str, sizeof(str), "state = %d\n", core->state);

-- 
2.54.0

