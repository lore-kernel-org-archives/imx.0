Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.83.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797010928;
	b=ujI7d61amGPmUY2xukhVFbkWRZiVWDff8hlm/vnzqdJcQ/9NzwuA9ndvRFZl8+lZ+y9M
	 LzBP/IiZYpoI9g8wrSXOWIgHpLnt9otw6lPlzIQHnOfRByMZjbOkodBsTfuk1OO1WbRgv
	 DR30Wp6dRUV9vlb5QqsPs+PLZAHu8Oid7YmZSCUeqSfkakdWoHMylcg2B7SMiJ1HfkXLR
	 cLZBvr25AHwaUXXR5or+j/cxirPHHpwkYgOvxtADvznr/KZ/m5/XatAjsQ3BcKygaFnkG
	 KYGrFpSzGNubtGp3E+DywlrwxfknAZxRLbU449rh6y7BGIa21zZtt5CJcvvXSnwGBAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010928;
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
	bh=fIHcdPaZoE4pFL2TzEf64j5SnO7lbb4pMGkmT477KtY=;
	b=psAzW7uHcuKDeft1YouPYwuLLx81eb9/MnDkTWsRvEVUSXGcr/g7szCs8UFhU7CwLnb2
	 E3FvIHwIPgJftFJ3LI25Ccjvr2bgZ4ZsVrcaKWofsG0Wchsq5sCp3PvQs9oMpv5iR6OX7
	 qSW/llImKfPCjNFi6T5+VkTWzXdi6KKTSt0uT/upI0iFmoqVpJYuBIutmmCG2IlwF0R+D
	 xfSdmZWjmCZgEsyPlMWTaiJ0fH8Js06zu/TuUY45y8ezxfVojAlUlPLMfXePVBdOGLs9k
	 OYHZxHb+/BSzl5/zA/STxOrXfhJzWx9BnlkeBiyQbhsJfcnfqoDha1TCMV8p2d/ucUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vJWfsBnQ;
	arc=fail smtp.remote-ip=52.101.83.54
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013054.outbound.protection.outlook.com [52.101.83.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8BA606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vJWfsBnQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCX1SiI82A7QD5lryU9Brp8o5AjAKU1tKJnKrtOWAPz9K+Ip16qSr8+Jmqfkwt9q0o295mOcKsGQx5b7C/dW5uSL6vLr6CO1QcwaS3NMFHq6gBn7eGxaU/PcNaKEbfBU4YsKO5Jsim/TdE5LPtEA58v8BJ3q2T0jTrnfdwnWYVE3Kmbtv2ZR5+gWNtKzWL0Hc+Rs6C5zoXF0p0+1QF+M5jCbM4k85/oAqjySr7NhsJR3dKx64aKtWxYxlyXQer0BDCcFkbCnE65C19weAOiRwUMD2zi8vyIAiDmHRIx6SlZfbvjxG4JZvEonygRwqIe+CmcBxI5gOuUA8c1vBEkxjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E2WEYM9KfVHMRjYliQVLW7BAI34P97y2PNdZaX6V//0=;
 b=Bu7JQJJrQ8C7F5hTqTU2o3DrXs/1j9pouvRWNsHBHcZzDyEoRQMqA4qvdsKzK+XfI1I8PJYv+DUQZe/n9HfAmBTw8uwvvPLTRARo48mJo+35+4tF8oe8XcteBQU1BrbClmIdahxm549ysPQ5wNERPSr85SzMfXKDlHPjz9Gde7H2uzeRku6rMB5XDm8vWJqLB+w9Rzh0k5V0zuXmdBUKJukjG5Bi1x8+VdrgPT142El0+IYOwhnITamK1HBac6op3cbvvZmcvNYNDuhqF0V5kerTzYqIEkCa3uQthg1gY/HXbTGmCB7bj0jttu5bsoQ+55ziCKlb1jCTPShBjDKG+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E2WEYM9KfVHMRjYliQVLW7BAI34P97y2PNdZaX6V//0=;
 b=vJWfsBnQWytifestmIJnvnMh9bcl59SuYXP+drqwrDu0LtNGRXAvBYURpkYxIVsaDEOif0QsBNA6L/Asw8pBjfrfmz1vWYF1zMSJoXH5GIYnLHv+WVQifXp6806+3dZzWNwQM0C0RGefQ47t0tmu8/Yxm+J7nXKYTMmoOHkDTXuideZ4KADWDxmiCzB+kWeIIgHBF6h3ILGDCM2N1hfnWocqd9+jUJoZ3k6ENa9hGtjBpK3uWGpxuM4Y9nWGVj16Bo7lhBkBEpbw8JbXufaybX3c4CtFm+IVV3hHy9wVKB5a2gFMBU1JFayNaDZYhiAy7eTJH+6KQFxUGHtqBQNodQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB7088.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:42:03 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:42:03 +0000
Date: Fri, 11 Dec 2026 11:41:56 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Radu Rendec <radu@rendec.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
Message-ID: <axw15OH1F69w2pRb@SMW015318>
References: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
 <axwLkS5ZadCC4ElF@SMW015318>
 <e5f8f1994ed233e7b9a8566f3032739dd74c0760.camel@rendec.net>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e5f8f1994ed233e7b9a8566f3032739dd74c0760.camel@rendec.net>
X-ClientProxiedBy: CPBP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB7088:EE_
X-MS-PublicTrafficType: Email
client-request-id: f34e4486-229c-42e8-a1cd-b3ce085a3e48
request-id: 4918dcba-8f3a-4925-7933-08df57ae113e
X-MS-Office365-Filtering-Correlation-Id: 4918dcba-8f3a-4925-7933-08df57ae113e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|19092799006|22082099003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261022075727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	dEBsr3Ix2oyHdOuz6oULTxW1NCQArwdAMn6hdMylEuuqOSOTDHbMTsoKEhTmF+x1NllTLTjiode2YFemZ/q670hmIbvmGsI822Fn+As1+OvbBRH+Q4LkSZPrAP3kKbgT801+6h7z/8nrsCV1FmOgRdc6TOc8pHT7zJRBHkf6BiTMzZeCswe/3wSFny2bvrxWnaDRPs0kH6ZyJ1WbsiakXgCYk8VHHuxw+/vGZZD2jqLTgci71uMdxOHKrtYWbam3GrqfeEAeARC4jgyT//MXhhc2KrrmlTigJaEzM6MROMq8D8vkwO1ijhI3ELscxB6pE8M+wFT1+ejdkIyCVAlbIR5fScz5Ib0AFv5Dp1EfT4yS9kJ+gk3z8CFaQrzecPQ10HlUCH46WoKvSXMMIkOrE3cS31EgvWDtENhr9ctWVFtb9ygrYd6gTJJgpjOZzeMMkSkF5CZeIGEOeza/J0LL+7xKBAeGu52ACOn+zazOBuDPJlu7FhYW9SkdMX+ZQOpZ9yfnzIzZXIGkbOatImi2MU8+TJKp1Ebu43fyFEZtbMVD9lCALsK9FYDF3vHk3+VsD70N7+EbT8/tebDa+R9bJZzp0OMulvbHwegiRZZKjrR3aGTTCWncml2ZHhfihC1t
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?3TxTF/EGt24kTjfusIXMxdCbrE+eMQaxu5ZfzHsKT5LDUK/JKOjJ4eJ39A?=
 =?iso-8859-1?Q?8rg28UK0AisX0w4aUXzlp7ZzGccjUYUtvY+21Agwd+CJHKLY9YlquJc7R0?=
 =?iso-8859-1?Q?rJkeTIxu/h15Tqqx7XvAqc9YDNJ1VyDgXP3AtQg0IyuHHZgks7BDnb6Pra?=
 =?iso-8859-1?Q?ZS9/zr4AvsAizgoqwR64Jf3A6YXQz71VFClnShz0ISYdmVqJNyD42GvuU0?=
 =?iso-8859-1?Q?13Va6hSbJwREPiEO9k9uDECVwi03mj+shabOuHv8eBDQy8mJioyAb4ZUP7?=
 =?iso-8859-1?Q?bFv7nxJUAdYvJJFr/Ovc9P3eCMyU2wmeLMsBeCmIjbMhotA0GJ+5gJbrdr?=
 =?iso-8859-1?Q?dAtCIzEl5n8dORhlZne7plsBrwkm9ljkxz+6EPJqeDrutB9WtDPjbnK/2i?=
 =?iso-8859-1?Q?eg+oDb7cwwQ7mLj4bRwdarb8qj1WqqXygXqCYhb61BFoHDdVZkEj420Bqm?=
 =?iso-8859-1?Q?ql5ITeMCjkOfQI3n+GjxnNryxMQPhi84mcQE8XjuTsdP3WI0Re7tVjnnRn?=
 =?iso-8859-1?Q?DTqDHVU4YJKhC7Ru4upmqRcccvk3L1rHiDExEbwnBKy1g/j2pWaG9DGFuj?=
 =?iso-8859-1?Q?JH6Ct85PlKf9EQ6+YIl1zD64SqMgXWwce7x8T4nsl4Uhf0JL+lszlyZu48?=
 =?iso-8859-1?Q?U1l3fJ1R/Jr+dfSR5yxh8wnUAHdqbzaNRyOJoUHYDmSg4iyUXrfLB77nQ/?=
 =?iso-8859-1?Q?yHwxDsF91jeJPnNeoxw8p63QaIyIdqDT5UOBpy7iOI0mdRuScLWZy8NSYG?=
 =?iso-8859-1?Q?LPTaQcpaRrMa7r54tOItklyfAypZzNoXx/RAI/pLyQxrwuKz8nHiZTGNX4?=
 =?iso-8859-1?Q?d8KFLwUw6MPfbo3QV8P+uHeRgp6IqUeFLahckyP4j51NfjSg8xhSXRKh7l?=
 =?iso-8859-1?Q?Xi2ZJp6vjorOCK1PZOdo6sXwshssM9nLE9+K1Hugab6QImQeNTxgfmzjHw?=
 =?iso-8859-1?Q?nv34zWy14SbK2LTnEr6Vos1YhP4NCrDyN4fkWNJZ679cyVH8ylscHBrQ82?=
 =?iso-8859-1?Q?ZALkuBq45DrRrTyHVkQu5YgClM55r7ltFRLWATnfANckf45x3HWzowqqFN?=
 =?iso-8859-1?Q?qNdC3Rc0bVEV+mEwZDv5c8SPRl13UTpiDDkTrSgPskTu3HQBkH15gzDUKI?=
 =?iso-8859-1?Q?Sb+EKVHh2WbFD0M6hbF2Hg90C5tusNerqzI4YDnGL63KKAsPIC/zIsRgF2?=
 =?iso-8859-1?Q?WNE021S9DJvS4iyA27iqgws9LKRT/O/6GuTup/GSrr8q76LNznNbdsgGp0?=
 =?iso-8859-1?Q?8bub2okNuJAcBgPKCKTJYrgR+9YCAgaN3SG3S11haf0yJOBUw7QaNC8+62?=
 =?iso-8859-1?Q?r/NDOp56icRxKdzvPowy5UXg8N0i/BhRFOogZtqswYCKcGAUCQRb90HdpX?=
 =?iso-8859-1?Q?RIiqajl9dUWne1kmOuG0Co9CNEDmS6wMB8x+KivUjN+uJz8M2B5trJ3Xkr?=
 =?iso-8859-1?Q?iSo4LEyXCiqB0H2vxEpx2EhxDSoK9/wUm8qPNw9By/Au4wYw500lZEr+i7?=
 =?iso-8859-1?Q?OlTMGkk+xSWbY25EPv8HfpZEsX9TNSlSEp7sVE0z7sKHez7+V+ak4hZ5vZ?=
 =?iso-8859-1?Q?2JNZpyq+hlCRnXrPbSJOp3ot0WPTfYUzeOH1U270ZO+EmniKrn4SCd1Kzx?=
 =?iso-8859-1?Q?HXlhuu9gpgYbVChVerU+fcw3jIzs+NjeWoWsZvxXQtYmeb3G1D6N7EgdIX?=
 =?iso-8859-1?Q?xoR5W7QRNu/H8BKkCYNLtn6tIs8wwl5K9NPRhAYhEMvWaBtFNXWiu/sfL4?=
 =?iso-8859-1?Q?ieWPdknNg7Ynq4JSVxolA9eOHdLGOYUp9EE7YSRfucROTaZicAjOwbowqn?=
 =?iso-8859-1?Q?qrtnKJRgPDAzKGqsgdKd/eiOJgNHPzoFhAHWYJYrVtPylYSylU5I?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4918dcba-8f3a-4925-7933-08df57ae113e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:42:03.7409
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jLiDUUXffhVZkQjhK6BiZrVvovfj8jkNqWmRS3V5ToGhCVCnXbXyNJTJDF1wL6/gQ3ssfxBY8dVenjH7RM+CC7pX9za4gQEUNfA7w1bAF0rOqwulCBq/rYVO2pcfvWI5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7088

On Fri, Dec 11, 2026 at 11:06:17AM -0500, Radu Rendec wrote:
> On Fri, 2026-12-11 at 08:41 -0600, Frank Li wrote:
> > On Fri, Dec 11, 2026 at 08:08:11AM -0500, Radu Rendec wrote:
> > > Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
> > > property") added a root port node, including the "reset-gpios" node,
> > > which is now present in both the pcie0 node and its nested root port
> > > node.
> > >
> > > With more recent changes to the GPIO core, the pcie0 initialization
> > > fails. Because the same GPIO pin is referenced by two different nodes,
> > > the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
> > > which fails with -517. The error is propagated through the return path
> > > of the whole initialization stack, making the pcie0 initialization fail
> > > too. For the record, this is the (failing) call stack:
> > >   gpiod_find_and_request
> > >   devm_fwnode_gpiod_get_index
> > >   devm_fwnode_gpiod_get
> > >   pci_host_common_parse_perst
> > >   pci_host_common_parse_port
> > >   pci_host_common_parse_ports
> > >   imx_pcie_host_init
> > >   dw_pcie_host_init
> > >   imx_pcie_probe
> > >
> > > Remove the legacy "reset-gpios" node immediately under the pcie0 node.
> > > This breaks compatibility with older kernels.
> >
> > I think we have to go through this way.
>
> Thanks, Frank! Sashiko's reply [1] suggests that if the GPIO proxy
> driver (controlled by CONFIG_GPIO_SHARED_PROXY) is available at the
> time when the PCIe controller probing occurs, the device tree as it is
> today (with the duplicated pin reference) should work.

Yes, we already use it for some phy's reset pin


>
> I don't know anything about how GPIO proxy is supposed to work, and I
> haven't had a chance to look at the code yet (will do tonight and
> follow up here). But if that's true, making the GPIO proxy driver a
> prerequisite for this board on newer kernels may be less horrible than
> breaking backwards compatibility.
>
> By the way, can someone please educate me as to why Sashiko replies
> only to a subset of the email addresses in the original message?

