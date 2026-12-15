Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337806;
	b=cUNAiI9qIb2S4wz1AOKxjdAwh1d2ai3AwCO56aImu3z1CEa0I4PagJWcTIidlMgLKtvr
	 XToJwhnPL/eYzB+ITwhxah4l2oEMI5+TsGu9769yXCVDuLfDhfpNJGrhCqu970N5k8syi
	 m1MwuKR5qXYWDM6jBmEt0+tK4W++hfTmkhjaXHJ/+SIqR8JTwQLDLpsKrUJ7CMTdH795O
	 dTX0I15CHkxKOqIjBI6CvNmTZgsi/Drh6Wgqf66v3g8CJx9KxhFT9u2Y+mgL5lOR3RFJR
	 1R4HUvDHBbGk/N8fAM8fprplvJwFz0Vh2gOnUGlxSAnL03/cK5V7vswn/0j5CdPUhGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337806;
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
	bh=N1AOpjMsI3E85m0v5UAl1Ir1IuGTsFk3/inOOj9aGY8=;
	b=PCJsS19G+vphgk0R+IQEl11g+Ki6PBfqf9s5dH4gWdcCh8B+birl7mJyurzXbUNybr26
	 twROF14lpeKo0WJJdvzsUo+gSC15diteaVhe1HMIbQxzE+jD75MOENsJH7wJKqlDiYecn
	 RFvLtc3+ona5n6ll7mYMwJjVHbYuXSDW2UFP96yjBecEFvitwOVSHxxJlhoirQEfb/Yn8
	 KHR6cGf8aIBRTlXyYOHggXJZV7AS2K7wfV/SBUKjcL/AoKBgRxYyLuWEFJizePYw6DhaN
	 20MW99Yz22X86yQLm38eAZY83DWYN3ujn9EfqXg2zBg1gV1xHqy8+rtfZ/uST4HJQhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qnYon+RC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.66
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013066.outbound.protection.outlook.com [52.101.72.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D6B606A322
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 12:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qnYon+RC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UN/Te25NJpf4kT1ZVLQeNBB4VTx4oB9U41E911Jl6oS+Gm4nZeVLRR2ffptYRNggXfNwNHCSzc3X2I2tmlDwPe9igi5vbkc2uA9QV2iZq9Ijgmt+t2MIZ1Ul4qZaCFvnKjwge/irzH0QDKXcIb4MbliT/D7PQL0pQS8QkiAHRXRtMYc9oweizQK6qB8h8vUID0L6G2uyNLV6o+XzxqBk1ZwAK86wMnHKsL+1K4XxZ4GNAOBiMhRTPWTM0E5R9u3OCKDk4ym7Yt57ulC0QAB6gQYc2uEIUql73+4B43S6FXeiQb4QLlsfTWD3zRExt5XwAsIxNTz0lNuDHJh4CbYkxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N1AOpjMsI3E85m0v5UAl1Ir1IuGTsFk3/inOOj9aGY8=;
 b=BqcJjsKnKlEv40zpj7xF2s3AKlebcqjF9I9CfthZWI08yeH5om+kVcxHJJ2scPivPtU4Ns2mkaR4KdnDXPA6UxsI7BLrXtTpj9jBK2StQGkC3BbcSlK3mNGlXMDGWr02RHJ2YARCiSKS059zMswSsFLcbVzSNe8LTyN9ZBLP/Ahd4TmqJfx4oOk1yl8ssx8XmXtozxq1UQ/pXRWqpZ4fUDHC4+NmhU0nVbKnt7QvwhwHaO43qDqs5B/pFtecWAQoxtviL71in+ImLSLGbVIa20elVAglDZSnwNST7xOlmZbKfmKxi0y62gbl0TTCAFW6UwGMHw3Ckl0kb3h/yOvETQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N1AOpjMsI3E85m0v5UAl1Ir1IuGTsFk3/inOOj9aGY8=;
 b=qnYon+RC2j+i3Q58ahUgHWL7+HgZTsFGvzfoeaS0s2JGLhjEUxvOFP6mXjfHwRWEYwKhR7YFFCszba3q/wXldEtSDMxIDF4lJYL8FoQYhkGwiDMneawsoKlQetwE4I+l3aZRFj7ARbsYE54LNm6KN9zzrcg+7/0JwS7itk+mqs94nXp5OEDw5UAuLzh651Ht14jcfQy16IZ5c5qJ4eBlP+yDTaGLheXO7ffAZSyd+/hADFVMmiMOedPf0Qy3GK/6ep3fQtdfQlOsNolPqxKuERSQyyXzB24XdrUqeEFBC71AKncQDu+a9yOYQXg0f27T/SKCniNA5nuvENp8mCHZCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by DU4PR04MB11364.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:29:57 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:29:57 +0000
Message-ID: <27523583-df52-49ed-ae9e-f5a359e9c407@oss.nxp.com>
Date: Tue, 15 Dec 2026 14:33:42 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: imx93: extend NPU SRAM to 384 KiB
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, "Jiwei . Fu" <jiwei.fu@nxp.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, LnxRevLi@nxp.com,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261214135337.2117379-1-stefan.ghetu@nxp.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261214135337.2117379-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0387.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::12) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|DU4PR04MB11364:EE_
X-MS-PublicTrafficType: Email
client-request-id: 715722ba-adc0-4779-9cb1-e2dfe5defeec
request-id: 3c8f0c6f-c390-4a17-67b7-08df5aa7210e
X-MS-Office365-Filtering-Correlation-Id: 3c8f0c6f-c390-4a17-67b7-08df5aa7210e
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|376014|366016|7416014|1800799024|56012099006|11063799006|6133799003|22082099003|18002099003|261022075727099003|261022105027099003|261026140227099003|261021135927099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JUZD+tnuL24JT7MMxJgkA1BYMfMPdt3I+tXqIoBhP5hvVv68uSHCu6rBIcXV/Rf/LFZ+EuZERqBJgqTRL2jo5Ee4vkSgmiVLv2fEX9GbNVAjEVCRkZ83XkGvyy/mpz7cdWOZPUWWQ+FEHZw/a2i2u71zCho/6II0iz/la4U+5OkQp+Fw35oUmypTd72g2+xsmnm/pHiZvKPwnXZL1ymqzUgjDAeD3glS82EL3zRGUD57acni6Jvel4cLIkdlQeuljp764kTXHcjv2PkSL5DEaO9TObGjPPj1omvv9UsPBTTzEoLKGEOYkkgVAvsS4wMhnu9IJFY3EIcVXrUDex81RmYKCO2pf3pCkeH3K+80WKTvTUZSQFCxEYYdIZ7oBv3XhyiV+pgYXh1cmT+5XjNVgPPn5wfa7w8GPytNbhBJ/QoND2FySNciPHF4cqFRcrAMwMxNseL11AmLL5Y1gJn7hYY9a6Xg6T5POqT76BVbtLuy39xrjYPiUVnEBk4iYZWVqmmlUcZ4fxvDrka2Tebu4NExPtdGYaZRi+cSUlI+CBuqi7cpBkkHid7cJ8jVw+7mxe4uG8vgx3u85XUDk5hzKkFWfg8ndQ/0CDkcePrXbkgLB8gt7gmVgEXZuvFsDR7MqsUFkIl4YGcPLI6zHAeLzLYCCno4KJGWprAivVB8UfY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(376014)(366016)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021135927099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y3RzenRjbWZLTEZhN0FMamp2SThUeFNkTy9ob0pGMSs5dElOaEo1WW9MOEN1?=
 =?utf-8?B?aUg2WFdFcTJ2RkEzTGo0VHliUDM1cnAxNDNMK1JsK2swdUlWOU5NOGVHd0ph?=
 =?utf-8?B?cStBZFVxOG5KeFRoa3Z3WkZpdnRxUGdXQ1U0QnB1T2pMZFhoYk5oR3pJc2Q2?=
 =?utf-8?B?U0t5V3h0Vjd4enI3MzMzTFU2R3dZTER6TlpuZktRd2NzWHJmbUcwTTB0WFVi?=
 =?utf-8?B?Q2hYeWhST2dXQzFTQzNlc3RBSmpzcStza3V6b2hiaDEzR1FaeU1qWmtGYm5M?=
 =?utf-8?B?eVpRVHgyTjFUNEFpTmVES1I2U3dZS2lWMWd2RDRHb042TWNhM2xEM2RHSE1J?=
 =?utf-8?B?RHVhcWRlNTg5WVA1SzhKNUVHR3RUeHFJK1FwVjV1N1Uva01jbEZnWGYrQVBn?=
 =?utf-8?B?cjV4VEJxcDFmdjJJMVVUUGs5Nlkyd1UxenQwYkZId253SHRiYVRGMVMxMWMv?=
 =?utf-8?B?OCtWaGRrbTE1WXA3c2E4aSs1ajN3anNnTm5JbGhIL1dXdk10V3FqV29sZm9M?=
 =?utf-8?B?NElidjhwV1oyK3NmNFYzVEdnSjJ4ZE5DU0t2R1FuMkFKOEZsR3BvQ1RaMHJv?=
 =?utf-8?B?M2p3aWlnaU1Oek9rWHRicHJDaWdrZXNoTGVQd0hVRHNNd1p2L3FQZVErUUZC?=
 =?utf-8?B?NURWOWhiSEI3QU1QdnhkcjN5eEZmMmNyT25uYk9mUEU1RHRHREl5OEM1aGpK?=
 =?utf-8?B?OWpXMjVqOURXRnFJMTJGYUhqbXQwMXR5Z0N3NnBsdGJETWZqK2MvejdFbkdO?=
 =?utf-8?B?ekRWM2dPaXZpVUdCYXVzN2Y2UkdZK0dUWjlzQUg0UjFlV282dlpCTVYwMXlR?=
 =?utf-8?B?a1h4L3MrUnJlQTBjTnpDVkdCcXlpVHQrR0hOYWlaV05ybnVXbmp4MUsvc3VJ?=
 =?utf-8?B?eE9WUFVITGMrdjZnLzMvN0tqd0l4NVptWHN5QmNvd2tFWm1aRERNZ2lNek5J?=
 =?utf-8?B?S0xiemNWdVhxd1hIazlxb3ZwcUJWTGFvZ2xhcEs3aUpPYXV2S0NHOEpzYXgv?=
 =?utf-8?B?bENNd3dkZW1oajhEUFBTdEt1bmJ0Z29RT1kwM001bzNQNXBUNFpXMGk1QlR1?=
 =?utf-8?B?VXlyazZhbERXcExMNHBaZkI1N3BuM3ZhZ2ZPaGJkaW9pK0c3R2dSV1BFRWQw?=
 =?utf-8?B?N2sxT29jb2F2VVJNMTJEMXBkeGQ4UjVaSG5FTVZhR01RaTJIbHA3UG81OXpN?=
 =?utf-8?B?Y29DS0MySlpCYUVCcUcrWEw2TEZDZWd5NE9IMk16OGI4Q2p3d2hMNkRWdkRk?=
 =?utf-8?B?UTgzdVNZeUt2UFRMTTA5WmFxWUNoUDlBUEQrc24wNExhQm1BdXRDNDl1WkZP?=
 =?utf-8?B?VWY2enllT0ViRmIvTXNQUVVuNEN2QTZKSVN2QjJCcDJIQXNYSzE2STNFUHYz?=
 =?utf-8?B?czNrajlKdEhoWDdJblJaWm9DU3dlMjhYdVAxa2NyM0E0ZENmSHE0VEl1YmNZ?=
 =?utf-8?B?ejYzMlBYdGdZRDd2aUlIc0NGMHRGS0YrdlUyUzllVTRxNWEyYmRYRDBTTEJj?=
 =?utf-8?B?WXVFSVJUcGptRTA3a2E0SkxIMGpTL2I5R20vR3QwZ1c1YnJFa2N1d1NrMmhz?=
 =?utf-8?B?UlFkalNVLzhXUGhnMmZHOE1zaW1yU0dzRkZJYmF0TUpYTkJEQzMremdUdFV4?=
 =?utf-8?B?akxxelUyeklKa1piZXB2YXpycEk3dkZiNDl2T2VWWWU0dmp6aFBrV0ZoazZx?=
 =?utf-8?B?d0RMYmViUzdTVERLb2xGZ0pzRXVaQ0JJOXlGR1FWREFGRXFpUEw2TnY5UmJ0?=
 =?utf-8?B?RjVWeURHNERxY3RJbkVFb0U0c3BYa0dZNXZaN21tTGs3OHlnQVo1bU9XOHEz?=
 =?utf-8?B?eXNyVzd6UktVc0lsbVVGVzMva1NGemtndWt5WG9BK04zeVlTQlZKc3FXcDFK?=
 =?utf-8?B?UUN6UzBrV1RBYnhwK1hNOVJrbmxES0ZvNm5jai96VVllMlFIRkpaVDM0bkQw?=
 =?utf-8?B?dFV5RllQL3JlaGtDK0tZQ3lXNFA0cDlaMzhaUFhvZmdLNGQ5N3ByZnkrZkN4?=
 =?utf-8?B?MDFGTlp3Z01ueXphbU5nK3Z4dFgza08rcnBpRzk1NDRuQ0p6b2VxcDZ5SFlE?=
 =?utf-8?B?NXlBTlZsZno5Mi82K1ZUdk1xcHUyTEkvQzIzMjVqQi9zcU9jWEI3QUpRRG9y?=
 =?utf-8?B?bTFKc1cvMDBnY3BheEMydGJYcUJabUJ1KzlzMzRUVVV1L3ErUVJITGVCbjVx?=
 =?utf-8?B?UDNtVS9IQSsvUHY1UU14aVJKN3c3NEJxa09RSWJrT2U2akpLWDV4VldlSDkv?=
 =?utf-8?B?RnhaY2ptWDIzVzdhYnJIejVkWEhzNFhETDd3U0NkdWpBTG5McGl3eHh3eVh2?=
 =?utf-8?B?SnpWVnFJUElnN21qeWdteElnMlkvS2NpaG1tWFFUbVF6eEJ6UGlGdz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c8f0c6f-c390-4a17-67b7-08df5aa7210e
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:29:57.3035
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o82Y1rXtNt67uFQ6IvS2fvwLf1SxcoAcU+6f4EAYXXRac3p6O66yBzv1Z80MA70j+j3rGGlhhd5qZkyVVcQZ4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11364

