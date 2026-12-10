Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903170;
	b=XP8+xp6h7NRhy/fMd4QfmzWtJnVVYcGqsfL/gDC5Ds89WZMw6y3Xci4MuyJ6Nyhq492E
	 +PxQ8QtNCfNRiNCL73hZTyGqGEIw4wMEqkYGPmQF5DcyUBoba3h0ED6riNiJzDyxkPiVJ
	 PGOK+5JrfyDqzEIOpLsV+ZCuRv25eHiBWB044vBHLsq7vbAxz5afgDJeLfZi3IoL7CbC2
	 7VbP2mHgVUOb5sx0Lt1k9mGGMtQKiCqQgquKIKASIoiz4p+29gsSBYAEILi3xkbtTe8FW
	 XynkRZi09yIzH3jOjI9R6Wvd7+Xl7tuFsuSdTGqM23nHbE05Se7iJyrUYOvDxSfXXkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903170;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=KLIMKpmX34a7BrF6Y9sfVA+Q5Jfbpe+u+oduDuG2hgk=;
	b=IoFn4ZSsrh6EAP501GHxmPpcoJRWSYEO5jLEgnVGKoN77C6H+cLPzF6PFT4g1tJHlbv8
	 xFciEiheg5p2pYh6ibQIWR3BP0mBs5DbmZc9aWZ6NnHkEKxGVyxf/3eMcNTVYdgeLmx4N
	 dyCaOSE3uE84iFN3sYVgKw9FdUCTKks9vlvEQBBS9uhys6ltJQxiSvXdtBb6tX+EdbyzD
	 Gd83mgtCMXsGfDbxbUpUVo4y+TsTCppz69NMNRE/VXSw5w2dYZYrkpXT0SHEWjebHS20r
	 FcOYxyM7KTqMzMfxIaX6zpO7RemzeHs3V7hqfZ5n8vx9X8p8YqF+YBFW6sDlSC1D8LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dfT5chkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010041.outbound.protection.outlook.com [52.101.69.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121BF606A32E;
	Thu, 10 Dec 2026 11:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121BF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dfT5chkG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ffq6Ml4NaebQ3ry7UR80ZllQtubcXPRfTDY7GWa3NDZfLExhAephFbEUa6d7ppORoJdTXi0PqSZ+SXJzpCWToF2ae0oSSf9tVLN/m3NrbqWaDytUgOZ6gePNEHuooVcBru/JtqNT4XZ14GoRWJ4M1yKxs3aj57h0Iby510o1L5jGBAG9ML3ZtY1ndz4ZnXZO2w8qFXIpwZHbEppNhPxmtanfMREtvieR3LxPFILZBI3oAeKHB6/oTytTtDlE+TzpcetibSf49Icsb11YHIe5qJMVxOEOWjDpLmq2djmyRENFFJ7qThzlqgIJhwiO+0wr+/QnEqDyQfoXwp2+FZY6lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KLIMKpmX34a7BrF6Y9sfVA+Q5Jfbpe+u+oduDuG2hgk=;
 b=RipKwDM+VpZeqndu35Z0dc1aFZcCO/vOVMM6+I1ZlJC4oIUT9eX26dM7smijt75uKhS9iCMNCjeCPnhMkCIw6VkIiDHtmVNlAw4GQCpmmIc76sveipns4LHGZeUI7v9yibOvGBb7Z5HwtfEXfKAYS/zrxKvJQ9xieve1FbURoZ87CLYZG7anMy4V9XrhpFqwmV+PKFST1ZSsOTCRDyc8ZX0SaoAF2U1QAboqe7sOc3ndcvTX7S+etVz4lVQmoEh+tQmCFEru1WOSKP8B1HNTKfY/F7eB3yhGPZeHSOUlWUn0t3+os/3BcnCZroMHiM5m7ocO3afZ4wGevQ7lsWBmVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KLIMKpmX34a7BrF6Y9sfVA+Q5Jfbpe+u+oduDuG2hgk=;
 b=dfT5chkGlQfYuRa/4s6SUOQsn+k2rBtam4le+jhpUvMZI2SdB3DIchnKmL5Qg2rHkYMwEYKr5FanMXweQdmgeiQx+Qp7qmmIXGf5135HRdNSH5oqinn9Sn9nY79uDyFCP75D5GjGU/P4ormkhtajLUjEpUqvLeBYmjnqaIi0962FXQBn16VZvNyG25J+mT/m3nT7whz/nhkXXv9Grr+DHXFw49bLnHNYzwqm85wnmCfAvTQ1+75Hbii4S2wHYGuH39bMy+q/vz8A05hLS6iJmNqWuCqS1LzXi6PTHOvyjgSueIof++cP7FzjngKA4hx1ZbvIXdIQCNqMSNnKYg1haw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by GV2PR04MB399010.eurprd04.prod.outlook.com with
 HTTP via P2P; Thu, 10 Dec 2026 11:46:05 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:46:04 +0000
Message-ID: <3f80316b-6f0c-442b-9bc0-e7dcc2777b7b@oss.nxp.com>
Date: Thu, 10 Dec 2026 13:46:03 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] irqchip: Add NXP S32N79 MRU MSI controller driver
To: sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
 <20261204-b4-s32n79-mru-msi-v1-2-e66f9b0dfa79@oss.nxp.com>
 <sashiko-outbox-249905@kernel.org>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <sashiko-outbox-249905@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P192CA0013.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5da::18) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|GV2PR04MB399010:EE_
