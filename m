Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797767352;
	b=28ezvGr3YJq9/H2T/oPwheDtWCOYDU/c6MCme7zOqUsEK2iiDZ8QdFZrim0FR+Xbj2KS
	 +GdEdwXrcySXrcEYFTnBqveY+IL1L6gami7NG07lUqN09zEewTdF0hU7JGG0hD3Izdyoz
	 LVclNfmZvqSoFy7KN4cFsUJ7Ix1xqFeF+j8LENLtuvoo24vYPgpzwReqwJkMqCGBoMjUd
	 +RZR5F323nGhqsn8+Pmgl0hBwrqswpIkwbR7Jsd8uShyfB5vhvAZPDlG4ozLdIiFG6e62
	 yfBKarX2oyU7AaZZzoaM7DjMoMiHjcbqi5H6/yZ0J0X/TdCKapzTlMWiE+hNYD4vNRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=p02T5PxMb4top64XcJizzAH4T8Yw9I5E+zUE3KzLkYw=;
	b=a13MWmH6p3MgdTZrrrJY3/6QY5I5zdWKcH+3A3gZVc9YYg4RjecYACKzIdVbiALEn2/8
	 7ogwcpza30oLNlQEsvzE5LyNONM5skGpiZQzzUS9Wns1NzCV6wvBsemW3tjxzBJduHvm5
	 Hlb798DwqhZnaBs38asur9bfshqZ6dSwHbit8hxe0DWz/UxM2qAF/9ZlYlde3uXBEeJkG
	 UFjovN5lUdDQ5WKpAYhYltDkTd0VXGKMl5ZoUPQAvq0/CN0DFoy15xcNJUwD4MkACIb+6
	 /9yBt7BQPx5ZS6FNUbzvIWc2up4cTVdJGx9LOfTr6YF6eICBOt2W8vR39gLlTOj/F0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=mRg1HX99;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.10
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013010.outbound.protection.outlook.com [52.101.83.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B8E606A325
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 11:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B8E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=mRg1HX99
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJ1vEXpv9YdJnnUTBSOln+zQh3PJMKYWPOBhMdGlM7BJZj616/Ch5d7F/dcWGnTs3zak2ngUS/q1fd+3lx8B5EOT63LNpp8NyPwWLIlTrLt9DqvcOYb9Q0/wWTsfKf5zXa9tGx97yx/Dc1vHzfn7s2DXlY2p6kYnBbRIJuJsuCedcJ2n+YD7pTez8eIzgcP5vPHEikF1QGAHLx112K58YiBLFevXRtkhsgEfaNDSpQU2oM+uZfyJSO03AljVtrdJXtlOAGjXW3+UwAb7yenElAIyKA/gD4Dt1MzzL5EOxS1DvcwOLZkFwbfaXAONubppjFTXnZU5XJTBB2WY8q8sRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p02T5PxMb4top64XcJizzAH4T8Yw9I5E+zUE3KzLkYw=;
 b=advhcTrZTVJdjTJOqxuaA4aQFBklrM+4626VXFrqt7mHsa+eiCIu2B6A+7SzSszlbrAYYRsjtOT6RDniYrlbLz1aB16++azghnSVthNLzdFLPTJevHkNgvYsLMJbWLcFvrKVHjvqROwi5+0XSzChkMlzbHLXbEtReD1yPnzwAq5+mUXb/fDSpHggIsJ+aTkNiLnspKELeBJSnWOSeZ1gaHcblGsKxbXsgIM13RcOdFjG16UPjaIQ5C84xdoMUCPSPkEy4hLo8um5jpY29sXcb9ZGyCOuEKmJRrXH/aPtLRsAZtTh7mAx07QRVZHnwUw8yyJGK2xw6O/g8VTZhUhfwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p02T5PxMb4top64XcJizzAH4T8Yw9I5E+zUE3KzLkYw=;
 b=mRg1HX99KdDWzftbJ6uOKhvnd36AAobb8eTYI6tzKa83b0nGEitK92fg4LiMK7C3sV9qvZ3MDhfI5xqd+KCm6yjyPX4SZbw8Zca0r9M39kEMGMj8i+udOLz77kojTZAXVXDdyUHR2sQJZdMB0CIbhT1znW7Cl6aC84jF3/OHbJIEgahYkfbxSivhqoWAzqfPpQ08q0GGfDE+j5qDv0Qn1CHSrIVJVt/eP0BiCCp/KB8HxwvIVBecmtFqLr7Eo39pOycWKkHVuALP4OQcNhQINTKL1RYZDTUsV8o/mjmRpdJXFlMeawFg3FDJjrmcVQO6SP4KmKHeGAHaQmcn0IQSDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DU2PR04MB9017.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 11:49:07 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 11:49:06 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	imx@lists.linux.dev,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2] ASoC: simple-card-utils: honour the port number of a single endpoint
