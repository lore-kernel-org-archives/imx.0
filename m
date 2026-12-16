Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413597;
	b=VKAuRO8E8qaD6yvrVcvkIUJlXRwmitsDbYwtopXlNEb/jFVeMY+NN0jfh2rV+hCN0hcV
	 7JVzRfZqWRjanz/VNJ+cKCTg+BysttThuhfeEUz9wR5MN1/bKo26Q9cjW1eBbIAJ0sk3J
	 cyH+Rdcu5cg/9HhR5ClP2C2l4WyXyXOF2X1m6Jo4LKif2TSQ/KtPeXCw7saac3WRh8t1P
	 y8CLTZ5C1P08j1VubQ6JAofuf9Gx0LFAkPCCWgjg0IcYeNKQW3YiMj3/6TeecmQG6bRv+
	 05SLsPHfI36coRyiizBDyePMGRJES4XCg6gnVR2ysJmb1QeCHr5VF+eszgVQJewKkhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413597;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=GXg3HRoXFvGM0p18rUjZBQStXdEihK+/F128HO/pCeM=;
	b=HZF8GIi098E1oJryhUB1spM2GZgllwCsALsuJp3SrLFvjYBtUn2DoVe8gbEFeRLfYK/H
	 AVcP3qOdXkzZdi3UKwl1sIcnVFTYcCyg/7/vfET9IMzviL/TNb3aM6jH0ULOvGfqxrEI4
	 bR9Td/Wd45NxEplRARbsAFFpcDUTqnGqLa2J/AFmdPTwx/r+EQL0CHRplEq3OnLCkQpNs
	 LeoHXV2g3DOG/SqFBcblyYAtn8nLG6vkgHq6QY0yi0eArr5KwdRHE2aiHwnRfiv7envNQ
	 NIYJJTe5YxXAo51mCncJWTb+HZPs1DN6wVisMCAAAVmxn20XIjwfWUxQ81w0c9HM9vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BZc+P8QM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.60
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010060.outbound.protection.outlook.com [52.101.84.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E80606A31F;
	Wed, 16 Dec 2026 09:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BZc+P8QM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YtGKBiklPOKwNB/BkPHsoHDr7US1z1U4NA16IR4Sc0XeARqCjHQwTMOEH7A3EGUTDHCfDnuUoHIpOuUtnft1Gq/+Js2rSnJVfALFUptVxSK2Rq+ZVV/6JNUGgViJk5645gUp1paXurjEYCL+C4ejqgA6/YpfB+QXc67zTZyMEskD8w/OG+W6yoaJbJij9vtZRKtRIxFb6IFaq7vVAE6EbYQ4yCTPiOguSDQEE1rQEkDG7MkhjFEG6cWXDe2TQ+pXRQqq7owRJhi0JTjbCTjRil+iJEmm5Zd7mEGrblwxWaTSbMnjiZoN91QNjm/97FmDvP+YqSg7Wu5FZ3zTUZP2aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GXg3HRoXFvGM0p18rUjZBQStXdEihK+/F128HO/pCeM=;
 b=I7K7jT+27hHqCKBOtNH4+hQgvCL/H8AQYwsE9GIGBEc5kRyRBTO89bZdNsMmymBbshyWkUJHjI1O7ONQrZX23vTlivQxu09z3foGtIijOm62wMo45W4vrpP2mxtjvRnE/WK3FNbk+PXu5t6UUhD2eFCMJ2lBa8apbXN4/9FWCCNFJObk5SFFZ6HriwTlbsjtppTOME2SMbUMACcpzGMQYbcMJb4L+dHcg/C6HjS2jvu/uRy5a8anBu2+nRo4H6tdB0NgVUQGZ94kI9uIJnyNmqOIj5plaEp6Z6wAQUrxw2CQYeaOw7nBXwRYRj/05bDRCDo94t6dvz5DsRTzp7nh3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GXg3HRoXFvGM0p18rUjZBQStXdEihK+/F128HO/pCeM=;
 b=BZc+P8QM+tTw62ChJs8G3pij3IFgof+gukqi9Ddaeepfqd0quJxv7zfGVssCn1FmFy+K17xvYc9mswICaWlv82iEiU7cj3IbXzJ22ZqHyuzaSZu25gc7fkaKt79f4oki56/3OtV5YXgvcIVDls6gezRghL5+pO3QNZBDqW9BQcEaqGIQU8svw5axgW+KrkKRAhsdNzH8Tcluq0kBxeCmjQjHzxUvCsSBRTGIlDGo8L3XLlBnwXZxNk4sp5+G/AcyR8WyJg995WlxDoN0vR4iigxpKCWsGnx9VyTFe3qBYQns9PUS9+y8gCua168Ti8fdYkCqBigVSErbdu8Llc+gCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DU2PR04MB8872.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 09:33:14 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:33:14 +0000
Date: Wed, 16 Dec 2026 17:29:58 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
Subject: Re: [PATCH v2 1/2] usb: dwc3: wait for the port to leave RxDetect
 before xHCI reset
Message-ID: <aa3pckgvq56r6qyjq4omoe56kpixtukbhyjvudazfww345llsz@rwwwpetugxha>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
 <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
 <sashiko-outbox-270468@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-270468@kernel.org>
X-ClientProxiedBy: FR4P281CA0106.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:bb::10) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DU2PR04MB8872:EE_
X-MS-PublicTrafficType: Email
client-request-id: 183559fc-c9f8-4277-b51e-f2e27b39cc23
request-id: a3a1b0ce-4150-4e22-d200-08df5b579ba8
X-MS-Office365-Filtering-Correlation-Id: a3a1b0ce-4150-4e22-d200-08df5b579ba8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|19092799006|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261021123027099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|10067099003|27256017;
X-Microsoft-Antispam-Message-Info:
	zyaoA2YICCyQF64WouhbnyF/9CqH6ZoQnru22FFv3d6fCKqWeIvJ0zmCNBXoUCIluWC+jlg1rLV1L6wxKZlqS3vGoAem7pFxGRQtuIlZWSSsWgBAaqJUqAsRM/LFTp4czTiAZqR6J29+1grjaYDt5ZaCO9OGOP/ld+vuhTjiy+rmKOSghuSRC91we7BHRmJBMDxrnu8gROQCiJu+caPc1ySTy5IucVE47v1ezA5X3XQEW+FRo6fl4IGf82BzCD/CdsQ/v35npGtzn2cE8KfRrVr/iKVRRhjDTJp8pjsCtS+aHyzojRlrcgOS0t1E/sgtOiZAJG9e5DRQL2FpX7dfsW/eFADhcx0nFGothOIQ//4IMB/WQ/TIyWCMEa718JJ2Gdj/yO4vRU20Of0C52Jb0faCMKjmmiKYnMVUtDjNpdcQi/KQ/HWs7m2Fr34C5PWlOzwXJ7zlN676DxJTNX9xyv9FipILrSaZO0tmeNgFJCa1NreNZhfqXeMS6GwdxUYW3I93N+SlXxCTeCddRnAwEP+XV3Rv4zIEtJElYdVJ0GEBAP9CZaXkjHngWOezYNUC5jnkPZh/huv37EsjVuJjzuFHedBWRgoWG6AO3Os4+jZ1gqHgT0wzdJHXb+NDHgeUjjfWHUSoGI/6EzfI10Lneh37ntbrUOGESk1X3gs/qUk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(19092799006)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003)(27256017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UnlFTzVOMUVyM29mRm0rVHVjV1RKcGM4QlNGdTFFS3lCVDhuVndUZXJyYm1F?=
 =?utf-8?B?REdBNzhVMVk5Sjk2YmJEam0xeHZEcE5XNHlNaHJSVXVaQzV6ZkliVkFTMGw1?=
 =?utf-8?B?dlhlK1dGU3M0L0hVYkpkYUJCWFZOa2V1WSthTzJpWnZ5ekhWRmZLcTkreGl3?=
 =?utf-8?B?Y2pDbEJSK2lsT1FBelFHTi9COU9nN214UEZpNWMzek4yamFZaDNDWWRuY2sw?=
 =?utf-8?B?bk1BU3ozR2t1VEw1YmUwU2o3ZCtEc2xnS2d6OVhSOEs1ci9EWEtXNDc5bWZU?=
 =?utf-8?B?SFhsZlU5SHZuL005WERlQUJyK0pxTjBjVWtLVm9wbzV4a1FrSEl2cVAxU1Bz?=
 =?utf-8?B?WEtMdmN4UVJadXFwQmVFTk8xVlRDYkRPeUlZQm1aU0dsbEtvVmJJN2hnZDgz?=
 =?utf-8?B?bk5QUE9CNWxLcWNKVlNzTklWeFR4d21HdzdiOEowdm85WWZubm90eGRMQU1N?=
 =?utf-8?B?R29EclhndFRLcDRKN3NmOFRUSWVHVGdKOGZyaVpwa1lQRmhuaGh6NHc5VDQw?=
 =?utf-8?B?YTNCOHBySVRnZzdxWm81Q1dlUTc1dUxuYkpMbHJSbHdMS0VzNDdSWmVjYlR0?=
 =?utf-8?B?STZERkN4WitVZSsvZGl2VW5FV1NLaERvWWgvdWdyNzdOL0FvSy9BZExZU3hH?=
 =?utf-8?B?UFdybmhvOWJyTHJvdHViSG4vc0M4eCtNYmZFa0FvWkdFVkRkWVZFd2hqczZJ?=
 =?utf-8?B?djBLM3I1bEJRTHJ1SGhWMHB6R09yc2R0MnY5b1JvRlRvZ1MvYTNQT2Q3eWJJ?=
 =?utf-8?B?Um9KbE5CMFhEakcvNHZDNGs5a1JLMHIvTUk3WTUwdklDc3M3bE5FNFlVa3pv?=
 =?utf-8?B?cUtGRzEvMjYrQlFVWFdrbExjL0RLWGlFYlF1NUJDQ2hPZTV5UWtGWmhOY0Iy?=
 =?utf-8?B?blovcml5YUk4NVhHdXZpSTI1RDR2ZWtWc0NoeXJQNUFlRlZtYXJzNExpQ01j?=
 =?utf-8?B?ZXJMVHNicVV3U1RwQ2c0TlZKNmRwT2VSYzVnNzhMTjlFZkc5VlN3eGF1NEZB?=
 =?utf-8?B?MnYzalJudkp0UnBIMU5UdE1DYWM0bTdmMzNhQ1c1VVlBS0lvU21wdWFkNUJU?=
 =?utf-8?B?TVF3cTh1TDQ4MjNNYVhEWVhBUGVJbnV1VjkxNkdlZi9GdkMwZ2Mrc2djMDRE?=
 =?utf-8?B?Z3RkMmwzVzM4WUV5WWJOZDAxR29mRy9pRjJPdnRRQVl5ZFdjd1lVMlFVeUU4?=
 =?utf-8?B?QkpaMUQybFBNSEozcnAwRDB1Tzh5QXBGMjBReVR0KzcrbFJYY29rU2c0elBa?=
 =?utf-8?B?Q3ZpVHhsUk1kRnFvYUdmcVZEamVJV2ROSmxIb3NVRURDcmFoUzRLR282QWR3?=
 =?utf-8?B?MGI5ekJlMEluMURNcnoyYmpURFVzWFVCSTA0NzA4d2ZBdlhGYmh3MGM3WUF0?=
 =?utf-8?B?Y0FHMUZzRzNuRmoxTENnNnBVdDZBQ1dNRnVJUWpwMHU3ZjVjYTJ4R2dUTUx5?=
 =?utf-8?B?Q0dUbms0M2k1NUwwZEllZHdhVjkzQy9vWGJlVVVYU3YxTHVLd2NQcElNcHdK?=
 =?utf-8?B?UjMxY0RWNDAwV3FnTlUvQ29BYUNWMUFySFlIeTVoTVlveWhlYzRuTmNxUGVB?=
 =?utf-8?B?YlE5dEZtMzNvWnZYL3VqUHBwMUdNUVRDZGQvZVFMUkpicG5xbkJIQTY1d0lC?=
 =?utf-8?B?eGkrZHo3SXBzQzlsQUZkQ0tlTDFOSUY4NG84blVnaWxiOWtZckFEQmU4SldQ?=
 =?utf-8?B?NmdlWXpLTGNCSnlHdkRyUTY3cjJNeXc1TWFUTUpDNys0LzZvLzJFcTF3R0Fy?=
 =?utf-8?B?bjJUcXNKcGZsc1owRTZCbDV1d0F5WXh4T05GZXZrTHdWNWRLbSs3MHNaN1I2?=
 =?utf-8?B?UVZhR1BpQ0htMi8rU1FnNW5pSVhwRkJBSUVyTnIrL0k1NUQ0NUZ3WlNnTGxn?=
 =?utf-8?B?MUU4cWRtTVg4NnZsdStnWm12NGRpbWNFVVNZMUVrd05OT1g3TkNpU0Y3clFy?=
 =?utf-8?B?em90WDQ0ZnoxaW5ab2dwQU5YRll4bmZSQjBYQkFram14Rng1Z3ZIdEtNUk05?=
 =?utf-8?B?YUlMSklaa1ZSTHhwSTJuQ3hLMlg4U3ltbHFPdHRVdEo5K1VUOURVWE5Pc0kv?=
 =?utf-8?B?OS9ycHV3KyttRWRvRCtmc0tyTzFpK3VHd0l0K253ZThvQ2NkM0FZTmh3a1dY?=
 =?utf-8?B?bGM2LzVBSWVPT3k4NE5IM3ByU3h1Zm1JNGNSakdJaDBORGpQWnM3bFptVnMz?=
 =?utf-8?B?eXVkNTdWWmZ4TkRjSU5hVExjcWJSeTdPZ3U5dVZseURtWUZDMytqcy9qS2hj?=
 =?utf-8?B?TVZlSERZTXlqSUplbWhlUWFsRkI2M0x1N2t4dnNLWmpraTVCMzJQSzlCTWZz?=
 =?utf-8?B?ZndJeWxERG5QWVlHZDVyaWZLaXhkWmlvQXhWK1JTT2lEQWN3ejMrNXJsd2RO?=
 =?utf-8?Q?cS+yGiClxOJLqlGnL/ONVIpME9Q46eKrYXZE/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3a1b0ce-4150-4e22-d200-08df5b579ba8
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:33:14.3545
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 60qn8yC9Ko1CO1zFZh9bd73kn4Cb95a4nTZHtjZk5pZooOftwFUzPV9qYsBb6ihz6q0kqjpJlXPWQ9WTutZapb3ooKZFMEzgiOKZ/dU7CvFCSnH0kOwca7ECuz21MzRa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8872

