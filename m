Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870251;
	b=rls6KMOCtJ5Y9sEpMdKKuCDc9lPpcMhkAnyauucxe+W/8qFBonK8PaSWsKH34qCDV02D
	 9+57IYJfevufEpd1xyc+hO3RU0ZgUUzCgu+uba5Nc3wpeSszgtd2Qsh2reUDyqETN5M4X
	 7u7C9Fa+Ga2MNPM10n5SzgRPobsOwawqNRKQXRKFUNWXo82pbuCqL6zXRYLixGlqqmCeM
	 Kcw5bOvKU0Eq9/jOhW9hbCsGjjkNOvgPWBsf3cSP/hYkQyIbxgCozCm4a1MuMiefaZQKE
	 SEUhRE/uwtnrgl90r6CjH7gX5syBvAB3LjIc8xxb0chWur/2/ILYNNG8SAN4wZ6A1nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870251;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=Ykri7yQ25qO73uS7j1m8iVjXexcIRtSVjCRGsw619EM=;
	b=QmRVoxXNwryNPuV0YLg2KF4dWhFSNVeuq9osN8Tk4x9Zf2LKyNn8R2C3Msmul18wV9uz
	 V2lUdoGNLgHQRoTyi6ZkNR9GZsWvm/BfchvNtSYesTO4wbfciIrMBQb8rk9RxOZddgzc5
	 MXSCDRZAWRxYAL2NrIKrgjM7X79Bw2HnjBv1+fZPhN7hVu1HLttVFgzC1B2ANEV58yWLZ
	 ppz20knQK0ZvjqKStCDDZOW6LB3aWqZilWMyTALIVOMJXGmfhSCvfqfNDAyOJdSO3r66C
	 ZsebvOC4SRna2c/n9Frdnj+zgBtjwIEQnWKtkO2mqiL3K8a/JPhFTciQd+hpr2qzw7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=dttYpPyX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.139
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022139.outbound.protection.outlook.com [52.101.126.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B9C606A339
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 02:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B9C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=dttYpPyX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tTzStUuSoQLJ9vZvOHiLqtEF0T4b96wUJaZn1oMBi016LJ/k8jAAFgQ+Ec8cnuAq7gWqeo8A9lUh3MvMDoKhcr1ZroIbMFlYfEfSEUh8/FtBW4wfMt84UBJeNYd6S/dSQgljRdpwlmJiTEmfUG8MQvhB5x1IFgLcqFwGW+RUwZacXn3VlkLgcKeu77p5yNGN2mIK49CT+XcSuCqesCJoleQFuqlSoFFtOlLTpHZ0PpQW7ghQ1ej5apIxSu9EEFXhqv7O61ZvSm/FCZaIoH5cHHH3ls+PxBGgEMsTU4m9vh/0yoGdYRXVhsU9n6n+xiick36IZgN7e30rCQWrggOsuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ykri7yQ25qO73uS7j1m8iVjXexcIRtSVjCRGsw619EM=;
 b=HxAQrMZeIM4sr5BU7OoMa6cis6CzAdYYgPqYoCCm9IO/I9lTOJnvVaAEDEuf8RvgQo1AMBtuK1b4RNec1H430Ldu5EwpHXHORwAvlf2B7vHM/TuLfttTnzQGcHzq7VmvsQLvR4CowJpqUR+/swYfBTsbUO8mzpJ4gZkpgyr9725p6E3vBeA4waJNbcCxAl3vLUVONhPrwnq3m7TH/mFaSL8Mk99uneqRWMY4GkhZB67cguVTF1rOvNkTBjgiFVU0lNuvMP2qdShuQeL1UPqzqqv3EU+gbuKp8FLX2MTcCak+dpeH9teNV7GlbnezN+J27w3ogvnJ+ESAOEppmRnTyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ykri7yQ25qO73uS7j1m8iVjXexcIRtSVjCRGsw619EM=;
 b=dttYpPyX95zSYuy3GSfrZtxd6FIV9TQ5sr7kXKN+2X7xBV4SRbwS1Yel1dKPpBdEQ/1oEhS77Y3z0QbnepfoXGw2GtP95oqfnIybSYLBTXyqNaLq8OsKHl88IdwQ2cIxIXSwY3t6GO9jWLsp9Oy02gbGcR6Lbe5jMT47SoW2p0VqBb4FV4yDrjJApykflU+OC89S0xkEJsLXkiHukOJClEflpW6BQPkfuK7fSldDxreA4xIvf49CC/Yf4EGUj1dERVa71cwj38OmWycg3FT7kNZYJzkQJQv8hGqXgLdBJ/F9P55wPOgNvGEbPSwyMNP8K5QjAReFmAHvdQkpQWHmkA==
Received: from TYZPR03MB5743.apcprd03.prod.outlook.com (2603:1096:400:74::7)
 by KL1PR03MB7456.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:37:24 +0000
Received: from TYZPR03MB5743.apcprd03.prod.outlook.com
 ([fe80::7f51:5771:90c4:8c40]) by TYZPR03MB5743.apcprd03.prod.outlook.com
 ([fe80::7f51:5771:90c4:8c40%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:37:24 +0000
Message-ID: <6d6bdca5-a9bb-48a5-8283-30ebc3af881f@amlogic.com>
Date: Thu, 10 Dec 2026 10:37:21 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Jun Li <jun.li@nxp.com>,
 linux-i3c@lists.infradead.org, imx@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
 <axmO4HPrw0578Pkh@lizhi-Precision-Tower-5810>
Content-Language: en-GB
From: Junyi Zhao <junyi.zhao@amlogic.com>
In-Reply-To: <axmO4HPrw0578Pkh@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEYPR04CA0029.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::12) To TYZPR03MB5743.apcprd03.prod.outlook.com
 (2603:1096:400:74::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB5743:EE_|KL1PR03MB7456:EE_
X-MS-PublicTrafficType: Email
client-request-id: f235bad2-5291-4876-8a59-d3b100e90ab8
request-id: 38e90555-9b24-4ce3-ce5b-08df56668596
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|22082099003|10067099003|261102123227099003|261009223027099003|261021121427099003|261009221227099003|261026140227099003|261028144727099003|261022105027099003|18002099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	HPAT6QX6Z9XB7qha4ZCciq00D3CcxGV28T06UVpTWNHPIicAw5CyeQ6wj6y/8r0nl/QiwpGBX2UQ4grgA2w3+kLIARM0agWSzGDuD0EQqi/GWXVCO7sJLdfJdD+4h2zDQwMzJVV/i4NmV3R+3qf0/nMBkItREYey1+Z3AP+QPXjU25sZz5hW2z9eP5B6LD0SM2Brso9eEYYfLkskkK+ZgatksJPhvn0YSwn1ZZxs9iojZFyRzYxk+Gl/TsSl4erxOma/WZgHEL9XgJmvkgNsZO/OBzg3ikDsn8k0hz2iLmQQf7DO87vuZoz7TsidmxIcEHjzTxBZCtDv9az+q8fYePRAiGvvcpVFKMMwKNM4URxgapve6uX5qDi8h0p3maH2/Rc1ZFOqhiUYNQHgr3fJ9BQw5ZdMbdYp8PL5j5/YO54/5c313CzAHTSdvXHLoH2Z1z5GMmlu6sBwt97s7d7bfH9o+5geqm1j75z9Z5L0OSe2YmHQm1ysRyRrroiq2M68BvUsWXHHNAX8TbiEy9p9AgVNHyPO7dSaa3EKJK6Y/+iOSwBXkSeVePKa1ZFfTDJtLoNuh3VopBHGUmwNnfI/H9tOyexmUtas6sR/bMqIa6yqrVE0CVSWdVyctMvjLahxiBeSqkFV7L4HXzKrJntkzOLNbsjzE3bpYQsetijckek=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261009221227099003)(261026140227099003)(261028144727099003)(261022105027099003)(18002099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dlIxbWk4QVVpMjR1a0RzR3Jmb0lBREVlaG5IZWlCdDA2TlpMTzVkd0FIeW5K?=
 =?utf-8?B?OCs3cW1tMFdJdkRrdlcxejRYWTAvajlDcmtsdnM4MEhqcmorM1NBcHhDcXR6?=
 =?utf-8?B?c2QwME44UURmZEd1VU9YMUtlSFcyNmdlMjNVUlV0VDF1a25wNDdrOTVoZXM3?=
 =?utf-8?B?VHlOTmF5ZHVFOVB6NE1rQ3pwOWlTNit6SUdVNWRYOWJyV1NNaHJTUHBPck9C?=
 =?utf-8?B?MVR5eFBuUHdPdEx3MzlJNHk0L1poTDBzZVVhTFlKOWdPOFlLRnV2dm0xaFVq?=
 =?utf-8?B?Z3dMb28rWVAwUmFteldlaUoxK2kyeXZxeGF3Vm44ZXFpWWNFMmVSYVVZV1Bp?=
 =?utf-8?B?SFhXWVhxTlZxazB3dm9lNW5MM2lFQXIyTm5nanNtSEwwUlU4cG8rM2xNdEl0?=
 =?utf-8?B?aHQ3ZDZBelR6ZU1qL2VhVGtqd2hCZ3RKTFRiczA4SEdjWTdhYnhjd2s0Nkxx?=
 =?utf-8?B?eWtuMlMwTnJ3bHFCbG5paWtXQkVSVEFmWU0zNzF4SG0rNnhnRlBzYWRCNzFQ?=
 =?utf-8?B?R29Jb0lCVFY4YXNBTUdUTUVwK1BGRFpiajlGbkg5MFlFNXAvMXZTVVM2alZQ?=
 =?utf-8?B?SEVsMXUvVE95cWZuUTU1eWtydlJLdlM1REtIMWFkK2RaUlEwN3JvT2EyS2FY?=
 =?utf-8?B?MWk1aXp2UFVsMFlCZFdNTHY4ckMvS2Q1cDRreG5WeEZ2RVE4VDBMdjg1TjNH?=
 =?utf-8?B?V0hsVDJLcFAvYnFRb3hNVUNJQ2wvc3haZGhQVWlLdFFLQ0ttdGJreDAwV3hF?=
 =?utf-8?B?L2FpMDhuZ2xNRnltYUFTQlRMV29XSHJvT2lobG9pSWx0aUVweUQ1bmZ2elhG?=
 =?utf-8?B?UzBrcUFZVTN0NUZ0SjRkdXZ1L2UySW5zT1R2b2gwT2RhZ25FYnhEdkZkNTB5?=
 =?utf-8?B?SnJ6VUVSRnlyRlAwN0x4TWVtODJxTkJuMWw2ZFJkYk5GTEg3QkYvM1diZFNi?=
 =?utf-8?B?aXo1WFhTSnZMb2p4eEt3MDdSZXFrbUxmS0ZYMVJFbS84KzA1eDlJTjFNVDMv?=
 =?utf-8?B?aTk2YU1SZDBRNXRQM1ZsaDR1RzRuVzNlRmZYZUpoQ1hUazAwUzNLdGhEbXFt?=
 =?utf-8?B?RmZoZC9HV2xvRnErTm9xc243TXV5YjhsYm9mNVJtMnl6bDFuZjNZcWFONVBt?=
 =?utf-8?B?MldOTUxjR0lWTTMvVXNDTzBNWlN3bWhkdkhLbUI0VHo1b3BHY3RUQ3RuWFRq?=
 =?utf-8?B?SStMZ0JRMTVoZGxHTlJHSXhOdGFUSlBqengvZnNrN3o0TVlUYk5NWFQ1NjRW?=
 =?utf-8?B?d3J3SDcvN0xnUjlzc1daY2VNMndFb3FFTjNId0p6Ym5teU55d1Qwd3NzSkI5?=
 =?utf-8?B?d0FmQS8zOVBBTFFUK3psVWcvRENYcGlLc2p3VzBpaXFlaGtiMldJRXNYdWtU?=
 =?utf-8?B?dmhRWE5OZkxFN2tXeElhVHRrMjREQllhV0NIMGprVk1IRFdHTXFITXZyVFBl?=
 =?utf-8?B?VWlSdmlyb2dsR2UvQmlsV0VTcFBuTWU1TW5CRVhaOElQelJHcnFxeGIxakRr?=
 =?utf-8?B?d1ZYdHBrMG1EbVAxNER5NkxucTY2cnZDeEVkbWhuRzJ1VzN0ODBlWCt2RnFF?=
 =?utf-8?B?ajJlUXFrYThGMUFHb2pLVTgrbUtselplRWFYY2pFMUlpaVFoT01sLzZPeEJp?=
 =?utf-8?B?L3dSSTFHMGt3c2I5dVEvZVVoQVBiejNUYmU5UDdPWnlzKy9IbmVNdDN2RzlP?=
 =?utf-8?B?Z3M2VmxCNnJRejdCTDFTQ1FmWmRkZS9ROFRiWVBQQW1MYTRvUEhKZ1hKMEk3?=
 =?utf-8?B?UG01dFFhNldqNHZlaHpFNU5EbS83QzRHQXhvN2ZXYmlDd2dJaTJNNGRFNGtx?=
 =?utf-8?B?bGh6bTZlTW5MdndTUmtXNk1OckszdzhraFpvWkhoTy9hWW1PRWVtT0o3dnJu?=
 =?utf-8?B?QlZOU2VhU3lQK041T0llUEVZZkswRWNTY0tyY0owakpHRFZsOWJ6aFZVQnBy?=
 =?utf-8?B?ZDJJYnd5K2pWUHhNa1lMUHcybU9YZUtHeDBWekFNa21pVTFYU2F0Mk10aEhU?=
 =?utf-8?B?TExqM3ZjTmlENERtclZydFgzazZWUnhGNGFxVlZFd3JVRzF3U0NZVWwvUnlo?=
 =?utf-8?B?NFowV2hMek4wdXR1WEh0endhSGhwTjJFYVBIcEgrQis1eCsvZlFhbmttRmVS?=
 =?utf-8?B?eVovY1NrYU92cEV2WWdNNTZNRHhQQWcwWThtaFJ1VnBDUXlMOGhKUDZHUTZE?=
 =?utf-8?B?M3pycXFLNzB6bXRybGowVCtnRWZmSXE2R0JhTUVISWdRNG5vNTNSNjZUMDFW?=
 =?utf-8?B?ZVl2Zno0OXNiRFhSV3ZkWlRrN1NqYitpMHhmR0RCdHlvOVZ6RlRjZFhMODhH?=
 =?utf-8?B?eldrN1JOYTR1ek5zL29NSEtFeDJhQlZpTEp2NFhhQWw4UW4yQTNRUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38e90555-9b24-4ce3-ce5b-08df56668596
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB5743.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:37:24.0665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qZOOC9p95NC0BT/dd6voFK+yWZvImeOUrhmxcD5AojkeXnL2C0qR6dEOglAvaJzxtqkQPfyGpHXIATJ7fiAwIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7456

Hi frank,
   OK， drop this patch. thanks for the review.

On 10/12/2026 01:24, Frank Li wrote:
> [ EXTERNAL EMAIL ]
> 
> On Mon, Dec 07, 2026 at 05:23:44PM +0800, Junyi Zhao wrote:
>> The clocks are enabled by clk_bulk_prepare_enable() in probe() and are
>> only released by the runtime PM suspend callback. However, the runtime
>> PM callbacks may never have run before the driver is removed, e.g. when
>> CONFIG_PM is disabled or runtime PM is forbidden via sysfs, leaving the
>> clocks prepared and enabled after the driver is gone.
>>
>> Check the runtime PM status in the remove path: if the device is still
>> active, disable and unprepare the clocks.
>>
>> Fixes: 05be23ef78f7 ("i3c: master: svc: add runtime pm support")
>> Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
>> ---
> 
> svc's runtime pm need rework, and sashkio report other problems also.
> rm i3c bus is less possible at actual system. It is not worth to fix it
> now.
> 
> Frank
> 
>>   drivers/i3c/master/svc-i3c-master.c | 7 +++++++
>>   1 file changed, 7 insertions(+)
>>
>> diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
>> index 365969fbbd92..5994e5a43015 100644
>> --- a/drivers/i3c/master/svc-i3c-master.c
>> +++ b/drivers/i3c/master/svc-i3c-master.c
>> @@ -2167,6 +2167,13 @@ static void svc_i3c_master_remove(struct platform_device *pdev)
>>        i3c_master_unregister(&master->base);
>>
>>        pm_runtime_disable(&pdev->dev);
>> +     /*
>> +      * Runtime suspend may never have run before remove (e.g. CONFIG_PM
>> +      * disabled or runtime PM forbidden via sysfs), so balance the
>> +      * clk_bulk_prepare_enable() from probe here.
>> +      */
>> +     if (!pm_runtime_status_suspended(&pdev->dev))
>> +             clk_bulk_disable_unprepare(master->num_clks, master->clks);
>>   }
>>
>>   static void svc_i3c_save_regs(struct svc_i3c_master *master)
>>
>> ---
>> base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
>> change-id: 20261207-i3c-bug-fix-9c4c2d4baf8c
>>
>> Best regards,
>> --
>> Junyi Zhao <junyi.zhao@amlogic.com>
>>