X-MS-PublicTrafficType: Email
client-request-id: 287641ea-d068-4de0-b5aa-cfe1aa6eacce
request-id: 2a55a71c-18e4-4a24-189e-08df56b32bf3
X-MS-Office365-Filtering-Correlation-Id: 2a55a71c-18e4-4a24-189e-08df56b32bf3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261022113327099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	U/uop8Yhf2h9RbhixRWm3PrbHexZ8Kv4r4zi8i4d18GqJzdbwt5XG7nuwP34hwd3fduY2iUBMEGuoHrHPow+fZWiDKqc06/wIHhVS3BRigq3Y0weVBAVJFUTUtjPc5/sDZ1v2LPHUcV7ByabK4kpBXLPo+vx11C4wPO7k5dPyiJH9jqnB7sWZQniigfXHzgoIxbqS8AyZzuc2t+AEGiqo/k6iOrUcrdk0AwXWbQXGTnu7TUsduBcSqriYew34qpI6FJxliJHXM/AXXWbqnIYOK0fw82xgo7zrxc0AD6AiEce41G0uT/IHiazz2Uqimd7NWC8qU3D2fieIkXU11z+MEQ3Jemy41Qwz6dIhotM2sSYbvdP3YWuTZyFGX+h5qWz0SgaMjD744Fz/viZThJnAwPc7ANbNvjCzhyFQmvqJOTvtKtZMUZ16icaw+dK2Vh2YgiQCq++WhUIK+MtlBzg3ImCPzImZuWMTSH6kbTTW9/gQavmOfkpsxb6eqGnnuLwR6aUSgXTWJAwfwg1bIEXztNoAbElIwUf+gAhPr7/FAPF8uU7S7reIWQfZ5CIdy5wuxPEDFPRkxlOkS5o0MRmW2zlNyZrlYzAEXdRCt2u5ZA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022113327099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OEFNQ2FtYk00djRpMitEOG9kVWljYnNVTUpacmxINHNuNmUyZUZYeWNPcXlP?=
 =?utf-8?B?Y08rWDVnL0ViQ1dxK0hMZSsrZ3djb3RDZkVCZ2FiaGRFclFqWmE2SXVOcHdH?=
 =?utf-8?B?bTR4STRBR01IK3QvY09MbHBWNDhqT1piNzVta2x4OTN0ei9UZk5qdFZhVFNv?=
 =?utf-8?B?c1IyR0dOallXZ0FHTUFKNE5RK0VvZGZhZnNPMnlWb0d3SHFGQmg0Vm5HY2Mx?=
 =?utf-8?B?ZlZUaGY5cWFhSWgxa1BuendneUdHLzJMa3Fybm5EZmVHYkRsUTgwNzdBRU4r?=
 =?utf-8?B?KytOSzAycjl2OUlVV0JyNkZOYmFQWWVuS3BZY1N2SmRQKzdoQW53R3p6OUhE?=
 =?utf-8?B?S2tpNm42ZjBtcjRRMlpybG5CTElMR01tU2luT3ovMngrbFpaYStaMXFrVksw?=
 =?utf-8?B?Nkl6aURtRDB5bTZidThnQ01hUVJsOW9IS1dRWUJvZ045aEdGTkhHVXlEbFFh?=
 =?utf-8?B?NmNaYTVudWVqOVZwRFZsZExOcEJkM0tZZUwwL2VMYU4vMXhsQzR4UlRpdXFp?=
 =?utf-8?B?RUR2NEw2Ny9NWkhKVFlSelNWWEN4UGFvRjFUYndRbVcxQ2J0cEV1aHNwNXp0?=
 =?utf-8?B?TGlST1p3NjdYRXlINURFV0krVWFSUGkwalFUYlVGdUJvWDQ3bmlSd1lyVjVt?=
 =?utf-8?B?aUZTTkpkRHlSZVltYzQ1a2ZpaFVoTTM1R2Ercm1qL3RvSEhmd2JRVlBsb29l?=
 =?utf-8?B?dkVnVGlvSFZzU2NhUFlldklSYVFyOWViT2NzQW1zaWRKVlV3anZidzVJa1RF?=
 =?utf-8?B?Uk5XM05tUU5vZGxmM3pHeitxdkhYeEZKclFpQXpHUnB2eHFQU2phdHV4WnpC?=
 =?utf-8?B?NU9GQjlHRE4vSWhaUnlYa09EWHVtOWZTZUo1QUF6ekZZdFgwSEtSM0FwVGg5?=
 =?utf-8?B?emdGazBXYVdMWmE2eGZHbXBpYU1ES0dCMFpJR1RCUFJKUjJieGpKdk5VV3gv?=
 =?utf-8?B?Z05nbmJ5TkdFKytSWlZyRUtZZGFYallNeXFWZGZydlBSL2RnNmJTOGJjbnVp?=
 =?utf-8?B?VUNwT2VDNFdRdE9QQXRoTFllUVJ1bGluY3dzOFpBaVZZM3EvWm85blhuTlVt?=
 =?utf-8?B?VDkzVWdyeTRMdmd5UEVjME0vSXNWd01sak1GemJCNTRMbnYyQzNLNEJRYzVR?=
 =?utf-8?B?OU9nelZyeEZWYlBsd2lmRDFYWWZ2R0dESnJPalM2RTlJMFA1ZmRlSEprd0Uv?=
 =?utf-8?B?TVdLTWpnSXROM2kzNlo5clArSk1QUFI4bnpSY20vWlpVeTNlOGplbnFTakIy?=
 =?utf-8?B?Q25GV1pzQmpwV0pZNXRTQmk0c0FYQ25KckdqZ0tDZE4xVWhtcTFncVZRTm9H?=
 =?utf-8?B?Sy9xUW5IN0k3ZUNpSG1KdHJ4YXFlc0I3YkY5dmlDbGg5Q3YxaXlZemxsajlj?=
 =?utf-8?B?S2RUT04vVGtKeEVrRGxlRkFJK0JnV1FYci9XS294WUxvREJIdUpDNkMrSzZ5?=
 =?utf-8?B?M0JLcVQxWFp3cVMwQUUyYW0xQjV2MHdQK2E3bkhJMDFjTHBhbEhuU1dLY244?=
 =?utf-8?B?bEdvR1pmLzMzcW9TVDMxUmNFcXJybnpONmxadkZiT3djOEdGUGxXdWUvc0FF?=
 =?utf-8?B?ZEpYbTZCMHF0cjgzdU1JK2M3VG5LNnljMzQyL1FrcGZ5VElUK3pRZ1NSM1B5?=
 =?utf-8?B?dzZKekJ3dTdLcUlGekFzRFlkUGhBVHlYTXF5UkJOQkhzdDRqaGhZZVI5cGxz?=
 =?utf-8?B?TGN0ZDNrcjZFaHBjNVpUeVhOMTZPTm1aSVhTeXhrZGFua0drNnE1bVBKaFZG?=
 =?utf-8?B?a1BHdUNjZXpTMzVLR3F2SXZ0ckNyWGl0QmRFbk1iU2xOc1FnYkltM2ppaHJB?=
 =?utf-8?B?RXdTd2ViVWRhaTVsRHdEN1BlbjBlZmMyZWcydzlBQm52VFkzS2t6V0pKTDlU?=
 =?utf-8?B?QlphcGt2Ym53dGt2TkVLVHFuZC82cDQrRDFDZm5MdkE5OVR3dTljbVpyaXFC?=
 =?utf-8?B?Q1F5MG9OU2FRNExkRCt5bU9lZmRNTlArZVZIaGVRY0dlWG5qMVpzeWlzWGJ0?=
 =?utf-8?B?L3NwSjd3MWQyK3FCRXltait4SDZBYmd3VU5uaVdOdzZBUENvVThrdEU2UTRJ?=
 =?utf-8?B?U2E2QSsxeDE4ekg0U2IwaDVncFR2R2RXYkdrQ21yR01xZ1djUmw3OE9Yc1Vi?=
 =?utf-8?B?cGtiVzA4RXpFdm9UdGQ3dlVHUUxQU1VGYmRDaW1hems4S0JyRlMwbGFlUUJT?=
 =?utf-8?B?bHREL2NsbUMyR2hFQVQySFlxRG44aFo1UXE5UkVobVBPMFoyRnRlVUZXOUMz?=
 =?utf-8?B?SHdFelcxK2VrSm1iZVgwQkJ0OVZXdkNXK1pHVEpkRnJ6OTBTMTVMT0FjLzkr?=
 =?utf-8?B?MlBDNW8vUkxScTJVQTJuYTcwVlovSEYzK05VSERhQmNMaWRLaHJRMklGZ3JT?=
 =?utf-8?Q?SSrAQhzormYXJ/2A=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a55a71c-18e4-4a24-189e-08df56b32bf3
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:46:04.7490
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qeuxICN3oUXbrnF272AbSw6C7VmNuNxa8uS681JkaqJ+4Se54i6wbCqUbeNFUoBaF/aXZwyWZUlCeSTZDk+dOqXNfB8oUxXRd8IW7DHPRCw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB399010

