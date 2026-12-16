Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460767;
	b=1T6TH3x0NohHtBbkDAee/qC5Id2HzOW8HW/JFOeTDcBYKX+mB9wSrBIE793N8XYATErT
	 DIwjaldhY/p1lfd80kUrMUeN510FNZ+Wg1tk7ERVdGh2whUFiK5sq76zxsLSI0oTgIzwF
	 LMQHL8bh9MsOGyuoZM09aHhuepQqmnXH04qm1mOxwySLN8MjoXWutZ7y1wkCzcmXcPdyj
	 3MVg0DcS2ia3geYK0UisSzdwPWqAHmmLzUxkffBbk2shNpwy7QZehKVLf6/TuvZ58sbFF
	 Q6Vsx+CSCaAKTzGtDHhc3Nicbi8UqpRWFVz9e7LDTDOW5E9sSzN/lZlnk7FZM4YYViw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460767;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=v+q1lGxznrMYazK2ilZxn7+zJFsePk0oDVDBP4hjMzk=;
	b=GlTHvRgkWvp1Ekduk2257z++uyIAIeJucN4vFY9xYxDOXOuqNWwsCoMn/RuS8sPJ9Fvm
	 kh3C64vJS4F2fMMk+VJDRf9uoMm1j6FlCLPltir8z8qQZlHZ6GGGOAGLbsjHZSxsMNwiD
	 joj+BptvtRM8s4cp1Dm6D17YBRk/uMQhAPtITl8WQfmhz6zIMe2U6ekExDRzgdyYCOWZl
	 uN30/eovkMURDmTLOXe7zV09RawYCjHYUACPrXILtShvlI/SbC8S8bg2iPCkkfzidsApD
	 iy9HRWyGuF1FXlWAf6fK46KdT0HIp9mq7AQES52FRvKu8r3//JnHWIjJlqlSqT+vEsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=U2DdhdhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.51
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010051.outbound.protection.outlook.com [52.101.84.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4A606A31D
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 22:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=U2DdhdhT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NCILp/+mNhdc6ziWn7FeMScg6o04tinx7+XnMLEZDsd6dJLxG8d27q8U9PeNiUIOylAhoXxqbKJGWM/bXQMiRcrim7nzP8/3BhnM1LkQVZ+N4xf1YGZQf33P+vfs9Z/EqOYGiwoaGKDdrxiQTd8D17A4GWkoWI43GnS/34tdVjR7HSxtTquTZg3IjAja5Af7fZmCVZ8U6GotTuAJ8+MSo8pSbDH2oXC06zfyEXwh922tmp1tPHIwC0F2sK6dJpd4a9n8N9m7TEWb8EQ4ITc7OIYFVacvph8x8t6fW5sWT/FkxiMg/Gl/1gVwlESGdjK/NTGCWeFUb41f56dzFN4XPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v+q1lGxznrMYazK2ilZxn7+zJFsePk0oDVDBP4hjMzk=;
 b=oXldTMAUmQoSx4HiIYAo3TxXp0+s6p9YHG08zF260RFiUcNe5Tpgydd4cO9uXhtFdD4Xv+Xt9RI9cHRZDtt8bmew9RUWQIXWKwYYs4my3bZbLsq3NpL/MPMlLlrYC5Du3kHqLC0r+UjFKE3SpymUHDkYBLG5qLWZJGZaj7mRhHI6CXpxH09isFk2ZqTsT5iIbvqAhfK6YGuFLvH6BwP9FnIqfBMBZeAaPMJoVKZTE1yEfQU+v0H8rvXNgnynpif+m3iGqBK+AsYPwrOKWrGVyvj7No6F5dKYWeq84CTzbvI7tX4wpSOTiuLxephSehxvc+pj4raHkBbcfiu1AMwiDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v+q1lGxznrMYazK2ilZxn7+zJFsePk0oDVDBP4hjMzk=;
 b=U2DdhdhTex9/NfI+VEAdV7xXkJuWpmZ8AkIhvjGEgwT3kyOHQFcitfD1xcUw1K7jU6LN7VYAWUUYLlDhwZ9OSMN7eF9fKQD0Go4kDi3BFuemrHoEpTBnCXFt+fkpi9IdWSVutY1A262xwdb8MFMen5RagvBEBIikVuIvJqx2pqP9dQutXwbPGCDFziNVi9zuH5+QtXxsYkOzpBxAAEGiw9q7rByvyh2avz6Jdpwj4bueYHWGXIXxVWbopshNK3JDnnu8sxngME9I2A0eSDvVEGt/Clk522eMQCHRVRayYxly+T9I/zSLyw+a0HCU3M7nng8SdgP4vM5AdDGvnybttA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS8PR04MB8834.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 22:39:23 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 22:39:23 +0000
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
Subject: [PATCH 1/3] ASoC: SOF: probes: reject a second extraction stream at startup
Date: Thu, 17 Dec 2026 00:39:09 +0200
Message-ID: <20261216223911.2511883-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
References: <20261216223911.2511883-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0178.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::6) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS8PR04MB8834:EE_
X-MS-PublicTrafficType: Email
client-request-id: ce0ae25c-aae5-484d-8bfb-d59392b3aad3
request-id: 328e86b1-37a0-49ae-d2ec-08df5bc56ed6
X-MS-Office365-Filtering-Correlation-Id: 328e86b1-37a0-49ae-d2ec-08df5bc56ed6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|19092799006|366016|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	1jSXjCvY0VQ5D2VqFMD/fhnRWLk6+U6JXDnrJw9fiBmY3TV/1fLyr5tNSawBSzXZtM8SYVBL0tM2So4rz6Pvh8eivtwe6cWb6NVnW1xA8fsmIsKwICaiDpNYZvFus4s/dwjs42S7W1T5q1qX1Wy5ujTqLh34P8FWHvktGffiSfgz5CJfbT4o8+A2oQTl3g4A55ACUM2uGtSE7WvMbTBqwjY17moVGfNvjQnQLC5k0tf00HAUEtLlTlFTuCfmWh3YpL8sswCMXd4C6Mb6O34/xZ2hzWyTBE5n2Ms1aqEuewXCdVdWT0lHVbhOMqCR8uvFw8kiI9qrp+YMMvRaKCJJ2+diZPBk1fRDp0ETbgcvOv/a7YaRmKIGVvIWsDnMDnWOUxi/Sz+LC8WdbQpD308y9aWM2z3f/Ed+qY9RX/PL7WiH+wdmfUSE+VHiKcpAuaKmPBzqyyUYJYY3k/UWb2zuJLl27/8A6f4vdCaWzjcxynFBYVJ/Zns3Ky5LaP6eDRbS73SF3GSlJIlPQmlu4sAHe2s57mprrZemsqVZPUjxt7uyMPziaR2LKkQInBr7VLbzQHTl+M5lhgx56H+DCEayFtDxRJ+/QJSOMCRFU0EurfLN3lbKzSSJzxHF5A9fGIILdEUFnp6lts8mMSD3gGDrOBZ1T0z8aJ4bCviVb0t7aMA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(19092799006)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlpXNTlGZEZUejE5SXhUbURSZUdMUnZLRkhvS2NRN2c1SEVzbmEzeDJUQmpW?=
 =?utf-8?B?UStSZ1Y4Q2NJYnFnZlJUWjVDenc3RmFhUzBYSUtGZGdybnFyVGNsRERoVHRH?=
 =?utf-8?B?dGpDem8vaG5JbXVZUHhFdE4rNjZTbE5DZHk4d25NWlhPS2lQQmF5ME1ScUpa?=
 =?utf-8?B?MG5yc045N0VaUkRhRC9ieEpTd0pLUUdwM01YYjB6Qm1UdEtnN1hPR0hTZmRR?=
 =?utf-8?B?Q090RmNQNTR3cUFYSHVXR2Z3Z0N6QjdyaTVUR0krYStHMEFRcmtFK0tiR2Rz?=
 =?utf-8?B?N1dDclp4b1hHNGY5NktSNk1EMG9WS0dqOXNSS24xZHlWZTl4NUFUNmhiU2N0?=
 =?utf-8?B?MDhrNW9vVWsyd2wwNG80NGloMVhPS1VBR3ZtekVUcnNiU3VubE9aWHUvYVZU?=
 =?utf-8?B?aHNNWVRTN3pPVitkenRMeGFSQjBUckJQSzZVRUZxQlB3ZVJZeVU1aUdNTG11?=
 =?utf-8?B?QWNtZzVlMXEvdXJRYXhiNTRoUU94SkF2T3pyallPT2ZMSm9kVitteVRKY3RU?=
 =?utf-8?B?MDFhTnNUanJSM1lIdW0rYk5JUHZLUm9OZlR4bkJ2RUN0ZE9FVXZzcFBMSW5R?=
 =?utf-8?B?NWtjZUpxc3VDNHR6Vm1ZZ1ByZWgrMkkvaTB1Z05iR081NTg1Y0dGYy9yQTN2?=
 =?utf-8?B?T0tBK2t2aHJIeVRuaUZPT2wzV2J5UlBOdDk1R3o5TGJDUVB0a1BqNm8vMXY0?=
 =?utf-8?B?Y3VqcVNxMERUOVUrWUN0eW1sZXk1VXVIL2xIaHpSUjF0SmlVdVliNXd5bnkw?=
 =?utf-8?B?djZwU21mTUxWR0U4QWNyanNMaDh4ZGRoUFJaNTNvYjcxTm8vNDAvWk1OM0p4?=
 =?utf-8?B?OTA5VDhheFVudnRaSlRhNmVsS012UHViTHpYb1hodER0dzd6MGJ1YktRL2lX?=
 =?utf-8?B?UHNnQWdodmVaNEU0QnB5ZWI2R3VhT3N1UStkMTJwdytNRkhEUTVlWGRwN1oz?=
 =?utf-8?B?RW5XanBGaU5aY3dpYzFNSlN0VWR6b1RZNFdRbUxwVWxXTTVGNk5oVy80Y2VK?=
 =?utf-8?B?M1FTZStEV2xLNkVFd3VIMnZIOXAvRlR5cGpiVXNOU1pKSVlNWnRuNDN2WTR0?=
 =?utf-8?B?L3M3Uk5YNWRQeUpZMm5xb092S25mTEh1ZG1DcWR2L0F5Y3N2blFHemo0MGR6?=
 =?utf-8?B?c2JxVnRJSUtaSTBCcUc0bDFZNnNqL2l0LzFuNHhYSkc0cE5TSDFDNHAxY2or?=
 =?utf-8?B?NTlMQnBENS9CY1VKSkwrb1pXRmdIZmZ5KzlybnBPTUNUZnd5Y3BnMjJvQW1L?=
 =?utf-8?B?Zzk5NGkxQit3Ykt6SGY2VnV3NDZsWW5rVWZuaDNaL1lIYU1FSDhhd2JFbjZ4?=
 =?utf-8?B?Y01jcGl3Y0pnRVRlTFNkbWlMclpBZnlLMTJncWk3U3d0aHJQdXcvN2NVaVp1?=
 =?utf-8?B?TWNmcXgrQ2RtZFlWWjNURlRmUVZleU90dVV3UjlsZklmYWYxQSt6cTJaN1dB?=
 =?utf-8?B?Z01uM2loNXM0NS9IMnQwZ05iK1gxWGowSWMwOVZCVHlEMHlMZStSbGwraWFC?=
 =?utf-8?B?WXV1WDlkb1lwNUk5MGhwbmNVaU9BM1pjakdkRVJ5T2IvZC9CY29nMTFnTHVL?=
 =?utf-8?B?SEQrbU0yWE9xa2VqdTBxUUZuc1RndnRKdUhEYUdTVWN4Mko1SWRDWDh4d0tE?=
 =?utf-8?B?K3gvK1F4MGxqUStULy81Wkc2RXFHVXVoY0piZExEdlpDNWFQbFdnMkloNGdy?=
 =?utf-8?B?WmtpaTR3ZWMzSG5ZSjJKR0dCL3c3Rmt5ZDJvMGp4eE10SGVrTVErNHhkNWxy?=
 =?utf-8?B?Q04wWWQyNjg0bXZrekNFa1FpcndJQ2h3NVJHaDhuamZnQ2wyMEV1U2plYml1?=
 =?utf-8?B?MFl2L1dlUjBacTdaM283bk9iQzkvTTcxREsvVlJqT0V4dWxleThydFZ3MmRx?=
 =?utf-8?B?ZUZWT3hReE4xaXloTmdUSGlML21JRE0ycHRzODNmZjlveWxzZjFOVmFaY3hW?=
 =?utf-8?B?M3E0L1BxVUtkZE1JdXk3Y2x3aVJNaFpHdWs3OW5iYU80cC9NWmhLYy85SmQx?=
 =?utf-8?B?WEx4eTYrbGlrcGgwb3Frby81UkFBaDA2MHFock1FNHZkQ3ZNdGZrSWhFNkQx?=
 =?utf-8?B?bmpRZEVCL1BpK2t3bURkeEdDek9zd25RQS9wdDRTSU90c0tLbFBzT1RpOUk1?=
 =?utf-8?B?UVU2ckdwL081U3Q1a1lRVzhaRHIwVEtUc1VyVDVaOEVEQzY3aTdjWlZaVU8w?=
 =?utf-8?B?eHZHUy9tN3YrY0NteklpRVNoMHhYZkM3YndsemRWSkhDS2QrSkp2OTMwZTNB?=
 =?utf-8?B?WUpiYjZ1Qkg4VzJGWDBncVF6UmtkMXJjTzVvank1a2pMK29IMlV3UHQwOWtr?=
 =?utf-8?Q?40rDquxuyoa/3CjNoN?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 328e86b1-37a0-49ae-d2ec-08df5bc56ed6
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:39:23.7781
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dgvqeCMB99YsgxlHXffKN23/RIxNVrdiaZovP6kzUDoBnppw4llm5fAeZ6QdXjGEzAKFaI5CT+kidxrAOu/IBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8834

