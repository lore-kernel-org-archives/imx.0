Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806505;
	b=VA/Zv/n9nendapGhTj7+SX8NQIEetH3gbUib0etPnOJf3ibxK7qL9VC+IX2BDYC7wKFZ
	 xUuFdwhhGNxBTQIracGIjTHJdLVuNEVTWk35HT/+3u2NQcNRBKsS4w3+tJxRhoXvJVSKi
	 2OekL8prx937k3u1xf+bxaGaXA5AZ34+Ikq+6Y1twWAfI6whHrM8iRAex0bzAIk53GGZA
	 f9r/1kqdBBIZWMQmCNMICqsqeKARFa8yPSHAuIHahiBXW4rs7nSMTpKF006R1I9hsSbuc
	 +MsuYHMmIqV1GXYndxYEzRLx4EEWP3XyNSukcBpjPo3OuukdacyjARQ6N8zFJnzUUzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806505;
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
	bh=Sdjutl34CLCHoXOV/iJX6QDO2LNrWMvvyUvQRwFYFyw=;
	b=h8J36ongO8lmgmJVX6G4Nyprv6zzgwhLOpUBMjB/9TiXqXQ+GcnZMtRcmsbpEHVkaWdv
	 3PTIBF95pQ+8WibqIa6Ctrr7iwMiWrm+7oF9lwzYjJ3RJqAwRXUnDWr6S/NPgR8HsrUHf
	 whJKbvNUE33ehxgTzZ6AAK7P8++M+ms6pE8SGlMSx7AVf0BjCMFGCr7spGf27OQpTN+JE
	 dsrmJw3hwR4fC31oWBNGUnrBPD67N56QEG9Z3lNsAkqRUhZV1kXigeMqDAj8Vn1M3jXLb
	 0HG0f/iTxzTeUvu4mgLv7SGu6TBQoLRVTkxVCKEjNy2ouGQ8sUl4xTG5tcAf9n+0jAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytec.de;
	spf=pass smtp.mailfrom=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=hXy36t8O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.86
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020086.outbound.protection.outlook.com [52.101.84.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8DC606A31D;
	Wed,  9 Dec 2026 08:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=phytec.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytec.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=hXy36t8O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=URd6ymO/wePtfwdlPVb0AUbb5qwLeOcr0A62I2/qmhXXDARqMD+0HDPAB64GGpbVBvrHJ46FpzBKV28rj/QSkV0oRpM38Q3sKCSb6TX4I7F8qxFQqhQnhuRDyY+eTY6Et6+dYTAve5pIserQJqadFweWycIwF9r6AVAmUXWP7NtBjWTjVQI0X31DG2kxPJ2d52cLCM10JvUMIX/jIE9Kf0nmZjEejJEBQWKd6aj2mayap0Aj2cQZ62iHGg0XLEE9x7JJnkPAHcO0QqXlq5Fr4W/5cIRBqVWL81UaRCbbYutidMikhhosf5NMyBoq3QXznKH6vY1I/kYWdbmowUi6oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sdjutl34CLCHoXOV/iJX6QDO2LNrWMvvyUvQRwFYFyw=;
 b=BE4Mvz1T+YdYgHNBHfTl548XWm0qJnI7YWDTJPOZCW87VtOVXskF6m4mNOpv5fvrkNMbL+alGXPykhg7fX29Q8d0EJvMp2UdgWU9YCfvJ1YBJdZFeP7qD4hBOfdr7LGnkpd7QXswkZKifT9xsPEgL/PB8k09AcpkEhHauwWlXIZaIWuS9L4jjRV56OtZ0UNN7QQICLVBsF+Qxs3B95sZPW4F0a7HzKi7gKqJRQCXUKiOHcJABAJAhhATL4339gjmUPeI9sqMf9zeyEVqH8Nfq0julv0nME7u7P2vMsfDsvYDPYt8Y39vReetEi/1goq9XSmCVemN7/ATpeEJ0y/2Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=phytec.de; dmarc=pass action=none header.from=phytec.de;
 dkim=pass header.d=phytec.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sdjutl34CLCHoXOV/iJX6QDO2LNrWMvvyUvQRwFYFyw=;
 b=hXy36t8ORfD07J9icWuz32UGI3ldvPX0kq4uBP3CFlTxVUrrZ6hil1Si3zmO/f+qMBdHmRLlOCk5JbX2IIgqzq12i6A5agd55FZCjf1+Cr/x76G1VrO50cuko3EKfs69gzXtB1AiVYAJIgtBqLGKAr0HvrmkwLhy8RN0pXTW9yIZ5yw7BgJ8QiYV4kqe57ZFIyE9XLWDyFrZ33YDaNTuKrM2dYjdW7P2b9eV71z4N97NLugd6Z08CPZ1RPGWUTmSAXbFyE62s61G3fN/8yKM8JoTrdQfgpeGa5BELphMAHR1cqoMwmpe2CkH32fZfkaEZasfOv8hBExkPPDcTDqW7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=phytec.de;
Received: from VI1P195MB0623.EURP195.PROD.OUTLOOK.COM (2603:10a6:800:159::10)
 by FRWP195MB2819.EURP195.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 08:54:59 +0000
Received: from VI1P195MB0623.EURP195.PROD.OUTLOOK.COM
 ([fe80::2f8:67bc:a785:6894]) by VI1P195MB0623.EURP195.PROD.OUTLOOK.COM
 ([fe80::2f8:67bc:a785:6894%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:54:59 +0000
Message-ID: <eb03d027-a6e7-447a-adb6-148c28cc3981@phytec.de>
Date: Wed, 9 Dec 2026 09:54:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/6] arm64: dts: imx95-phyflex-libra-rdk: Add
 phyFLEX-i.MX 95 Libra RDK
To: Frank Li <Frank.li@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
References: <20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de>
 <20261126-wip-bhahn-imx95_upstreaming-v3-2-a2bda009bac8@phytec.de>
 <sashiko-outbox-235805@kernel.org>
 <aw3UIQKHOASh-qcX@lizhi-Precision-Tower-5810>
 <b62f71cb-678a-4455-aea2-ec9a2e558f38@phytec.de> <axGU7r5wwxJ8kTvR@SMW015318>
Content-Language: en-US
From: Benjamin Hahn <B.Hahn@phytec.de>
In-Reply-To: <axGU7r5wwxJ8kTvR@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0159.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a2::19) To VI1P195MB0623.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:800:159::10)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1P195MB0623:EE_|FRWP195MB2819:EE_
X-MS-PublicTrafficType: Email
client-request-id: dcf825ed-43a4-4254-8b12-8f6018feb822
request-id: 84cd4cec-5817-497d-e4f2-08df55d21a91
X-MS-Office365-Filtering-Correlation-Id: 84cd4cec-5817-497d-e4f2-08df55d21a91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|261102123227099003|56012099006|10067099003|261021121427099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	q2+1AfivSTu94ej6okgxVSFlqXZk+46a0zGFKBVDVc5K67IQ+kCPk5H2eehqnoUNoM3dRRMxTCdx93oYh/Lc5PPOJPIWA6yuh7m6eqm6vwWOXipaspAQ75PFdKnxVA7I/al756iARIv9IdRUNgpT//k4ck3q542lyyz7jMiQomCZWqR/hz6eH+6Xen5KghlzS+AzNLG++Y6jZeZ4u+P+GAIOA2hd2QGu0VET1CNScLHAAU5LEo/u9DMVeIdsfMDZlXhePO/hiG5nn38AYmyzs6Mz9kl0MryplOhGAxa3U4L31JIMROZ+yA+x/6quYablwL/NkhdIfSAPb5QDZO6cpe8PBeO64+HmM7nCypcn+ZQeQfjWNflWla+nmdyYnCt5bq4cxhfw6lxitAvYHNH1+xgq5Vzd/ElZkeuBCTkP0ql8ZkgMzC2FlYTbkOQreWuS4O+RHkuzsOsI0CHeohP7CY0uApuJabIvWn2RdVVgc/0ZaUV5eFVHNs6lksBqPNS4Pj2mzwhwOUbtjd+CHwCYkoFh/b9KtMHKxhQObrspJjZb684cUBPPbap6rlzQD8FAbHQoj/64WKIkaXWTQtKl1ZNi2XaBQYDwsLtBq52x+mM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(261102123227099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T0FtbHMzNXJKdy95VXhqWHFuTlJqOVN5YjNCOE01OENUd2Z6dEEyU2EwWnZz?=
 =?utf-8?B?MVNzQUE0UmZEOVBQUTc4M1NnR2VxNCsrM05Fbndob00xU2xRS2dzbmJ1aUM1?=
 =?utf-8?B?ZmtCM2puWXZoSXRWWnZLdS9PeG1lTUN0a2dHKzlKUnVtTUxCRXpXa3haWEJ2?=
 =?utf-8?B?SWZhOGVMOGNMakJaNmZKREdlQWR4aDJQaTA4QnpFdHpUZDB1VjFxRVhESmNQ?=
 =?utf-8?B?a1V1ZXdtOURGQlo4N2RoY0x4b2l3ME1WWVlGLy9PV0FwMVpZajYyQnpkRHZ2?=
 =?utf-8?B?ZkJFaXVCZHZaZFFiZ1NrTjFJKy9hbDNka210R1QwMjRFWFBSNXBFRWg1Rk5t?=
 =?utf-8?B?ZEJTNlYwS2tmVVMxRUpyVGpaNUJYMFlUcVAzY2l0bE5IOUNlRk93bmptTnJR?=
 =?utf-8?B?Z296TWlWRndFS1lvTDMzSVlHaVNtTXdBbk5Kak0zRHMvWk1tSy80eUVWSVRm?=
 =?utf-8?B?Mm5pTVZpeFpXK3FCbTIyOEsxa2JnTkgvd1diSDFIQkF1dTJ4UStCMFc2ZUVq?=
 =?utf-8?B?RndIY04xd3NEdC9KNlVjdVQyUUV0aldNTStXVlB5UmV3TGVjMGxlSmlJSE5y?=
 =?utf-8?B?QStCcVltditZcHNudTZmMGRKeTRSRC9zV3k4VHhvSHRRaS9vNU1uM3h6MWoz?=
 =?utf-8?B?OXoyR01GT2k3Y3RJbGRFeFROVllqdjB1bDJNYWNINE9KNXY4cVhFVWxnY1Rm?=
 =?utf-8?B?WWh3MjNZdkd2OE9CSis3UjRhU2haRHdwSXZ3L0J3YWxxN1RSbXFVK2dlU0RY?=
 =?utf-8?B?NTAyUGtwZ3hZUE52dlg3eWVUcnlwWEJYTlBzZlZIaXp2V1MwTllkRlhQK2Ny?=
 =?utf-8?B?amhLYklHb2licVZ3eHRiT1o4YlNhQi9NTVpmVEpjQ1I0TDNmZ2RqL2xWVXdm?=
 =?utf-8?B?SUJWcjByTEY2c1FjZDR4eW1oWFdqdXNEQ0tZZXBiN3VjSzN2S3RaZGlMMFll?=
 =?utf-8?B?VkFIaTltSDNLWDVsZTlxckt0blFNWEhVUTVUMkFxRGdwcHZUSkVqYWlmdkZs?=
 =?utf-8?B?Y3RaN2FZakRsakJxVXkyYnVoMzZHcjJuS1RySDc2d1NFRW1uTkE2b1E5b2w5?=
 =?utf-8?B?dmlDU2lEOXUxRkh6QkdXWEJLd0d4d1UwYmYzcGwxc2pFZklnZC9CaHN5RGlp?=
 =?utf-8?B?R3RsOTd2RmhNbkY1RGZjZitDaTVsM0dWZytKenhzdXBMUDRSU21TRlhyWmtW?=
 =?utf-8?B?emhwczdxeCs2L0cvSmlTdTM4ZDQzenZvRU5wZVpYVEowUnZsN0NwVUVWdS9s?=
 =?utf-8?B?bFpma1lxQWs5dnpkZWJlU2pqNzQvbDRCalpwMkl3TEdjVHZUTmVnWWNBSVBH?=
 =?utf-8?B?MVcrR2x3blMrOUlOV1lvRlZaR3RZK0xpV2h1bGlZWU9WcWpOSXFZSjZHYXpy?=
 =?utf-8?B?QzQxRVM1TDlmK05NV3BzOGk2Y05kdHErV2Eya3c2S3ZoSHlWNHc1T1E3bWpw?=
 =?utf-8?B?V3FqSld1MGxJY0NQaDhNRmo1YTR2RmVqMmxNTzdmVXNPK2NzQWVhR2RUNThJ?=
 =?utf-8?B?RU8rUWFVTDdmV3VFOVNva2xHSWI0TU5BbE5wUm96eHAvaXhFTXZXbWpHT2lO?=
 =?utf-8?B?bGVOUk0wR0Y2UlNzVkN1dDJEVFc2c3Q0RFFDcS9mSEhVOFhkdlkrWUJHV0FB?=
 =?utf-8?B?ZDhEK3prVXNjOXU5OXNRR1R0NWlQd1UraTBlNHJvZzIxS0xuNFRTd08xU3dy?=
 =?utf-8?B?N1Zud2JkM2pld1NzYjc1UnJEazNmQWl2aDN5R20rbndCSWdsekppWGM5MURK?=
 =?utf-8?B?dkt3Z21yNTFFV1FQMC9zR0FFSDVDTExjbDlRWlR4NVJpVlV1WTJwdUpUOXdu?=
 =?utf-8?B?Y2dEcXhZdnlnRlowM1g0QWI3b2hJanlkdldVdjdRMlFHcXJYN0g5QjVxb3Iz?=
 =?utf-8?B?U1Y4UzY0dVRIV0JKbVFrdFlwUDlVR2t1OFZlMkorMUtpcTFWbzZ0cC8wUDI2?=
 =?utf-8?B?MzJhdVRBZThYWGpLTERQemF6WTQ4a2RJdSt4QVF1bFdYNC9HQ3ZWSWt0VFFk?=
 =?utf-8?B?Tk9KUjJJVmxPaFVpb0RJcFQ0SG9TZ0JER2FuYkFxWG5KUVA5V2hQZlJuRXZ5?=
 =?utf-8?B?Y1J4bDI5cDJmQUk5TnFJRENaNzlEdEdHYmxUUUdFblcycTIxMmZyUXJVSGF2?=
 =?utf-8?B?Z083aHJ1bU1OZW5JZkxHT29UTTNPN1pRNzh3NXJQZTJIWlRtR1JiQ0ovL1Nr?=
 =?utf-8?B?a3pWS3IwT1JYUkNGVlMrOGxXVzI1VVRkZkRZSnZ2NEtMVER6ZTVkeWF1a3pr?=
 =?utf-8?B?TmttcWhydFpUd1lJc1UrUGtjT0hGdkt6Y1ZVcW1UMWYwUG4rQzY3TmNDbjhs?=
 =?utf-8?Q?coS5PF7SQSvtagzI9p?=
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 84cd4cec-5817-497d-e4f2-08df55d21a91
X-MS-Exchange-CrossTenant-AuthSource: VI1P195MB0623.EURP195.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:54:59.0118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TrOKaEwv4u/VS8EnvrG0CPmYQHAbqFJCCii0glfohyUH7OxsGnzX22JmvhAfnc35qhDL+Y5QTEpPOSQDduu+Kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP195MB2819