On 12/4/2026 3:56 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] irqchip: irq-mru-msi: stale MRU_MBSTAT_MBS0 stuck after
>   mru_chan_disable()
> - [Medium] irqchip: missing readback after status clear in
>   mru_msi_irq_handler()
> - [Medium] irqchip: mru-msi enables channel before irq_startup()
>   breaking redirect
> - [Low] irqchip: irq-mru-msi: spurious irq_set_affinity() warnings on
>   non-SMP
> --
> 
> commit 03fca14b0ce76bed8370472a06fe8f139d02a756
> Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> 
> irqchip: Add NXP S32N79 MRU MSI controller driver
> 
> This commit adds an MSI parent irqchip driver for the NXP S32N79 Message
> Receive Unit (MRU) blocks, exposing each MRU channel mailbox as an MSI
> target and demultiplexing the shared per-MRU GIC SPIs.
> 
>> diff --git a/drivers/irqchip/irq-mru-msi.c b/drivers/irqchip/irq-mru-msi.c
>> new file mode 100644
>> index 0000000000000..13d184b2ca2c0
>> --- /dev/null
>> +++ b/drivers/irqchip/irq-mru-msi.c
>> @@ -0,0 +1,402 @@
> 
> [ ... ]
> 
>> +static void mru_chan_disable(void __iomem *chan)
>> +{
>> +     u32 cfg0 = readl(chan + MRU_CH_CFG0);
>> +
>> +     cfg0 &= ~MRU_CFG0_IE;
>> +     writel(cfg0, chan + MRU_CH_CFG0);
>> +
>> +     cfg0 &= ~MRU_CFG0_MBE0;
>> +     writel(cfg0, chan + MRU_CH_CFG0);
>> +
>> +     cfg0 &= ~MRU_CFG0_CHE;
>> +     writel(cfg0, chan + MRU_CH_CFG0);
>> +}
> 
> [Severity: Medium]
> Can mru_chan_disable() leave MRU_MBSTAT_MBS0 latched after MRU_CFG0_CHE is
> cleared?
> 
> If an MSI was pending at teardown or arrives before MRU_CFG0_MBE0 is cleared,
> MBS0 stays set with CHE clear.  Because writes to channel registers are
> ignored while CHE is clear, every sibling channel interrupt in
> mru_msi_irq_handler() will fail to clear MBS0 and log an unexpected message.
> 
> Similarly, mru_msi_domain_alloc() enables the channel before
> irq_domain_insert_irq() publishes the revmap entry, leaving a brief window
> where a sibling interrupt can observe MBS0 set before the mapping exists.
> 
> Clearing MRU_MBSTAT_MBS0 while CHE is still set (or resetting the channel
> with MRU_CFG0_CHR) and skipping disabled channels in mru_msi_irq_handler()
> would avoid this.
> 
> [ ... ]
> 
>> +static int mru_msi_domain_alloc(struct irq_domain *domain, unsigned int virq,
>> +                             unsigned int nr_irqs, void *args)
>> +{
> 
> [ ... ]
> 
>> +     irq_domain_set_info(domain, virq, pos, &mru_msi_parent_chip, priv,
>> +                         handle_edge_irq, NULL, NULL);
>> +
>> +     mru_chan_enable(mru_chan_base(priv, pos));
>> +
>> +     return 0;
>> +}
> 
> [Severity: Medium]
> Is it safe to enable the MRU channel in mru_msi_domain_alloc() before
> irq_startup() has run irq_chip_redirect_set_affinity()?
> 
> When request_irq() uses IRQF_NO_AUTOEN, desc->action is installed while
> effective_affinity stays empty and desc->redirect.target_cpu stays 0.  If a
> mailbox write fires before irq_startup() (for example on a non-PVM PCI MSI
> device), demux_redirect_remote() queues desc->redirect.work onto CPU 0.
> 
> If CPU 0 is offline (migrate_one_irq() skips unstarted IRQs),
> irq_work_queue_on() warns and leaves IRQ_WORK_PENDING | IRQ_WORK_BUSY stuck
> on offline CPU 0, dropping future redirected interrupts for that vector and
> hanging synchronize_irq() or free_irq() in irq_work_sync().
> 
> Moving MRU_CFG0_IE control to irq_mask/irq_unmask (or
> irq_startup/irq_shutdown) with MSI_FLAG_PCI_MSI_MASK_PARENT would keep the
> channel masked until irq_startup().
> 
> [ ... ]
> 
>> +     for (chan = 0; chan < MRU_CHANS_PER_MRU; chan++) {
>> +             void __iomem *mbstat = mru->base + chan * MRU_CH_STRIDE +
>> +                                    MRU_CH_MBSTAT;
>> +
>> +             if (!(readl(mbstat) & MRU_MBSTAT_MBS0))
>> +                     continue;
>> +
>> +             writel(MRU_MBSTAT_MBS0, mbstat);
>> +
>> +             pos = mru_mru2pos(priv, mru->index, chan);
>> +             if (!generic_handle_demux_domain_irq(priv->domain, pos))
>> +                     dev_err_ratelimited(priv->dev,
>> +                                         "unexpected message on MRU%u channel %u\n",
>> +                                         mru->index, chan);
>> +     }
>> +
>> +     chained_irq_exit(chip, desc);
>> +}
> 
> [Severity: Medium]
> Does this writel(MRU_MBSTAT_MBS0, mbstat) need a readback before dispatching
> and exiting the chained handler?
> 
> mru->base is mapped with ioremap() (PROT_DEVICE_nGnRE on arm64), so writel()
> is posted.  For the last channel, or when demux_redirect_remote() redirects
> the vector to another CPU, no further read from mru->base occurs before
> chained_irq_exit() writes ICC_EOIR1_EL1 or ICC_DIR_EL1.
> 
> Because GICv3 system register writes are not ordered behind posted MMIO
> writes, the level-high SPI can be deactivated before the clear reaches the
> MRU, causing spurious SPI re-entries (or a lost MSI if a redirected handler
> re-arms the endpoint before the clear arrives).
> 
> A readl(mbstat) right after the write ensures the clear has reached the MRU.
> 
> [ ... ]
> 
>> +             cpu = cpumask_local_spread(i, NUMA_NO_NODE);
>> +             ret = irq_set_affinity(mru->irq, cpumask_of(cpu));
>> +             if (ret)
>> +                     dev_warn(dev, "MRU%u: cannot set the SPI affinity: %d\n",
>> +                              i, ret);
> 
> [Severity: Low]
> Will this log a spurious warning for every MRU on !CONFIG_SMP builds?
> 
> CONFIG_NXP_MRU_MSI does not depend on SMP, and on !CONFIG_SMP
> irq_set_affinity() is a stub that always returns -EINVAL.  Guarding the
> affinity setup with if (IS_ENABLED(CONFIG_SMP)) would avoid the boot-time
> warnings.
> 
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com?part=2

I'll address all four findings in v2 of the patch series.

Regards,
Ghennadi