On Tue, Dec 15, 2026 at 11:14:58AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] usb: dwc3: dwc3_xhci_resume_quirk() checks host predicate not
>   power_lost
> --
> 
> commit bc219c4ceff5668996cc5018f808acc4ed538dc1
> Author: Xu Yang <xu.yang_2@nxp.com>
> 
> usb: dwc3: wait for the port to leave RxDetect before xHCI reset
> 
> This commit adds a 2 to 2.5 ms delay in dwc3_xhci_resume_quirk() before xHCI
> is reset during system resume, giving the USB3 port time to leave RxDetect so
> a Warm Reset can recover the link.
> 
> > diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> > index c47a8ed807857..124a959714cb9 100644
> > --- a/drivers/usb/dwc3/host.c
> > +++ b/drivers/usb/dwc3/host.c
> > @@ -83,6 +83,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
> >  	hcd_to_xhci_priv(hcd)->power_lost = dwc->xhci_power_lost;
> >  	dwc->xhci_power_lost = 0;
> >  
> > +	if (!device_may_wakeup(dwc->dev) || dwc->needs_full_reinit) {
> > +		/*
> > +		 * The port needs some time to leave RxDetect after host mode
> > +		 * is restored. Delay the xHCI reset until the port can enter
> > +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> > +		 * The following value is tested with i.MX8/9 Soc.
> > +		 */
> > +		usleep_range(2000, 2500);
> > +	}
> 
> [Severity: Medium]
> Should this check hcd_to_xhci_priv(hcd)->power_lost instead of duplicating
> the host-mode suspend condition?
> 
> In DWC3_GCTL_PRTCAP_OTG host mode, dwc3_suspend_common() unconditionally
> calls dwc3_core_exit() and sets dwc->xhci_power_lost = 1 regardless of
> device_may_wakeup(dwc->dev) or dwc->needs_full_reinit.
> 
> On resume, xhci_plat_resume_common() still resets xHCI because
> priv->power_lost is set, but when wakeup is enabled and needs_full_reinit is
> false, this check skips the delay and leaves the USB3 link recovery unfixed.
> 
> Conversely, if system suspend aborts between xhci_plat_suspend() and
> dwc3_suspend_common(), this sleeps unnecessarily even though the core never
> lost power and xHCI will not be reset.

Ah, checking power_lost flag is more meaningful here. I will turn to use the
new added flag in v3.

Thanks,
Xu Yang

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261215111009.3748103-1-xu.yang_2@oss.nxp.com?part=1