Am 03.12.26 um 17:12 schrieb Frank Li:
> On Thu, Dec 03, 2026 at 04:34:00PM +0100, Benjamin Hahn wrote:
>> Am 30.11.26 um 20:53 schrieb Frank Li:
>>> On Thu, Nov 26, 2026 at 03:33:12PM +0000, sashiko-bot@kernel.org wrote:
>>>> Thank you for your contribution! Sashiko AI review found 4 potential
>>>> issues to consider:
>>>> - [High] arm64: dts: freescale: missing OF graph ports on M.2 connectors
>>>>     disable radios
>>>> - [Medium] arm64: dts: imx95-phyflex-libra-rdk: descending
>>>>     cooling-levels breaks pwm-fan
>>>> - [Low] arm64: dts: freescale: custom aliases in
>>>>     imx95-phyflex-fpsc-g-som.dtsi
>>>> - [Low] arm64: dts: imx95-phyflex-libra-rdk: deprecated clock name and
>>>>     dummy regulator
>>>> --
>>>>
>>>> commit 344d2e7761b7f7fe50aadecc9f7055eddf8720b0
>>>> Author: Benjamin Hahn <B.Hahn@phytec.de>
>>>>
>>>> arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
>>>>
>>>> This commit adds devicetree support for the PHYTEC phyFLEX-i.MX 95 FPSC
>>>> Gamma SoM and the phyFLEX Libra RDK baseboard.
>>>>
>>>>> diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi
>>>>> new file mode 100644
>>>>> index 0000000000000..2611f6ee5a1b7
>>>>> --- /dev/null
>>>>> +++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi
>>>>> @@ -0,0 +1,746 @@
>>>> [ ... ]
>>>>> +	aliases {
>>>>> +		/* FPSC alias definitions */
>>>>> +		ethernet1 = &enetc_port1;
>>>>> +		ethernet2 = &enetc_port0;
>>>>> +		gpio0 = &gpio1;
>>>>> +		gpio1 = &gpio2;
>>>>> +		gpio2 = &gpio3;
>>>>> +		gpio3 = &gpio4;
>>>>> +		gpio4 = &gpio5;
>>>>> +		i2c1 = &lpi2c2;
>>>>> +		i2c2 = &lpi2c5;
>>>>> +		i2c3 = &lpi2c3;
>>>>> +		i2c4 = &lpi2c4;
>>>>> +		i2c5 = &lpi2c1;
>>>>> +		pcie1 = &pcie0;
>>>>> +		pcie2 = &pcie1;
>>>>> +		pwm1 = &tpm3;
>>>>> +		pwm2 = &tpm5;
>>>>> +		sai1 = &sai5;
>>>>> +		serial1 = &lpuart8;
>>>>> +		serial2 = &lpuart5;
>>>>> +		serial3 = &lpuart7;
>>>>> +		spi1 = &lpspi7;
>>>>> +		spi2 = &lpspi3;
>>>>> +		spi3 = &lpspi4;
>>>>> +		usb1 = &usb3;
>>>>> +	};
>>>> [Severity: Low]
>>>> Should custom non-standard aliases such as pcie1, pcie2, pwm1, pwm2,
>>>> sai1, and usb1 be dropped from /aliases?
>>>>
>>>> Devicetree sources only allow established subsystem-generic aliases, and
>>>> pcie1 = &pcie0 / pcie2 = &pcie1 also conflict with the 0-based
>>>> linux,pci-domain values (<0> and <1>) defined on pcie0 and pcie1 in
>>>> imx95.dtsi.
>>> Please remove all unproved aliase. Krzk is cleaning up these.
>> Will do.
>>>
>>>>> diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
>>>>> new file mode 100644
>>>>> index 0000000000000..0f44d7f99707d
>>>>> --- /dev/null
>>>>> +++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
>>>>> @@ -0,0 +1,576 @@
>>>> [ ... ]
>>>>> +	m2-key-m-connector {
>>>>> +		compatible = "pcie-m2-m-connector";
>>>>> +		clocks = <&rv3028>;
>>>>> +		i2c-parent = <&lpi2c5>;
>>>>> +		vpcie3v3-supply = <&reg_vdd_3v3>;
>>>>> +	};
>>>>> +
>>>>> +	m2-key-e-connector {
>>>>> +		compatible = "pcie-m2-e-connector";
>>>>> +		clocks = <&rv3028>;
>>>>> +		i2c-parent = <&lpi2c3>;
>>>>> +		sdio-reset-gpios = <&gpio_expander2 6 GPIO_ACTIVE_LOW>;
>>>>> +		sdio-wake-gpios = <&gpio_expander2 5 GPIO_ACTIVE_LOW>;
>>>>> +		uart-wake-gpios = <&gpio_expander1 13 GPIO_ACTIVE_LOW>;
>>>>> +		vpcie3v3-supply = <&reg_vdd_3v3>;
>>>>> +		w-disable1-gpios = <&gpio_expander1 9 GPIO_ACTIVE_LOW>;
>>>>> +		w-disable2-gpios = <&gpio_expander1 10 GPIO_ACTIVE_LOW>;
>>>>> +	};
>>>> [Severity: High]
>>>> Without OF graph ports linking m2-key-e-connector and m2-key-m-connector
>>>> to their host interfaces, does pwrseq_pcie_m2_probe() leave the M.2 Key-E
>>>> radios permanently disabled?
>>>>
>>>> When pwrseq_pcie_m2_probe() binds to m2-key-e-connector, it requests
>>>> w-disable1-gpios and w-disable2-gpios with GPIOD_OUT_HIGH, asserting both
>>>> active-low disable lines.  Because neither the connectors nor pcie0_port0
>>>> and pcie1_port0 define OF graph endpoints, slot_pwrctrl_probe() sees
>>>> of_graph_is_present() as false and pwrseq_pcie_m2_match() never matches a
>>>> consumer to deassert w-disable1-gpios or w-disable2-gpios.
>>>>
>>>> Connecting port@0 (PCIe) between the M.2 connectors and
>>>> pcie0_port0/pcie1_port0 in the base DTS does not claim lpuart8 as a
>>>> serdev (which only happens when port@3 is linked), while connecting
>>>> port@3 to lpuart8 in the Bluetooth overlay allows btnxpuart and the power
>>>> sequencer to deassert w-disable2-gpios when Bluetooth is enabled.
>>> Please check this one.
>> LPUART8 is also used for RS232/RS485 on  the Libra board and can be
>> switched with UART1_BT_RS_SEL. When the port is specified here, it will
>> not be exposed as /dev/ttyLP1, which will lead to RS232 and RS485 not
>> beeing usable anymore. That is why the ports are not specified.
>> And for pcie, the imx pcie driver seems to not support this properly. There are a lot of error messages appearing when adding the ports:
>>
>> imx6q-pcie 4c300000.pcie: failed to power on pwrctrl devices
>> platform 4c300000.pcie:pcie@0: deferred probe pending: pci-pwrctrl-slot: Failed to get the power sequencer
>>
>> It seems to me that I am not the only one with that problem, as in imx95-tqma9596la-mba95xxca.dts there is also no ports given.
>>
>>>>> +
>>>>> +	uart1_bt_rs_mux: mux-controller-uart1 {
>>>>> +		compatible = "gpio-mux";
>>>>> +		#mux-control-cells = <0>;
>>>>> +		mux-gpios = <&gpio_expander1 14 GPIO_ACTIVE_HIGH>;
>>>>> +		idle-state = <0>;
>>>>> +	};
>>>>> +
>>>>> +	osc_mclk: oscillator-mclk {
>>> clock-mclk
>>>
>>>>> +		compatible = "fixed-clock";
>>>>> +		#clock-cells = <0>;
>>>>> +		clock-frequency = <19200000>;
>>>>> +
>>>>> +		status = "disabled";
>>>>> +	};
>>>>> +
>>>>> +	osc_mclk_gated: oscillator-mclk-gated {
>>> clock-mclk-gated
>>>
>>>>> +		compatible = "gpio-gate-clock";
>>>>> +		#clock-cells = <0>;
>>>>> +		clocks = <&osc_mclk>;
>>>>> +		enable-gpios = <&gpio_expander1 8 GPIO_ACTIVE_HIGH>;
>>>>> +
>>>>> +		status = "disabled";
>>>>> +	};
>>>>> +
>>>>> +	fan: pwm-fan {
>>>>> +		compatible = "pwm-fan";
>>>>> +		interrupt-parent = <&gpio1>;
>>>>> +		interrupts = <4 IRQ_TYPE_EDGE_RISING>;
>>>>> +		#cooling-cells = <2>;
>>>>> +		/* startup 35%, duty cycle 30%-100%;
>>>>> +		 * polarity inversion does not appear to work
>>>>> +		 */
>>>>> +		cooling-levels = <255 166 96 0>;
>>>>> +		fan-supply = <&reg_vdd_5v0>;
>>>>> +		pwms = <&tpm5 3 86958 0>;
>>>>> +		pulses-per-revolution = <2>;
>>>>> +	};
>>>> [Severity: Medium]
>>>> Does configuring pwm-fan with descending cooling-levels = <255 166 96 0>
>>>> and a pull-down (0x51e) on IMX95_PAD_GPIO_IO26__TPM5_CH3 cause the fan to
>>>> run at 100% speed during system suspend and after shutdown?
>>>>
>>>> At cooling state 3 (level 0), set_pwm() calls pwm_fan_power_off(), which
>>>> disables the TPM5_CH3 output driver so the pad pull-down pulls the
>>>> inverted fan input low (full speed).  Because reg_vdd_5v0 is always on,
>>>> pwm_fan_suspend() and pwm_fan_cleanup() enter that same disabled PWM
>>>> state on suspend, shutdown, or unbind and spin the fan at 100% speed.
>>>>
>>>> In addition, pwm_fan_probe() starts at initial_pwm = 0 and skips enabling
>>>> the PWM and fan-supply, and pwm_fan_update_state() assumes cooling-levels
>>>> is in ascending order (`if (pwm < ctx->pwm_fan_cooling_levels[i + 1])
>>>> break;`), so writing to pwm1 or pwm1_enable corrupts ctx->pwm_fan_state
>>>> and causes pwm_fan_set_cur_state() to skip thermal state transitions.
>>>> Configuring IMX95_PAD_GPIO_IO26__TPM5_CH3 with a pull-up (0x31e),
>>>> PWM_POLARITY_INVERTED, and ascending cooling-levels with a non-zero
>>>> minimum (such as <1 89 159 255>, as on imx95-19x19-evk.dts) keeps the fan
>>>> off when disabled and preserves ascending state order.
>>> Please check this one also
>> The pwm-fan is tested and works as expected. The levels are inverted on
>> our hardware. 255 is fan off (if the hardware is cold enough). 0 is fan
>> on full speed.
> Looks like you miss PWM_POLARITY_INVERTED
>
> pwms = <&tpm5 3 86958 PWM_POLARITY_INVERTED>;

