Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713536;
	b=p6bKkehF8LbzF+TowE/mxY2Q5HkKpq4t9DQTjzfxVTAss1KhrJBQK7Wou8d3TGVdklAR
	 VLfs3bz50QEeueB3CAnbE+Ok4/faNiwBS6S9yD7ktLJ6wiRK4PvfOEErdbvcAVVFVaBYo
	 V32RUvC8LCPGn58l+bMxQ2B6t/UnWn1DDsvzPKNIrtmgOPi9YeIH3pmwrlgaxQSsjwd59
	 CJmInOgPSHoHqGT4sVz4xjY0EljN+D0/r737KyuOhSmYGzrfFf4zGmJl7zR+xmgWliOYC
	 rdgMvwcL2ZGKDkJm9GUjW5uH8ZihloZPfkw7Vo0DFXu6x2vAQiphp+2WUzpnUjngB5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713536;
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
	bh=riOdu2NJepOgJcelC0rik919pz4/qhdeQu0tc2flWy8=;
	b=KIl25rRoCCJC5rE5yXtGwVUVBCzrxi9CDXGAPbjnbYLBAFim01BMYg6KZFixFwqKYqpP
	 ret7QfRj/XONyQVuiXMwIQlETydmk91wyUhNV7FtGYdS/kjd+ILwDOLgmU9DqiAxtSwfk
	 bmhcsA9x7ZSf0DNJ+1HJfevOxnO2Iecetj6+U2z2xBIoRW90Jq4sZUlxWBjz/W+ZmIxuU
	 JVpeTwPIsRDTeQHfkV0GQid5IS5OnCJ2QGGptXAObY8/ujVuXw3+CWMk0EyYMbyH5Kl6V
	 r/nEtUDSS1mn6JfhYjGDXO8stTmDBgEb5ZELeO9J6iaphcoMEQWeG6sEb1GZ2PQ5ckg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bhT77WQh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.19
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010019.outbound.protection.outlook.com [52.101.84.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36AF606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bhT77WQh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zFlhccecuKspJszm478S4JOoFfUAVnq2IfsKRXbO/nKghV2uqzJ3yrHQSfZbx9S3WVVVa4gTG8y38lA37sLUxJgATT6bNrYwv6GjNeM/c10wlispVGFpQkpSwxJl+E/N6wCBOMi3ArrPEH8aGWTlz8p1sbCwp4vfsW2KKiQCpNyik1lFHcr5So7saci0+LUz2HdDHtHkje9Zeh3291MFPtslT2dD8FkeDTfRv2vgQb2x6JHDyP3alH/dJ0mgJ5Qm2E9lnmfdzTmnk5xoaZ75XNBMN4EycnVb2zTQj5AWbT+hitRh9bGS9w408OMMZBLc4nxo31AFOAAKFd5QtiI3DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=riOdu2NJepOgJcelC0rik919pz4/qhdeQu0tc2flWy8=;
 b=h4kvObfaqN3vkX1wVeFNt++yswX8wPtxvbCTyRCpUcK5Ne6UMrRSktoEP3g96R90OqZOrKK5Y2ZlFCWUQ8litcC8qlM1i0Wbk/Uyj0yHaKe8bLrKFE4X9Aif5Ek5E3yqnTxQKIx5H0fiB3aMQSwS9leWDHHVDvCfXfsoPyQT/5aNIQZMfMdW7eg8+FG2RU5NB/tdEtt8SS4/Ls5Ckn01MAg3SghjzlYVCIfQm7b7oq0gzn8tGaE03zJ+ktghH5PYr4LQFaeRXV0wE3te+CWT1rPlLN+Qzb3XcNdNdqiwoSAm0ndZocmgWYARtcKqpRViiTEWwRaOViG4UQF7AFNt/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=riOdu2NJepOgJcelC0rik919pz4/qhdeQu0tc2flWy8=;
 b=bhT77WQhoQvibn/mBDNNtzTuxoeNSLByfolnTUqYoWgZkT+ag8R+xdVj+xQ6AOo9/7ArVBEvXAKtbkFdPy0EekJetOEzr/8plAGflnc/Y1S91GevfNfCGYO9r0s9jwH1VvlTLZnRrGK9eMpnPjIbTZVhdZa1Qy2uPncRey5oGnS/elIHVumINyavclkZ4kH8DhvIB+YZdWXUYCh8JqzM+/YwY5/5qfcnACgfvkf40wlyiYFPBG9VUfjy3gJEPYAHIbilrx0/5uY1I1wc3E+Bidae7IhgFp5ahJ6t95HmBrckKXXFCUiFdZTYXEXaPGpdU0I6uk/4XYZRY5EDIPADhQ==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PAXPR04MB9021.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 07:05:32 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:05:32 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Daniel Baluta
 (OSS)" <daniel.baluta@oss.nxp.com>, "frieder.schrempf@kontron.de"
	<frieder.schrempf@kontron.de>, Rob Herring <robh@kernel.org>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Clark Wang <xiaoning.wang@nxp.com>
Subject: RE: [PATCH net-next V3 7/7] ptp: netc: use 133MHz as the default
 reference clock rate for i.MX952
Thread-Topic: [PATCH net-next V3 7/7] ptp: netc: use 133MHz as the default
 reference clock rate for i.MX952
Thread-Index: AQHdhi1ZPpcNkmeRzkO7yLS1t9sGxrdSuJ0Q
Date: Tue, 8 Dec 2026 07:05:31 +0000
Message-ID:
 <AS4PR04MB933881B44445D0CB6AFD20FE88562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <20261207092735.3028324-8-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261207092735.3028324-8-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PAXPR04MB9021:EE_
x-ms-publictraffictype: Email
client-request-id: 0e4daac9-8125-4f4d-92f7-3a8ed981130b
request-id: af85fccd-b03d-496b-8f93-08df54f9a61b
x-ms-office365-filtering-correlation-id: af85fccd-b03d-496b-8f93-08df54f9a61b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 uUGxNXynU525qw1/efvH/d3QTe0ygIcp16y42kkwKWJHf1eIuZ8XZmmiHUd6RZgk4sOl8/jk/qDbCXBCzsrSLxyYrrQWc5fIQ9AKZhTOwFbQxLEXbo2qF4x6czscrBqrl+b35kVV24DoSjCzkfz3sgUzIAk2RSHTNckivTiP35UpVSAPqzx2Ljst7irb93t8kMR2CYopLlqt9E5wZpbmelKenEsCjh9KMBV48HteL23fu2NVpLX1HNPA0zJ2P4eLDpAbJ1CdLW0dLqUaYpBeB/NF5zk4njvofqQSs+f+1UBCv14Q5sCvlayEnIvePcC69Wze5IKnsTxaiZeZTWJ1/q1agZIUvYYiSUpOtSHlF4oU5+EETLHtEMS6SEBSQ9e4n+xmAQ6Y9BzdpeSvMT4KO1nPRjD4ZWL8U6sbW7JF6uKy+iIpb1SAvNyucwAw8iwTNitJiFW4byGOO7hngBjnEwfiLUQp9B2+wImbVbrEnF/420JY9SjC/EWgCkxeerPs9aLsCyYWtK+hxVykixaqZ3nWfQUC654FnLeI+Rh5YKcOJ2mTULqyifGAfHtk0YMpw2n0MALjx4JHU4qosWHuAdlYyRvDUGPtjJ3WdmXiRJPyzdAxw4+05bhKKANMQCMJTgcSWxfvzQTVcaudZlnk33/VtVlT3KDVZ55S3fQE8GDBR7JaKIE/IWclYDuWwIxxlSNRZe3PRsXfKU1mu8J+L6ZsueDph3sPgVZ7kKaWNCI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?cmRZrZhOx3I6onTAdRNMRxtG24GmJD12ttRAu1T7/WKMnAo1ai/WWBkPdFSm?=
 =?us-ascii?Q?rJk0oipERQe/B7ppovsBFpdQ/ouhcUqOWxxgX1SxCgBbldVjfR+dw1a/l+qM?=
 =?us-ascii?Q?sFT14rLUxg5wU36sm3lzONmoYAExNvhDkRmHscKf2iVnF1ayw8MYGWbrq8cq?=
 =?us-ascii?Q?OoFNmTKlgGoSuttDDSlyIpcszHOe+fhf2/rbAttbR74MGtd2IoIoO9FG7b9K?=
 =?us-ascii?Q?7TpFuOSv+2Gjd3WtGk2sCcdU35CmowkfbIsIaBpAyrd5fGanGhsiMR4VHlCQ?=
 =?us-ascii?Q?YyfvxmBc+jDLI5+mzeCpeWCg6KQ7cvN8XY/WSysik8GfVHyFvcLvPFl09uWf?=
 =?us-ascii?Q?wzAj9e08Xke2QNGnLmnwAP15Rry0PALMRF9D8aIPpO0kJlBlKgJeT5j52oMN?=
 =?us-ascii?Q?/ciVos0OObjIKfRk5vVSYy0369mlTa/AjM9DLscaoufUpxSM6nWINgDZqcf+?=
 =?us-ascii?Q?IypELtq8M42h5a9P2g1YX9EHo6T5sGxSfbm6aLO94QZu50OT5QF1MhHIaag+?=
 =?us-ascii?Q?qmiwqTyTxvpW3TGkB6IiR71EPjHvIvcqsEZyekhILVOFMyc9ua7jBcW0mw0E?=
 =?us-ascii?Q?SgOnss1q60gzxysu3JbhOOLD+J9Goy/OTJt3YQognmittzBPBMObSQuqZFBA?=
 =?us-ascii?Q?C9ytxALPSeaynjtMJJoyeoBXSuCI1Z4B8vn5IMpuMuEP0BrmPoIDZoydZwGJ?=
 =?us-ascii?Q?nLGeEFvP6gQyCVtoaGYX5azBpBjvIAjHh3Tuc8BPmQcPvGcfKP7N34N45loO?=
 =?us-ascii?Q?Ts538y+E3+iO7+dOWT/WNbM4jkh8yOeBRPmuJm3dvvlo/6/XG/2L29agzIrW?=
 =?us-ascii?Q?spv1TN/1Llj7sWbaDpjQIkWiMO35CmAJSfTsLXw87/jJFY0o1hWCuRptAJH+?=
 =?us-ascii?Q?pP6+WQOGDOdu9Uye7cFDir2LyjXhio8cLRh0q6o0oDfuY9xlDaiRaVlsSKNK?=
 =?us-ascii?Q?Cspmi1nMf5N+MdZkev+2HdH5wNS4bUDr1iO3fvxrYQ0jQ7kBxjcNe/BPyPAJ?=
 =?us-ascii?Q?N8SIdpuTdvsN+5vd0AC5rGtdcAhL+DVFwA9KS8H9urMmMhVAPBJagzBUfJlA?=
 =?us-ascii?Q?b9Ki1hNPcX41Q9UA4hHcZGoYI8+jMVwJrLqOMY5lbcF89/BKuwrQns1l+rWp?=
 =?us-ascii?Q?aYSFYX1x8gfPa0xys6AXOdSzCJw0debRgLxYuyp8TpRAnhXu7AxItYvSm223?=
 =?us-ascii?Q?+ehi4/+AB/t1JQIZF8dgGOP+Cf+USrJpj5gKkz0DItEG0m5dtbCIqp4t2+lH?=
 =?us-ascii?Q?6pXShOKv4XZp8Wq71PxiaFm3sFTygQF9oqgUOUGbzfNcJoWkvIx1Mr8cYNjz?=
 =?us-ascii?Q?vqvvrAApIaZmnGq8aFjlWFcGyCfT8FvmdeZKkf717MvWQ8+xV5CPkHXcV6kn?=
 =?us-ascii?Q?5DP/ImaIrjbeqbssVKw/jgeSXcAEeY2iMUDEPgOKo0IQg6C0Si80MgwMjn/h?=
 =?us-ascii?Q?3JJhYwHXNcV6HojDUUvQWnp1Kxg9sbMPk+Jd+ao4fa9SCYUOQGBtx/uHeP/b?=
 =?us-ascii?Q?SQb9PBcITHKJqZEM06QmFXXrjWOPaiLuU+NpMaTtvClWG+eCQ9/ZRpHefVVC?=
 =?us-ascii?Q?0u5pgDjA7QZi0uTQkV6jQP0kDuf6SLTcYenAjxOJc7ev3PibYUbaaedG4ArL?=
 =?us-ascii?Q?ludOpzhkb/LLSflaIZyI44ElTNQoiVJ+VvAlEhspLGMXZxj2UslkZS9j6nq/?=
 =?us-ascii?Q?k7DPzJCBRcK6oTb0w6jmuwOUTua3mkGKLFI9tQjGICR+KTnU?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: af85fccd-b03d-496b-8f93-08df54f9a61b
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:05:31.9874
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6KnSyy0lflPU9VeEyxo7LgCACpNLahCN9UW2uHAYLI3rALGtyzggN49kBs8XS0fMUgJx/O2eYz4e/2SAHQAAsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9021

> If the 'clocks' property is not present in the DT node, the NETC system
> clock is selected as the reference clock of the NETC Timer, and the
> driver assumes that its rate is 333MHz. However, the NETC system clock
> of i.MX952 (NETC v4.6) is 133MHz. Therefore, use 133MHz as the default
> reference clock rate for i.MX952.
>=20
> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
> ---
>  drivers/ptp/ptp_netc.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/ptp/ptp_netc.c b/drivers/ptp/ptp_netc.c
> index 1a327a7561e3..1c542cab4a7d 100644
> --- a/drivers/ptp/ptp_netc.c
> +++ b/drivers/ptp/ptp_netc.c
> @@ -72,6 +72,7 @@
>  #define NETC_GLOBAL_IPBRR0		0xbf8
>  #define  IPBRR0_IP_REV			GENMASK(15, 0)
>  #define NETC_REV_4_1			0x0401
> +#define NETC_REV_4_6			0x0406
>=20
>  #define NETC_TMR_FIPER_NUM		3
>  #define NETC_TMR_INVALID_CHANNEL	NETC_TMR_FIPER_NUM
> @@ -87,6 +88,7 @@
>  #define NETC_TMR_SYSTEM_CLK		1 /* enet_clk_root/2, from
> CCM */
>  #define NETC_TMR_EXT_OSC		2 /* tmr_1588_clk, from IO pins */
>=20
> +#define NETC_TMR_SYSCLK_133M		133333333U
>  #define NETC_TMR_SYSCLK_333M		333333333U
>=20
>  enum netc_pp_type {
> @@ -858,7 +860,10 @@ static int
> netc_timer_get_reference_clk_source(struct netc_timer *priv)
>=20
>  	/* Select NETC system clock as the reference clock by default */
>  	priv->clk_select =3D NETC_TMR_SYSTEM_CLK;
> -	priv->clk_freq =3D NETC_TMR_SYSCLK_333M;
> +	if (priv->revision =3D=3D NETC_REV_4_6)
> +		priv->clk_freq =3D NETC_TMR_SYSCLK_133M;
> +	else
> +		priv->clk_freq =3D NETC_TMR_SYSCLK_333M;
>=20
>  	/* Update the clock source of the reference clock if the clock
>  	 * is specified in DT node.
> --
> 2.43.0

Reviewed-by: Wei Fang <wei.fang@nxp.com>