Probes are a single-stream concept: only one extraction stream can be
active at a time. sof_probes_compr_startup() passes
&priv->extractor_stream_tag to ops->startup() and clears the tag when
that call fails. A second compress open while an extraction is running
therefore wiped the tag of the active stream, so probe point changes
through debugfs failed as if no extractor were set up.

Check the tag before taking a module reference or calling into the
host ops, and return -EBUSY if an extraction is already running. The
running stream keeps its tag and the rejected open has no side effects.

Fixes: 3dc0d7091778 ("ASoC: SOF: Convert the generic probe support to SOF client")
Signed-off-by: Ștefan Ghețu <stefan.ghetu@nxp.com>
Reviewed-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
---
 sound/soc/sof/sof-client-probes.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client-probes.c
index b3ae232e578a..9a7be4083758 100644
--- a/sound/soc/sof/sof-client-probes.c
+++ b/sound/soc/sof/sof-client-probes.c
@@ -48,6 +48,10 @@ static int sof_probes_compr_startup(struct snd_compr_stream *cstream,
 	if (sof_client_get_fw_state(cdev) == SOF_FW_CRASHED)
 		return -ENODEV;
 
+	/* only one probe extraction stream is supported at a time */
+	if (priv->extractor_stream_tag != SOF_PROBES_INVALID_NODE_ID)
+		return -EBUSY;
+
 	ret = sof_client_core_module_get(cdev);
 	if (ret)
 		return ret;

base-commit: c7f890799354846c62f217fbd8bee6d9a4d6677a
-- 
2.53.0