The polarity inversion itself does work, but it leads to the fan running 
at full speed when it should be off (pwm 0).
The problem is that pwm1_enable is set to 1 by default by the driver 
(drivers/hwmon/pwm-fan.c line 558). If I set pwm1_enable to 2 in the 
sysfs, it works properly, but it seems like this is not possible to set 
it to 2 by default (during compiletime).
So I would like to leave it inverted for now.

Benjamin

>
> Frank
>
>> Benjamin
>>
>>> Frank
>>>>> +
>>>>> +	reg_usb3_phy: regulator-usb-vbus {
>>>>> +		compatible = "regulator-fixed";
>>>>> +		regulator-min-microvolt = <5000000>;
>>>>> +		regulator-max-microvolt = <5000000>;
>>>>> +		regulator-name = "usb3-phy-dummy";
>>>>> +	};
>>>> [Severity: Low]
>>>> This isn't a runtime bug, but there are a few devicetree binding and
>>>> cleanup issues in this file:
>>>>
>>>> 1. reg_usb3_phy defines a dummy regulator ("usb3-phy-dummy") only to
>>>> populate vbus-supply on &usb3_phy; vbus-supply is optional in
>>>> fsl,imx8mq-usb-phy.yaml and VBUS is already supplied by reg_vdd_vbus on
>>>> the usb-c-connector node, so reg_usb3_phy and vbus-supply on &usb3_phy
>>>> can be dropped.
>>>>
>>>> 2. fixed-clock.yaml deprecates node names not matching
>>>> ^clock-([0-9]+|[a-z0-9-]+)$, so oscillator-mclk above should be named
>>>> clock-mclk.
>>>>
>>>> 3. &flexspi1 below repeats pinctrl-0 and pinctrl-names already defined in
>>>> imx95-phyflex-fpsc-g-som.dtsi, and the dt-bindings/mux/mux.h and
>>>> dt-bindings/pwm/pwm.h includes at the top of this file are unused
>>>> (unless PWM_POLARITY_INVERTED from pwm.h is used for the fan node).
>>>>
>>>> --
>>>> Sashiko AI review · https://sashiko.dev/#/patchset/20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de?part=2
