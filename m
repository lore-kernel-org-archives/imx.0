Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797214620;
	b=zvvsYrOIFBCbocpgPXe1dNbWSjAHRB1k/zmrs+6gZcebwirqQUkla5h/OjTA63qYuBZo
	 eL3wpQhQWGZnOD3PCyFCe/4zdq6HXpHKQmeD2oRmTzjR1NMfjttJwnPh81cjFVieq58ON
	 ah+f0wSmPImeM8UJu6soJdyq/OSu4M62QR6m9atj+4w7x5XUcplPTYE0CzSklfz/RQElY
	 i23zz4p0sstmocqha6/aWkveyblLknQh1VnELN02Y2ezcgD522uBD5tDlYZ81yPfuyWAQ
	 TPT42tFwaVKNVAEQktJWJRulBlAGrhuPp2ILbPDHbsSHp6kEt76UhMJPqEBv/0DzHjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214620;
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
	bh=sjW+kyD+ltAMlhnPPM2XsClfrs0Uu82g/tOMh7lsHXk=;
	b=v42i96xz8dJCC3U7+ALjWsYksz3sMCOWvnbj8Aq0Q5jNec5ysi0HAff+9f3/0zItARZr
	 iMArCqNdrlb8lwCrnBekrqHIGrNDV/lFIH2ijpr6uZt16VQKqEnGxyXxoebnP//ezMyOm
	 /qxS55lm2peiHqGXv4P3SI+u/yLJVDkJq4CYG5u1xJfceFYLJp9bW9vjtigtkouEgRUoZ
	 T35t5CBvsb5nVbU149fLfOVxCeorkQSxhHoHJwR23BMQK4wKNcvL2TzOWS10KvA8mh/AI
	 8YIBfIASldVYjLaqarZG4dekXfyC1pQlw5Nd30WxnIE3mC9koP+gVtwl1CLJ6pdNTug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bwfgr3LJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.43
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010043.outbound.protection.outlook.com [52.101.84.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881CB606A32E
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 02:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881CB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bwfgr3LJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHOkCil0QrtWftw1mghfb8BS74/ZGQUcYXlyN0cXdLSgqivbkHVqi4FxpfRbHfqJXz6mS1/1jXBQdhozCbutkl62HKvfH8P9F34QnAIhFXfgtBFMdD3z1XU7QYd4DBisuzZmmPpMkKej2bnSBvI+VDWgNUcSagAG1Z23xDOThbyB5NcKJdNnFCm+/yrPG38V0FbCxgPaBu/yiF4H0dtT5+RCpt8uJSWLPv+w4dBIJRPTieql5wJHsdh4ctPytD7/1I6+BCRGgBPv5+srWiCh9piuPQfG9y1j+mBUTVgxflYeopN/vxO9ruOVvXJpG+/9Ekha+rPRL+r6tW0k/5Spxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sjW+kyD+ltAMlhnPPM2XsClfrs0Uu82g/tOMh7lsHXk=;
 b=vgc9FCCt+0PHkHxueTXmdidJgA0QIFmxs5roRQFiQO8GmonaLY0oMSymA7shflOcvn53PspemNq6TYWCsIDsGO0qzKbN0hfREXPVuPylEpFbWQn1sHoXGpiH6BeIHEDgdWfPzFNETESiZ1Xt2kbeMhGdNQA/pTw63ky0YM37bkoswhq4QdyNWH9DG9fQ2pp+f9MPcv10BsYCgU4gF6DGtP7tEdnv5DVp8nVbaqcp/lKgd5BNxXAMUANxr6ZiCz/WsQft/2Tki8icE2A97Wz0szQqDixbS5+b5HRm9hQAVPauK3M4uzDFQac+coJAbs7JN6g2wKbn18ZWrykoo/D4Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sjW+kyD+ltAMlhnPPM2XsClfrs0Uu82g/tOMh7lsHXk=;
 b=bwfgr3LJHFPXeFsK79JJypcFLZ02EK4DfMXeSq1SvNTqDTw0QbL1jn//e3pNzElvweRWMcuUtUBKNUDVKVDVwVAs6sgwhNui2S8yvebmN0bypB814zYJqZ5af48c9SlOQ7yUObyw/R6R/I5g4PmAIbKxT8LE+vIsMtDY0IViuZqHcwPTLMXETyMdy9MP/0fOg/FgCXWhY5DcvT2RDuOi9EK/gUF1NXvWHnhvPc+ExgPKG0UQr39N7hNIyJUn4yBxscJj5Jd4+3S9Ht+XrxPq6bGdK8Lxv4ZokFR3IkjlmLIKG/ZhgGmvGCwZvDXE8Kug/e9va+VQnzZmg4aFPd+CXA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AMBPR04MB879831.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 02:16:56 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 02:16:55 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Alex Guo <alexguo1023@gmail.com>, Clark Wang <xiaoning.wang@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
Thread-Topic: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
Thread-Index: AQHdijVLgxRrewi3E02y/y3sxSr3brdbzanw
Date: Mon, 14 Dec 2026 02:16:55 +0000
Message-ID:
 <AS4PR04MB9338FDC218BE07686DFE9DB588502@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <179707892888.2591688.1855358136182186576@gmail.com>
In-Reply-To: <179707892888.2591688.1855358136182186576@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AMBPR04MB879831:EE_
x-ms-publictraffictype: Email
client-request-id: 61d8a879-d167-44d4-93aa-18059665fe1a
request-id: be198025-f3cc-45ea-cdc8-08df59885348
x-ms-office365-filtering-correlation-id: be198025-f3cc-45ea-cdc8-08df59885348
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021123027099003|261021135927099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 Al2s6o7Z4NAkBJlsxgOs8h8hUi6KZV/8Y4SoJ6IzjK0ZJbffeUdEshD0KsbB4dDsd24VmmoWf527OocajIKFJnv+xj6UIxp8JSKZ/FgfFK2ZaIYzn2y8RK93rEp991o+HjSpgY6OFJjxbHDnSNZ6w1C2Lv6H9bJINZRav2hSxNcXRg01EeAy33xGTHyZJrWOBEcT3Bgsy5uAHkbneWbn9QMuu/DuSp5ZEp5/fyD5MPB1pW7/JPy6hMh+NemqYhfCLDOHv91Fna7EE4lbREcR1ENvLZOAcJ2j3t1T6a1vED3BtR8TaOZkm5AUQZRARsp920AEAI7o5bl2i03cZvy8/SawjH27YSwZCGUGCq4Lg5IJ4Aft4MmuDTqSL41isVz163j5Nl1U2XWtTGGjxKJf/Q1IuxQSMBho+XztmOX3UELiigzn8J2lC5qnJb54yo4KurjU+axCKhoAGmJLya4IKVlwLm9u4eMQqtiExLPYoYUCQXdyHgN95ZvKr5/2xu7+czQ4chZ3egwQNawQdG5MoOoq9xwPKFVuXEk7UEip39yJ3S/+2hKRr3i2NtnaVakBu254HlgzY+Owzzq33I9qi+Z95qiqvqavW1MeDjZuqnhFiR3L2CjGNdaFg6aPKXooUIzgzbyjG7boVoPaBkXnz2bVQ/zoZmjMtYwwAJp6JueWySmqTeebJkUD9fKiDglLW4JO6F2WQCfExPqpTVDm3Ww3TmHcbH5KH/CDcRKWY2U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?esAxbGh8l457/XTdtos+I0sZCp+CpGH4GLtdusCrljtHjh0hIUDXHq2UeDVX?=
 =?us-ascii?Q?JdHAGtKZNi7WfYrVi1AGt8nPmdIa//f9G77dKx1eATrUGqh6ZasMkOvJwR15?=
 =?us-ascii?Q?AB9jtVuUxJIO/CgbanBQH4D9C9GVj9YA9z0/L32JX/SOvLCkguafHZAAoLUA?=
 =?us-ascii?Q?eU8MCzEhBaTWlbiebCXJ5dQORMuXc9jdVU/iOjA903uiJkyt7e8qdgMKpmqg?=
 =?us-ascii?Q?fkskeP5LTUreDKN2HRLzz75YQ9CouI0f4xIO9n+UOmlxlcFrrjjzDDi5K+9a?=
 =?us-ascii?Q?xIHH6JT2p6pBn4A1EMbjQlnGImj9C8VQj7CrWUEQRGhSO6FWQLMzw98f4dO0?=
 =?us-ascii?Q?9CWCapKbfxEhC0ND563MiAzkQrXQkRcV/PYzcnGUU/Xl06Li5gVDCu/nTYOD?=
 =?us-ascii?Q?xOeoNxHGeI6XyyESL8Wb72yIIHsN4FHHJH2TPmlXR69phJ1lA97y01pdSx3u?=
 =?us-ascii?Q?gmbS4TYxkoaQ5MW441pVDJok2EbZA8XVzC/2CsIh8Z05cWcv2KyvK77Czwgp?=
 =?us-ascii?Q?hessN2gfGipt5tHQCOZ49Ojbj5CHglmXWnYYApLeSibw8jEOcG4FOCtT9WYR?=
 =?us-ascii?Q?29KnuI/sG48Jw+aEshZrbdKeXkVlwjoqa+FHrXn08fQZJUnnuM8X4iLphxGM?=
 =?us-ascii?Q?p81KJ9JyATIxghP47FGXjQUnvdtcQu1VGWvIy6kaeHh+bd9BmzoWwJ9t32UA?=
 =?us-ascii?Q?EzfuVK0EyFb2/57WSp/Wukhxp65qUs5bQBTg9vE40GY92KFcEK4kIs73k/MT?=
 =?us-ascii?Q?330Sh4Xqp13SMfmbJnyD05whKupSB6pnX9FnhFxaX+Ume39OOrSGF4lDSEoQ?=
 =?us-ascii?Q?+ipCtgFdcwq4FXCIrO/Qe8dvHwvX0Sp47J1ZF3hr+tW/KhWp9cHnN5fcZ7QE?=
 =?us-ascii?Q?5cOm9pyC89HSLdjqrw/IO9rWKjT7N2njxWJkwUWXJLNjpsbHqqV8IpJD9eOU?=
 =?us-ascii?Q?dM38jKfa9AQ5oFyJyuVroO3ygQy8dQcNwHB0nQK373CYKAYqUP4Ggsobqs8I?=
 =?us-ascii?Q?D8ym4FIhtC27uoe788Pj22hLZnTDfeTTrtyIgTyu6Dn2Hl5b9xtppdN9gUzc?=
 =?us-ascii?Q?t3UL98oDdC8NFC8+cFxlcxfVaAIZ0bHJwOn7bcYEM5acEEfHeWGhs+xeYl6A?=
 =?us-ascii?Q?rYyoqAxwvdZdiyiq/Ni+UjE7V3IJ9XV3CmXQpPM5FesPdaG9DSxizWwszYD9?=
 =?us-ascii?Q?RP42JktBm0TYD7A+ODo/snJ6Yx6jICgGIPeEFVlbX4Nw1CEQWwniUPJESJPL?=
 =?us-ascii?Q?sVFjmHJBsYZu6rfV4hgKwHPM70wynzvTfwXfZp5G+0jaeW9ODF4dsExg0gPO?=
 =?us-ascii?Q?zSVxu7w8c2QLRFxqTAwg0SViiKFHqwWZHh6ogLUv843o+tKYfCwSerUg+3Qn?=
 =?us-ascii?Q?FhhU+7aK9ZlnH50Hec7Z3xJQhEHZJyIh+6a/xnlhYZEWxPFxO9xrjdlcO7tR?=
 =?us-ascii?Q?sXJ2sK4VB2l34b1FitaIwT+beExNgWe5SR+Sbbkdb481BOI4Zn1aMb2V5h1M?=
 =?us-ascii?Q?ugdg2qj23CDZvG452ol1SCceKqufCW+UzNwZGX0Sn2iqAi1W5oIaNTfWClML?=
 =?us-ascii?Q?Z9fq6QoqiaDovbPsgtFhKI3bkzr9H0Eq8+b/aRFKDUAnqPAuzSXMbf1mj4xi?=
 =?us-ascii?Q?wYlWHXxjO4DVPaF+znL6/0ixzmpnRzlvgl5wX5BcP4dm6iGfTX2FY6kkHhHW?=
 =?us-ascii?Q?dLuNsBgCO1e2OlpqIUIgd5mXWjtFlZs+KBzmjkTsnF1MPPou?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: be198025-f3cc-45ea-cdc8-08df59885348
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 02:16:55.7268
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JxBw241INB0d9EFVA29GhbJaBpna4DWZH0Fo9w48myHzCCl71qeREDbJIH5iPw5aFJir268yJd1yW//IQsX2Rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB879831

> The NETC switch keeps FDB and MDB entries in the same hardware FDB
> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
> netc_port_fdb_dump() walks the table for the port and reports every
> entry it finds to the DSA dump callback, so groups added with "bridge
> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
> entries of the port.
>=20
> Skip multicast addresses in the dump, as done for sja1105 and in commit
> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
> The skipped entries still count against the loop limit.
>=20
> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and
> host flooding support")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
>=20
>     Evidence that the bug can trigger:
>     - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560 ->
>       .port_fdb_dump (drivers/net/dsa/netc/netc_main.c:2412) ->
>       netc_port_fdb_dump() :1642 -> ntmp_fdbt_search_port_entry() :1665 -=
>
>       cb() :1676 for every hit, with no address class check.
>     - "bridge mdb add" -> .port_mdb_add netc_port_mdb_add() :1693-1697 ->
>       netc_port_fdb_add() -> netc_port_set_fdb_entry() stores the group i=
n the
>       same table with port bitmap BIT(port) (:644, :693-694).
>     - The search matches the port bitmap
> (drivers/net/ethernet/freescale/enetc/
>       ntmp.c:790-792), so a group with this port as member is returned an=
d
>       reported. Normal user (CAP_NET_ADMIN) action, wrong output.
>     - The check is written as "if (!multicast) { cb(); }" instead of
>       "continue" so the loop guard counter (++cnt) still runs for every e=
ntry.
>=20
>     Similar fixes:
>     - 02c652f54650 net: dsa: sja1105: hide all multicast addresses from "=
bridge
>       fdb show" - the seed; same shared FDB/MDB table, same fix.
>     - d42bce414d1c net: dsa: b53: skip multicast entries for fdb_dump() -=
 same
>       fix with is_multicast_ether_addr() before the callback.
>=20
>     How it was found: by an LLM-based static analysis tool that starts fr=
om
>     existing bug fixes and looks for other code with a similar bug patter=
n,
>     then confirmed by reading the code. It has not been reproduced at
>     runtime. Compile-tested only (x86_64 allmodconfig); not tested on rea=
l
>     hardware.
>=20
>  drivers/net/dsa/netc/netc_main.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/net/dsa/netc/netc_main.c
> b/drivers/net/dsa/netc/netc_main.c
> index 1225ff8153d4..6097a6ec2193 100644
> --- a/drivers/net/dsa/netc/netc_main.c
> +++ b/drivers/net/dsa/netc/netc_main.c
> @@ -1673,9 +1673,14 @@ static int netc_port_fdb_dump(struct dsa_switch
> *ds, int port,
>  		if (vid >=3D NETC_VLAN_UNAWARE_PVID(ds-
> >max_num_bridges))
>  			vid =3D 0;
>=20
> -		err =3D cb(keye->mac_addr, vid, is_static, data);
> -		if (err)
> -			break;
> +		/* The FDB table is shared by FDB and MDB entries, but
> +		 * "bridge fdb show" only wants to see unicast addresses.
> +		 */
> +		if (!is_multicast_ether_addr(keye->mac_addr)) {
> +			err =3D cb(keye->mac_addr, vid, is_static, data);
> +			if (err)
> +				break;
> +		}
>=20
>  		/* To prevent hardware malfunctions from causing an
>  		 * infinite loop.
> --
> 2.43.0

Thanks!

Reviewed-by: Wei Fang <wei.fang@nxp.com>



