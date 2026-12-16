Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460768;
	b=CfJxqpsXrJBgcdm2YHdKj5JdtPm1vi0sf+pnaKmnVRBun+k3HvFUBC0QQoLHbYp+8LrQ
	 EjJNcUpgX9g1JD+EaJQsjAsvrZxKWdIYFiikOEpMHGqfMZkZrE32osgNN+8TTDrZHSeNx
	 rQgJCjAHb1XHf3oxIo1RH4zSWWq0Ri0nrd/UhyBAdpgl4z/PuNyMOT7TpVnKqDvKCjk2V
	 FD381A1szxAf03n/q/DdLUsWllIAZiuzkn2PInJXoC9NOI/FLmtTYDyCVxPL7JTrEY0DF
	 E0hMHsP6SdlHjuTy+uQzMy/SZYoDUNzbgtbyqe+57em6YqfgdPkCnjobkOVdloo7pZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460768;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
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
	bh=L74cfXIyDBcptoYZ+cD750PRwvajooavi6ld096WIoE=;
	b=NY8UX0tWukXMiU9DQjxoek48P1GG1yvSJaa7YDk4+46A12kEP6+QfA78wjndKjPT+XdK
	 SnH665kEqnSxhOP+lAyc83nHg+E0kAjsTM6ZKCJKx4+bDMQRDhAWWuPvGDxL9E7795wZt
	 lSWFs13o6LPdKgqlYrdq8OKlOr241MVSvVfrPlVVLzv5boe/AIvnyzGTOjh1eqP31OQrB
	 8PpeQTfdfy31CsmotZywpR56LH7WsHfORCK+5agpAsmHDeCZ5fy7XUps2YrSTM0UdmLa1
	 xLC/kVMqWWYdrhQHPaEmtvPmcGHd7RSW/uYuULKX3UvFXa3k4R0MjpuNRHYuBsTc0uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=eN0q6Hfk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.47
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011047.outbound.protection.outlook.com [52.101.65.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA33606A320
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 22:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA33606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=eN0q6Hfk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=siPYxwH8np9s/cgnYv4U8LfDZNKBOZxZoCqEj9SBxeEl0uPN80jZNycUpJKkZmZHGuUqSRfK4yFwX7fBNkGY6TJ36CoGpcwPDgjQy51HostjrhuBQM+SwoPS0H7swPAjunmD1Com7Fw5ksMhShqwvvPrxes2kT91KzGt3qbFqzVzqrpnfSedC1xEZ+Y+kDoReRLYL7A1OPEcXA95Ewitkwmh8lrMGc0VixpO4yQWbwl7YUoNg2JDCMZIMSbeIAeLLku7WnJPe7Tzz+vi+fv+1KgLVi6kC4s/ZMDpJulKzQjKF35kHc66xjK+LSNR+JZ59PcdBM0jn+6Vjhx6fNeTCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L74cfXIyDBcptoYZ+cD750PRwvajooavi6ld096WIoE=;
 b=J4wciJtXnDeT/TI1ypNXVPndEVpiwQ/1bfIctK+GON0aH0TyH0Lnp8386AgJOK3qGhEEa6p4L2vVN/gLxrYasVZ6/+keKzomGNrJodydanvMsKz9EEmWMQA6G1iruKet53SucnsfWXgDNOpuo5ZZZW0Kf/IYhzPVdE6CQVyvmgsg91whkST3053yqhuB0dv3V0RuCCCcYeb1xsinIWRu9LORBhk0LUCbDicf+5n+zuCjTLPOASQHKAErEAwHrwQK3zODcZ+UFN3rBHhP8/NBB4oLSQuBBpo/JrajHL7qW5N9/3aocjLqI1ZtlCbp/NWZrdzyoLFaSDvfCc0tClpffw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L74cfXIyDBcptoYZ+cD750PRwvajooavi6ld096WIoE=;
 b=eN0q6HfkwHLnhbf4E66ZDStk420UQ4w6xzogJig3L6y6wkv/gdOY8F4p8TEidKZijpI5JpibRBqmYocq3+VGQJFNW8z/FiBUL76WZ1B9+PdR/6WBDakwmDIOkYEt+vJzorXtBVT+jpFiST765FLxTf4mro0FFqzQnU6qXaJwGIYW3nH92T3TZd1SgvIMUUrLEFjuCtfOqwvZlaL4dHIkszmPINH5LSNSwPL37pq6wLoS98sUySU5cwos7MpRFTJ5/746zkPD7t7fVYOee8ptphO8tYXsOoygM8/VlV7hPtakq0DKPK+9RItU54vcJ+0+jFNB0P8rEYbYh65dicZI1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by GVXPR04MB10778.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 22:39:22 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 22:39:22 +0000
From: =?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-sound@vger.kernel.org,
	sound-open-firmware@alsa-project.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
Subject: [PATCH 0/3] ASoC: SOF: imx: add probes extraction support (IPC3)
Date: Thu, 17 Dec 2026 00:39:08 +0200
Message-ID: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0289.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::18) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|GVXPR04MB10778:EE_
X-MS-PublicTrafficType: Email
client-request-id: b89453c2-1a00-4052-a363-cab1969dcaf3
request-id: 87cd4b20-f588-4600-e392-08df5bc56dcd
X-MS-Office365-Filtering-Correlation-Id: 87cd4b20-f588-4600-e392-08df5bc56dcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|19092799006|18002099003|261022105027099003|10067099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	fGcIVIAGaJqc/hwB2BDwYWRHn7PzcpPMKsfAqtIzXiUR+2L+GBWPdoVPiXaHOxGiOCNV2BfeVoByhznCgB7Iuxehc/+gcK4+Vjj67rEPXO2SmEQEX+1L+DC6thkDmXzJ59q3ut25DEMEwx6SUUpKSIQzPDtiY1dp6orhbIKi9FvWCTBo/HkWwrPzfmKOFWBnnZjXJMOF5cyXX35OSEvSHG8DvQnv5PrRBnw1AfrnoruRrajECueKABIsjcfJtUbih1qQ17eTtNEU2uUHZ6av9cvOFSNy6LLTofWCNi1Or9M1WB7ofDkJo33zBxFTYPvWHMRU66k65BrtkOmSUG9coxiY+fgYngw4zRIKOof4+Elh3b+xEp7wKjvoCJqrrWDzbet6QPmJPo2gaX8ZSTrWT3fCtKYWs/Wu4+t3FexmTs0RLzksk/0Frlsd6b8EKyGqPaPREdBhqi82lvbDCy+W/5OAZ/WZvSqIcVi0EyeufjBSI9+kzft251Vaj3MzcxkYUxy4oVrO3K6GJMFvTtpRuyNQIfQo/hfW3XxWQHTqYiYTA43547xa1QjJqAhKh0O8yMKY2CVIg4YTtI3s3Nfh9Fypcab28ZQIMzv3Ge1wRttrn0dpLcbwqho/W+nkFicjnBAZz1EJ7fIgUKv6Ipf9HD//5XzeiCaarm3ZadlPHWg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(19092799006)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Uk1Ed3NJVmtmMHNQMjRIS3Vzd1Z5bTE2QkdqaXVMK2o3YmtJU00vMGlGSVBv?=
 =?utf-8?B?VzdGSGg3L2Y3R2Z6NFhkMnhMc0F5NVhDR1pKaEhYWlBCQnVPUkxLM2ZYK3B3?=
 =?utf-8?B?U3lvbjBJZXEzcFk4QjFZdW5hSFM2TlUxWEJSaHJxUUF1REdySmRaVEl5Uy9C?=
 =?utf-8?B?RERUWHUveDQxTSszTStnMFljdTVWdENXcm5veTlndjlJa2QvOTN4WWRBNFhi?=
 =?utf-8?B?Qk44ak1NWUZ2TytMVzVnSituK3htTGNPcER0djhMUzg1b2Zpd0tzYk5VcDZH?=
 =?utf-8?B?TEIzaWg5V0E0T2Z1OHVaaFpRTncyN3RRbGdNYmlzdjhrZWNKVWxYMUcyUWxo?=
 =?utf-8?B?VjFGUmFTK2orYUFPeUVSUkhvRWIzak16Uy9qWDVGUktFU2d3ZVVYNXBtREZH?=
 =?utf-8?B?YXdaL2lBS1YrK1EvbjFQanVCbEpKalVxaEdnTDFuY3FHM3hsaVJObmZwcFVz?=
 =?utf-8?B?VHBqcjd4TktYSWVlTGd6UFl0bGM2aXI5VHFPcjdMUDBDbnZBYk5GeXgrL3BT?=
 =?utf-8?B?ZlJwZGhrY1htUlg5eEdWMUY1MjRDM1AzcEpubldpeHp5MGJ1Y2hCSzI5dE1X?=
 =?utf-8?B?K045dGovS0JxS01HSUhQS3hNdm9PblZiRHB0RDQ3YldnaTdZNFV5QnhCT2R5?=
 =?utf-8?B?WjZid25jNnNVRXljZ3pwSU5GWjVjb2JMRDJXcGRBdkdTTjQ0S29VZUMzNlFu?=
 =?utf-8?B?b2YxamR0RDlnR0IvU1lobSt2TEF0S0J6cWJOT1ZUcVpxb0JlTWN1b0JndEEr?=
 =?utf-8?B?Y01FTmhaL2o5YWJoQTB2Tm90aFhhcWRtWm9OWEZORG9IeE10R3VJR1lSOXhB?=
 =?utf-8?B?UDNSTmJxZDhQcCtURmdaR3o3cnNkTzhFYjNqRnVmVkxQMGJQSDBIR0xXUGI1?=
 =?utf-8?B?WE5OV1E2VWt0SGU0WWlvbkU0Nmc0SjliWGY3UzA4VjczUmZodDQ0ckJPOFJI?=
 =?utf-8?B?cEgzRHdidnZjMkJaK2hIUTR6b1VQd0FlNXQ1RHMxK05FVHpHZXVza3VUajdB?=
 =?utf-8?B?MGJVU1FyVDVjMWNCVE1BYzNaY3VGNlIxWW9WcmZvbERiRUpoR3lqTWI0NFFJ?=
 =?utf-8?B?YTZkaHQrSGZnTU1idU9QRmt2UHpwS0Vhc0ZtUDd1VklXNWV6SzdPQW5ZeHJQ?=
 =?utf-8?B?QjlRNXV5ZGo3ei9xdFJ0bE95VjBOVkNtbDMvOWxsQnNRVks5b2lEVXcyWlRV?=
 =?utf-8?B?RFJQWndpRFEwVkkzV3pyaTFwbFZLZXZFYndWMmhOVzJPWDNOcFBCWUtQZmRn?=
 =?utf-8?B?elNWandUUkN1T1ZZVXBMM2thQzdQR1FlTzROUjd3UDRkQzVzbUprMlBmQ0Zp?=
 =?utf-8?B?NFVjb2VPcjNYVER2K0Q2MFk2Vm1wRVVsMnlDU25DcGdXd0liRTZIejdSVity?=
 =?utf-8?B?cktoMVBLQmZKZERpZWI1Q2RVaHNTQ0RrWlJ0V0ZLM1BnT0N2MWhHZEVTVnNx?=
 =?utf-8?B?Ni93R3pMVnAyLzBpcmk0bzJjWTJJdUIxN2ltLzU2L1dWc0RrNFIxRXVjaU1B?=
 =?utf-8?B?QkxHclREdDRVNUowcnFpWml5UzJEajc5ZFduNlc4ZkRhb3ZhbDNDNlVTN3Yw?=
 =?utf-8?B?RUZCNGx4bjBhV2xOdVlveDJpdDN0NjRINFZ6K0R0SjJiOWpIcEhpdFl3OE9G?=
 =?utf-8?B?UncxRmJTZkJFTVNPd0c0ZEFrMnBDVXVWQ3hkdjdJVk05NWhvNWEraXR3eG1O?=
 =?utf-8?B?cE5IRElpekVmNkJRT3ZNb3Bsa1lKRWxxSDFtU2d5dTJHRnRuQzNqaHFFQnhW?=
 =?utf-8?B?MlRNb010OGxRSDUzVHZ1NndEcHdXL3NYRHkrWlZPUnRjbmZQZE13dW1GalRn?=
 =?utf-8?B?TGtyTHN5eTNhNHBrSm12MzBwWDIya05heFcxb0txQ3RiOUNJSCt6UUFJRXFv?=
 =?utf-8?B?MWozNndWYmxDM1BNbnFxWFpwb2pqL05aWVNUQ3NuWmMrMnZKNUNuZWdsMmZJ?=
 =?utf-8?B?YXBCYTI4YjRYcTJJeTdwbzFEcmlGcmJ4M2tzUjVrZUxleDEyRjlRQklPWE5S?=
 =?utf-8?B?aStxYzNhMko5QUwrQ0hYTjBoT0JXbXBROFN4SHN3c1ozRGExY3JPaHZGOWps?=
 =?utf-8?B?Z2JQbzFjc2ZYZGgvUUNOQ1lVNVZWcEdXODk0TDU1SXVJUDVVZ0JnT0lMOVM0?=
 =?utf-8?B?cmxhYk1NZ0d0WVltcTdlRFpkQzVlb3ZiNVR5UGtxZGxTYjFQcXlsczBkOXRW?=
 =?utf-8?B?QWNiUnRhRXVway9QbXhiMDRMQWJWbTBGSVFLczBBUTQvMi9Sa0N3SWpkYTlo?=
 =?utf-8?B?eCt4WXZ2OWdVTVFlbE14SEU2NUhNV0NJTUl5VEVFeDVrM3JYdlVjbmlzOVhp?=
 =?utf-8?B?dXhsOUN4c0NEdVllQWR3SFdiQnpEcmRxeE5ZdDRBYm5SYmxQd2xiUT09?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87cd4b20-f588-4600-e392-08df5bc56dcd
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:39:22.0327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TNmKuJRyGwDm35ajOYHTHCBTM0nC8qOC7I3b4GKZBJQdK+w4rx/PFNSP8XrgP9a30SasU4EFBX8vfAlm+GK0QQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10778

