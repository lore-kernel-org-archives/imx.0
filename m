Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796007778;
	b=eFasfSkvK+Bs9LjXLbnmQx4Q9KWLNIG8vBSqBNZ+6kdLX+g9wmU/7Xt7KzJJfMIbFDBG
	 AROFy0uKG8L7PvgnVzYWf3r69/RDgfRx0dQew8hI1dzc3Ngckn5PSPzOdsObJtmuuUZuv
	 1O5a7hMffX+cAY4uRgfNeQDYOautWXeV4qVI6FfHurk84v8dfNPMprEObaIgy/mQdCPmj
	 3NEuDMe+fVvx4Ch0GlQHSQNev8rN+FK52KHusJayVK5QIb2REcIQaqKjFcC6ANPWbz4ZY
	 U6bAkZPTmLItWX1NdmGdCShf9sD1j8bq9fRXdi74xq5xXzAoyYls4mGt2mT/0mQFNRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=k+A4xUUbg3seSqweVnIywZtp47APMptVpp+ei/iQ7Rs=;
	b=l0jqi3Gg/tnmLfP+42YDLNfOlTSvE33cFo1S325sayRjay6O/+NpyAP+p5mVSMCiuUkc
	 qsyizsBn35sQZJUXupcdObTTGPwfBjNQflk1Cs7owvxZm22BlKPutyqY/cQW/e/IZeK7N
	 BOKkzkvnOcxjUYsYEygBT4U3XwCAS0a3Xg60j4THCaZJtobPrncAFVlzsaMHnY6jkOyWO
	 TEVzj2hobxPPmMdK/f1CEhhARVkI6MvS0/Jdr6cw17UKnxp0z/YEpUmktXvzFRY6W4K5g
	 HIw1C05aqsqOFFwlU9WfV0kfzk+shLr56iBl7/XdxWpU+9gniOoqJkmOiFRu9IQaoew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QbrCUYjR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012012.outbound.protection.outlook.com [52.101.66.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0444F606A31D
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 03:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0444F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QbrCUYjR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bJT7KJ5xAwIPL+692A4VV2om6SmcHakRr5DxvSUpqrt2RoJtqL9PZ3RC+iG+NkxGPexodZbHcvgcOOBDwHaWSYJ8Zc7dyvIUVwddWhBhkX1XXmk+P9yKOT82vTrKvQs5+GAVHaLJhD1Eo1MHvll7jixNGRQ0fW0Y4H9hfnKf/4qkxrY7BSgh+04QqtESO+3rfxiIEI8Mz2vLpfwfEZifZIznlRa4BsFC1euDI+W+uUYeoWa6mAhrYlPq7ZciwnBTInhoAsxnQegH0dZfG6dCZGw9vxDR9MVoPpZyMLHh/aZ0OaRy8KeSr9Z2h679n/A9jEx8yQdoCbu+3tT/lhuogw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k+A4xUUbg3seSqweVnIywZtp47APMptVpp+ei/iQ7Rs=;
 b=te91CjvfLH/6qrNg0NrhuJHr/iL+CFYrF18ANiJ6GJooYA/ojGqcyaFBNDtLcovRvLPMxQ2l3VxsSvvqJPspPF7fAYVSvjz11PNchOiZOml7Yod3UIDZ1WMw2205JIpyfM5pvYm8E5H4VN8okbWZ6uZGfzvimzApS2O1QwPxcxAM8suBk+GYBC15aLfhSo2/YDDiWtYwYCO09xKap+w0i0LWCnFa1ml773UMcRZZi0GPKZ/zMxTRXgP4J3GXXTC+gr6Xki42Zt3EugaodJAeovKmq1lMfmGfWgxEMPeFIG8hRpXVPa13hyzfai48TS1NqBqcuC/Tx1YN8V2XtbSZVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k+A4xUUbg3seSqweVnIywZtp47APMptVpp+ei/iQ7Rs=;
 b=QbrCUYjRr7FQOfmsf8bK02vTNPnM/cHktww8Y9yNztalqa+M+X02BDjx1gDIzwF0sy0PsssEVJjqTaJSI/IgonawaCG4BL2xgyrs0Qt9b0Tf49QbVKyCHINlEX0WCiScwAK/Lp5yQ+pwflNoGsFWLy36odQ+kxQ7j7T6rPJ7YAjowO7KSZbclHwaj8LvKXr64lkNRoo/FlD+06jQxvoGbzIbIEx4KZxs3wA/sLaxhhwD7VQGPjNtr+ibdaXsdrwACoNJ15xqQwT8+UJGwwvo6oKYNpaDBCzkzdgEZQ6u46xhGkUD9qWA9Jn2G6uA1Gk52Ek8dkqyGHhMqA8EB6UpgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MRWPR04MB12117.eurprd04.prod.outlook.com (2603:10a6:501:97::14)
 by AM8PR04MB8034.eurprd04.prod.outlook.com (2603:10a6:20b:249::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:02:53 +0000
Received: from MRWPR04MB12117.eurprd04.prod.outlook.com
 ([fe80::9a10:5b39:708:7f43]) by MRWPR04MB12117.eurprd04.prod.outlook.com
 ([fe80::9a10:5b39:708:7f43%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:02:47 +0000
Message-ID: <b407654c-5fd9-4fa0-b6a6-2151646e2335@oss.nxp.com>
Date: Mon, 30 Nov 2026 11:02:21 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: dts: imx93-11x11-frdm: fix ethernet PHY reset
 GPIOs
To: Daniel Baluta <daniel.baluta@nxp.com>, Frank.Li@nxp.com
Cc: conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
 francesco@valla.it, f.pflug@pengutronix.de, devicetree@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 Steven Yang <steven.yang@nxp.com>
References: <20261127111508.2091413-1-daniel.baluta@nxp.com>
Content-Language: en-US
From: Joseph Guo <qijian.guo@oss.nxp.com>
In-Reply-To: <20261127111508.2091413-1-daniel.baluta@nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR01CA0052.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::11) To MRWPR04MB12117.eurprd04.prod.outlook.com
 (2603:10a6:501:97::14)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MRWPR04MB12117:EE_|AM8PR04MB8034:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f57c46d-86aa-4569-de07-08df4e8e6989
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	5l+LggSA7YOKq8UUI5c65NeYSZYKgeGW+5pDafDOQirO+WJD1UrwSZyZyZqJRRova3yrnXz8UE9WlEYGbReksptL5qoVXd1xyoE1hnsWlo5JVh/z3gmgIPiaB5hMfw2WOHlqSWk/bnKxWyqpthdbkSGH9X2WPfw3v/lycc61uLHFxENPtsPXA+d7Ff/zJMIDK+s1S4c5WK5wioxbMUH3QERKy/gozP+77BQHZF9TGg4xwbeOl6VYLqvLWE1sL8ch+d14MGQCYkemJdweONexr0y/Y9VUPV7zbVNiT+2P6UQstaOwsRr5WmiIlupioUOpN4XoiSe+U0RugOS7dEfcpbaOWWp0JV0BkZdIjGRgC0TgiNVug0K/w1jmhJI2MncXqftP7l7Yfo98KIJ4PCVSaeW0BGzjFYKfS6DHH7KV6652sxv3zhs1KwTqb0noWpzvPkVL7yEaaTi1Nnq8/9WbdiwFbPdDVbhQvKqk9fqIvVFMAxrkNPPen3D0zhcktQ4ah1fOrz8RK0zKgzoSh8jzO8//RX7WoDlFYxDJIQM/ItbN0gglpckbo88Wvsi1fqd5E++sbTTFxc5hErff5joJJc3A6F1VkQIfUl6OwmLq+6VkJnxUXG9lKDHhKfEDy5H3
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12117.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QmoxTTJ4QzB3RHhTSFQ4UjAwYVZQcndyYXAveUFET29yQ0RNdmJHL0dpQ2tY?=
 =?utf-8?B?THBSeW9NZk82S0h3YkcyWDhrVjZpRTRIRml5eDZWMWVqMy8xZHNSZkdKQzQy?=
 =?utf-8?B?eXRvL2ZKR3hGUmhVajcwYTlkaktmZS9EbG11YjJQWFRqNXdLaDIxQmthK0VG?=
 =?utf-8?B?eXhKMmt5MHdQNFdCSTFMaWR6UU5CUFJlaHZQWE1xRzBURm5yRzc0OTU2K1Za?=
 =?utf-8?B?S2gvcUxNTENramxUNmFBZGVoaGIvQWh1NWIyUmVJYmNpb2hrbHBFcHU5WVZy?=
 =?utf-8?B?ZXNzY2NYd2laRDFPZ0VXZVBQZEREK3IzbWhqd2h2TjZJblNVSEJVRG1CNHhO?=
 =?utf-8?B?RXZneXg2SEQ0ZHBDUTdnU0J6Unh3K3JDWG1GYXlKRkNWb1NTN1ZjRzFsNmFp?=
 =?utf-8?B?bnEzdFZtYUlRK3pkMzFYZldzVGQ1MjFYTWNmblVhanBaUlRNOHlCVjUvNCtJ?=
 =?utf-8?B?QWxkbThQVVh5dTRkSkxsU2tMVUZqYnB1L0YvRVFyYU9zbExLSUI5LzdhZlVI?=
 =?utf-8?B?TEQzNEsya2JHdHFUcEh3bVR5V2RCalFnbUUvK0tNMldBMkFUT2NrdW9BSlF6?=
 =?utf-8?B?aVVKT1d4Mk5oeFFLa1puVzJIdURuL0t1TXV0TXFqWitUVlA5b0dDQ3NtazQ2?=
 =?utf-8?B?bUR1alBJN2dmekFoN3k3MlpDTHdwY09XanQvdmU5SVFENUtVZVZHR0YrV0g1?=
 =?utf-8?B?TnQyM3pjN2o4R1ZnNnV1ZFhaSmNUazZNMkFLeFpaRUdJc1ZPSXlJTTVvUFJk?=
 =?utf-8?B?c2cvZUkrajh0b0Q3cTNOMDhmNzhPblljbDBpcjZZcC9TMW5nYzhhY3BqUXZm?=
 =?utf-8?B?SmNFWG5OaU1COVBZa29uYjNiK1dabjJMOGpYZEZ4STZETE1VWGVGRUVBa2py?=
 =?utf-8?B?T0tnZTZuVUpCSVZRR1JGbmhnQ000YTN0RlhRRlRBMnVTZWtKMW1QODhHOVNK?=
 =?utf-8?B?WDkzMnJKK1hGVFFpNkl4SmdjYUhpa25lSTlRMG9JSlJQdGVLU2c4Q0hiTFFO?=
 =?utf-8?B?SnVJdmszUXRabTlVOS9IQ055R0FFRWJBbU5JeUppK2gvV2k5dW81MjhTVXRo?=
 =?utf-8?B?U1RCT2l0MmVUUlBKMGNwcG1VN3oxMGdZS0VsWkVJdE80OXZzM05mUWJ1WXI3?=
 =?utf-8?B?R3YvMzU0cmhnSEJlVXJGUDNzM3p0aEtDR0JzSXNtL1lYMmZJNHdINDQ3Yk51?=
 =?utf-8?B?MytsQ2NDejdXQnN2QTNqai9URjdJc3JudWM3a0FOQmdYdGtjWU1ib2kzNWJ4?=
 =?utf-8?B?RHlxckNnamlVVGNUSFBXa2dvOWlzOFZ1STlvL25RVGRzVlN4NDgwRjRDMVow?=
 =?utf-8?B?MWdCTml4TkZXY1FnT3JqWWlIK3BJTkdVKytkTFU4cVJwL0U3NlJ0b2hrRjlG?=
 =?utf-8?B?aWVDMk95eHUySTZ6ZTY5akpMdEI5UWNGYms5NndLS1luNEcvTzF0NHBjNWM1?=
 =?utf-8?B?ZU1KY3ljQjJ1Nlhsb3JiMXhPaS82Kzl1NzhiUVZXUVBtKzBFMFIwaFhoMzdD?=
 =?utf-8?B?ejV4bGRUY1NMclcxdW5Jd2pmNUZPa2xJK09mYVhhbE9LUTVzZFI3ZWIya0tN?=
 =?utf-8?B?U0laeGdraytMVU0vYml6ZlN1OVBjVXRldUMvaGRPang5UGVsMDM0MytJa2V5?=
 =?utf-8?B?LzFhaUhpTVg5WXpjUmZUWm0raEEwM3VRT2toSEY0QU5EY2NjMDJ0c3d4UWFH?=
 =?utf-8?B?cGlLeENtN20zNGlrd3Vya3p1dzRPb3NNcXVXMk9jUjI4VzN1eDNYazN5K2Vz?=
 =?utf-8?B?REZJTFZIazI5YzlLK0x2dElVTFVwTnB1NTN5OWVJbDQ0bGdsbkVldHlra256?=
 =?utf-8?B?dVFXTFVrU3NXNmZKUUdCWS8xUk1yejZ3MWRTV05NcTlFTkJZWS8rT0J1QVdn?=
 =?utf-8?B?aE1OOUJqMldISkgwbENuTmFqZXBhVUN4QnF3OEJ0cnk2SUh6L3B1RzQvODhU?=
 =?utf-8?B?YnZETjFIZ3ZjVVo1Q1Y4NFBWVldWeUdJbk5oMHZUYXRuMDMxQm9LYlVLemp1?=
 =?utf-8?B?UTlxWnN2T2pSWGErM2tuZS8ra3VhZkt1clZVRFRUVzQzZ04xT2U5RXAvYjBq?=
 =?utf-8?B?d0w0bTBmQUV4VjVhVXRPcmtVd1cwN00rVzBVVC9SanFIRVFVcWFoNTNLUXhX?=
 =?utf-8?B?eVdTUU5yL2w1V0hyaWN1ZlZXNjZSV1FCQ0l3M2ZnM055b3F5WXA0ZXN3V2tj?=
 =?utf-8?B?L2tyMnk4elZSQUhOcnNTQXVHU0pFKzZrdlI4R3U5TlpqbnYrOHZoUUdETCt2?=
 =?utf-8?B?MjJObm1WdWZTYzBIQ3doT1hid0RCdzllYy9iVHM1c1crVkhRVmhVWUFvYXRC?=
 =?utf-8?B?UkJJQWZJeVpDeHRkMlUzMW9kN2ZITEt4MWE0eWpzM2E2TmVFbUkyQT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f57c46d-86aa-4569-de07-08df4e8e6989
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12117.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:02:47.7331
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hzqbJi+Z5o18eYvH4F8bivYK6jjKlUj1EM6WkY8natl5ISTn9wwMYxnWrjd9ULN4F4KS3xe1qbg4Jp/CG7bW2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB8034



On 11/27/2026 7:15 PM, Daniel Baluta wrote:
> From: Steven Yang <steven.yang@nxp.com>
> 
> The reset-gpios of both ethernet PHYs point to the PHY interrupt lines
> instead of the PHY reset lines.
> 
> On the FRDM-IMX93 board, the PCAL6524 GPIO expander lines are connected
> to the PHYs as follows:
> 
>    Expander       Net name (rev B2)  Net name (rev B3)  PHY pin
>    P0_4 (line 4)  ENET1_nINT         ENET1_nRST         ENET1 RESET_N
>    P1_1 (line 9)  ENET2_nINT         ENET2_nRST         ENET2 RESET_N
>    P1_7 (line 15) ENET1_nRST         ENET1_nINT         ENET1 INT_N
>    P2_0 (line 16) ENET2_nRST         ENET2_nINT         ENET2 INT_N
> 
> In rev B2 of the schematic (SPF-94611), the net names on the expander
> side do not match the PHY pins they are connected to, because the
> board is assembled with the nRST and nINT nets crossed on the PHY side.
> Rev B3 corrects the net names; the wiring is unchanged.
> 
> The device tree followed the rev B2 net names and uses lines 15 and 16
> as reset-gpios. As a result, the PHY reset sequence toggles the INT_N
> pins, while the real RESET_N pins stay deasserted by their pull-ups and
> the PHYs are never reset by software.
> 
> Use lines 4 and 9, which are connected to the PHY RESET_N pins.
> 
> Fixes: eb2f28413e23 ("arm64: dts: freescale: add support for NXP i.MX93 FRDM")
> Signed-off-by: Steven Yang <steven.yang@nxp.com>
> Signed-off-by: Daniel Baluta <daniel.baluta@nxp.com>
> ---
> Changes since v1:
>   - updated commit message with info about rev B3 as discussed in v1
>     thread https://lore.kernel.org/imx/7652e6ad-a34c-453b-a461-6105d9c86813@oss.nxp.com/T/#m9665c439ccd322469ac0e1e61ad53ebfee230aef
> 

Reviewed-by: Joseph Guo <qijian.guo@nxp.com>
>   arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
> index 33ed26aafde88..8c7b08894bc0d 100644
> --- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
> @@ -145,7 +145,7 @@ ethphy1: ethernet-phy@1 {
>   			reg = <1>;
>   			reset-assert-us = <10000>;
>   			reset-deassert-us = <80000>;
> -			reset-gpios = <&pcal6524 15 GPIO_ACTIVE_LOW>;
> +			reset-gpios = <&pcal6524 4 GPIO_ACTIVE_LOW>;
>   			realtek,clkout-disable;
>   		};
>   	};
> @@ -169,7 +169,7 @@ ethphy2: ethernet-phy@2 {
>   			reg = <2>;
>   			reset-assert-us = <10000>;
>   			reset-deassert-us = <80000>;
> -			reset-gpios = <&pcal6524 16 GPIO_ACTIVE_LOW>;
> +			reset-gpios = <&pcal6524 9 GPIO_ACTIVE_LOW>;
>   			realtek,clkout-disable;
>   		};
>   	};