It's depend on a yaml file at sashakio, difference subsystem have
difference reply policy. Some subsystem maintainer only reply to author
and maintainers.

Frank

>
> Thanks again,
> Radu
>
> [1] https://lore.kernel.org/all/sashiko-outbox-263497@kernel.org/
>
> > Frank
> >
> > >
> > > Signed-off-by: Radu Rendec <radu@rendec.net>
> > > ---
> > > I'm sending this as a RFC because I'm not convinced it's the right way
> > > to fix the issue. Clearly the "reset-gpio" was kept in its original
> > > place to preserve compatibility with older kernels, which is now broken
> > > by the fix. But I don't have a better idea.
> > >
> > > One thing that comes to mind is that perhaps the GPIO core should not
> > > set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes where
> > > one is a descendant of the other. But that sounds more like a hack and
> > > it can easily create confusion and/or problems when that scenario is
> > > intentional and the GPIO pin really is used by both nodes.
> > > ---
> > >  arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
> > >  1 file changed, 2 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b4989e4985e187d7a2406f5fa 100644
> > > --- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > +++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > @@ -819,8 +819,6 @@ &pcie_phy {
> > >  &pcie0 {
> > >  	pinctrl-names = "default";
> > >  	pinctrl-0 = <&pinctrl_pcie0>;
> > > -	/* This property is deprecated, use reset-gpios from the Root Port node. */
> > > -	reset-gpio = <&gpio2 7 GPIO_ACTIVE_LOW>;
> > >  	/* This property is deprecated, use power supply from the Root Port node. */
> > >  	vpcie-supply = <&reg_pcie0>;
> > >  	vpcie3v3aux-supply = <&reg_pcie0>;
> > >
> > > ---
> > > base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
> > > change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
> > >
> > > Best regards,
> > > --
> > > Radu Rendec <radu@rendec.net>
> > >
> > >