Date: Sun, 20 Dec 2026 13:48:56 +0200
Message-ID: <20261220114857.420512-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0008.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c8::19) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DU2PR04MB9017:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7757c542-ee35-49c9-8026-7e0cd4c53222
request-id: 649812a9-3a52-4b18-9139-08df5e8f4093
X-MS-Office365-Filtering-Correlation-Id: 649812a9-3a52-4b18-9139-08df5e8f4093
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|376014|23010399003|18002099003|10067099003|261009223027099003|261028144727099003|261102123227099003|261021135927099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	EPk1K+sjE6gjqy6nBMXEGoDyqZ9p8jCXhzgWVWxrneRkTpdn0kX4pD/8HFuL1GtHZ6touzXCbGmxjH+vwfhjvza/sAX9UXVW9CWLugp5cFnuFV1gdE5SLn4KWfUHY1yfIg6z9D+WEo19Jf68enzCY4DBehD373+yLOU9PTzPCM6r5BSVHQ8orccn4wMCB0h+vR3ol4Kv+E8Um2Hjs8OpDklbdgYbm5sWxb5djHtM44WkdDedB/GU4fWHbzwzeb30zU38j78eEjd8hydNQ2thOWk+oe0eAhBrqg/ZZimR64lJ0RiSuSULNHzTpqAxRwlayiIYxxsNIAmsU2GmdScNh3PWnCKvfYn7f2mHQg/o+Fs6U1h8cXcAQl0Ec5+YHmQHm2D+cbACguICRKE0P5CRGfM3PS46wPtvgp92ZRVwhUfhZoMVDvousvYqcYbipVM3/JedL8a1CO8F9HENrjn9tIa08mqDxkiwaymMh6afscx6VOeU2KTYHHH7tPXQ1nUW3moKq18U8XAkP+6Y8UIrjgdLNFhZu/N12IVhcbfWh4nJ2mNGTXRiQe60H1zhzu/2LJKS068y8dSmGJELQUAGaM7hW/A4cfKmKRVLGnUv48hmp23rFO4vDs22t0VAfIZ5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(376014)(23010399003)(18002099003)(10067099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P8O5rBcvE1b3/xvQ4djPWeLJlZduFFWucBxwV9ZdXsrLE8QVjPvXpLAV3eV5?=
 =?us-ascii?Q?TTZvxrO36l+DW1xQmVjTrcEpBCLzbXQ0EgCl0ybZa3zrEAzvOs9+dvaLXe/p?=
 =?us-ascii?Q?sjhmUAxw/10jdtq8cuguoqyXUoGJlHM7JFfjerSpgWXjASbZ82ttjALtmInf?=
 =?us-ascii?Q?pCrbnuV57u+K2sYT/qMnqjN77Nb5OZ2fEfaaMs3iBKd91/b6MRleiah5fhj2?=
 =?us-ascii?Q?Id874NUOcg7NDZ3hQdlnUQHrHCelRZyW+aFtPFwAc5y3RbubbswJlNcWveoF?=
 =?us-ascii?Q?yV+pOc+xk9ZaCl5814KK0Muyh6XqizkOVRTBNwSvRZyxp4sMNdxBbdbwbcM7?=
 =?us-ascii?Q?USc/u+nYek/JG2Ky4BKlkDjJyN1gDtdJmGQj6fodQXLqQI3trP1gzgCMUlNc?=
 =?us-ascii?Q?zJJq8KcrYx8GU51wQQOVbSz/V1esZCUaZ5f3a7VA/82Bzyvwv+EE2c+Sm+6Q?=
 =?us-ascii?Q?6uwxqEP/Wx9Tw+lrcnoO2RA0I7/tn7kFgvPAQFKLued8txOS4Ppy++qIbF6S?=
 =?us-ascii?Q?r4gILdBK1Ag4ObNvUJmgz31grU9a7bKyyNUoXpZuPCNrEFdDa1TUdtbpG+ce?=
 =?us-ascii?Q?dCnM8XP9X7qZoBHRXbsrjEQd3rvs0crBR5z7olR3Eu4mWo4cB1wMxiVZJHHJ?=
 =?us-ascii?Q?Jj4fjZSby7Yml+MpwZaVNTxvDYTRHp/ohLgqyEs/34nRZcUHsQ6KVVLge4Ov?=
 =?us-ascii?Q?aGrCw97ab83UapOHpH1dnGUa97+N0+cwha9HFDMHM3dMZizodlJYOYXvJ+nQ?=
 =?us-ascii?Q?QDAiyE8bAcUWZHfCFsj78PzdmzndqD1ibIs6YJI2pp8hlyZDY8zyqhXi7Alv?=
 =?us-ascii?Q?tUE/Q86w9unbDJOX0dAdvJ6NGv8iFaUBnNwKXGOaYrtzr5QLoGsWlufDPyry?=
 =?us-ascii?Q?1rRI+EmeIMwySXQBLIC9g9rcwT2HYQgBQY+N7QatMcBxLZucFsLdCCbNngsc?=
 =?us-ascii?Q?dWNECCJdRYly9Ff496OcA9xiAA5EQKNmTP4sSvpFYtS8HkpCVW2TPFE7X/sG?=
 =?us-ascii?Q?5ji6pdXSP0Bx2HIxQCpscxL0upiKPcOY384LHy4ONT5+2zMu9SHX+dO9hDGR?=
 =?us-ascii?Q?JyZl1fAhsoMgWZ7K6S5dheqG+bFevg+TKWU1aXLVtdfYF1hcmWW0eph+C3lR?=
 =?us-ascii?Q?bquZAPhQLsbaDMuYQP6e3ZPfBSJy7M5rSr4X04oMC55Qmj0QZfUbD3deAigg?=
 =?us-ascii?Q?Naxqbxp4wlNqBpvQQCLw3K8GCEgFt19d3HhxiYmH84vdkdhoeEdhuI0uXX9y?=
 =?us-ascii?Q?4ZRljlRnlKX9R88ogUeRV4chb/LgnVaI7zU2cPJf0TBwUpZw8/3nQn3vk2Gz?=
 =?us-ascii?Q?xz04W62wYooxBo18/YCNkNlUUPg98tgLNp8vrUdTf/M9Se4F7VZA8GxJ9dA+?=
 =?us-ascii?Q?p+8npYI+EtYzs6zbKkEnKJbtcBz7xEC44pwuq/ia/DU/6pVCxd7n3pI64mou?=
 =?us-ascii?Q?V+HfZmnCHWuA5FeLpI4MK8IeJYlGYw++fnjf5WrvSYTl4sqUtCmczhX1PjHa?=
 =?us-ascii?Q?tkMBpNqJiBP1Ab0emOI/kZ1H4WDNXbWpuuEKqW0OQ9EMRsK4VzcRRBTDH+MQ?=
 =?us-ascii?Q?sFwbNj+2VpCldQn251Vp0I5NPSB3mAoe7Tz5JHAT7dJmpvxscJS5GeLQrusC?=
 =?us-ascii?Q?TB5d9cYUAW1u9UW8jvb7nptZNGwRV4Tz3JOokNspki56xvLRr9H4aZs0hotd?=
 =?us-ascii?Q?SLBcRF61faRj0x8M131pyu2IKnPSV2PsQTQHRy34pGBU3kPd?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 649812a9-3a52-4b18-9139-08df5e8f4093
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 11:49:06.8739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W+xDUp6+1PyUyBOejUZmdGwrNBkMYceW0nBCRISGgfiNNLhcyaVEab8qUypxN/BDN6klmuIAaR9Z6fOG3n654A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB9017

graph_util_parse_dai() passes the DAI id to snd_soc_get_dlc() only when
the node has more than one endpoint. With a single endpoint the first
DAI is always picked, even when the port "reg" names another one.

The i.MX8MP DSP running SOF has a single port@2 for SAI3, so the card
links sai1 instead of sai3 and the topology fails to load.

Pass the DAI id whenever it is not 0, and do not report such a link as
a single link, so that simple_util_canonicalize_cpu() keeps the CPU DAI
name. Nodes with a single port@0 or an unnumbered port are unchanged.
The only other in-tree user, the i.MX9 MQS overlay (lone SAI1 port@1),
now binds the TX only "sai-tx" DAI that fsl,sai.yaml documents for
port@1, instead of "sai-tx-rx".

Tested on i.MX8MP EVK (SOF, port@2), i.MX8ULP EVK (SOF, Bluetooth SCO
wideband DAI on port@1) and i.MX93 14x14 EVK (MQS).

Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- Also clear the single link flag when a DAI id is selected, so the CPU
  DAI name is kept and the selected CPU DAI is really bound instead of
  DAI 0 (Sashiko review)
- Keep the DAI id in a signed int so a negative error does not count as
  a selected DAI (Sashiko review)
- Checked the bound DAI on the MQS card: "SAI-Playback" is active, not
  "CPU-Playback"

v1: https://lore.kernel.org/all/20261220105958.308603-1-stefan.ghetu@nxp.com/

 sound/soc/generic/simple-card-utils.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
index 2316ab3e79f18..815fc14c9d14b 100644
--- a/sound/soc/generic/simple-card-utils.c
+++ b/sound/soc/generic/simple-card-utils.c
@@ -1147,10 +1147,13 @@ int graph_util_parse_dai(struct simple_util_priv *priv, struct device_node *ep,
 		dlc->dai_name = dai_name;
 		dlc->dai_args = dai_args;
 	} else {
+		int id = graph_get_dai_id(ep);
+
 		/* Get dai->name */
 		args.np		= node;
-		args.args[0]	= graph_get_dai_id(ep);
-		args.args_count	= (of_graph_get_endpoint_count(node) > 1);
+		args.args[0]	= id;
+		/* a non-zero port/endpoint number selects a DAI even if it is the only endpoint */
+		args.args_count	= (of_graph_get_endpoint_count(node) > 1) || id > 0;
 
 		ret = snd_soc_get_dlc(&args, &resolved_dlc);
 		if (ret < 0)
@@ -1172,7 +1175,8 @@ int graph_util_parse_dai(struct simple_util_priv *priv, struct device_node *ep,
 	}
 
 	if (is_single_link)
-		*is_single_link = of_graph_get_endpoint_count(node) == 1;
+		*is_single_link = of_graph_get_endpoint_count(node) == 1 &&
+				  !args.args_count;
 	ret = 0;
 err:
 	if (ret < 0)

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0

