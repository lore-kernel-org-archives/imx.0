Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578894;
	b=XaPDumwa2Jxb34RhahsZT7REb4XHPGpMybEGY4djPgjJldKj/rkRINlxGANAPZzUNHuq
	 EEatLEwfeMUme6pAj4sqQgpcxnRtrVmsXdl6cQxhL3y2kypiUM2WxSN+bP76iaZgrAsUN
	 A/RDb4LheInoEHkCp1n2uakuqsiUjEco12Gh4W3I7ZlVRdFdDUwqd1KXyE+BF3Eafb+Ul
	 ekVOLBftUaWXQ4j2Fj48/FWVTswL5RuZE1bRwDoVFlJU/4kZAlNlPlDeWXZYPqthZfjyj
	 2yTDA0+25ko4kM7zStsZvfMwI0vDnYW3mBFjH+r3NbFGds95Z0HiJs9DzoeZK3bYdAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578894;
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
	bh=VQOKfNczi9eOxM6oGTnv1bdLeFIOflO4HiYdOXzDTEw=;
	b=5Ms26b4yVo+L3WsT77QxCjURhEugYURA4eReoHsYj9TXNhLh8J5rqquztfQku+p3AVeg
	 GR2mvUYEu0syj8ydr9zW+deNJw1/gLtxD2vYPwwuI03puIKx6v4M+81YXR4Ac3CsfmJhH
	 VYnkSLgaw1QuiGXNwqnS3lS3lo/mJjvxcG4xBqYHOC+poymE7nirrqXRUVMyvCvq3YvDP
	 aDyIA3FMKMYX9X9b71tDPt2F8SimmquzH8CAzTkLufQMZe0J8zD9DM2MKA+aiJ4Z91Dk1
	 o7hNv6VeqQ0whowtqXpcJGW1PDiA+n3F5UlnN3vfoshByfCp1kvIYGAX79Kv/9Gt0/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DdUOaxPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.3
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013003.outbound.protection.outlook.com [40.107.159.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C20606A331
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C20606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DdUOaxPB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cNaSP4G3Z94zajYG+1+MPdkXl/0vz4LilN3CudQrmr05ShbYjmCVpT+B1IN7McfjvzOLU+0uYl96BOYfQePt1Ljzl4uQjGfAkthCQoJe4PMxT5MhQBai9t5NndkTtc9YB6qa/a+UwAv1LyAjWf682F21oCEUgrfC5vJfBWa1zZvTD8OuOZSH8yb2Rik44UfLUCzig0jM7qJHeRONmWbwMOKvIN2rEbL9xbKoO5M4Pi3W/xbsnRv4HFBQtR0jWBNxZKoXX4Wgu36TenNMpBHQQlfWWYbWe5zUfcmj6cwrXVycAS1GGjqYXPe70/7JwPEfYaC3bLJ8Goz3oFNKA9dTbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VQOKfNczi9eOxM6oGTnv1bdLeFIOflO4HiYdOXzDTEw=;
 b=yLdabkGXZeFNTATtGKzr9BNP7dF9AIhF0Q9avrknqajW2l+drZ87qWqLpZPgTg63Ln+liYUQnmhf0uLEnKOANwIUMoD07vj8Lx17jK4ZM45XFTfNHYzW+7UGxU7ihhSfLbZOvlkVa8k2DxJcnforA7flXoaKsggOgQpaz53gVixh5PPTQVZGVFlA1dGufpRvp30zYwE7hMjuCAmM78Qs2SuPLmVX5Q3WFqFiA8LYxcLcyZRG23QKHmQ5aPmxIhox+GCvdHIt3qSFDdZgFR9yBb6Qqd2QrMDXn60rT9hMJSd61S6ox8AnuIaLirQcFcJmCV5QkydYx03+wmSwgk2kTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VQOKfNczi9eOxM6oGTnv1bdLeFIOflO4HiYdOXzDTEw=;
 b=DdUOaxPBeup1w/8N+sY2pTWFModOl0NQv3A518Y8BZ4aIBWh5+9cdBVq76hs2oX5e3Xi45DwJc1n3y97RezHhkLpUPaNT1iK+Yur4C1B4FGTKUArETo68Jq9bhhKyPZG47BGN/WeJC222wPB5AnXmW+/moCPTr8enrEzN8ncA+9qnM8OniH+KRxQ+36L/FiM3mmx/UoTQFvROEA5rqXeGnot17I1/n8hGlzm5NE6PU1ImZA5shQq1dePsPcR4u4CC+4LyPItsDqXIXX+doGf0N8GYpqmiKvNdppqrF1c/YsIxQtpF0bVSKD5HwXDE7B2uBwwkRAuVnVRQmJTymztyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by PAXPR04MB9202.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:28:10 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:28:10 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Fri, 18 Dec 2026 16:27:08 +0900
Subject: [PATCH 3/6] media: amphion: Try hung cores only as a fallback
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-amphion-pm-v1-3-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
In-Reply-To: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2PR02CA0155.apcprd02.prod.outlook.com
 (2603:1096:4:c9::18) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|PAXPR04MB9202:EE_
X-MS-PublicTrafficType: Email
client-request-id: d869b42d-1c09-4bdd-b4ef-f52da0e71028
request-id: f8193081-b192-4e5e-c540-08df5cd877c4
X-MS-Office365-Filtering-Correlation-Id: f8193081-b192-4e5e-c540-08df5cd877c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|376014|366016|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261021121427099003|261026140227099003|261021123027099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xC+eHkmg42ubWc4dQUzmBaUmR1Q1vupjtygcSqqypPYjaVskv5irl4IcLNjjII3IjECsZdTedg1jO2F3k0yMjlMPzk6iqZRn6n7mLHCItAC6XYXyW6Un4eTxbk2JhQ4w37V+o2LKEYr7rkwqlECIGQipWn9XETctxy5bOPOjHDyITnJz2KNXyM/x7kyLVayXs21VZBWVaFi//dX63Ww8r8EcqFnfxloI7WG6g4mSNpMmAsdkhu1g8sFt22Q0NFK4WfOpYHqWvnIi4uzgQ114DWIDv9k/n+kbrWG/AS7omjnTkuwXkC0aJWEZeA/KwtWg/Y4FZ0ikEVUK4TE7sLOvYDCK4xJP/5mCKRPcywPGQmmavkFpr4RWnv/xj0lUcIs/5sD6vzySHQn6iLLbHJM38hTWgfOJMPI6dcRNU5RChdhQOGpCSpAQ2etYgU88oYo91k/XshYw5jFZrMX9XhwOrkUWXHkRP/PcJ7FdSurEqGNV2+u11uv9zL42CBvLyJ4XulqsIB7SBck8Tm/DV41MsO0/30B4Sf5KWsLZoSMUr1pL7t7RkmC3EzyEEVuVsn8QXDnupY/lTW1sQUvqsuuKXPq+2N57K3EeZgZgk1EH9UWvBIfxTBDYXA9GS8CQKKYW8pUO+z9n8AJNoo9/Q8XR7qUZOKWItRdhtT87m2RmFmA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(376014)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SEdVYStCakdoWi8rQU8rT0ovZlp2ZmxNMkYwMGhaRzN4bnVZTG9MTDNyTmV0?=
 =?utf-8?B?aTlqWjBCNldDWTFxcGxJdWxGRlIrRytFbjJ3ZUp3L1dMSDh5UDhtMHVqSU9N?=
 =?utf-8?B?ZlRGUERjZDVLbENnYzRNZTNxOWNTbStlNVlHWWV2V1V0c2dYV0FhVVpLeHZq?=
 =?utf-8?B?RG80MHlLdXROWUxYc2MwY3hwTU1vK0JhQUxpKzZaL1NzcDAyVFdXR0h2bEp4?=
 =?utf-8?B?b3M1aTRQRXR1bWd2K2FuTnc5SzFCamhCRVhBSDBOdnNNSUVwMWQ4UUtSZDN3?=
 =?utf-8?B?NTF5Mk5TTWZJRjdBb1JQb2tuL3Jwc1pvNE5xZTgwZjRkYlRyQnB1T3BBYmxv?=
 =?utf-8?B?Y3BQbVhla1ZwS2hMRVZLZzMvTThSRTJySFRSRG9maEx5MUp2MWY4WkdEOXBC?=
 =?utf-8?B?ZDNvbHBXYTh6ZzN5UGJaU3ozUVBZVGVvUmR4anptaDlvYzU0Y01XeDhNSVBZ?=
 =?utf-8?B?ZmlTaStSSnE1bXZsMm5JaWJIZm5wWUZVQlMwdEJTZ0d6K3pGMmo5U1hYRys3?=
 =?utf-8?B?a3o1bGxhNXVkS1g3c0xwTHF4c2xiSFZhS3NYMXVjZWVZOE1RN3NKY1FRMk4w?=
 =?utf-8?B?MU0xbDZrU21CQlFKeE81KzlZSnNFQlVkcUZqUjhaSmVIVzkvVndyMTgxNUd5?=
 =?utf-8?B?WnBta1l0eVhEdVhkNXlsMjlZUTczMmtrd1JTOUhERm1Ra2FPV3VjeEJ6RnlG?=
 =?utf-8?B?TUpSZDBGdmxzcWJBaGxBVGdJejk1OVZqb3dab0hYMEJwQUQ5MDN0RnlIR25V?=
 =?utf-8?B?K1FQY2pqNTh2WW9JL0t6S0thdFdpQmxESFh4YTJEVGVYNUw5c212RE5sY1la?=
 =?utf-8?B?d1c0U0loVXhLUmpUZ3lSazZyeEN2MUs4VmdxWS9SNFV4eDdlZCs2UnYvWDlQ?=
 =?utf-8?B?TjMrdmx1WGlaY2ZUZkEzT0lTWU1xcThsUm9hZTkzZmRMdGNqWnk2Z0VocWs4?=
 =?utf-8?B?Q05LYjhSQUJiMjAxb1JET2RSdVNzdFhYc2tnZ0hCUkNlaW52QU5MOGJrUjZm?=
 =?utf-8?B?RU1Kd013V1dKcElLQk9CYXFLYlFEeDdBYWMycFZxWGFNY1hDWWFJOXpJSERr?=
 =?utf-8?B?ejNqbXBmK0dneDhsMXdVY2huUGRRTldRZ2FNSHBRT25xSlhOL3NjSDlMVVN5?=
 =?utf-8?B?U2FnU3ZyS3k3Q0ZQWEJTWlJrVC8wU3lGSEpnWDNMRFBURXZYNWxkM0JtWVIy?=
 =?utf-8?B?MFVvZURkdHU3bG9LRU40T3Q0UFIreHpmcFZFc0RDWU5sajU1L1pNQ3VPQUlJ?=
 =?utf-8?B?R2VFQ1BCdFIvWElEby9lenpTRnN3aFBYVnFUQVNXTTZIc25UNmZXNEFUVTBX?=
 =?utf-8?B?bVFNdDZaaUtqWUV5TkhPNmFqeGlobmhqcEhqYUFHR3RDTkZoY0MvTWJ4UzBj?=
 =?utf-8?B?ckhpSG1HQnlPVVpBMEVjZ29BeUFJK0U4L0tUU2UwN2l3d3lIaSs4Q05LQjE5?=
 =?utf-8?B?VmE4SGZ4S3pzTDI3T3FaaGZ5OWxOWnFJVHhXenpkaUg5UWxwSWlqL1hxYW5R?=
 =?utf-8?B?Z2EwWXk1YUE5Y1VFMXZXWmh6NndFZmpFNjdMbUdxd21Kakk3NitkUStzaEl1?=
 =?utf-8?B?WDZPMnNHWDc1OVNybERoU09NKzU5cDJIVVFyelBucUlpVlBjaUFHMHpNUURl?=
 =?utf-8?B?Q1lsRGhEWkxnQWpZeVEzWXVPYTlzcnhuajl4d2hFai90c2sza3pxc3FqdGUw?=
 =?utf-8?B?M0JOalQ2eWVwMnVtREhrQkNQejkvbHJoNXJpMkl1YmlyMFBBZ1dxZ0kyTnZs?=
 =?utf-8?B?SytUemJjN0wvZ1NjTzQ4a3IxRm82NXlUTVRZREhEaHl6RXptQkhPZ2Vqd0ZZ?=
 =?utf-8?B?V3dTS3kzc0FjRkNBUVdmZ1RPTnlsYXdXUlBOTzN6ZjR1d2NjTUsrZ01MalRW?=
 =?utf-8?B?UUNkeklUeWRIVjYyc1RvRWx1b1NrSmhKTnZtR1lwdGJtdEdpUnRudGw0c1FS?=
 =?utf-8?B?UHVaUlRCL2N6TEc0bHcvYjNFR2tWbFBuN2hEdU1QTjFmd2lvV3I5TlhnNXJ0?=
 =?utf-8?B?YWQ5aDh4dk1mVFRmNFBlVmdUWkdqbEU4TmxmMW0xQVhtV2lpcTVIbkN2STJl?=
 =?utf-8?B?WXNVQ2ZreVhOdDNvTWxrdUE0R090N1VFd0pXYjljbmIrS0h5NGV6U0lnSFJi?=
 =?utf-8?B?VHovSE9jMWhmNXlvM2RlNEhKVm4xemVjRHlDemRoaGF6Nk1ua05tZXFYTnlq?=
 =?utf-8?B?M0NLWXJPSW5wS1lZUTlRMDVIZ2lXMnZCMnJRbW92WXBmejlnSjg1bm9HM0tw?=
 =?utf-8?B?bHk5M2UvYW0xMmJLN1J3NmpqOWJhS1BQU2cvUlFETGt0RmVxRllxczE1VFBS?=
 =?utf-8?B?aVg0SUY2a2lQUDNlYnVObW9nUVZEbUpjZkNJMGpyZFdzRkdMOE5KdHpTUGVr?=
 =?utf-8?Q?39Ay/p3vct3Uu3NfEaXUWqIZlljRZsWFpKqan?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8193081-b192-4e5e-c540-08df5cd877c4
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:28:10.5089
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: apqKWftHOBTZqat2mI9C+yehGEkp+FagFu9c4VKfshOKfir8ga8Z00IlmLRqn2N1RNvLdnmC7qTvziKuBq9MhytP8GReWiMm2Ucb3N8D7Vz8Vn9jIYWvhzg5bHOsLjy2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9202

A failed reset can leave an idle core marked HANG. If low-power mode
preserves the hung firmware, core selection can resume that core
only to reject it and suspend it again. This requests and frees
mailbox channels under the selection lock even if another core is
usable.

Try cores that are not marked HANG first. If no core can be acquired,
including when the selected core fails to boot or restore, make one
fallback pass over idle hung cores. A power cycle can stop the hung
firmware, allowing the driver to boot it again.

Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu_core.c | 39 +++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 8bd546174705..bf090fdc753f 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -195,7 +195,8 @@ static void vpu_core_update_state(struct vpu_core *core)
 	}
 }
 
