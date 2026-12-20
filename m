Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797764417;
	b=V3G8fvmOiO9QXsovZx1jiSTK3CiqJD4zcN2ml96RrEGTWSofccXo4DI8k9zhqP61BURF
	 m/r4H3TuQ14VZm0UbBeVGVuePi/vsTuvg/uCyPwInr7qn8RE5C6Tn1Ax1HIA0X8Hcv1Cm
	 F+YLZCngPUwUNigGckuH0GKD12F0yeZL0tqfeCVARnrzadbsYt8jvgXmo763RAI/jLkVV
	 iKcSoh4kHqNZjKHopJb64g13XvpSqNhJzASuTmJgvbFEy9E34LESBNr1f3Xbv/M2cYLMS
	 4Epwh+r1un6CJUXlsg1ir8xsWNm+WculgQTnbpOnD4hlc9hKcGyVvoitsRNIIk2//Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764417;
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
	bh=h0SO/uEtG6hOkdvdqn4CsbVhushP+4ODg6Mzhq1FeuY=;
	b=bbTlb3/5gQUeZDHcagyu1njB355UmfxUmGkZD4d3sJMkFIgC70fwNc3XgdTtCVB+N+Lr
	 Oll80kI9tLJJJqdd1gS92yjN2Po2wT6PtRAaGd9c4sxJgl1OvGKssJGFO9ulshAp6WFGQ
	 PG9OPj0bm8aqA294S65fZpCRr9HrxlHry9XCbElyFZze/EfufvN7ZOmxyJeXpIFsJrp4G
	 jOOG7pyiJy34Ae2OwBVueQbGsymt9Ur84wJ7TsfTPYgEmSP81OiSIL/rYD3SVdzJorWj3
	 1T+ocz6pdEA+o8sZoiAO2UsBbhLNahMQqWzsbJ2myrgfdAVi8NubssCTVsQQEC9QFYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=CxtGSoSU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.11
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012011.outbound.protection.outlook.com [52.101.66.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF66E606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 11:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF66E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=CxtGSoSU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lLLzcsLYVoGG1r2iD5TNct/cdg0JEwCURFtJZuvfeB21xyrHxtVHIga3u5xGqDSvrfpbhIQqQFqP/P7W+LCsvXAFRWMRg3HL8v9C/4Xudw1yap4N32I9yTZql6onpOJQu/eOqpXpQdtaQTa2FueqvSg793748NoS5V+s3ugyE+YHX5++9iSf2PAhPWH7vMe6hFXSCC0AY0Z8+Mng7UAqdJ2VB0P8jClebM7ieBVmlgn9DGmCGmJpsXgj1j853+3w3dZ8XS/DmYQAcsVNAGSDE0TStUQ/fkT4U7KdNF6YLFoiYtBTxLeStcATeMBbBNrrJI0OnYgkFNtVXB/pnPM7LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h0SO/uEtG6hOkdvdqn4CsbVhushP+4ODg6Mzhq1FeuY=;
 b=xPQcX3wPVRE5GZ7TfWvI4HJf5pmKySvh+fOGPfJK4m7s0c2Ce7MW3AlDO9JV35khCCjQkdejLYZKORbV9bOWLarqPUpP00v0WrgpAQu/BVzsxRFzJuO/Dt8AMOt6Rrs6VmXt87RR7PPzZGv0gCovSc9LBQnxJPWvowQ828FVS2oP9WcunK7TZkk55+BghN6qF21w1eSOz93zjV00sQPUEth2MFtVLSLrEx0F618BLjtj0eT1FHEpsXyKxfInj/7YQNPXorb6bVmYT142B9/8v1/m3q1W6zHaRDt+dhj1rCn717cJ6Ywq0FtuMqFDf8P2kvJC1ItdmAyd0ZQ4nPplug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h0SO/uEtG6hOkdvdqn4CsbVhushP+4ODg6Mzhq1FeuY=;
 b=CxtGSoSU2VG1jw/zEbHM4oDZb7Xmo7fXHR9+dL6kc11UivAK1XfOFMyEYqO5qeA0Os2ILW7Tzg+99WpLNbDkEqlGVU9ikSr7XPmkg0Rw3N1Bs6IhSWbap72rgAmrRvje+BilPJUkUQFFTIRpJycrDuiXJwU5CeAnOMu1rwNe5Ks1MMOxNVaurnL12Lg/Z7EHGirrQ3D865rLXgYCB3w6Y1+hzbpE8wif9TlqU1yHy/6ZZFgXZGhDSROjhHF3CvDdr6nQA+XBFu2yfBQLNIERP0GZR3Xm0SAnPlYDZrN8lFI5zLZoQIBlXZspMB/GJKBqru7VBwvZ4t5lSKg/mYBCYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by GVXPR04MB9758.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 11:00:09 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 11:00:08 +0000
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
Subject: [PATCH] ASoC: simple-card-utils: honour the port number of a single endpoint
Date: Sun, 20 Dec 2026 12:59:58 +0200
Message-ID: <20261220105958.308603-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0191.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|GVXPR04MB9758:EE_
X-MS-PublicTrafficType: Email
client-request-id: e235c982-2f6b-4fd2-a568-5b9c3bbd4a35
request-id: 3cda56c3-8bcf-4b28-6591-08df5e886949
X-MS-Office365-Filtering-Correlation-Id: 3cda56c3-8bcf-4b28-6591-08df5e886949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	b5OLiADSba1UdRGvR4pLugoMz1ukrTfJK7NuefdJXY0A7VtS498PYerzuRgeEDHndUS4C87DD2l4jQu8VaDPKrg5xDnVdKk/gXrg7jWncYnPs1+aGfmPNFT0bXcs1b1uZVupCMV6P9+EjZT7p2MoYzIWGLP3FugL7XHbc09OdOL9D8U6G09fn4BpfZznLgoYGAX5+tsdSbY+CR7k/PjjsRmBBl/oedXNSb16xR3XMYmvp8S6ok/ML/Hf9eh2n0XItFv2UxxGry7XPxMYmxMIZNzJ0ONn2el98JlSKIK7lJMgUs4YveTEJTxsKLen0lWyPsf7mC38MtpwgkHGymnVFvs7DkXEAX1YLKUWEh+OhGrwZUXQuhHy/DDSvpFUJM7PAVzlJTxwfwQKyKm9wsKUyABaHu4D+8SDcwyHviPNcj8zsQJm+5nNn3Z6x38YR/fZa8AJqqdtyoiadGNmQ03RHq4L7IazecOQn1chfifqDLW//MBE3hozPBUIYJtjrU0xkVFcJzZRPeCuGmlCo5W/UvDXOzKB7ubjOxUAgvynpoVQKu2Wkzwz3ItYpp3QZE5d8YIPU7zMHPQTzaYOKYWCWkTwpasVMqlzxZ4FUEY21ztM/EFVVhgIjDnjhQ13f1q4pCxc7/pcnWPG5SsQB0iPjpanZm9Ilfw/74QQh33GZ18=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Npyej14F6rm6OI6d8gb0sq8Cio1XfD+8YRRMqBzull+V7oSxiPAeOzMqZgkw?=
 =?us-ascii?Q?Hfg1uMKTNTuZc2WXKynqSFI7C8o/lS+J0zQ+tPa+Rg+auN+QsCVHRphJ5t5Z?=
 =?us-ascii?Q?K/coYyTtguQMcDwqWO75n13BRo0dLY30xq5DukDOat4vPj8MdzbnTl3Kq/dK?=
 =?us-ascii?Q?kNJ/UlwyP4hjFo0kc9SwFHvVy9JwE0br/CnMld65ksz9hq3ZYCwQTSS7mred?=
 =?us-ascii?Q?40p4uCEOPHN/0nF/QFhXj5b3v49tNV6OGgMifpM7opaOmPcNUmvW5kzNrxNw?=
 =?us-ascii?Q?j47qi5KqIOts3nrblE+pkPI893PdfEzSEkp900NDRC9W1bj2neU5Si0orgdB?=
 =?us-ascii?Q?qop/PGNJSqE5AwPefYS9JFGVH0pUrL9DhfrKVm796dTLg6iwGo76KpHWDs9A?=
 =?us-ascii?Q?Jz5gM7NBNr+zLane11zb+tnkMQERtKoA2nlXFXiS1v2SDhnykE4PlxBhOTKG?=
 =?us-ascii?Q?8wyN6MLazJCjYzhE5yWAOohNB8/i7yp3UvC3Q55uDYOsIHjI0IohZTAEB0wS?=
 =?us-ascii?Q?VddUwIV539dyr2slMN7TFzHfPXOmT5UxEJfeWss65ulUF2Fu2eUVADrR0Y2z?=
 =?us-ascii?Q?DuHdCrgz5YMFWURB39OgLerm7gJy0YgEzz2FrxUBAP3RZXFe/b6a7WrbobMg?=
 =?us-ascii?Q?dFwzXAMZbuZXvt8QJkN3CAZb3vO+9mIIi8pdy0eN9hDQ8E1EKScSoHrzInXR?=
 =?us-ascii?Q?BK8om5X7DJz7GgD9in0sIBmJa+sqyzBsL7xqxSIDFNsqu7KhvQfncNqqMVeH?=
 =?us-ascii?Q?FBiuAZcN1nLquj1QPbxH+OB9074qpsEuZX5Jywe0H19tjSNz1D0G4TMb0Gee?=
 =?us-ascii?Q?nVfQcgc1wyZ8q3WN5yWUswga7OjEwq6Hj06PY8YfxRUXidSNn8X/5eZBiKQM?=
 =?us-ascii?Q?RXthVQ02v+nbBn9klthbRG4WvpQQv5Rr8hQHuKBXCwv8Mr18yB8P4qMS0CpT?=
 =?us-ascii?Q?ahSigvjQaCk9NKhktCbDIo1mMxkoUakXcQAdX3Ls6uidan05EypwdpwPUG3N?=
 =?us-ascii?Q?DU6BVP+zeacnETs8O8vrwaQWxJQzS4dgjJBDZJgr7Bfnjw3p5Voh320ma7uI?=
 =?us-ascii?Q?EXrV2NtzAg/62VbNzRTANWIDGJBHYFow+Vdow6qnyhzOBnT3xHGUBnJGI5YH?=
 =?us-ascii?Q?v12GtyS4k7mk1DKM06SAB0WNr67E0gsDD3xXhD2vrJpc9ct33eDl0kQp8fcq?=
 =?us-ascii?Q?JdPs+kFwubjfzLfLWFM1j4JhwssxoiveC0VbRXfU99Xxpg5ncs3kL6I471vI?=
 =?us-ascii?Q?HoqXHuZxciwm4GqS5ns8yrZN7xCfhdGXOwW48r5N/Oy9/y2gqy91DYZHofxr?=
 =?us-ascii?Q?ELP/+hf/nNSBHKy2rzU8l1+ZvnRcC4tohYb4K9SqSm45kMLZc1qqOAipNm3Z?=
 =?us-ascii?Q?vh/wUfdgNjOTiqiz0CI32/9pPrJ8DO32Z93mE4+zqs+HdFZSQy+XSeEOn4Py?=
 =?us-ascii?Q?qiNPaj33UT7uLFeoQ6gvEvaBGTtIR+v2qF1nTtygiEytEMzwbmij2xc9B6IS?=
 =?us-ascii?Q?HK+RQ1EZCiTIECGLq+j0qoUKwTbk+VtuHPe93zfafnouNcBsy7PmJiFYiSed?=
 =?us-ascii?Q?n5mTOJZ+u/5pDz4WwVPhMfDqPQLdVDD21Cbq+d6wn/Yd3/bjzwben1oedGgt?=
 =?us-ascii?Q?jiQXaYeAM4WS7VtpAoU35QXCu1kpOc8SMXVd4I5tqA9p2j8BmFd2+vKPcTQ5?=
 =?us-ascii?Q?Uydh4LVBD7Yar6Dlyl4CWmN8SaaFTAqoWWRcXPQ4eUSI8ercrqo+ljSWCJbx?=
 =?us-ascii?Q?0Gtm4wXIFw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cda56c3-8bcf-4b28-6591-08df5e886949
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 11:00:08.7384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1l2yKXZpVZn0KKgyUPsAJzDLUxoV9qWPRbKcudf57fmJy4wBqOFvcoIndexqJD6c5prrfSSbJaGK+RVIhIAFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB9758

graph_util_parse_dai() passes the DAI id to snd_soc_get_dlc() only when
the node has more than one endpoint. With a single endpoint the first
DAI is always picked, even when the port "reg" names another one.

The i.MX8MP DSP running SOF has a single port@2 for SAI3, so the card
links sai1 instead of sai3 and the topology fails to load.

Pass the DAI id whenever it is not 0. Nodes with a single port@0 or an
unnumbered port are unchanged. The only other in-tree user, the i.MX9
MQS overlay (lone SAI1 port@1), now binds the TX only "sai-tx" DAI that
fsl,sai.yaml documents for port@1, instead of "sai-tx-rx".

Tested on i.MX8MP EVK (SOF, port@2), i.MX8ULP EVK (SOF, Bluetooth SCO
wideband DAI on port@1) and i.MX93 14x14 EVK (MQS).

Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 sound/soc/generic/simple-card-utils.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
index 2316ab3e79f18..641e4bc009fbc 100644
--- a/sound/soc/generic/simple-card-utils.c
+++ b/sound/soc/generic/simple-card-utils.c
@@ -1150,7 +1150,8 @@ int graph_util_parse_dai(struct simple_util_priv *priv, struct device_node *ep,
 		/* Get dai->name */
 		args.np		= node;
 		args.args[0]	= graph_get_dai_id(ep);
-		args.args_count	= (of_graph_get_endpoint_count(node) > 1);
+		/* a non-zero port/endpoint number selects a DAI even if it is the only endpoint */
+		args.args_count	= (of_graph_get_endpoint_count(node) > 1) || args.args[0] > 0;
 
 		ret = snd_soc_get_dlc(&args, &resolved_dlc);
 		if (ret < 0)

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0