This series lets the SOF probes client extract audio from i.MX8 DSPs
running IPC3 firmware.

The first two patches fix the generic probes client: a second compress
open could wipe the tag of the running extraction stream, and debugfs
probe point changes could race with stream shutdown and send IPCs after
the probe was deinitialized.

The third patch adds the i.MX probes client. i.MX has no host DMA usable
by the probe, so the firmware writes into a coherent ring allocated by
the kernel, whose address is passed in the PROBE_INIT stream_tag. The
kernel polls the DSP write counter every 10 ms and copies new data into
the compress buffer.

Tested on an i.MX8MP EVK.

The firmware side is in SOF main (commit c04d3f102f42
"probe: IPC3+Zephyr: extract to a host ring through the i.MX host DMA").

Ștefan Ghețu (3):
  ASoC: SOF: probes: reject a second extraction stream at startup
  ASoC: SOF: probes: serialize probe point changes with stream shutdown
  ASoC: SOF: imx: add SOF probes extraction client (IPC3)

 sound/soc/sof/imx/Kconfig         |   9 +
 sound/soc/sof/imx/Makefile        |   1 +
 sound/soc/sof/imx/imx-common.h    |   3 +
 sound/soc/sof/imx/imx-probes.c    | 265 ++++++++++++++++++++++++++++++
 sound/soc/sof/imx/imx8.c          |   5 +
 sound/soc/sof/sof-client-probes.c |  79 ++++++---
 sound/soc/sof/sof-client-probes.h |   4 +
 7 files changed, 343 insertions(+), 23 deletions(-)
 create mode 100644 sound/soc/sof/imx/imx-probes.c


base-commit: c7f890799354846c62f217fbd8bee6d9a4d6677a
-- 
2.53.0

