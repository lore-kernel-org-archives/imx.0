Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761111;
	b=U2xKrv83vPOdBhkGYog4d/ol5AiWJE/Tg4aBkpYqrpxLJNjy3eLQe5M1vtbPh9BeQVJq
	 6wtjbXmbb0DKLkzMKvVXwRcZx9POCajc5jhRpwozwW89L7As3XG5wwQ/LLkLrcOWybtUo
	 PbY3Mp4PM9+1UVVyvH/u6Qii5B9Flol9JpeAVcXBQcuw+h+p/ob3pt4WMzhA8JW0NQGMX
	 cO9uN3ldyk8w1rETjHhG7L+M1HwoSo7Ek3jS1wfbMAT+R63EmCpWf3yv/cST9EJy62VcW
	 +HLsBUnHg37230hboWzPCe5zNG/COKEDsXkB2+pPv1mUHrPUof4YIXxMhOSo9uv7DPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761111;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=;
	b=2bWJNlsmqh4lkkQ+0X36aNGcIobHcY0GWgc5HqefkRBCoyA7v0DVQn0GdAxZWW7OZIZN
	 PwTP5958PK5XMa6eOJcW4aBPEX2RoInw3rn1aU43AkmkMZcQBBrPHYEYuP03j2IzDgBIJ
	 M1SN3HnyfzZp9VMc7m++w28WUdrOOeOtF/EEUaTOiRRAKtga1mShFBeG/jmUKAn5HKnN8
	 PshEpTmRJEzvf77fnvbwdnr9G8SbAckcguftUz6qgYYRqTaWdta1jy6Ihdno40Zkbw2Lc
	 tQdM9IvLIzN7wU1NiJbvCYcgeI9sEeiAk/s+nYKcfZjhIFKHSpHAI1h9e1kgti3Fjgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OcSyv5rQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.11
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013011.outbound.protection.outlook.com [40.107.159.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0D7606A682
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0D7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OcSyv5rQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MPERmoivLnA9l8CbtQ9oLhx6gonSHU3qVvb0JY9hP1EEsEEy03Uq0VEcL1Vz/u0zNLY4wMTZTiHmNcDnmYE0g2/QZnmCZ/QoDpv3l9CXX7OJTj+wz6VkevswkVsIKsP2SFhPf2oadZXdkGbDxJMm3Xs1Ya148TP6N75ac5Xm5qXLl33cC9DboLYt2W1quqBS3KtZJWxYWU+5zwtMmEqGHg2G7M+vwmOC133esNOIIvz0fUkxlTEfKnnwnb0L7i+OVzI4n+G9eKZrF2teMWak08VJxeNFlDwFXQeqpIew4lqzQ2ZE4cooUDrvEen0x119pvq1gRk2i6odWjNAgNcdfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=;
 b=jabeXI/tp7iE/kZdqAgxKeO3W8v7W50GXOm74TG2p0mMmzb4XwG4ZZVGrxwAXZOOCRwlX0jKX+SP3FhH2aA8YN7AMw2pL8JBjVIpGPB/Tj2xjvjrIoMyhwJXyxpTTiF/lUuVhc2KgcxXooPZlTjWR0PJY7azJYezsYwnxQBNIaJO0Qo4Qcjb4Kzcg59XRrK5EJ9rn0jToxtW3FyE3cY5MC9tH0rrr1o1xvP8QbDWb+zutbegTNAxOea308TOKQvF9zovwoflTnc1WQ8z+WXkP4SzCPHoTKHpqMuo0VQ2gzkWNCFETjb/9pjKM348FR3LcFm3RsIWB6liHzgLSLnScA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=;
 b=OcSyv5rQ5E92NwTkIlCXv6Q9/JjTVuSOYy99H4MOHaL7MxI04gsRSPy2eyPcJARn/YramyiNEzXDw7+a64mQokhHFdSi97krD1w5p3U6gwHIfmt6cGVzHBVZptV0alf8bDW0v5NHTLmWgqgaViLqIksDW0N9gPM4gOjMzPgLEdaln48VB6W6jBcIGz3hX3YHvghgEozhY+ger7KgeXkaxBlNNN+Np02MlOCbpykrWXEtZbd/Uj/Gawu1PbTyO7KTLJOKT9yPuA5BqflxO9PGg3iHex4jsOwntImJ0+0XzLssx2CZ1SshJzJeT/Whjr5NHj57ViC04RiQnnO+E4bFNg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by AM9PR04MB8193.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:18:22 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 20:18:22 +0000
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH 0/2] DPAA1 QBMan fixes
Date: Tue,  8 Dec 2026 22:18:01 +0200
Message-ID: <20261208201803.645869-1-vladimir.oltean@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P251CA0022.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d3::14) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|AM9PR04MB8193:EE_
X-MS-PublicTrafficType: Email
client-request-id: c5b3ce19-ab09-4703-85bf-1155bb3ddbcb
request-id: 6fd7f19b-2c58-41b3-c781-08df55686844
X-MS-Office365-Filtering-Correlation-Id: 6fd7f19b-2c58-41b3-c781-08df55686844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|10070799003|1800799024|19092799006|376014|18002099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+gjt9/vkINhrbb748X+c0capFiPvqLN9ijRmm0AlXqI9c+bWuV91KHn1xDTZTpGaiJ4WAcdj/OjRkIAY1NEACKbbQuHneLyt9omU+cq83U9ZqoIZLxJTfHpbmC+BLHNVuem5HO6rL0ZyTWva6nd6ws51u2g28xExaBhbqrcrVpUqbyiKufO2q9uLCWl3izHfoo45w54JRmsV4xLCddicyYIS8wV7u5NWO40GfIwQ6mLBftYS9Y7WQb/YZ/gmDC3Gx/7v+oDpsGAYv/mSlc6pIj90VYa9R9IgOAcevZ+zAd1dguREsnd/p1/Xuvw9x981WTYIQP8CVu7F/nGdUvqbQfvd5eRIHVfWRNI58mrFgmTaIsBEniTHWQ5+nK/bOfSrgKAaaQM7iMRmvEpFdXe0OU6crfpS30pPcN8CYpwKGdxuviI8QsCkrMuToRD9QCCOOur0o7B1FJcaKxPsyrVQI79Plosk2RIzWY7eoGWAr7kbxhhvrqk0HrOq1yLF9+kmT52nocowoqEvjeNb6rYybQhBqjXrGjZ2C0Mio9aof9miVZYiIlOTfRhLh+sfHYt4p/M7jWo0bm22TWMkRL19CuJA15QcYfOtQuQ6zFm3Xwo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(10070799003)(1800799024)(19092799006)(376014)(18002099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EtZTWV6xevBLZGewJVjl4befWPY0EaR4WwIfagGquo01yVlw7vQIusj0u8TU?=
 =?us-ascii?Q?1U0ChsRSGH5WSiOhv3YllyYQf8ohTCfodcfMeHj36c2/kk7IDiN3EzSA5/si?=
 =?us-ascii?Q?PufcnDAUh8u9/Dwr7Bt6HJ9Lg+UENQN8w9ZbBtjrlymtzGSfYVa/c9++Ojfk?=
 =?us-ascii?Q?km5pnfz5kDfpgbnMmhbqrjpKYPhGeHhNgwEgAbWtHZaDSsCfcPaGEUh5QhU5?=
 =?us-ascii?Q?I1MQTpgaFmuwdLA78CSXXNeInzHXd6OM2CwH+3SxloNITbgZm0G5aTmWfugN?=
 =?us-ascii?Q?fk/bN8EWVA/vwCHfzJekOVJBd7+f77qGVG9O5xaL+/p1jinwFWRGeR0QaR3Q?=
 =?us-ascii?Q?IBKD4G2bEIAxDOWOHygzhZjzglJaU/D7XsEQFoyybK6uj/wuMb0HNZ7xK4nn?=
 =?us-ascii?Q?30CRQuVb3SKsn7FQBe2PKoF9hhaR5xrVHgvkMfb3t3oMuQ6avEtNrt5Pb7tb?=
 =?us-ascii?Q?KJ/hKLk2HOR2lNd+UkJB57LjDBW7ysNOBDC130kW+wIH4f2AulowrIcCH/dS?=
 =?us-ascii?Q?jH8wOehT2vtG/keOAfsX2YIFS2R4W76r42a4inQeRpLH4Gd3n5oSBwwY61W0?=
 =?us-ascii?Q?+V6y9pH4sWodPUOsn1i0ijHaQq3crTk0xzcd/aRWvQUKJVZzYyS9euPkRdqh?=
 =?us-ascii?Q?JjIIcQavTXlpakIvJxsMXxZojngiqZfwEqsLHnI1q4hfhdqQxYzNyKzwgYrN?=
 =?us-ascii?Q?8BdT6WP0moHfxPyuXNxbeyrZTrr8CklFtPSMlSbjzh+DDst+qiQSyXxJxP/m?=
 =?us-ascii?Q?MdazaaSU2I79eryXupERhRqg7ZqLPZBO2vLKdvvTs93sMaU9aGJXMQWnL2UA?=
 =?us-ascii?Q?J8eDKnKKng7WdgBZzXd4hHzHdAsBUJN3OmaKtXy8H8sqgkfHRNFyXCcNqTq4?=
 =?us-ascii?Q?sa8Fu4A/rDgLgudOUia7XKchguP9igYj6knRdZAzRMZnuSy3nPLPsflMNiuh?=
 =?us-ascii?Q?62PDG+0mhXt6sOW65sQHGes4nB5wd16r6LJ8VEotAiOqTkF3TWVJfFlCfbck?=
 =?us-ascii?Q?0oYRnh0O6sW3cP3Es0+XdjNGhaW6G3o+Zwiv/+nOrLLVtrMCIQjlaV48Eacd?=
 =?us-ascii?Q?b0gD6ecfCd7S68S41kwy4QbBdxLCOoDzVzamth3EgLWPIKJX5axb1k98dApF?=
 =?us-ascii?Q?Ap2/7Dkpd81MTUJj3Df7n3jeLblEk/fC8kSSovOT+ySfHXgqIaBWBY1abdVS?=
 =?us-ascii?Q?NqxLrrOwWCyOFpr4ZUPIdH9+NXcO03CdgvTn/jsZE2yO8IGj8eeAS10PUxzQ?=
 =?us-ascii?Q?cba8MCQ51oOuRrXNEDlgcBwn9/JxE6JTGWiwWGxu5Bo2gwhHIcs/j6PzNAF9?=
 =?us-ascii?Q?0I1c6SBkzzUE1yWR/tWd+AM5Jui1BFQBBDKTcJZSY/oe4cyf9h2zCllt+DA5?=
 =?us-ascii?Q?1+zgtMZ2NXlHz3OauQwA6SpQ5cSIQSY9YmZZVX5hlEQQZrJ8k7XcXswhxBUU?=
 =?us-ascii?Q?EsfUj3d8dEnBsyzWx2MAEiGogHEG9v1yfwd21ldiHGGZ1gecGWYcxgYxvT4C?=
 =?us-ascii?Q?SpeIZf4zTpcxvxdsM7lK1xHUTddnCecErIMGJYv8RZjreaS4AWyStGUBqMJS?=
 =?us-ascii?Q?VZukDf6m65Hy60fRi3ryH9nKy1+MmIsLK7b5waPuFkmELTy5k6DScGoAwNWj?=
 =?us-ascii?Q?M6JWsvhSKidj163QVlt7RBF2SGAp9ZvJ5N1i6nTIRp0+QBEE8iniqXEmy9NN?=
 =?us-ascii?Q?xfcc2EX1gBZn7hmW2PIPt73UGkLtXVjFraMz48ElMF74XZmR3kuS7vP3/l6f?=
 =?us-ascii?Q?wSr50XOmcRBVQPjjkjyGQGUfi7dIXWMMZK6CkCzXYflHY4FSLdABFzcDOIfW?=
X-MS-Exchange-AntiSpam-MessageData-1: KOKeQgZ7iBxXgYCaXk5SNbiVoUU7Md66AzA=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fd7f19b-2c58-41b3-c781-08df55686844
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:18:22.6322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: urGP/EuIrgCcvZg86xhJ3cMPBT9RaXQPpAxpw3Dt0P86IfR6ZYt1xViG8PUTpXIh+liqv/KdMtvWQesTvjyI1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8193

This is a set of two fixes on the DPAA1 BMan and QMan drivers, that came
about as a result of this discussion:
https://lore.kernel.org/linux-arm-kernel/20261203160158.766599-1-anthony.pighin@nokia.com/

Real world issues have led to investigating these areas, but they are so
rare that it is not yet known whether the fixes presented here will make
those issues go away completely or not.

The patches are targeted to Christophe Leroy's tree.

Vladimir Oltean (2):
  soc: fsl: qbman: fix race between finding and filling an RCR entry
  soc: fsl: qbman: flush qm_set_memory() on Arm64 as well

 drivers/soc/fsl/qbman/bman.c      |  6 ++----
 drivers/soc/fsl/qbman/qman_ccsr.c | 18 ++++++++++++------
 2 files changed, 14 insertions(+), 10 deletions(-)

-- 
2.53.0

