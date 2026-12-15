Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347136;
	b=oFkEyeRFZhL+H/0Ha31v1klAeEJS8wvwjdCOZzaQ/zhj7gYyfQPhXJ3KCCDcZGdkhog/
	 zaxVxJZ7njldCO+WIvBevHgZ6C4Zbi4hZVLDHHKoImHYbqcETgElWcnuNr9NF2RWpRNtL
	 1k0/SYESKnjDhdubSdhN/0jA/VDr1g80Moxp4cSdPXrgdnbSoM5Tkhw7ZD1iudsIITD4B
	 ReQsaWVbxhVkjl5rqt2ZwlGqsAeruZ3rYcJ/ji4IudjO9WaviFzEAfwgpi/KzcHN1hdjP
	 pElcY/3b4voAloKWrmrJ4N8+g5VLoq4BLi8UjZZTVb0/l/FehU14VwRwUytb1vHivUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347136;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oGmptyc86sVDah322VyAwNrOZyf3TSJz+DY5t/J0lAY=;
	b=5HNaQhAw72RPrOr9DZtjJfnqf2imWFhRRjDYDjAg32WPwmS44ruzau4PLdnmxjN/P4oz
	 5fNuLG6kqyJ53UlMXex8EGSm12y+1KyzAB+5gRm0tdEhs7oI05CCaei7TRgnLWB2R9SXl
	 /GtwsUxOnXzFJaTw2n+VZotX3hlSVEu+wNjrb6BLnvepFc8URY/fcSrAqte0HMakVjPSr
	 CgPJsq8kr6dMeqtQkLM2mldHYpszjpRKaT7dhNEPW+S3eNeLk2+ZRL6pIGhPtfeKu3KMO
	 JJ0iDzVC2y1+D/UfQuL2XNqagR4bGAVBZ1bSfi1iyEjQkcHSqRGI+K7oqwOm2C76jZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qIMuHeXH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.32
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010032.outbound.protection.outlook.com [52.101.69.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557B0606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 15:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qIMuHeXH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TgUsRzhva6iWs4RPHehiC8ToWNWIOM29rwRp4DNi246DmACLS2ofNJYM20CGIcEg65c+x8mlCUFYK9zI/QBJfv1uZWhoVIikWkduTL0OdLzk195nszmkAT9eFdL5Fs5qfWTI82rEyLfh1DDBSzJPnGJcUuwnvYWiELYKc3pVKBXvph18oV3/W2+Cl8jyQpWlCifd3Lhm9fjfhZ304qHmX4QfW5K0VR+ocHRkDWeAc+5c07g7Z1GJa4q6JoZys6NINRC2m9ZL6uGHktpjGvwkdNSoqS7Gswd2jaCjUbRihn47EcRtEIpTOgk1of3M7sd3EWOR0TO7GdLw6AlRcd70Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oGmptyc86sVDah322VyAwNrOZyf3TSJz+DY5t/J0lAY=;
 b=bYDmuoIat4o7H+EE7dO8tx0BNybwC9uWMQquLh5B4iTdnjTwnbI/2yCUxz37yvR7nX8S/Qcvnjtrfa5QucJtenNesWZBIjBvCC6pWVrYRUCrbeIY1+O1vfTii9/PWFrcJf7d6YZleDJULhWq2BgKQJFUUJznxwzf/82HhVyo4wpBzKc7HeAS9ta4TRt3a6kpio+pIVxTuBDRM9zPLKMk6ixndTuAIowJnTdJJBkVhU6EgsMkmodoixdBQekx2kcCkJ2ggaxp0u6oOVIREmEY+Xibjq40kbxH2PhfANJch5LMf6rVlWVuv0CU9ulwEARTmVROpm1sqeBZjs/qagROLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oGmptyc86sVDah322VyAwNrOZyf3TSJz+DY5t/J0lAY=;
 b=qIMuHeXHEzbfhx40dOOEs3si2Z9gP7Et7EIA5WW0RtwLAjWUysCeSCeXhazF3jGwrDPeh/O2rdMdHFRB0Xd9d0rseDu8JZGR1X3nhbkphH16jDLyc45TeypksoBhX9LvDSx5NHiNFoS0k0SqMe0o9PkA6njLTmMt0W2mrPo6cuBQLj7vOwbwvzDI8ilzjD1T2zTd864sZujmTfw2+GDaUeq7pIablKhR2fsOZeUetpkQXemn8rmx4+n8Vj7jH7EIyAHTuyInwjPV7qAgKcWjoF9eIb6V+j7M5N4WLGOjxwcW7kr4ecbZJah9wPL2OUv0jzhAxSXfawe/325SVx2FLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8647.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:05:29 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:05:29 +0000
Date: Tue, 15 Dec 2026 09:05:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	linux-usb@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	jun.li@nxp.com
Subject: Re: [PATCH v2 2/2] usb: dwc3: imx8mp: set needs_full_reinit as true
Message-ID: <ayFXMmo7IB9R97iw@SMW015318>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
 <20261215111009.3748103-3-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215111009.3748103-3-xu.yang_2@oss.nxp.com>
X-ClientProxiedBy: CPCP307CA0001.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::11)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8647:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5d7e26b8-3231-4e51-8547-6439a10b7853
request-id: e40745e9-1628-420e-b374-08df5abcdb6d
X-MS-Office365-Filtering-Correlation-Id: e40745e9-1628-420e-b374-08df5abcdb6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|18002099003|22082099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	s/kng6ulKzS3m4V0LvUNQOxE//gf0Vp+79WYJZYAaLSVFMt4E3+CrMOA1J3zQNcPfGByCwFzx9nh4XwJGcbV+86+7sF5+ypkFuZTg8z5cPSN0PlqfqKehb8sHIJNf5Fi4ZvlZuf6P80a57pNvtMRQNX69zp3mJIFonAeqWYHE68nTyIlpoftzrkk/ba76JBqC3yJuUL/1XN/VKmcOnIss3ja0usFC4riKRF08k59PBAPibp8rsOQ32Nfk8gRE/JMNacm2kUYtO8NWE9/V/QuO3vurlICZl6uJtNP1gj4zCUm9DT4noeskaLLArsYMxWCAn3Ea/BiBFmqE1LcWrKTxqzy0T9PhZGhsR19wNo0TWBAUkuNVheqJRQ81iH8h/aa8tU0eC3dUMkRR6J+pHZJgbZ3iLhgjsGM/RXdWKIu4XRsQ+REoZ/VqUgBueAYKuKVzXepaPVJQeeIng2Z3mTCR+/whAUhqgiHCn8SFPSe32FcUJWqsalUwW+aKfbc6E7Io5PRpkCLS5X9/ATgh5wCV68x1wrxTISkwX+3JWZweV2BmEm5hkf+ReYeMgporqW9+eCXSLADqfoohnLREqr+uUdHci19Tget5XNAwU0A4Jtw82yPGm9EH5GDyVzIbAvnekLcSrizuko9sNFl9hYDSJidb38oDvSDHZ9sCJvOIHQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NyGNpR9DrBBNIEjyjQH1S845cjlmmtU69XJ3yCFlUrvLSCVL6Y+VLFg5SosG?=
 =?us-ascii?Q?RLM7xm+g3uQXZBOCryNzjEblO/HdQckKJTGmxUHM1KzqE0BxwV8D1BGG+djP?=
 =?us-ascii?Q?oV4nSW4DsqWkaFwNmDLwfY7rAgTb5Xhnr5a9C29xbtEYMEAy+gh0XA0tPz9I?=
 =?us-ascii?Q?7VA7EajwAJ+xfDbfydpuqyp6iCGi7SOerwDDpw5l2orzr/Crp32OZPqrFg5R?=
 =?us-ascii?Q?HKuuSk/CIOjnwWT9CvFkUWSnS0JeZ22sdSKeWnKQZ8Hs4U0NgvPdXHYb/Ubm?=
 =?us-ascii?Q?SWmytSDg0F7ntJtbhv6K6a7UJMft7t7yfSh26q3sKrg/UuyOWZg0gohqbsJ8?=
 =?us-ascii?Q?f/axhxXFePffm3b6bpiXOcqW4Zno7UqATzRy3yafSi53gwKYTgrL+Vf+AEv+?=
 =?us-ascii?Q?2DMu7aCUNoJy0xHtHL8NX0r4DJgMTcRJxFxqvKQYTdj3e8SnTA1tar7zY+n8?=
 =?us-ascii?Q?BckIfM2yHCZ7uxOFo+/G34YWa7jF4fhIdnMY2Bl1N/ASVOBUmWOaKLl0xcNh?=
 =?us-ascii?Q?k84t6Q9iMtovumpIAKniln4vXW0cHRHSNgcvZF4eMF05E+MfnagJY/WDv7QS?=
 =?us-ascii?Q?Ezj8BtXx7nUao+7gqSoH8vdKhXUkzZ4jO2szgfqAmwJnfPYpxC4dXw0Yw8hN?=
 =?us-ascii?Q?PSjpYhWGQqAJV72ShUeUM803QUNRE2UVWD4ob+2XeXoMkHCXh71ZSOgDzuc8?=
 =?us-ascii?Q?YaGLLSEzKfxkIsRR69zEE5mJAyP1NXCve3r7OgPkFseEkEBWgvGwCfbOuTHW?=
 =?us-ascii?Q?Kv2x0njsWBO5ZTEeG2aoT4cqvEKm27QLikLeH6wr+DQs4kSP8VSO+oJ8KvNv?=
 =?us-ascii?Q?waTrvEPAcjQZ7usWyNuPw0/YEcA6aU66HZ8BrjCQWZfjEmss229Hxvny6kq5?=
 =?us-ascii?Q?425ScPhsajt2UjIjESLnmNdfRWL17sVWx203/JlfTmojdwFyacLw5jUH6jto?=
 =?us-ascii?Q?hrXJJ6h+IaeUVQ+u2RW3LoGZysEggOJ9rg/nK/3nwl4SciFIXymgPOTVmQNB?=
 =?us-ascii?Q?i3OfzKXhKomtO7aQ7ipfJ56BUU0TOp4bUiiONOLCnZQoaJ98xh8p3i4QCFCX?=
 =?us-ascii?Q?ZBMt62THx1q2U/xvb9//W26esU/kVGDzJEAZogSI1rT0xXdUrRCw4IqZGziN?=
 =?us-ascii?Q?wR05+gWWLYTFDQWZDg1pB1Wjk7bzymdRTLHByCVI6UnO0MTHs6HlojQn8XYL?=
 =?us-ascii?Q?lpeCMumyhbSXOEaDRMQKJH87jJD4O6IVpwZweX5+VjeiRU5+KLrpY9y1bHh/?=
 =?us-ascii?Q?C6nQMJxq9h7CZk1LUAIBPIfC7prq2W8tJvBKAXzKShBU6qZUurRUjfKgpprn?=
 =?us-ascii?Q?9UJVx1IRaM55PkR2L7wmtIHxGb5t5n1DiYPl8wSRoxNET3rvncGit73Ivab1?=
 =?us-ascii?Q?DPqqFD+PGdpfduOyLLXH5PNSjz+y5mCoyogjttdA2dLjp7Qc28tjUGp8mN04?=
 =?us-ascii?Q?4Ea5pWXg87LcHzgtLegHecQgf6VBIE5h1vI9Tp+Ehfer/mhooNqWWkzxGc1g?=
 =?us-ascii?Q?gjvmxqroL8FHjXcQvjJjiUDaJfXYmrbZphtn5Qsuv7glgEdrjjhQ7TsP8kOc?=
 =?us-ascii?Q?3Q49pqQH6ZwmRi/rQj6Y4PDio7BGzba7Pi3SbrdSbuXQ7TE5kwRTr+m+rCU6?=
 =?us-ascii?Q?JSSttwZ9VR+c9AcnNrBlDcslB8tWI0Vbj0DRMavJyRBUctOaI/88cBqy/Jmt?=
 =?us-ascii?Q?eQKPkwKJ5d1toa7WvrbSnaw955J4MX/tAVCb3N2McjIb2LkDoQ9WeMVdU/in?=
 =?us-ascii?Q?mn88FCQqKEwmamfaRFKiIubtlvrTK8kSx/dBdpHmEP91fg4BuFvt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e40745e9-1628-420e-b374-08df5abcdb6d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:05:29.3914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q/2b6al1AydvDXNCTdmCes5PILnN1Nh6VqVk5abAbyvJRfBUaEDnrcb64/lRFRU8nB6oxlL3MihKXm9umFJe7KjqEuG0QgUcl6qIK8W1wXlQBWUYgU7re5uj1qr792ob
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8647

On Tue, Dec 15, 2026 at 07:10:09PM +0800, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
>
> On i.MX8MP Soc, the USB3 Controller power will not be maintained in system
> suspened state. Setting dwc3->needs_full_reinit as true to indicate the
> controller should be re-initialized after system PM operations.
>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
>  - rebase to latest usb-testing branch
> ---
>  drivers/usb/dwc3/dwc3-imx8mp.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/usb/dwc3/dwc3-imx8mp.c b/drivers/usb/dwc3/dwc3-imx8mp.c
> index ad1d6442bbf9..2eb919935759 100644
> --- a/drivers/usb/dwc3/dwc3-imx8mp.c
> +++ b/drivers/usb/dwc3/dwc3-imx8mp.c
> @@ -267,6 +267,7 @@ static int dwc3_imx8mp_probe(struct platform_device *pdev)
>  	}
>
>  	dwc3->glue_ops = &dwc3_imx_glue_ops;
> +	dwc3->needs_full_reinit = true;
>
>  	if (dwc3->dr_mode == USB_DR_MODE_HOST)
>  		pm_runtime_dont_use_autosuspend(dwc3->dev);
> --
> 2.34.1
>
>