On 12/14/26 15:53, Stefan Ghetu wrote:
> From: "Jiwei.Fu" <jiwei.fu@nxp.com>
> 
> The i.MX93 has 640 KiB of OCRAM at 0x20480000. The sram node used by
> the Ethos-U65 NPU only describes the first 96 KiB, which is the boot ROM
> reserved area shown in the reference manual. The ROM data there can be
> reused once boot has completed.
> 
> TF-A places BL31 at 0x204e0000 and its TRDC configuration grants the
> non-secure world access to the first 24 OCRAM blocks of 16 KiB, i.e.
> 0x20480000 - 0x204dffff. That is 384 KiB that Linux can use without
> overlapping the secure firmware.
> 
> Extend the sram node to 0x60000 so the NPU can use the whole region.
> 
> Signed-off-by: Jiwei.Fu <jiwei.fu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>



I had the same question as Sashiko in our internal review:

> [Severity: Low]
> Could older or alternate deployed i.MX93 TF-A / TRDC firmware
> configurations restrict non-secure CPU access to any part of
> 0x20498000 - 0x204dffff?

> This rests on an external firmware detail that cannot be confirmed from
> the kernel source, and commit d213404642af ("arm64: dts: freescale:
> imx93: Add Ethos-U65 NPU and SRAM nodes") previously stated that 96 KiB
> was all that was available to the non-secure world.

> If TRDC restricts any block in 0x20498000 - 0x204dffff, sram_probe()
> maps the full 384 KiB with devm_ioremap_resource_wc() and ethosu_reset()
> unconditionally zeroes it with memset_io() on runtime-PM resume, which
> will trigger a bus fault or SError panic.


confirmed with Jiwei that the NPU driver can access all 384 KB of SRAM, 
and it significantly improves performance compared with the 96 KB configuration.


Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>


