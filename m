Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019253;
	b=Twsa3NZuvfTUYm53jNBS585Kv9WSphJ0htpw14++hYOwBu54wHkBXr4ai05yMvs427zz
	 pw4BErjJptHjPM8XNlMZg9qVjxoBrYx2Mlnx51ztb7XCUaLwTGT+H2tPEIfBTbIU/ac6K
	 klSz/lqc9NrwzWY+RX5LD3DWext6pjd3a9RV/drxVOClVnJTVIAc+7TFto1TWNRl7d3AA
	 Noh8m/tw0hExe2XdzdGihbbf8yS9kspss6y7E6ILSEeDx+BXa8Zj4sckvq2oyqnSn5kLu
	 Wy2KFkpcg7bF+07mu1erpgjbQfkwlLKd66Er41tQiM2HLsNT2o3vAZwVU3IWAztgaZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019253;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=hhkGHjOjV8RJARulVQ1LMQmkGlK5Ro/l4wJam5VEXug=;
	b=ByjS2RQOIa55UNTBJBrTzAkFFE+di91+wGzO3q+cR7PFck/wXWu2agRRFVKEtEho0rFP
	 q+qtd2D68GDUyXDPlqM/YXiCcuMIqW+x6d8FioMQIRb3kvD7ei0kEi5N9OuJmrBmvqms+
	 04AWr7qbl9x+jaKVu0zQeK8Fau+ndiml7uf7G41zXw6Jx4Yp2239ipkqklUBfxXsskdKR
	 sFJkxPQOsH02fxcgQf5jobJjrJBHPJAq5PqpehH0LK04Cn22+jBomeVjvNZU22KBFGUFi
	 BcxwL/d8+2rpGx8Uf3Z7BEDFozXC4kOxkrX/xahHTJ68dtimjM7u3xCkltey5vOiTeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ua20Kbie;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.71
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010071.outbound.protection.outlook.com [52.101.69.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B58A606A32A
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B58A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ua20Kbie
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lIuHXyvKgLHcS+CA/RFneCCb49um199Jl0WNu2k/XH9nGYWiFqpiiLIUfoVnfHnOZCnB2FeGNCMRgi1iFfAbEv/noWOheO6RPwVoY8CUAkHBBDVGEgSDynNWDrcqfMjtz2V4JEwP2prKgDtzs08mJOddYrpX6Wtk/Qzl/fg1JAXQyHXLmCYAU6OFJRdcTSS+TvYQNp8dh6nFS/p99CGS4v5h50jWEKt+AkNNVxvm/a6QP/e1+1iNLtAfp6iO7X756Q2s/jKyjZvAp8yuhJOjL8I5q1hUyp1cESz3mLt91S+NFJmALxCzJEIieqY/NFjKa48WvHKR2J0Cvn0EC/xYdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hhkGHjOjV8RJARulVQ1LMQmkGlK5Ro/l4wJam5VEXug=;
 b=JrnHOawPo9GV6LTdPsrDCCkvZ2+m4cXbf8J3OLKXZJ3x3ziSYDn+VgIjAFTBQ2FG9mb/H43l3AMrbE5vn10vZgOYcPNOjKG7Mao0GRmcTVmEcrP64UHaavvUR4jx+YPjowOuvKMBJW0HQB9K+fC+S1z+m9ybQFWJXFF4jPEDYtMiJJwXD3PVpN5osnTC5V5tfW65VRONCsrL+7Jj+1hSSpG1JCwsOei6kI5Mp4LCzvHxXOE3XdmRnUZTheQJRPFTBIH3NAn6FaryHTz5qUfAuJWxRo+kLuQldLIv6mbOcpcWx82cTmjyRLT0Me4RCadWOFbEmjnvqg1xdXdzM56tQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hhkGHjOjV8RJARulVQ1LMQmkGlK5Ro/l4wJam5VEXug=;
 b=Ua20KbieTQh1WJtG501Ez5l2+m8DQd6h9qI2cB0ZzCZ8fnllxTDbB9wV2o34FTYPj2Y6xn8xdcoU4IcaIM5CcFocZ6SK/YT8XtotUdeH+81CX7CHHN6wrGJm/WIyHgzUbvSLNkIHAALxHQaqQjolI69VxyTReOez/k0vRLZpVIoc78Ly/al+UsnHChemg/GMyG5KPX/N7ToUN59wiKMgZzVarVvEe27AS5Q4UGD32dk+NOfFYvVkt5Pqlf1bCrB8RDfvGKJn9Gahka5AQItTnek9uIWqZGE0yIKnOaU42T8mtkcSqE+eUp6eRxBzM5tLZ/vQ+qDwXNDd6tiu8c6Ubg==
Received: from DB9PR04MB9332.eurprd04.prod.outlook.com (2603:10a6:10:36c::6)
 by VI2PR04MB11049.eurprd04.prod.outlook.com (2603:10a6:800:26d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:14:09 +0000
Received: from DB9PR04MB9332.eurprd04.prod.outlook.com
 ([fe80::75d8:3bd9:28df:cfdb]) by DB9PR04MB9332.eurprd04.prod.outlook.com
 ([fe80::75d8:3bd9:28df:cfdb%2]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:14:08 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: RE: [PATCH net v2] net: fec: fix TSO DMA mapping failure handling
Thread-Topic: [PATCH net v2] net: fec: fix TSO DMA mapping failure handling
Thread-Index: AQHdfzDAT7jK1PE/AUOGnF4jhwfOTLdF6kEg
Date: Mon, 30 Nov 2026 06:14:08 +0000
Message-ID:
 <DB9PR04MB9332547714CB2795F779E837884E2@DB9PR04MB9332.eurprd04.prod.outlook.com>
References: <20261128120520.20974-1-tkdkei@outlook.jp>
In-Reply-To: <20261128120520.20974-1-tkdkei@outlook.jp>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB9PR04MB9332:EE_|VI2PR04MB11049:EE_
x-ms-office365-filtering-correlation-id: 2515f77b-f363-4585-f709-08df4ea92515
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|19092799006|376014|366016|18002099003|22082099003|11063799006|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|38070700021|261022075727099003;
x-microsoft-antispam-message-info:
 LlMvSOULXSWYY3DJFQ6mnqpeGfWV905pogXH16Dbyj4pmbpI9CXCtPm9gTS3xuPaIA1QHBrNWXdviTBN9+LmGM0Skdc+UsjZplbMxxG45rQnrqfziIy7XZIypg4XGHZ6jo/+7ICpRDlpS2dKq/5BtILGAoUSm7Ki54E3NGjTsd8Lc/Khg8VHAIITOW3IB9kemHzBV/RjY0SlcjKTPbm6yjd4Tj7oMZn+U+rdgk4XLFxu7PJVD5TbRn/CjG1jm32kHfN3QTReb0aM7w9FQA4k4ZdXSzPF4zCBLE9pdmzSr2q3eC/6qKx0NDz40WO2Pg+XDR8AuZSQLZAKD8EjEdrARSllAfkgpaGatoEFDS0kNzFsTTfMGbP/IyY2XJBoN2wo38zciIJ6qCqC6EhvC+WO0pR0t2N9CD8059yyf7uYlKBZ3/PADcUirD6nDBvrkyM1e/3f29tygrFBa1ZJFmYMZhV2u+IXZVh6ockkUD1dOBwdmtcHw6BOIvOBK3z2VA60NHqEEDaGluwGqdlPiYqooY7aRKHLzK4RjkniRioiCXwYcRmkxsLN9qjgaqgb0qu8x7bjrVr6X0jx2KIVR07ahpEVx/hIPEjVrktrffMJuyMOAlaMna4fhk9bKpy1X9zGK7cEJNKb53TZ8NR7dstxFtr29ulOYI2D1IzWtHlwJ8mUCNQh9DxxvtHrET8pz80KIzK3hQzfWgaNBSsPJXy+EykKqvwZTQA9sEzArZ3DxBk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB9PR04MB9332.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(19092799006)(376014)(366016)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(38070700021)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?vxSmxxv2MhBri3Ekx2tlc/9atedg6SgjcqMVGZJXQwdqm5K7wdWS931sSyZg?=
 =?us-ascii?Q?kdTNZBqGTeBmvFV2JKz6su28F76CQ1kl02VRA19zQIadaVHBTH512PihlzRY?=
 =?us-ascii?Q?JLG7VRt3JCViziLazCdZ1oc/FVMcrJCnRu7xtInSxRmg3wdfGGApVTSG7yfE?=
 =?us-ascii?Q?ZVznrAJ+JiEbumIMXg/GTgEdWLWL3HdpsJhZt5ElLVQKKpTrD19iZTsTykdo?=
 =?us-ascii?Q?nfe4xpdJf0PFjO4KBxhHb0awpCSqabsElXBbte6fis4U3lAh1HIO/qXtpK+L?=
 =?us-ascii?Q?oCZzOfgz6Sh/9yZjxGmQBAV5K6uJ0R/itk7iDzjlyZfbGbFa6kcoP2X/ykDm?=
 =?us-ascii?Q?MkDWKMHOyrcJlxC1h5DdN2/9VFdSCK2PUiiMTzjL5a7ZJ79FD5+PlK3oK5ce?=
 =?us-ascii?Q?avJ4hmWe6F+nrT/nU5kDpKtFgi6ceB5Ylqrf5HH3ZB7vqt7FdSdgOZI7PHso?=
 =?us-ascii?Q?5IecWtkuXUm5zYY/Vt77OYoF4yaKo1l/jKa0wE0Vn5mFELTdF3W/eTnbXySU?=
 =?us-ascii?Q?XA/c4DdpGMEDEXIBC5vRDBB3H+aTIapKfwtv4cQtWuVWv6LsVV/vl3KJ9pDw?=
 =?us-ascii?Q?rCa9d2f3SjQ2m+JS8924Z/F17TJ3zG/pcf3m7Yj2NGWLUb3bkPrjmfWWZ+/u?=
 =?us-ascii?Q?/b1yiqLW8jOMyXPs5yVkALdu5fniZ4ugEGus9w12GPJa3y4J8Q8KXnAOhs84?=
 =?us-ascii?Q?qsWieciMXziNiS8MGWlX7ipf1DX34ns9r/DPYRvQ+WU/0BClVCmLc4J5AOdR?=
 =?us-ascii?Q?BeLvm/PIDWJLGKh5cPDLQc2iDMsSdpM22izLF+tlRI+Zj5xnyVFFFZkooB38?=
 =?us-ascii?Q?m9pw8HA/0HPcAhvlPLxBCLcUGljngI5dr48fKPiG409080pue7As3QXBujxw?=
 =?us-ascii?Q?b9dS9zhyhvCWQYAKoZZ9dy0RRBmQeoHnmmMXS1v1vcL+guwRFQRn1/gSHSF2?=
 =?us-ascii?Q?4VqR/e1Qsr7oScvKlL0a3D3V6cKW5OqzRj/fROD/NBl+fQMKGkTnFbxcDAFh?=
 =?us-ascii?Q?pKH4y27d/rXC6JxARZQzIgAQuk0tYK87qgPsrvP1VBjiyjsnV+iZwTHKCDL8?=
 =?us-ascii?Q?VmqDVgQrwpXls6f60e6sSRYVXUIYw9kuuNScKaQxx6+cfXU7pBu727Nr1ezA?=
 =?us-ascii?Q?2wVV8sOdTJ1wDj5xcFZRpZBuQOGxlQP9lUDO/doYSkFpQUDS/Ft0BPNEo0HN?=
 =?us-ascii?Q?1a6lB3yGsQ+q6UgGGOPxIVaoqtyR0C4vfcLbAPU3KU9khdBFTWvivw41O4Yv?=
 =?us-ascii?Q?Q2Nk/rFM3iWgrAFTWrydjPFR+gpJQQr1i4YJXB3DIC67lNsw8bPvhIxYOdyH?=
 =?us-ascii?Q?qGciB6QKWXlUB+EvPl7n+5pSp2Il7c9BwGLV1B5aHfDO1ZwQ8Dll3GY9MNAE?=
 =?us-ascii?Q?6ssI+5A8d5jKVu18OxAbRH14w1q9EsJETdBu//JOZ+2Del8Oeyst68y7w5HZ?=
 =?us-ascii?Q?TDBqOHLHvxNGpV0lskisNNMUyfSQrm2BkfT8PFlf0xMIku9wyFRMYUS1M4DY?=
 =?us-ascii?Q?8jC2x56j8z4cdEmwd7JZRIYsHAxsCXyFMOILjV0Nb5WikYMpkCc+mV6GUQrT?=
 =?us-ascii?Q?RK5peqR1nL3aIl7o2pw6UxrBy8/L9J5d5ATlNh6YoDSSSnw6587GByw6m5w8?=
 =?us-ascii?Q?3y+uucTweBlzPiDpAedwgTneykgBtgWbebI8qCrHHJSJV+pApVRHPAuTN1xt?=
 =?us-ascii?Q?GeFg35/p9mQwnAgB4xVPGcujP6mnPxS3n5frXzay4zSBDydl?=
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
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB9332.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2515f77b-f363-4585-f709-08df4ea92515
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 06:14:08.8292
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: I7pv19X78KCbbyC0oItDRBd5eGjemi+xdp0qp9xIJ11Q5KmtSOifoUk/cjdfnHRDqj0+k1T8dGpNFMLrEMczmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11049

> The TSO descriptor helpers free the skb and return NETDEV_TX_OK when
> dma_map_single() fails. As this is zero, fec_enet_txq_submit_tso()
> continues after the failure. A failed data mapping then reaches
> tso_build_data() with the freed skb, causing a use-after-free.
>=20
> Return -ENOMEM from the helpers without freeing the skb. The caller
> can unmap staged descriptors, free the skb once, and return
> NETDEV_TX_OK after consuming the failed packet.
>=20
> That cleanup must retain BD_ENET_TX_WRAP at the end of the ring.
> It must also avoid touching descriptors already owned by the MAC:
> the helpers currently set READY as each descriptor is built, so a
> prior transmission can advance into a partly mapped TSO packet before
> a later mapping fails. Leave the first descriptor unready until all
> mappings succeed, then publish it after dma_wmb().
>=20
> The error cleanup in fec_enet_txq_submit_tso() came from commit
> 61dc1fd9205b ("net: fec: implement TSO descriptor cleanup").
> Backports to older trees need that cleanup or an equivalent.
>=20
> The mismatch was found by inspecting the TSO error path. On an i.MX6Q
> board, test-only 7.4.0-rc2 RAM kernels injected a failure before
> the first data DMA mapping using an unregistered netdev and fake TX
> ring. The unfixed full caller produced a KASAN use-after-free in
> tso_build_data(). With this change, a ring-end test kept the first
> descriptor unready, retained WRAP, and freed the skb once without a
> KASAN report. The probes performed no real DMA map or transmission.
> The hardware race and header mapping failure were not reproduced.
> Network selftests were not run.
> The updated FEC object built under ARM allyesconfig and allmodconfig
> with W=3D1 using GCC 13.3.
>=20
> Fixes: 06a4df5863f7 ("net: fec: fix improper use of NETDEV_TX_BUSY")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Thanks for fixing this issue.

Reviewed-by: Wei Fang <wei.fang@nxp.com>

