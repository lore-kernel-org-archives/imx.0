Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027045;
	b=LMGZykXA9FDSEI6Bff9Kn/PXl96Ws1eDY3ufxGRUYwmsS03sOQwXRbprDeS+Kft8mFvW
	 Tpv5EtvUNkerBumNzTAUCBHyybf3xucUWTuzraILqXFhLpWTPFgbISm3spinRPq5VsKHQ
	 g2NqlaiOsmaBosBPpM1VDgI577BZAEGErgdiVM2PZALGANAukx+V5bybLKRLABJJkQ6Rx
	 6gprOGn2ZS7d0RioZNn3JbPKB5LTaI7kSSniP5aFjp+JzZvKFbsQErWhCnNyT9tLC0F9a
	 uWvf9r/NkIm24edL9CLLo9mgrtnYJAs1phLo+jC/0EJawsYIU21d6tyLZ0cUJoZTn5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027045;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=wKq6/z/OMRWguJzH7AWRX7judjT6BuePJFuQGEIODJ4=;
	b=iFgNkImGSihY9HhjHzW1Q169xIZxiOqBOHXpW5VrKYcyQDrMXg2tmgW9n8Qg3X0gZSvo
	 iwLlRzL1nlrXGm7MGrQM44I2K0ooltJbqx5yZdZhoGmdzzMP5E4PPnFYsax2DZGSxJ101
	 b3UaekA+u3ZxsvusCiiECw31N2QPj2Ck8MfKVgtMRb+yy8ZkP6b22NjOAaUL1njOd3fTb
	 GGb9cRORGdL4d/MZ1dq/I7aJvqN5meS9vkDayRTuH7ixQBTs3CqL3RM9mLNo+1h1HnStr
	 mGEvjziGGRznScq8unjK3Vwk28MZ7QWmgg/Fa2H4c2sv1cUu+SADpF37qSGHbE2u0Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gZCtItHs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.58
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013058.outbound.protection.outlook.com [40.107.162.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3D8606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 08:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3D8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gZCtItHs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qIplnUKORvgvmjS3ji0y6f3kXFojoePZgkInDpf/se+TF/cJn1xJRnflG4NTsDJk6fz+mN4JToORZn0zQaIQzE7E3jcjwaCBzXYtJaSMPp+xd1n4L6EFovY1i38P+LizQ04DZbX+FnbG5qHM9KPe+QKUQOOa+iNalU8MlECCiArxDOjT5HCmsL8IhusM/v4TdHq3qITB7Xc1yHoBx2dOnGCmOQcZaYsLS39iRUjPCXA9wzJfbIJVWJeLEJ43Wx/5IQVMH40nLmO+u8S9hHH5Cu9TZSnL8GpPxD03d4yhVoMW2ppn5Aqj4xsg8gyBco62d2LefKpCr0Ko6kJeUiogXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wKq6/z/OMRWguJzH7AWRX7judjT6BuePJFuQGEIODJ4=;
 b=LxPHRI4dy+PNewoBA1QKBTn9pNWWhHv3sZ0RkjmMopJG70jUA1Hpp5OwKEujSDIR6SSPOaEzLs7IqcY3wUB7iCRbzkokmPvqvR3DsE4TFVcX0PsDkOvdYFBJgMvYWws9kaS+eWkIqpV+1BDAn56WqKZenkqIIBwRKG4cjlYBmn7VxC4r+9xbF1Lm++l1fDUfzATyVveY/SYsovo1YoHErgOHeA2XODn6/qSHHYAUvnMVCP1z1iiEqOj9/+RGdaj6/hOHggy6sROrn2wrKbcAFflf2JLT15CXmrywJ+mi8y5iNVG4kInNky2Ycn5Y3Y6SGhefR3LtkjBzU02V1uxtYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wKq6/z/OMRWguJzH7AWRX7judjT6BuePJFuQGEIODJ4=;
 b=gZCtItHs1tM0j9vQx8lzd0l3LIQ1lFWW4jnlv80/LymCn8QZVhntO3aj1PzLG3C0gOU13wLgmr6sdgiZqnqQab2FjhV4yss6rp0c54IJs3faUy+QaQ5gOdBPbkGCZ2ug+p8yIinD6sCjS4Jspa/ovrzDPjVbjKbqm7HZ70qUqN1eBnj8HT9iZBCDjnLOgMoPv66yF9EJ9gq+NT2D3LoWVN9dloUub+ek90qZA8fIVxGJG4syesQN1Rk4AW4j+tZjGYmHr5aqSmM3kS+ffFCp4BiS24Q6ZM4TcTUxthiWTGREh3jAQGAe0WgEo/qHJNqYmj3/sAgoFleBrua/+OZhKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by MIWPR04MB013358.eurprd04.prod.outlook.com (2603:10a6:290:ec::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:24:02 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:24:02 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net-next] net: dsa: netc: break tstamp_queue walk on first non-expired skb
Date: Mon, 30 Nov 2026 16:29:08 +0800
Message-Id: <20261130082908.3251260-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SIAPR04CA0009.apcprd04.prod.outlook.com
 (2603:1096:4:28a::21) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|MIWPR04MB013358:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b1efec1-b68f-42a1-973a-08df4ebb4a34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|19092799006|10067099003|56012099006|11063799006|261022113327099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	zBPUWuJxUqVk81MYoE487qOWZPo0neQgQKxYgo8SZ+0GXs7MGbTw8uqCRR33xwTT/ImTsr+r99YP3NDUaYwmQLjf9Q5puxZFKoiqFFR4aljLZuqZpYvqFI9TPnfZMmYZcrvbaTQ/RAJGUjmaqcua55NOZcWYimJ/tE33kOYIrKauwSipHFTiX7yusy0Re5dVs97iZu8cuMc2iKR7xvgbIhpM2m6FiCqtf81FWKeL2M57qft+cwdiJuNf+3Tvb12hjBdBrd9cx/o+WU5zj3QQNAWq6r7Hs+ALlnw5UrbbkevFv2Z42n2mAgdNKhoqQJYfJaTOr6JyfKqSkDDMsOQe1x6uIW2KdfIprUmG1ca2JU99KNYHESWxmEZL0+fIhFUhje6X8Yk+kZ+3/Ho49XnQ5kBogGToTW7z7/bp/hcSmrAHXpWBoHLyMZpjxGPRTtZnCnIlArfHz2gjBF8GVQxGzAV3dUGhYyXkhc6TxBG/xZ0KEE2jENTRxsSPX45SpoL7V9V8jLplhyHJyBkrC/1OYI0P1xJv7nOOBoM6C4IkoWHdnNlRlWLubdEqtLsTv86nT6ZB+b/aXfNS5n3Ea8axlqJVfp66aCTu9t8L+eXXFWrnmreI6UsDzWJhIKJaCL648HeF+dnz4sF3lbEmtNxPswc7yxR5s+OPm6QG9KjsYL0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261022113327099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bW9ibHFnd0FWZ2NMbWxORVFOUmYyWGVWUzZOSEE3enRYOG50ZXFaT3lxOXl0?=
 =?utf-8?B?aUdhSHZLNmdUcEt6cUFMUXVBd2QySHZuMFNIdk11c1pNZkJYVDdHWkVWSitI?=
 =?utf-8?B?THRDYnRjeWRzUmVXK3ZzYzJQQXMvR29iUmFCdzk0TUpneWNPREEzemNEb01u?=
 =?utf-8?B?MkJvZzNJL0dPend2Y2xCbGE5eWpmTUduN3BET1NwaFRYOHVqcEt2VzBIaWR4?=
 =?utf-8?B?ZEJsb2M0Y2xJbTFyQkx1cEFEZVo2d0ZaWEphUlZuNFFHcTR5YjJNS01PZGRK?=
 =?utf-8?B?ZFZSZVJILzVIZGg2SVZJM0VMd0t4K2RBd1RIR1BFOXovQlMzSHBFYUFTVThu?=
 =?utf-8?B?bG81Y3kveVREalR3ZTdkWHBVeENCc3UzdmJ4emU4V1dON2xEVlhTQnJ2ZDh2?=
 =?utf-8?B?Tjd6L21UQnVTSWVHalg3ZERVZTNBN3ppYmlqdi82SEVxc3NEMFpWMFBCSkJj?=
 =?utf-8?B?QW9BcTRKYkZRbXNINXRtNWVVK25zTG0xOVNtWjBTODduN1l4aUhTcjloTnhP?=
 =?utf-8?B?WSttN2ExaS9rTHdEZXVscUtzTnk4NnVuSnczVDdQRjJuMFdjZmhIVXRjUmw2?=
 =?utf-8?B?RitCWjRmK0VVc1RpeWZWaTNDZGNwREhjbjFlQjlmWjlqcHlmMzZGVFQ5TGo5?=
 =?utf-8?B?NFFIdWJaVU54cTZqM3VWNU13aTVJajBKdzUrYnk1QXQxZmhReTJZMG8wMkFz?=
 =?utf-8?B?SWZyS0NoRFlXL3lGblp2cFFGdDVqSm16amNvTDE1YXVPZ2RxZlo2TytNVkhV?=
 =?utf-8?B?U3BRMjJPeXByMHNTNVluV0gvOEdreXNLcVNLREJLaCtVMlFYcVRFNHVoOXR6?=
 =?utf-8?B?d2V0YkVQYTl6WjRDSVc2YjBaTCtPMWpQdVI3Z0xrN0JIWlErdjZpMWEyM0xl?=
 =?utf-8?B?b213K3I1MGYyNHc1cU9vYUtBcmY3ZlVCcDJMYlZ2UWJEOS8xbVVZTkRteDVJ?=
 =?utf-8?B?VGdiTm5lOEhtT3N2ZXBiVm43OTB5dlFLT1VmNTBWL1N3c3k5QnhwZnIrWGtn?=
 =?utf-8?B?YlQ0T3UvUG1iSnlURlBXUzVMSkV3dnFka0JpUzM1NEhQMW9ZR2hwQ203US8v?=
 =?utf-8?B?SEJSM2pkU2cvN0dvTW5IS0xsSFQ4MWZ0Y2JDQlYzbjVsM3FJeHZ6dmhZN1FU?=
 =?utf-8?B?aEFmUkF0OVJCM1I1aEMwWXBtejZrR3VQa2kwWTQzempibXMzSXk4NXE2VXph?=
 =?utf-8?B?R2h4UzN2d2xjK1lmSTE1RVdjWlZVNC80WWVnRzZRbFE2VS9pOXVESVcyZkhi?=
 =?utf-8?B?cmRuL1VlRUs2MUV5ZURNTk9VdFZhcGhDN2VnRExSOGxhYjRkZC9veXBOVUt0?=
 =?utf-8?B?RVFOQzBwOFB0YU4xKzVEVG9FRDFQV1piaFUzVU1sbXVZNTdYWHRKM1BHVlJH?=
 =?utf-8?B?dWplQmdEWkkzQ1V6S2tqU0lGalRLbXh3SjVEWnc1Mml3SVZaWXVVL0RzRzFt?=
 =?utf-8?B?N3NEMGJZTGdUY2xGTmQyRS9GR2tMbHl4d2Q3VURHRldISENJYlJNc2VFTUQ3?=
 =?utf-8?B?SDFjbFZwcXJabGlCYUtzbTQ4TDJiY1F4TXdObE1Yc0FTK214ZjlxT3g5Uzg5?=
 =?utf-8?B?K3lxUFI5TTEwSjBTZmQrN3BIYlV0cFBTaVVkR3FkZ21pUWRMWk01R1E2OTc3?=
 =?utf-8?B?ZDFHY3JWMFlMK1VMZlE5em1EZGVHNmhtOHYwelJIaWpId1duT2NEVjlaZTdG?=
 =?utf-8?B?bTBKUmsvRzhKeFY1SGFNMlhhaGRid2JtTVNLUElvQiszZ2ZyMzZYUW1SeDlT?=
 =?utf-8?B?VmRhL28vZHpWWkJod21pV1FaSjlBSWNnQjhzOW9mcHRLSFJnZ3hkbkxuN3h3?=
 =?utf-8?B?SE1odW1TbmN1VjVaQWdnQXNNTkIrUHFQaVJJN3NrNEtJYXIwQUk4VVBXNVhl?=
 =?utf-8?B?L2JHYXZDWlA4QWRsdUY4ZndqeDhPTXRDRFB3S1U2bFE3Y3FPVXB5SWZxZ1Jx?=
 =?utf-8?B?TVdoZGpmbUV4Kzk1UThWY3BVcFlBb3RaekMxNkE0aExHTWZUVngzSnJsU3Zt?=
 =?utf-8?B?S1FVSitBeEJKTHlYdlBHaHVyL1JQZDhKRUFXeUQzZlNSMm56Um1JNk83TE1n?=
 =?utf-8?B?STU1cnZ3TGl1ZHYzc3BKTStjSVFzWm9zMG9ja3BYK2gxOG9qV0g5Yk03UHpB?=
 =?utf-8?B?UUNMMVdIeGpQd0ZnTW5LYTFBYmttbVFEY3VuREw4QUNsZzRzdzhQSSsyTVFm?=
 =?utf-8?B?Z3M3Q0ZGTWpLUEV5Q1ZEb2MyQmU1UGFxMkRMTFJ1aE40dHVxTEpsZk15V3JS?=
 =?utf-8?B?bHlrSmZRdTJvanlWZDdZWngxME5xNU9LbXRDT0w1bGxIZHloOWw0eTBvaU1i?=
 =?utf-8?B?c0czN0E2V0RKUk05RUpXQlZ0anJmZkxzeWNPeTI4SWY1UWE3bUI2N2NVRmV2?=
 =?utf-8?Q?0ub+r+xez6w6m2/6OMEflOfQFs5OnvY5EUM83?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b1efec1-b68f-42a1-973a-08df4ebb4a34
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:24:02.4391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r8eA2vHs7N22oL40OPqKxVqRrAIhXInDOTGK8ThIScmgEcVpPNmfs4LB2jKpnYWg5y6fmN0AgB1eVq3oKVNpaaW/Hqd3oC3YFbdhMnmZUZub51KYHnC+GMoJXq0mmzEQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR04MB013358

From: Wei Fang <wei.fang@nxp.com>

Replace the continue with break in netc_port_tstamp_timeout_work().

The tstamp_queue is a bounded (max 16) skb queue. New SKBs are appended
at the tail, and each SKB’s ptp_tx_time is later than the timestamps of
earlier entries. skb_queue_walk_safe() walks from the head, so when the
first non-expired SKB is reached all following SKBs are guaranteed to be
non-expired. Normally, the queue rarely contains expired SKBs, stopping
the walk early avoids unnecessary checks and improves efficiency.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_ptp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/netc/netc_ptp.c b/drivers/net/dsa/netc/netc_ptp.c
index a7ab62f76e35..46aa3b7ba2d2 100644
--- a/drivers/net/dsa/netc/netc_ptp.c
+++ b/drivers/net/dsa/netc/netc_ptp.c
@@ -37,7 +37,7 @@ static void netc_port_tstamp_timeout_work(struct work_struct *work)
 	skb_queue_walk_safe(&np->tstamp_queue, skb, skb_tmp) {
 		if (time_is_after_jiffies64(NETC_SKB_CB(skb)->ptp_tx_time +
 					    NETC_TSTAMP_TIMEOUT))
-			continue;
+			break;
 
 		dev_dbg_ratelimited(np->switch_priv->dev,
 				    "Port %d ts_req_id %u which seems lost\n",
-- 
2.34.1

