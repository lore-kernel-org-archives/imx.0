Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797808786;
	b=4+e39fP05FVPYqo3QiOUh3EbVYpogECmPuWXOz1EGxDxYZZ9At3cNpOc1NhcUSg58K+z
	 VuA2WvWPBxM9NViaFYARDeORDqmxwqk/JSeZ8hCG6PUjwbg8p1zOxkefe5tRae4MSiBt2
	 Nx/F3iHC0qA9oMboTBnQAZf1ujLRlMSUdt3lF5SnGiDvcjQNuSXq69leAmY7iBrjjnOTd
	 /il8Y/xBpPpeE0ACwCrai98F+z/6TOfRlsujXe0pSyJlXxcZY2wcf1ujxQj+00q8OLkW6
	 fKMrZB58N/Z5DtpsvDwBW0sjctlMpUFa2pU2KtE0ntbbtUhsK8CrSnesovK4nBmIF5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808786;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=njHYyLARpW9wuEHYVbFIeeYDsFR6wx2M0XGvKgVgzno=;
	b=hLSZ2AMKYsSoZzkxQ6LEOEJRAmZbwfnw+gjYa47r2cDTAePYg/wHKb8EcSoxkEC14oT3
	 eiLQOw89m9KYibF9xdBm4T5EvXoqNs00Mdf3KTCabD1srO33xSeXDPG8zr6JwzZC2/Zzg
	 YTV3iQ4fMruzPZ84I/R95sa1KNid+6ABkolk4C2UYiUrjV/5aR7QhbdY2wUgOYwawT6Vj
	 x/jLW4OslNjOz2QQQBiNFO3LDvTVipWmS3eTlKqF4UdPXdzpKQ1lsMs03wqFnNbhZKS9E
	 yPikowRxpyW95zX9hG+gqR70zI+UAbY6IAUkfilEW6SQhRKOjOjvBqfOhjKZax3E0hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dQFx4v0+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.23
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011023.outbound.protection.outlook.com [40.107.74.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2E6606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 23:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dQFx4v0+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9mVaUc96VYY4g6/icJPb+cNygtt96QbknVvhasjPSxksGxN9bEejzFR4TqWZTVpAwzK4wsF4+Qi65JtO29/c2DY8lW5cEY0TclR7CwfpuNKHM5QausVkKFr22wKVTabYYDE6EtRLioEof9IO+x8Fh7fMGmuYVIF/eSoc6eyvB/+uMEK8oucLS8lFiZzblNRFCDJT31ybCpwXrcmAtOC5aqlO3zixUqvlUGNvGycXPwwBMMLRyZPSi4gZUhlb8cIz8x90fuv99tQGYg696dhfwcGLwyISpkr8El4Rdy5Zg8wIhMvFNOtcEYqYtsDK5psWktKYCZeFnnw7qTg/KWUBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=njHYyLARpW9wuEHYVbFIeeYDsFR6wx2M0XGvKgVgzno=;
 b=TojqIYHdKiIFmHlxTEbbYXev2s6kW+3FgCYA0byqpH27rJKsYXRcVEY8xxcpqcWYvfwmOXJArsokkiJqaPac2OqOSxv/jr9nPv4KFkxCo2WShOFKXixVc76Ose4KgWtGqopry92V6HLeRCMpqYI+a5AeDwWOa1a8PiaAbvcQakF5dIY1svwLqjC3Nd05UZUU+7isDDaHMUJPcBadjTaz8hLm0wuVvQbiIyJmSlC8ldOF0UXSrqIhGMcAuUn3/w0TTv7+COshKrS9IZO/edOrjHWrBIKIsZ64dgicFA12Tv2A7t/HekYRJ93WEuBIv7bgkjmSLgaueJdleM08nEfUPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=njHYyLARpW9wuEHYVbFIeeYDsFR6wx2M0XGvKgVgzno=;
 b=dQFx4v0+YSvDZkunbs6ljrxuy8YqJQ+d4PtmkP7gCcDKYYoDjSM5fUoG7TpFBsdWLp/MD0JIh6x3qfxqotH5esVULtEk7cWZFQ7Yx+M8r/YEUBRUN51odRrGcTipe5FxPazyPVUha6RirqT/kQ7YlkdIk6XDTyA6xNKyrWo9owY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB10180.jpnprd01.prod.outlook.com
 (2603:1096:400:1ec::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 23:19:39 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 23:19:39 +0000
Message-ID: <874ic7czg5.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	imx@lists.linux.dev,
	LnxRevLi@nxp.com
Subject: Re: [PATCH v2] ASoC: simple-card-utils: honour the port number of a single endpoint
In-Reply-To: <20261220114857.420512-1-stefan.ghetu@nxp.com>
References: <20261220114857.420512-1-stefan.ghetu@nxp.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Sun, 20 Dec 2026 23:19:39 +0000
X-ClientProxiedBy: OS7PR01CA0081.jpnprd01.prod.outlook.com
 (2603:1096:604:25b::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB10180:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f64eb94-d6ac-41e6-a4f1-08df5eefb872
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|7416014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lRMnx53NxA1BVutnIuyrklyEnuztd2XTzo01feE5KQHatHHh1WibDi6tEVuID/5xWbwRgSvrEAocX6nehds280G7D9vLri4kHYcTmRWNffy18qctkuqcHvYsZvPsEP60lLGVlXvyfTnxYpknDrmGA5R4qEGSd7zf1vYcefqdkd+5/meE3XL9LW4qcCSzurujLtFS7WWiuG+YqtwGHzVB+thdI5HUkmyPYowFawGisGiotY3qkn9vfHL67zS8v7HzFpgPk6EKH1cGPZ2KZjAlZJlO2oHcWemK9R7mrsi9URIsg4tqqQWGPQhSebnuuWh92QP7UwF7mQFoApPFCz6g24ZUNIzhVC3c5Xo+mfUbRhMoaBLhwXEph1SA3z/tvnjHWmkKHwzbYe/iPT2S7xnZyUnpmTX5hQkHGk1vjyVssB1PKdK7vPxieQK16VCpQZZEscchkKgxD3HZhivmOlEpzeAVjhkTq2Hk8FqWmyZCThtFlLreja0YLTUNXUqTZpVaE5KqSmbO1lwEqYDJYycRSey65xY3ScaG+VxJmRWS4hoy92k14MKgiGYkiXINniI1KnnUH960DccuaeXFPO8Mtl//LcRwTNBuPg4AR1stRES1nIaANWjnMdH76bFh2s5SXi/y+iFjTiOFxoemm6ih7yru3pm51Nc3AGNjkGocXfSROCfp88w+lOw/QneMzhkaZgEV6FtHKlqcwWMrQDMRVYBm+dLDA0WxqCcrsDmNYHQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(7416014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?76bEsRtf94X/LkOYwbLbcIq/m6vP8j4rFK+8fBiwNqOVDOG9S4+fektBrJk9?=
 =?us-ascii?Q?t2y0R8tUtJKsbViAXf1wALAt3+DKGNXT0UW+pW5NDw0O2OzejHRidoDlpMz0?=
 =?us-ascii?Q?CgQRKuav9sogNWzyMF0EK0zTk5jMFcc03zitJ6x8llFbiaflUIYMYevtxhPK?=
 =?us-ascii?Q?3anA77et//lfiYF0jGiS6olcm/lBJbqvbzo/uxQVzeVmIQrC8SRCK42tFu8J?=
 =?us-ascii?Q?2HfIHaeOBjuOSihI4fut212exL1d5s1jZTlKqXslku8TJmED1QOhHh8B4o1R?=
 =?us-ascii?Q?+47/qeDZi4FgNWvoRKyDhFtdioFURZGBYZ1MzUJU0Esmd+JfXX1FWdPzsc3o?=
 =?us-ascii?Q?ZMxlqkeQTOXss3CCLzplxkvtAdHcc1t03TjdP/2P0RJaiFz2R4rB7MBE+5Fg?=
 =?us-ascii?Q?KgABfGSyu+JkldH8J25lvRxxL6bg+wkh59rmqCsE1iOTvMTZ1DqjAz3kacBx?=
 =?us-ascii?Q?2BhZ88b6kflbqPqOQKbzU6bhJVQhVAsIJtWuu9D5mRGLhKxNHXnjbNP9p3WR?=
 =?us-ascii?Q?/Cl4inPNZ1t/Zg8ZNoWw09GLw5vo3oct+bb3F1ehdgqJnyE6z3tqLU2U2mEh?=
 =?us-ascii?Q?TcaYRmWkAwLaDrATw7VU7HN2Ws0Xlli9war2JQMK+bcjiH7WqjP/hJ6qzWA+?=
 =?us-ascii?Q?6lk9spY7m26X+CdY3ObRNG+4rHfi30ir23Trx9EANCRLLv9ceVXbUD1roEHV?=
 =?us-ascii?Q?eqMNQmAlV7MEmJUsPNR7VtMXfvKU86Q2sHF+TNJRDe7hUoxn+TTJdpR5vxSx?=
 =?us-ascii?Q?RI/eFD47QhUlnrFIQrOs9nUgkA0QVwQLWXswP3OTdf6E/CIiV20Ik9RCrEPz?=
 =?us-ascii?Q?LdZvI0gyhsQMI8TP2vczvV2Dv+uFtHV78b/z6KM9jxSCCXzp7ZnCEi/u2dYC?=
 =?us-ascii?Q?+VQ/nZEQAHSRkTAtDqEHDgLUTwTVdnpSePIQveqzjosrcH7H3al7d/JlpNgG?=
 =?us-ascii?Q?iQDyaotsX06OUccleZFLac9emMVYPFxZ3YnBBwjXHnywBQpC1P4f0ZjTb3QD?=
 =?us-ascii?Q?ukXb8eM0ixLWRnHV820wgzXwPDApamJI/pCwPpQTlpkshmDYSNQkqMiwzA2n?=
 =?us-ascii?Q?Go/55mYjojqZnutjs8YNH1MFZGYGJmdhnhOLEzsQpEkoh2KN79V8ydqGh/1d?=
 =?us-ascii?Q?C5kmEKE8I3zCcdlFP6+YbF+6+GG8AdboIN0IXACtfiGgxG/qETyQFXQhNxzT?=
 =?us-ascii?Q?KzAye2lti6JAWtS4wOKXe956akKwJEldCbtmPHg1bpTDAbAjz9GBXvKWfW0j?=
 =?us-ascii?Q?MeqGVvG8HPyvE4+KPTxRGL7GuWxXnilBL18ebI4y+a4dubOMX37O+wQk6OBj?=
 =?us-ascii?Q?Eubm/sZy4C0q3bOjwX23WmibQ77HQsrofz2F7CZLEqiAcZiguleoRmpTQRfZ?=
 =?us-ascii?Q?SdaSZwFAwTnABCaNc9Zt84UDvmNaBTZGu1N3bzcWpZgdw//HnUh1U83mcpbP?=
 =?us-ascii?Q?E/clO56L0f8srVSAolaQ2S3hfe5+ey0hjtqywRq78E8ulqgwsYJOfTK/Wt5K?=
 =?us-ascii?Q?Pok6m6E4QOPfaKDLQOPGaDMQd70oQXZ+rD2w+Ugx5n233MfHRP72aS1IRHpi?=
 =?us-ascii?Q?0sbsXKWZDnBqRQgiCS8T3IhuVd5ObkjxwlJQr3GOujhcQjy39BuiKTL8cHVd?=
 =?us-ascii?Q?jaaru0foqjZfX6B1JZhfwMB6ayKiyZsx9dnGaw9ZA1FtpN3Jck+8mJtEIhsW?=
 =?us-ascii?Q?a2IPa989e/TH2paev++AkAuzniHbUAf2qKuw1mMDyZgkWICtSc+9hwiqIg6f?=
 =?us-ascii?Q?aSXLaeX14ICWd3VVY2q2F9NwC+PLilA=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f64eb94-d6ac-41e6-a4f1-08df5eefb872
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 23:19:39.5681
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 72LPgvlBDTgLnKATJQGI3huDsIaicegTfXnVW36o+po0T+bjJpLRAsUDCNrNCMgLodEjF9PDKK2r13OZSUrxCWBqklyZbH33aSjCSINsgqDoNQDQFpZOYszm5+vFscqp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10180


Hi

> graph_util_parse_dai() passes the DAI id to snd_soc_get_dlc() only when
> the node has more than one endpoint. With a single endpoint the first
> DAI is always picked, even when the port "reg" names another one.
> 
> The i.MX8MP DSP running SOF has a single port@2 for SAI3, so the card
> links sai1 instead of sai3 and the topology fails to load.
> 
> Pass the DAI id whenever it is not 0, and do not report such a link as
> a single link, so that simple_util_canonicalize_cpu() keeps the CPU DAI
> name. Nodes with a single port@0 or an unnumbered port are unchanged.
> The only other in-tree user, the i.MX9 MQS overlay (lone SAI1 port@1),
> now binds the TX only "sai-tx" DAI that fsl,sai.yaml documents for
> port@1, instead of "sai-tx-rx".
> 
> Tested on i.MX8MP EVK (SOF, port@2), i.MX8ULP EVK (SOF, Bluetooth SCO
> wideband DAI on port@1) and i.MX93 14x14 EVK (MQS).
> 
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
(snip)
> +               int id = graph_get_dai_id(ep);
> +
>                 /* Get dai->name */
>                 args.np         = node;
> -               args.args[0]    = graph_get_dai_id(ep);
> -               args.args_count = (of_graph_get_endpoint_count(node) > 1);
> +               args.args[0]    = id;
> +               /* a non-zero port/endpoint number selects a DAI even if it is the only endpoint */
> +               args.args_count = (of_graph_get_endpoint_count(node) > 1) || id > 0;

This looks good

>         if (is_single_link)
> -               *is_single_link = of_graph_get_endpoint_count(node) == 1;
> +               *is_single_link = of_graph_get_endpoint_count(node) == 1 &&
> +                                 !args.args_count;

I have small concern around this, but there is no specific problems.

Reviewed-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Thank you for your help !!

Best regards
---
Kuninori Morimoto
