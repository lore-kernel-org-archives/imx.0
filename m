Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624201;
	b=1FqXtKzAuvEQeyAy/lUFpFRdwk7s6MPeH7edicdh+1AUixyBWUq37Vt9k8Tt9VZAjQVR
	 08IGaYN78pvxqEDTm/UO1T/cAUdjeUMBFT40l/2VsPM2Nk6u0XiHflYaI6t28A9iH+R66
	 mVhfGkP73GHv0WvIOv30LlcGpIvEbevAGv+roIAcdA85j2tnWU2LM8cKOzsRen8cZyz4a
	 3i76q681dk3ZTpQv1a84KCtUHa++33gTyP03MXZwlhpUp/L6SWqTAYRKPxoFjg6Nb66E6
	 KbE0MKIbGV8IzN6BtDq5ziBstwAsyTMPfC+aSX3IP70669Ntuffsaie3KkPeiw2smAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624201;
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
	bh=oY6mSXwypmFuW9LUvs90mRtDD6ZGA/3UnR8aDY4ZaAQ=;
	b=tHtsp1xwlMTwqgO+IHP6aHdCipivFNaQ9XSmi9VEWt0tGUvKHYeUIzHjQPafMun2jA5q
	 anhYpAE7cB7i3ZGB2dXrjlf+67NUjJQEtwCHiOGRUobO6iZVV8JD6puienEcgyvi0ipyh
	 S+gFE6JJHqHolAlPHu8IihidAHyI5kYOXiBa3KmOCo33erHDQFLY6V9cWvNFIKpvtiJ2B
	 RR+yD0wEXPlGNR1rzabgXP5wj2W/3zXIjJqgDXBYbGo12rbBsrBQ+P30N63nTVSAHxGIj
	 etyB9etzynuKCX6AwUqw9Tkt2I80RS4ZvNPVF9qhQWiqAfPXrY80WKQMsjg6FQpZ4Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hRvTkmWs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.52
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013052.outbound.protection.outlook.com [52.101.83.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D81606A31F;
	Wed, 30 Dec 2026 09:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hRvTkmWs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r8xQcIRsiSPCy5lWNWMkc9nPF5cuaZ1pr1hQLlQrdLJuftzEIacNxdTXuZlRTih806izXdBpRj9KnyIk7MzCANH+GjZLrgak20hiSviY3zU63FQxPYZ6lc6LXMY9bBQ6TQQ+wbF7dxFos1ZRwZYqcm2L3tzU4ODKHWrFPSb2w9JYU5VBjdXjxxdnr1pN6363Q8axr2ah64qyy6/Rl6qTOd2St0cxezwmH1MCDRgFkVGRJX7vWjY1kPMng7wdp8j7zCoTtqlV/hBUN2/5lk6Z6qRbkQJdTr2Ldjo+6hq3a6qkxB19Ncw8rbSb08SdjjGQqaLDRgWN/9+evDX0DOa5vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oY6mSXwypmFuW9LUvs90mRtDD6ZGA/3UnR8aDY4ZaAQ=;
 b=yF0aomX7H7mKkdSiVXJe071k38iPNZXy/8soFVpV2P1LHeyMedFWOD5Xl8z3JgjtYrewSTapPIf6v7G3M47oZQ0o7WcLaA9jJfqOweLM4ds3RbhcSOdrKG7o0wjObI5kSqar6UQvDn1YOldck+3cikgpepg4p30hRje4Pl195n2hx7NsUQglqQjCQtCyAyW37JaV7CmbZlkspvNKFJZ/7jrjWC2OtYMZRn/bq3tUw5ScDNQUyOCpyKQrU09Aiu7nF+ogK0eSHusLAeYsyU8fWIdwhCrvQQTcwu+uRKvEPZ4pDwqkESWs5u5p3SVNuE/qpkU4s6KxEJBkaDu5sSSyUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oY6mSXwypmFuW9LUvs90mRtDD6ZGA/3UnR8aDY4ZaAQ=;
 b=hRvTkmWs/Sl3XCa/SAQJLLui/20FFSPEEsNYqtx0pxJTlsRjOtciF07WRBTNjcBUYUkcdAG8MPCmQS0fTiFUpswWlmgtnJQ4CDDSVKWZCpIXI8Jjj8DmHc1CRWVv+Fwq4UybGj+AElTXndkt7+y71nm+DMzL06GV0ooz7DEBhfgMOrxz2CX60LWf79AFABoc9QF4EgMw23ZPHVAG1b3rMaKCRCDW4ddA+QecpOx/aUmi6yH0eM4xMn6/v2T5ICbkAOoUdIlVOQkgDlMh7wolgDafLAbO9cn3bt7/EBAPVQ16RMY/7y0Cp1DGppzR0uyD1USd3GG0a1+6b1pw6X82BA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM9PR04MB8353.eurprd04.prod.outlook.com (2603:10a6:20b:3ef::22)
 by AS4PR04MB9650.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 09:49:54 +0000
Received: from AM9PR04MB8353.eurprd04.prod.outlook.com
 ([fe80::46ae:f774:f04c:a1bc]) by AM9PR04MB8353.eurprd04.prod.outlook.com
 ([fe80::46ae:f774:f04c:a1bc%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 09:49:54 +0000
Message-ID: <9813d9d1-dd4f-454e-83c2-48e08c346bc9@oss.nxp.com>
Date: Wed, 30 Dec 2026 17:49:47 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/8] ASoC: jack: Support detection on borrowed GPIO
 descriptors
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-3-2fb051092f4e@nxp.com>
 <sashiko-outbox-288070@kernel.org>
Content-Language: en-US
From: Chancel Liu <chancel.liu@oss.nxp.com>
In-Reply-To: <sashiko-outbox-288070@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0016.APCP153.PROD.OUTLOOK.COM (2603:1096::26) To
 AM9PR04MB8353.eurprd04.prod.outlook.com (2603:10a6:20b:3ef::22)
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
X-MS-TrafficTypeDiagnostic: AM9PR04MB8353:EE_|AS4PR04MB9650:EE_
X-MS-PublicTrafficType: Email
client-request-id: 077acae1-3401-45a8-a5ed-a1da127cac95
request-id: af12907a-8e17-4746-f31a-08df665a41a3
X-MS-Office365-Filtering-Correlation-Id: af12907a-8e17-4746-f31a-08df665a41a3
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|376014|19092799006|1800799024|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Q6exmkrovajzKfyOFavA3IRGtLD/ldns6Q9sL9zDCgkH/wNRQWil3V0d6Y1a3rESWIeKYXMNliIKqBLpujCMCOL38pB942YWc/j1B+IGODcketPJNlD1xdVpNKDbP4I72eX+x30u2NZOrFLKsGOeTWhy1iIHwAZI2Ny24N9CRszbL2zD8UGUDu/xhI/o6QSR3YrYhVxK7WDIX8HO+qxFovG1rL2fhiTe+DcmycVAx2wVgHXmzHIMtRL7NdWLt3IMeUx5JPrcb58H/Ojo3WiccumDVR5WIgJHmy7hKP6wQmBvRunHYo4ApLyAG6F+xEsVQeX27PLDxf7zyzpo11yqSRJeYJroUKlMTGbSguSNz4GTqIiBWdMV5tPbWZ8mGWROhuREpX0eB/V9VTOPBIQVjBqxa1U1uSXkBX2ll5UKPdP8K6Gl9R2ukqh2NEToBp1uZJ730teXAiWZRQk+Ya2hVxfXWo84dF9oTOgZCjyOLDudhyN2e4qtGtV+gfYLNbUwZz2FswcvOukW99VKyMfOiDorJHgv4emYdDIEJLom2+qhhb72LOYKxLsN3EEypW6za4oRDTYaInQdL8/xTwP+ZDpnMIUAMqE4EbhHDfM4MVsW5cKw3KrRY3ardx26DJitrXSu2knwGenzAPrKu7oQjAn7LE9K5oUOCO0gt+vtP5E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(19092799006)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dFQyQXA0NlRaMzR3bkIrSURiNW5MWFZRUUtQSUo4VUlvYm1FK29qU1FhcnR3?=
 =?utf-8?B?U0ZiSEcvd1ZMbUZrRTB3MTRydVVvQmVvcHZkSEZYTnJReEJjMmI4N3c5UUk4?=
 =?utf-8?B?dDZyU2QwaE4xQ2V3Wlk4OXE1T0R1MGltellWSjZOekpQdFZpU2Z5QUYwcy9L?=
 =?utf-8?B?WG1hU2QxZXBuMDBWaFg4eEt2Q0tscFNocVhEL0tkMVQrYWN1blh5anBJRFc0?=
 =?utf-8?B?bHhBUm1WemYyRGtkSUthaGdSa3ROQkhJY09nQWh0UEdqQWc0NHVUR0tXNUFE?=
 =?utf-8?B?cVRkWFZNWjdjYU9ud1B2T1MzajJiT0d0TG1BbWI2WEpxQ2V2M1p6Sm9QMnR0?=
 =?utf-8?B?aS90eERLQWdUREhHVmlQS0ltRGdUQXVldzk5RGgzcmhTYzlvVldUSjg2WFZn?=
 =?utf-8?B?U2h3eTlIcFdrQXR0bDJHVWJ0ME1OaHh3MDU2dzBaeEVac1J4MjNmdnVxRVlK?=
 =?utf-8?B?YnAvWUx5L0VacHp2L1lEdGZaTXk1R1pMN3QzNmZoKzVRVW5uVDFReUdSclpD?=
 =?utf-8?B?S1plN1AzU3g1bW1CMCtnV2orKzR6TWVza3pHZlk4YUNMaWlnVlp6Rk9QaDBR?=
 =?utf-8?B?b1pvc3d1MEVVRElWdG1TRXVSa096S3RNRUR3cDZxMGRaVlB5MnlvcUJHQ1Br?=
 =?utf-8?B?VTg2K2FRSjdUWUZlZXozZGJlLzI0WnpsbFUwVXBjY0RzNmg2dDdnQ3A2bnNM?=
 =?utf-8?B?dUhUbEFSeDI4eWlMR3dMWkNtL3QzcW8wcTFFNVNzbFdNU2FaODg4TWZLb2N4?=
 =?utf-8?B?d2dlWjZad253ZlNLZURrRHR5MWpxRmY5TTBIVGkwWTBOM2Z3c09PUTZ3eEVT?=
 =?utf-8?B?cEZoSytsdldJVVlubmVaM2NWMFQ1OGM1QWNRMHhKRS9qaXNvS3dBQVlRVUJM?=
 =?utf-8?B?Y01zNnJLTkVXemtMeFRLbWV0bzBoUVRCN1hHTFhTcFpJS1VPYVFZdXpNc0VU?=
 =?utf-8?B?VW8wMUp0NkpZWHlneEhSRElLcUV5d3BWWWdUVVZTa1IvNXQ2cTd5ZUVMUWxF?=
 =?utf-8?B?WHlYU1dYUFZadTlPcUhlWlAwK1RTcFN1UWFuTWswODFaSTBJOFNnVHFQZ0Jm?=
 =?utf-8?B?M0ZVbEk0SEtHa1BIYW9nZUV3L0tIdDdld0lFQldlSjMwTUdCbVdPVk5RVEhB?=
 =?utf-8?B?REZoSEk0MEtSbDZzTC91bElIdnREdGRMdU1Qc2ZWbWRmaGE5Y0U2eWpIbEI4?=
 =?utf-8?B?S2QxUmRaeHVYY3BVQXZua2ZEQkVkNGQ5bWNMRWcrR2g5N1VlREhZcFBQVjQz?=
 =?utf-8?B?eVZyamVpd0dGcC9BRmdPTm1JTC9QblZPRjFNaVRhZVpwUnA5MVhFdjg3a2pD?=
 =?utf-8?B?aTRiR1p1Q2h4V095LzNRT3RpdTJuUDQrTklnejMvUTFHUXY1MVBzU1lMNFpU?=
 =?utf-8?B?L0xCRllXRDhYcXdQZ3M1czBOamhZNUxoV0sybGg0a05mdHVzWHF4OHJLTHI4?=
 =?utf-8?B?aTVPWEJMeU5hSXMxSExoT2R2aUVQdnF6NVhKUWttZ0h1cEtDYkJSSWNaQUUz?=
 =?utf-8?B?WU5FUW5yUXZFaXZjMnJLYmcwTE85VURneU5iTi96Q2VkMERHODJYbEo1WVJv?=
 =?utf-8?B?NjF3N09uM3MvbjVYUzQ4RDh0TWU4UnpaRXJWRFRZZ3Y4aE1uQlJKd2EvMEly?=
 =?utf-8?B?c2pNbXM4SEUxaGtsQWd5d2d2VDVReFV0V3FQVmpXenlCL1RPMk5NV2pQS0sr?=
 =?utf-8?B?NlpIUFgvU2FRWDRrdlRQL2N6TGJSdElCQWZONnBkK2t2Smxrd01FVkJOT2xU?=
 =?utf-8?B?Y1prUVorVFhUeS9JMVVKQUhKNEE3UHlGK0wzZDJrQy9XMVl6dG93a2N4WFJm?=
 =?utf-8?B?bzV6VVU4aDVCOVVoN25zV29VaWlVeVk2UU1BY0FkeENJRzR0NjV6YVRGRFQ0?=
 =?utf-8?B?c2dhTU5kY25wZ1lrV0k3Mi9Qb1VhMVQ5ajU0T1B4QWdTUnlRSnJQZ2hSRGlL?=
 =?utf-8?B?SHgvNSttWC96b1hVaXh1amM0UzkzU3Y1U2pPc1VKNVAvckRKZGFMY1VIU3Rs?=
 =?utf-8?B?QXFPRGphUXlNTUp6b0RGZlc2UmNFUUp1djl1UUVQQ2dSTkxQZWg0cjd2SlBM?=
 =?utf-8?B?MVBMUWxCYTlIZjA0UCtJNGZwZTc0ajI0NjNKeThSS1ZZVWFsRSs1aWh1SGJZ?=
 =?utf-8?B?ZWsvdlQzS0dZK29BMmlJS2dhRUY4UytzSzl5MXhmYXhMb2MvekR5MTUzcVB6?=
 =?utf-8?B?M0lPc2dOSURCTlcxZWxDQldmOTFseVZlZC9BUWVtTFE5Uk0vZjlwMWdoNGsw?=
 =?utf-8?B?UnYvM1hOa1dPOFdGWDJjY2V3eHhmY2l4dGFrN0VhcUkzVUVxY0J6eE94WEs1?=
 =?utf-8?B?UVBwRHEvYkVFbzJkZlZFWFo4eUVuWkVnK01GZWZZSmozRFZ2OVZqUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af12907a-8e17-4746-f31a-08df665a41a3
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8353.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:49:54.6864
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eKXGmphef11x9cBRmpDNS7kDz3eq+XuiCQ19yvo15Vq5S+oqEHTTvxo3vlYSHiYBd3yDXVok1H5jZh5FmveRLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9650

On 12/25/2026 4:32 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: jack: snd_soc_jack_attach_gpio() requires setting private
>   desc field
> --
> 
> commit 9896419ca1d124904347218eca7b431b124eddc4
> Author: Chancel Liu <chancel.liu@nxp.com>
> 
> ASoC: jack: Support detection on borrowed GPIO descriptors
> 
> This commit factors out snd_soc_jack_attach_gpio() and
> snd_soc_jack_detach_gpio() so callers can enable jack detection on a
> caller-owned GPIO descriptor, and reuses them in the existing
> GPIO-owning helpers.
> 
>> diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
>> index dede41f7a1198..b307574cab6d3 100644
>> --- a/sound/soc/soc-jack.c
>> +++ b/sound/soc/soc-jack.c
> 
> [ ... ]
> 
>> @@ -302,6 +320,70 @@ static void jack_devres_free_gpios(struct device *dev, void *res)
>>  	jack_free_gpios(tbl->jack, tbl->count, tbl->gpios);
>>  }
>>  
>> +/**
>> + * snd_soc_jack_attach_gpio - Start detection on a borrowed GPIO
>> + * @jack: ASoC jack
>> + * @gpio: GPIO with a descriptor already acquired by the caller
>> + *
>> + * The caller must zero-initialize @gpio before configuring it for the
>> + * first attachment and set gpio->desc to an already acquired descriptor.
>> + * The caller must serialize attach and detach calls for the same @gpio
>> + * and call both from sleepable context.
>> + *
>> + * After a successful attach, the caller must detach the GPIO before
>> + * tearing down the card's DAPM resources, including on bind failure.
>> + * The descriptor remains owned by the caller. The descriptor, @gpio
>> + * and @jack must remain valid until detach returns.
>> + */
>> +int snd_soc_jack_attach_gpio(struct snd_soc_jack *jack, struct snd_soc_jack_gpio *gpio)
> 
> [Severity: Low]
> Should callers of snd_soc_jack_attach_gpio() be setting gpio->desc
> directly while it is marked private?
> 
> In include/sound/soc-jack.h, desc is in the /* private: */ section of
> struct snd_soc_jack_gpio and omitted from its kernel-doc comment, marking
> it subsystem-internal and hiding it from generated documentation.
> 
> Moving desc out of the private section and documenting it, or passing
> struct gpio_desc *desc as a parameter to snd_soc_jack_attach_gpio(), would
> keep the public/private boundary consistent.
> 

I'll document @desc and move it out of private in the structure.

Regards,
Chancel Liu

