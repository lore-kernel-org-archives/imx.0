Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578900;
	b=JiHwwaLzbO1W1S7tEqu8ZwxxUFvSPDEqJWOt5nBAD9A9ZPXUdIGtMR6EjEo0rQk9hbls
	 K4Cw/rrYtpeNJ3Q+QmWPpeh90tWHz9GXydJ97ZIRKQl9v3Y7TqA+XWQ/eRCKVbmmbTVrF
	 GTAJ6DNGvGD1dFHMU2PLmeMx8awjrTli/N6KVUlD8uQ0xNO5wDyC0oNL19ac3NL38dznU
	 ogr+RvY3YzygyTnp1n2sPNWtUiel6iJFEv228R997LVM58xcpYgk3wrzuCX2iF1wUpcHJ
	 L1bksDgjjMztOlfi6AJA2HWVZiLuR0CxXQP4XIeOMcxsZZP+c1An2Sitmp74hsfaalg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578900;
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
	bh=zXmdx3PSmtP5tzASca4jTibJwmtbGf+m1o7+7jx8fy8=;
	b=i7p0Nr6eOntdv3CWty6uhGNDrFTvZ1NCtJnPjxIna1d1+khHO+eVKYU4u3iLBvxwbLRV
	 SaFe4rzCacAg0I+GX7GChq8cJPHrl9Z/wA2tMlGBfVN1WlC4Cn7XgZerlYwxiZoDXwhQw
	 V0Oq3s7RnFcJOJgtAGU40+M5p8UWGPp56R1kayv235aFgN3uJSyv6FKvrPEX5na3LzO8h
	 ySHpRaM7vXTkgHFqv9ablqdubXzL3tKjgE+/ZiHGLCdfSa78OmWhYk2KTZPI0kpyHG8JG
	 r/9qrvvXcXzDNopyRghZxJ8qaUjSTYBEhvEzneD5gs/JJhhW1r8yiwb7Q4stLmxCU5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bAT1uus8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.12
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013012.outbound.protection.outlook.com [40.107.162.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3DF606A333
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bAT1uus8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TYwKtrr04R8WnTyWZz35EUPBF5lYJcv7iUP9kSNlmFJZ6nu17cjwq5HVXJkuLPWum3Kl7gUEbvEcp/SCzVUqkACRH0MqN0f0gHtEWPqG5Z0Z8QsOgGwO9zfbiRohBlGoumLewTLGvwDb2ubXwL29tl4Dg6TGiOyGCCYah2EUuCIf44GiEUN1erR+OrJRfKkMB31qECh+C9CXh2EJhAxS86TTa8FtEpV6AFkrdXHtDyyksi3txyc3VsWfzzXNAiQYLA1Fl9Pj13ew4qwuppkccRRO2MXigGuN6N231VEgDPj3BWKnkDVOPpvHixejbpgIWodwTtOt7VEsBBSb54bMRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zXmdx3PSmtP5tzASca4jTibJwmtbGf+m1o7+7jx8fy8=;
 b=DCroY99E21rOt5FwJnYcbIAKXbuAVBb7X0y9f6o4a28zNmJ2wThwYQBgslVY/9UTWBAtnl9MzedwmX6ko01QaCoILEKJ1hlfrdq7KrpwHHl+Xi7xsjTGQvAV6BrjiYElV53RgEFreVs3uPu0nLF3wBTZVZ+M4ObMv/GYeOrzErAbatyME2bVkCm9ita9+n0Gl3plWOdKsmAKnyq7TV0zN9SwUYE80jPsMz84WUeZtjnItRq2TkeaOuNKxINyWmW+H36chkFSDXNbTdZz4aUl6qaUgo4iQqmophD2gIu3LqlMcYdVts3uvRzXkKffRLsjxAkT1omolZW0hEPVrg8CMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zXmdx3PSmtP5tzASca4jTibJwmtbGf+m1o7+7jx8fy8=;
 b=bAT1uus8FVn7zFX+CrHGRtqEepM3pbuGRgQeSu8EEr5DJINIbF4Ln/7sGaZSjfIVr9zWk8JE2Gh306dAUcmAb0UAdR4AthaiyDO7hkj9sC5as9vakrWnC86OfDtpk9wg0Xpws1Z/sm2kcB4XFV5AhTPVO40mpSMC6tgq+R8UFpcVUFi87xwNr3OxIt3FyAPNz66wIgq7UkSH3IRbz+pMlsunXJBL6UBlX++/Z0eLcbOym0RA0kkBsq5StrRDbjMGzmwe7mCOgq7Eu/KhzZeVPwiR6slGtt6c994VtnXR/A1NMYaASR0t6/gjKi2cJDhRoEWAVGdOZbKKd1GPT0Fc8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by DB9PR04MB11577.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:28:17 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:28:16 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Fri, 18 Dec 2026 16:27:09 +0900
Subject: [PATCH 4/6] media: amphion: Avoid waking cores for debugfs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-amphion-pm-v1-4-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
In-Reply-To: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2PR02CA0139.apcprd02.prod.outlook.com
 (2603:1096:4:c9::15) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|DB9PR04MB11577:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1d810e99-b68f-40cd-80cf-886088185964
request-id: 91eba949-4e3d-45aa-c1d7-08df5cd87b8c
X-MS-Office365-Filtering-Correlation-Id: 91eba949-4e3d-45aa-c1d7-08df5cd87b8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|22082099003|18002099003|261022105027099003|261102123227099003|10067099003|261009223027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	YC9QWSp84pm+/f6mnYN9boGbLqOXw6FrknR3pUyQsmvwCAUOCFKS6Ys6zIA4z0Uq/t2Sxn8RG/EEK2TBgeonw3UZcN42nmN09byjpGv8LmfV39jqLft/JMxDlJoqGIfi+8t1r2moB/P39U0Z+7OOPLBjOu16Ut+yx+aHCbwkGx1PUktp7wVGrAmtxT3wwDgM95ZOGm2BZyVjItytOgwYRpLNtyQNBWGhydhT5q2ErSNWpYP/sSeyxkJlwGTqWV/7V2nockY32RZQl3/buq47NOQOMGjJVbR4W6jfXZLn1WjSwhdHWuzLqSNyZH0jiUoYbOT1BKwclOyKSX/+FfNDKtJei9zvsXPXSoojWIY0I0MgAX0a6T1uoMT5oyeB72ZdToajdGa8OMYNd5jGv2EvDyz/DE87P6qnVdCLYlNk8uoJaPlVOcRtKMMTZ9oy4Fb/s0AWck5I3X8KEy191fFJzPWkRDEjB6wmMFrZ8KIhVasJusISyQ438FYh6wztbHsyu1mBTrQS1Sx6NhhnigHHXUGgsVmFs5rkolusnxFxYYHWtpjs2TQxUbEXmQdRkVzyXA1XbvsR6nFF31wPZvNeAZTjDUzDiMjOZW2nqBodurdjSsJfClHkmq2dPjG73TNfYGW+ynw2tHOpkI3yFUjWcgKlk13TqxcQznEm/rBZs7M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(10067099003)(261009223027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YTNnb3dSZHJWWm9EMGw5anFJZHV0dWZUNm5RY0pPM3pWdHpEcXgzNXlVbnU0?=
 =?utf-8?B?REhBK2NRMFhhemgwUUMzWjhFdHFJNVpXejcrbkVBQlU1c3JPcUFHcjBDc0l4?=
 =?utf-8?B?aE9VRnBSRXNiekpNOHQzU0VKWWFZMFJvTDZPSmorUFM5RWx6SVhmandXY2Za?=
 =?utf-8?B?d2VJaFpRZkFHSmc0QU9yUFloVUtJakJwK01rbnVDNjdoa2tSRUkrNXVQdmtM?=
 =?utf-8?B?U1FLc1J1SmpCQ1JINC9KT3BBa2dTSHcxcEV6eENjWGthdHZXbzFnL3FEck5S?=
 =?utf-8?B?WUhsRnhUNUxYSjNjcVkwbmp1bkpHT3NsU1J6SlpRSlpEdDNUZFFGeUZvT1o0?=
 =?utf-8?B?UG40SFVPVG1ZTGNVT2JyUDY0K0dYMmx2NnpUTExNNFhXNEJTY1Frd3pldHpv?=
 =?utf-8?B?UFB6Y0MwTmdtc1VFUXI0RTd6YnhFS0NIcWNUVS8wRGFzbEFZMXZoaTFOVEJO?=
 =?utf-8?B?Z1dVR3c3YjVzQUQ1Zzg1RlVqTE9oaXhtdTRuK3BUNXltQXhnUFloWWRIcHRT?=
 =?utf-8?B?TE1pbjdtekF5U216YXlCVEcxTFFyaEFIcmhlYk1PZFNSNHRvdHEyTU9jUmJy?=
 =?utf-8?B?QkVUVkVIQzQyWFQ2SzU2ejRaaEJoZnJ2S3RYRFBpZkxMemFUTTRTSjlDbW1u?=
 =?utf-8?B?dHRPOEtJRG5jV21qaElad25ZeTBtclplNGFNQ0g4RjF1K3ZjS1QvaTZIWm9h?=
 =?utf-8?B?Zmx6VG95ZHRUdjJ3eFIxbkp4Vk9UVXN3aGcyaENremUxQUtIZjA5dHZNRjZx?=
 =?utf-8?B?RkNDaEVNYkJ2aU5yTnl0U1dBcnBnei93cVZwdXR3KzVRZSt3WkhpMWdReUhN?=
 =?utf-8?B?MklXLzNuVXlOaWcrRWxwcStOUStUWkxzRGhOWE94TUkvc2I1RzJRZ055VjY0?=
 =?utf-8?B?bHJCczd5SmdOcC82aXE4dUxzTEFhTWdESThkcDd5eDdOWW53Qyt1bGZKZVF2?=
 =?utf-8?B?aG1ZWGVieFI0NEV4WE14cTk4WmoxQ2dOUmFNT1F0Z2FuZmVMYUlHYmZVNDRa?=
 =?utf-8?B?cGwvbGVRbk1NYzRnRjdXT0VlSi9MZEhQeUpQNGh3bDBZeHY5T0FMeDFGNkhN?=
 =?utf-8?B?Yytna1cyNWZKMUZyUDFIdGxKUVF0NGhYS1ZJdGw0Wlh5aWVKanU5L0RaR1U5?=
 =?utf-8?B?aUZTVjBlR1dWa0p6T2orZG1lRldpRnpEUk5DeEZsb0pXdWhaUzBtaWNGdklU?=
 =?utf-8?B?ZkU0emlGQUhqUHVFYmxNeEMraEdkY0RMc3NlRDBhRnVHK2hJZ2NEcjI4VEdh?=
 =?utf-8?B?N1pxTnMvNGVNWGlJQ2p3eDJHZnRyaVJCbHVZcDZId2xZSlJkWTNHTlhJemIr?=
 =?utf-8?B?UWNVZDdzS2Y0SVEwL2JkQlo5NlZlSzhJWFZUZ3p1aUJHVUNCOWgwclNFeWNS?=
 =?utf-8?B?cG1oYUNRa3hkc1kvVmJxR3M3MVJqWXFLV2hzUFBsOHFxUWNsQnNrNUMzU3gx?=
 =?utf-8?B?SExPbUFjUHRQNWtMOUE0c0FBV0RjOXFuaVZGbTYzRzZiMjFKeDdqSW81VkZo?=
 =?utf-8?B?TWNOU1hsZjM1clVIc3RhSHhjTFRMUGxxSU56SDN5Z0ZGdGxkVWFuRjBpMTdt?=
 =?utf-8?B?azZtdGtsU0lKTWJWT1NGV2ZFK0tVNEppdWMrWkV2ZG10OFNtbzVDYjR2ajkr?=
 =?utf-8?B?QVdLU2F0MngrSFVvOWllRys4dS93K1h4WWhvUEJyZzBYdU9vd2wzblB5WDQ3?=
 =?utf-8?B?MmliRWFXK1RMM05IejVHUXNEUWVmZGdsVDVDYjc3MGxMTE1OQTFJNUxmbFVX?=
 =?utf-8?B?bVpzWXdRQi9SN3ZNckt4NGY5K3U4dTUrLzhadmVNODkwbDIrVytobmtDRUtZ?=
 =?utf-8?B?cTR6bndYeDFOd1NZeUVPTXUxNm14NGdOMjlkTGlWVU5FZXhEdzBEQ2ZZUjRI?=
 =?utf-8?B?LzRuY2VTQjcxenRNVXl6MnRjTENIeVNGdUI5dURHU3ZGdFFzT1BhMkNCMlVP?=
 =?utf-8?B?bjdoSlg1cmVacnJaR1dxNFUxOHNiRTFnUDI2eGhvWnV4THQ2VVR2M3NQZThK?=
 =?utf-8?B?aDNFdE1oOUhOVzd3STBDT09mc2Nkd3o1TGFmZHYreFZWbTVPa2swRVBrT2Qx?=
 =?utf-8?B?M0wwZnZLZ21wcTZyOHBEVnEvemthTFdkSXFIMktRenZuV3ArZ2t4V2JUWVE1?=
 =?utf-8?B?THNMQVl5YmZEcVRQV0tJZ1E4cEZ0TnF4T0U5QThiWnN2YWhNY0JiZVN6MmxQ?=
 =?utf-8?B?RVlIK0l3VHRVSEVGQUtOM1VDak5WNENNM2JpM0xNakRrVENZc1QwdFJKWFpz?=
 =?utf-8?B?QnBkV21kbEVHTlkyRTdJVnRDU3piTUFjaGVlTitjSEE0ancxRUdUTmJWYnJH?=
 =?utf-8?B?ZHpSU3l5cVFyZTBKaC9KUnZ4TVpmQU5KMTd4Nmh1U3BISWhrMGJndk1lM0Zt?=
 =?utf-8?Q?fs0722XGw6Ut3J8+OtKCzmPQMosAerMaro/pw?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91eba949-4e3d-45aa-c1d7-08df5cd87b8c
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:28:16.8898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hQdMK11H45uiiLWaWhkgWoYpNb3XxcpX4m6zOYJCspUEbMScMaGHOHSMOJhAx92MNoio8XQw4knYHjrhYs9zHmB66P5V8ZNKjBEL2Me5kNPM/40YpleiwfZYJwyT6+qL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11577

The debugfs status file reads CPUWAIT without a runtime PM reference.
The read can fault if the core has lost power. Waking a suspended
core just for this read would request and free its mailbox channels.

Take a runtime PM reference only if the core is already active, then
read CPUWAIT. If the reference cannot be acquired, report the power
state as unknown.

Fixes: 0202a665bf17 ("media: amphion: fix a bug that vpu core may not resume after suspend")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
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

