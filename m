Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798681108;
	b=p7PM3mQ+GXXBgyALA79l4dJMQ9cm1yNqhS2RvxgiRmD2QBCWOs2qGOt3e/DTFPVdjR2+
	 O+s9CApATIcPmD9oQ2b9XEd6Of1Iprt5+gxPu1Svvd1aPCn0424ieoGYV5C93WdKLCNtf
	 1fppi7U6ayqN6KZASbtTZqOKfyxUfkYZJLJdiYZYSh2/c879KSebNTOQn9hFEs9SfwxuG
	 Xt3eNSP/Osjl16+k0kQKQyQZLFucRJbQMIZh0o8g0fE6WqDlWGj1148stEcc1Ux8hHsEe
	 K2Zl5w4FAUvGIQ9BEcLx/bIUKvQS8GgWAmLC5oA0eTgOz4iWoqypZ2AuNpAvm13jSqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681108;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0Jr+HI7RRZUfHQFf/OM7aEarjgXUEa8ntL9ZrzPPpM0=;
	b=egA8jmMWoEiH2QBCtPayMGibq7CzzU6AwcLadg3aFkcH5bRRnIB1nXL11GkWn1xUSRbS
	 DyVx2Hq0gkROp2xoPI0u/z5zv/0DCkB4NYOkJbIfGi1WFYWkZ4PceDhWSCOtu5k4NSGmI
	 ZnVP+JBnzhK0Rbhc49KP7fW4g8FixWUzxvAImzyQBMobE5lFZ0x0jmwaaW9k8g29rDsfn
	 VerpnbzFQeopw88xSnzotHocUdboUq6CTAXn0Fp8SzxcriGIiLFUcfrKFmSZGTNDgxRq5
	 AXIXzFEyADzQFEfY6gDgXC4T9VuxFHnMn359aKq3D1Hkr0UIYy4FrIeEVpjS3/3UFCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HWlGkvRO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010017.outbound.protection.outlook.com [52.101.69.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F896606A68A
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 01:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F896606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HWlGkvRO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j/KGz1cBYNF5RV15v7PyJAgZ8AOqP9Sbj5k3yo3JzvP+GqBmNTn3Pwk1jszKBdwTcCb5sjc7SRzN26ozFalr+nCoi4q4IN21I4v2FGYM4Ammc877Xf6dIbiwn29dKeVPcX8Fqp0CL2z4yYmEkoirFTEJa5g6fPGfeNnIKVGQqDSUE+OSxWn4LKLgEN/dD7L+ODDxTiJVw87yhBh5rFqTSRtaF1zMpyLf2frhBzhnt3WLIut4yJaugRrJ6zoGddqCE+xIlSHUk7tIkZjRjJQcT/Ib+RJGGxMF3s0BXueBX5Y2f3aVBwA3nCWbE0RIYfp3ueelldtGkgijSCxeqtZDeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Jr+HI7RRZUfHQFf/OM7aEarjgXUEa8ntL9ZrzPPpM0=;
 b=ppPwN61lOojbuiUIoQ0g9Bshtef6YXIdgX9ZQwVWTpsaGdJRSnnANRGDtCMhhMJJUFO0cNLkDMBZcqdJgkFiM9TxHBxinIOwKzL5am+WikIapThV3XQZHINlJsUYvIefgzp/bONFXmG4uMyQmleoSp2Oar/GqZuihjXjQJdQu/J+gCWq+PDhw1mPQ5ohKkXtHENnp+2j+0NImb7sukDQAPtjJ2VNRoOyeIfM7rxPl/N8N2W+KQ+Hc2APX9gWvlNaoNMHFuEsyaFKU+0pIikvcSMasiJlvcEbDYOSn8wOipvcGxTciwtJKBQuy5Tn0AfoH0clP/QsuGAvroLKYtRJyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0Jr+HI7RRZUfHQFf/OM7aEarjgXUEa8ntL9ZrzPPpM0=;
 b=HWlGkvROIaKtaL0MQ579xOSAKMRjX+QMX+mzzEHvEPVraSPaiWsQPqzW9B3KiqEB88CfZYyAY1oAG2YiI09eTfpH0oh0sDM9gxEdKfa2BXbrh3ExzZGJtI1w+5Va57nQzsHLRvyu0tVwF89Rs2zfcAfhjPB6Q5X509Hejl2IxbzXY+4aKaRhcg9e9qkHemsR27oaAJ6hGNZCCuGMT4KLuUwUQXPoN8Svm96NLI6Q5OIL2DGpz3aA7LX0dUu2v7jhTKMNxJOkG8nB6vayAgQtuijNarax6vn6vwx9YY4rM7Gh+NSW99aziGArqoa8yPOLc2CVvI5ENxPsJKDMWQ/uXw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AMBPR04MB673199.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 01:38:25 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 01:38:25 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Jakub Kicinski <kuba@kernel.org>, "Wei Fang (OSS)" <wei.fang@oss.nxp.com>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping failure
Thread-Topic: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping failure
Thread-Index: AQHdkeJfVOGCmVOIMUOCR05BK4ZymLdooWSAgA0srwCAAJ0VkA==
Date: Thu, 31 Dec 2026 01:38:24 +0000
Message-ID:
 <AS4PR04MB9338FC172F85943B2C036C37882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
	<179792302353.3287.10537512240330137459@kernel.org>
 <20261230081502.69523584@kernel.org>
In-Reply-To: <20261230081502.69523584@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AMBPR04MB673199:EE_
x-ms-publictraffictype: Email
client-request-id: 82f941c2-ff20-4844-a070-9bd2deccecaa
request-id: 6db56a45-0617-4f53-58ab-08df66dec2f9
x-ms-office365-filtering-correlation-id: 6db56a45-0617-4f53-58ab-08df66dec2f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|366016|376014|261223233116899003|1800799024|23010399003|11063799006|4143699003|56012099006|6133799003|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info:
 0pPvJCUXvE5CDI6aEVCf41BwajD+KVYrYD60IR7ItyrSX4CznOENJjusNVxGtFXU7d1/3N+9YFIKzLo3uUbLe4Fa+2Vuh/k7zNmS6nXkoaj7MI8ph5Mgh/cMf5ggBDR6TN+jM0lfk4MiKkUKJySlVNRvUNPhtSwu6yb8voiZDWB51MO9yLaElZjgsALnB2G0+ExUbitP8etoR+WgFVWHc1YFZw01u93k4B+2ZY7v+470cwzGpndS0iNubDtQV9BmScrBR1tdSnvOcbFY7ZGSEJc4V1Mio318KBIHNrw5z7J06uxWoeIXjvbrpf4CMXDWK9cp66t7qyzvM63N/od/Khd64bMmJGJI+w8SnS+e/YnxcsHx/o609TBvcsq19gHvo0OCGEsYRiwW8Ui5QqidVP0/ySMxWDwT1rhV4T6y/vI7DZac0fcXzhh9aTMNtLfE3ddLlDWFpRqE0IoqXflsBvPigaW3MhKB3GZdmwI6hrWDzjjqYHpTFXEDss34Ho7Y5IiATuZkPJAztlDilDs7sXuyrnm/e7xACH5XX2wwlV/dnXHCPIH2Oh99r4+Cd/Vqay1HA9QkBjJ/mqX/glPVGVEOya+Ag95TvcS6+3zaX4ciP9l0g20Ix+J7PHI4YL94Y7gBbpC9xxXyprWEkSyMXBQaXDA9tB/sSRZxOtQU2qnQ+Ychjq4Uqn3oyZV4nT/RUjdD5jDVhe49HfllTw4tKE/wlTMYNriNnFhIOSvYH8I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(261223233116899003)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(6133799003)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?7gMoLMZm+kDVtoGeQVUtJkenSX1+udhq22KsDVbAMDHox0q4eP4q9wxhaPdl?=
 =?us-ascii?Q?M1A18C+QDTw5JaUvM3lEzHFASj6rAHROPrmDg8fceu/w3dUiefq5qiOSogeq?=
 =?us-ascii?Q?bSVD4k36GK8dNRVv98+8MAUftwiEWJJ8+C7hI2H/N6WQp5/ScHu9DN07c54f?=
 =?us-ascii?Q?BrDmv0POuM8nFF/wtCxQ1mKFs7mBNiM4OAoMt3GXHrBrc5SpRJUcWqlhcGeI?=
 =?us-ascii?Q?ETwnhRvuSvc2Zp7pMZ/U6b8fEc5vBqrvqGycfQNATZ6sc7AGFJWqbvkMg+tl?=
 =?us-ascii?Q?P8x4j1cKm4YA6CQrRt8ulv4V9Ei4SqPfpBKTNRyrgWTEDac62SBOJ52SCMPW?=
 =?us-ascii?Q?dxSh5L9xtQ3dfj9anp1MW0VnbUwpFaO76eRAicnJxJyYVE3ThrGeyItienT6?=
 =?us-ascii?Q?fmep6grxZyy+U+l5GCxIi88oYbjvGnjJt/q2mfrzYMpBxvNkrt2oAhOUyooT?=
 =?us-ascii?Q?bblr3aWWyc0xcRlkPANBWHQKuadD3NSka+6tlAVlnxhn9dc8nGIdvUVWnDSK?=
 =?us-ascii?Q?gZw85l9S/PvOslsC7hKuX2GMOpzNwPs96PdxSwV81qX5I9nSXh0f7HePi9/+?=
 =?us-ascii?Q?uQjbmfziwX5Bs1aoX9d6FFOfOM/5YY7AhbnVax0KQcRcaEFiB6wHyB2foi57?=
 =?us-ascii?Q?iFO9j1OkMxFcBSAfIkGmxjtV7ZlalS5WLTqWoUkfTjwUdKbMDs3TC/x6Q+yJ?=
 =?us-ascii?Q?5no8p3alOKn6tIz+fzXa8Fs15E9LznjN74k472RCElj1Wp0hSM6fox3lq1Lm?=
 =?us-ascii?Q?s0jKWwuvm+8swK4ZMBAB5Nb+5wk8MUwWBMaSalgCVMkHsZPgIqu9SIscZlGJ?=
 =?us-ascii?Q?vqJCs/3FNeW6YrBWHk7cA/uD7pOAOXab7VvXOGX9DKXECQ3cpf+0dD3b4Tyu?=
 =?us-ascii?Q?YSzz1EOGhuzOjRjAWH6AMQfthaAi5F3G1Yo2c3fJ8Q4CxQecU8qqYWyg+5+4?=
 =?us-ascii?Q?3ztK6xFB8m6p2f0SpRZtWTq7O2k84LbbN7vVutBASPTVhSAEcl7HzA7DnuyP?=
 =?us-ascii?Q?jwgeL0ragTYk/YvhjlLLT86YvrVACAx1nS5CwFYV1XKtmJSRqTjmvM68lJ0t?=
 =?us-ascii?Q?jAXmTPplQ2jVXo3hBfK20VjS6rrb55HiMpHfKUrq2+U/ZR3Mc6w4z15D4kzx?=
 =?us-ascii?Q?kiwiJq3oPS88f2PO90DRvwJlEKhyvxN9TD9lG4qqo7C+SyRH16Yk2zfZutvv?=
 =?us-ascii?Q?tdps15JKMuYBVnYHHk0S3UAZf3V4R2MnhRfqutlUAXl8ag8foWbzr1Yk5IDi?=
 =?us-ascii?Q?v5MknXPr/tR4FTiKNwFk5Do6Ge9C1mSoZJXLBXMwB+uGBjAJjzTmd2y9OF/F?=
 =?us-ascii?Q?lb999gUuduKd6g+2Wpdht0UVZcf45eFb2D6zsy7RQpe6uPcKVW5BpULfCiqf?=
 =?us-ascii?Q?mNLyw4KD0foRYItRd2ege+mqQZpOUPTXh70l6+rIDm10O2whE2YNq7+JPKNy?=
 =?us-ascii?Q?1VQT9zeW1/gY8+d9FO0UPVUgypk4KYbHbF3qw4yXKTAdUhcyyjJFR7H90maR?=
 =?us-ascii?Q?708eN257ZU6dqWy7Ers3ofBxiRPHuSmkhKNqE173rnF2McQ0+47tBZHYMqwF?=
 =?us-ascii?Q?Sie2s/OsCayPTT4qI1yTY893tWQuoBzlonDAdljEW7nKK4Hb8hQmMt9GotUV?=
 =?us-ascii?Q?ez1kXT7VwJ5+qgHQUSq/PKUeZDl34Zt1emNUShqk+ZHQrKkqhsTGR4W8p4ya?=
 =?us-ascii?Q?oRffV0UocZPIkxaGvqjhAVKpuYx1nToMY5HiTJ50okbKptcs?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6db56a45-0617-4f53-58ab-08df66dec2f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:38:24.9283
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BKdWx/lfa2n8zCFarKKWKnzUYCXUoUQXGgL5UJZ4mBv8gpp7doJVuLGg9JmK1LeCe7bNprc5Nc7VxmWvYc27Iw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB673199

> On Tue, 22 Dec 2026 07:03:43 +0000 netdev-bot+sinfo@kernel.org wrote:
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.
>=20
> Wei Fang, please include the answer to this on all fixes.
> One sentence is enough eg
>=20
> Found by LLM, [not] triggered, tested on [platform].

Okay, I will add this to all fixes, thanks.