-static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type)
+static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type,
+						    bool recover_hung)
 {
 	struct vpu_core *core = NULL;
 	int request_count = INT_MAX;
@@ -209,6 +210,11 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
 		if (c->type != type)
 			continue;
 		mutex_lock(&c->lock);
+		if ((c->state == VPU_CORE_HANG) != recover_hung ||
+		    (recover_hung && c->request_count)) {
+			mutex_unlock(&c->lock);
+			continue;
+		}
 		if (pm_runtime_resume_and_get(c->dev)) {
 			mutex_unlock(&c->lock);
 			continue;
@@ -370,16 +376,16 @@ void vpu_inst_put(struct vpu_inst *inst)
 	}
 }
 
-struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
+static struct vpu_core *vpu_request_core_by_type(struct vpu_dev *vpu,
+						enum vpu_core_type type,
+						bool recover_hung)
 {
-	struct vpu_core *core = NULL;
+	struct vpu_core *core;
 	int ret;
 
-	mutex_lock(&vpu->lock);
-
-	core = vpu_core_find_proper_by_type(vpu, type);
+	core = vpu_core_find_proper_by_type(vpu, type, recover_hung);
 	if (!core)
-		goto exit;
+		return NULL;
 
 	mutex_lock(&core->lock);
 
@@ -391,15 +397,28 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
 		if (ret) {
 			pm_runtime_put_sync(core->dev);
 			mutex_unlock(&core->lock);
-			core = NULL;
-			goto exit;
+			return NULL;
 		}
 	}
 
 	core->request_count++;
 
 	mutex_unlock(&core->lock);
-exit:
+
+	return core;
+}
+
+struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
+{
+	struct vpu_core *core;
+
+	mutex_lock(&vpu->lock);
+
+	core = vpu_request_core_by_type(vpu, type, false);
+	/* An idle hung core may be usable again after power loss. */
+	if (!core)
+		core = vpu_request_core_by_type(vpu, type, true);
+
 	mutex_unlock(&vpu->lock);
 
 	return core;

-- 
2.54.0

