Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332706;
	b=dTyq959sozE15UjRAkBAHQqqGyL2lT/i2weAFQ6k42/Md2s94CEfbzRbhPgGXN7Mn820
	 q3Mjht0Ifjh/Vx1CaDpaQvF/XGeg6HeSm/Y3hm1UguD4mW3+3m5GtVzouHfy+h5qP6T/K
	 BxO8h3Ky68Hb8NzPSR4KugR34NH9I61aOOvZuKxJFyu7P8ROeUT1a0nyj9iiSapn61GVE
	 HTSzP7VHSYdTTTob2Z0vn1yY6qWLA0XX9GwDSfXePld9ytaC4P3SYRKaClTLB6nSnGrUT
	 /ddF0SZXD69ggkcKPxkDA5ofptsXoB6MSGQTLUyzVUuYLFmPW7dmP95Tei1Y2XhACcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332706;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=jZpEY4yC8pq25hI2DWm6a32CrDLSkd+vx4D6kJMHs10=;
	b=D8LzLeEa3SHuVUHG4Y25pDA/BOWrVYtH3v4MH8HKXYj1wCyr6ohvRZ4fo0VHtDID3cGy
	 66iUuM8ro0Apk9g4KJjf9MA8ylCDAaTg5fiW5Fz9m/yfU94NNjNZVEzoB3u6MdrdWR3Ya
	 xvLyu284kszjLjBq27dWTKZ1vNHfISyCGqMHaUqh7u8OX09gXhS0ZJp6ro84it9WQ2hqm
	 +TATe/gaht6muURSwEnhoMu5wdUUrqMTyWsaI+ktj5uctUx/6mgSrm1o0CsfirUvPhVjz
	 HoKyYL9WSQ5PsdwPPX/kQ/XaCpgW+CYCIj2sc12xpfhAZdoBXeSDqN6gJkmuB57P25g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N1PiSdz9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013035.outbound.protection.outlook.com [40.107.162.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9B7606A329
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 11:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9B7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N1PiSdz9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=anzQ3amV/JCdEXrZTwOHNIrrZQrELNTVEBhxJD3Ujk6Ytw26h0fL2O0HYpnCfg1tryDANjDZLm1/V7T/yrL8xo6XYymhBeuppGha0kdGbeup8GXAEpBVD/K0PNsjDqQIoUagB7qBsgqVNDWluxCP3emMDp2oukPQfWQAS0tFNaooFn6b+mFDe2AH/JOaRtQIJsXEw6Y/KaQfnrkhcyJI0hSzBx3xhNvBIlUP7ygZX/4GkJp5mUDcbp0kcFG5ltF+q2cacukt9+Fm2fkFYY4TQEG2gWMpcJdD5n6U07gl6wP5RZTQzOxT/FqVaXwWi2iB4ncbTzL4fTOZTYxJTcK3IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jZpEY4yC8pq25hI2DWm6a32CrDLSkd+vx4D6kJMHs10=;
 b=YCT3KcQqk7LKEJUs+mdVD7WfCUkfMxh3I1CvqPAm/r8GtSSJaP5J76V3KnH1RK551RNSE9QYbxhphpoWfG61dFdLQH0i4whDaqIaX6WObb368WLKQifpmjvtFQ4EBg/mk4sSwQbx5DqglNbWxF3z/H5B4JV9pM175Td38FYAcPoQK7D1WX7Wat8QeDP/QNzWyuzo67LSN2eaqWj/Rbj/jd2uHCNI33XavrzeKYXNsHPZWZnvVLp3L2VopuNqhrH8JJHNytlKxG416R0NM/DsNtZwPJ8ou76umHK23QWcjW8aEvETt2yyZTrcHzJN1ANZeEdN7lW5I1m7ExI17Rt8fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jZpEY4yC8pq25hI2DWm6a32CrDLSkd+vx4D6kJMHs10=;
 b=N1PiSdz9eklvWlgPNsVqE3+f1Yo3VIQFyyV3q9xXuWI1zsOf919VZD8Zw1zs5rWOz0zWHy0n66AdUxZWJ+xYfBd2r4BE16hkjXl8GNB3M7B+6xc5TeH3pSzyY1EmB5IJ0sYQ5JZwkoy0HV1SzJKRFLQmf9ltFT4KgJtFiEcWGyrTh0xO4mWW+L9tJSSl2+WV3190HDijGUW76PtBMORN7M4S8MiGGPVhvz3WNWw6a4WfN9U8s4zm4B1/E24nUwP9Drs1qlMEu1kEcY7Oe34EItWlkeIHkMPDD2cKadx+vTuvC5XQSTNSg65bhu0Dov7mWF8h7Ju2RdbGAu+PhjlYkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by WA4PR04MB840889.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:05:03 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:05:03 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jun.li@nxp.com
Subject: [PATCH v2 0/2] usb: dwc3: recover USB3 link after controller power loss
Date: Tue, 15 Dec 2026 19:10:07 +0800
Message-Id: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|WA4PR04MB840889:EE_
X-MS-PublicTrafficType: Email
client-request-id: 003ed735-5978-4a51-856e-85b7919b2661
request-id: 99054abb-1f3b-4c7a-c0e8-08df5a9b44a2
X-MS-Office365-Filtering-Correlation-Id: 99054abb-1f3b-4c7a-c0e8-08df5a9b44a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|376014|1800799024|366016|56012099006|11063799006|18002099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WfUqHzRzjh0Sfa4yFaYAvnDwsYPSn/S1B9nXk9/x1np4zhMMk16JMwDHDbKEaagEi65JWtSgpy0trWiZXBtGUEy32pH7GB0qQnNLaX8k82jti2LoXTXlzd1JS9zUJV7ym5TpDUdgD4UtfSyZnyk3ivmcK5ibFfN7KfekrSBId8G5JocXQvl2+EGp/z05Cfu8ZQNXlRrz4UrA2kTC4XuRsycNBHDgVO3+2os575pRnwzwMc2zp68tROBvGhpZZOqnwgt+vyRTlMgB0/DUl6up8JgK6JLjaCkNyrpcHoDyFXlcOgEgw4RV5J1AC8bhYN9o0bFd0uVf1jTBmDa07owwEGxO9as0l/OJulrURjhlx9EXIAyz9xe5N5E8GYoi/1NDMi5bEcbkCfO4nbF4SriYNjH+v2TPJdRaFwhSlD3qVShA2qUY3H/MuzTC/741iDS6fIw1lKUpAgzFWBlT2rgj2sJFvIwfJIeKSuZyHpx1c5xDcS5LAoi349kU5FCyPWN/+lb1mWgb9T68uBxCYROdkZ9kEpC1eUCu/nNzYcLf8WnN6JCfEuP8hkPnq/Kj6u67zJoN2gnaBPwkQEIurbjA9dbls+Mwc++DPXGuPziEsQhHMJ8ysZP7aaW6/DDCMvrb6qC2PsVOzjWjKPIeJXsEIAthPD7MsTuRlPZOOG/9Jco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xgTSrizVtFeYrzohNipzu5Dnbw59V8QVRKGVWZCy/ItdfFsdh/5bR8QV+b69?=
 =?us-ascii?Q?Kd6lnq5S0XQJIbxh8OdrNXSHrVH5brc2Tz5UjCCxStUyT3Rb1Rb1D8RncPcs?=
 =?us-ascii?Q?i+B9EhYOkYrCKZU/x8yYAQam5AF/6ibhIlsleCaQja2IWORxR9ImtkQB33Lz?=
 =?us-ascii?Q?UIK0Ep4QKa3RsEs/v3L8sSsaO1hq6/+SzJ3iM7BBAubCZNtn8MpWtihvbQWh?=
 =?us-ascii?Q?1pwKM9dkYTg9WxAa8akC6YVcW10zkvYAh0vakd2VPpE06j0kLFOablkVfHSr?=
 =?us-ascii?Q?u6QIqCs0sDeDNzDxoCjbOhXvUS7BJl0YI8XHOM0Nw6gCAc5nwXu7xoOElM9p?=
 =?us-ascii?Q?5hb/f95sbF0ZSW3woI/QD95PKIfUYYPrnar6m8naSxoIu1QEm9e9uTH+oUKO?=
 =?us-ascii?Q?DB2uqDW+My0zAGTr9zbKJsTbxSF/iA9+zzEbAQdeQWD7G2TR142SMPS0q6sm?=
 =?us-ascii?Q?kARmK7a4aHwSlUr8Sq7t1yjF5Ni1kuEWmnRiNfUeAgxscjCMEYENvs1gg+jS?=
 =?us-ascii?Q?LZ/p6x83A8QxiOW1KguSNJGYLA1usiJ30D1JBW+bqVUvyHajYJLm6fpbTFai?=
 =?us-ascii?Q?xgZwumXLnIaSTEazafnxxvkPl/lERd+IE7cOcl0ekS7LQXMUFwIAfy+9imtB?=
 =?us-ascii?Q?IZWb1B4Q4DMzDKQuhjg2/JVOO12Fxztz+83ltbtCLsLgvRH15+76AT5GFfZZ?=
 =?us-ascii?Q?xeh5lfMeOAiPl0uObY/4RxHdyrIv/Mb9aQBWHe0vQY5hOxW/zbd7QlHYjDtD?=
 =?us-ascii?Q?OK8ZJey594ErsJ/91E6kEJ+0WVcHFuHjU6Rz41M7cpj7RyYYQNjazX/4Tnjz?=
 =?us-ascii?Q?TnwkNqTk/AYaJuqCF4//6nqp+As2GKCE5XlCez2gQMpJI+35qUlt5DBMAp04?=
 =?us-ascii?Q?SF/1CmQgnsBfo42rodmUzqgZq6Dbnxz52JnOhpbwGx7NaLTV2V2HrleF27dK?=
 =?us-ascii?Q?CuiszI43T6w2Vxo/Z5/I+9AAZGxFLy0l0uwbTlhz2ns6GzpOq+8VlQfrBKRj?=
 =?us-ascii?Q?J28j23fjqaPv4zOSRcKc535qT0RK7O1zoByq7BR/apzkG5DrzsLXdQ2uiePU?=
 =?us-ascii?Q?iKkPeubxD2gkOIuD07P6suJd4cPrkbwNJLOZ/jX0MJGvdhCc00y+4BhwTpzd?=
 =?us-ascii?Q?d/CkW2F3g5ZWxcvXdV04zZt5fnPgBZOfaCNyyx1MoUElIVB2k+YHyaEXj+ic?=
 =?us-ascii?Q?e47qKi2D+BxkKMwwAJiZLE98q/IdA0ku38pYZUq+IlZhSmYqcz5zTKOXuppD?=
 =?us-ascii?Q?n/mnOOC+64nnjHKlMGwaK25fTrpulMF6uNU6i6hIzKrTlv340PDXz6dy6ipi?=
 =?us-ascii?Q?xhWWH9Rs6p3c8rIq7BLJ0rriMCqE1ZwBK8YeaVUAbnkzoZjWuZP1V7XwgF3a?=
 =?us-ascii?Q?ZuNmVuad3msbtehdvkoHd/DUAHE/RRAkaWU5z1fVEyj5hFfoIhVip/2zhtXm?=
 =?us-ascii?Q?ohdaiz9mkO09NZwbMpLnWKIIlvkz4RNZwbHbb9UABMjmWGnXH7AZj1RTla0m?=
 =?us-ascii?Q?vg7RXAWh+k1F3Gms1kaWKLlT2SJU9SS60LXrKMuImRnN9T7pQN8SD+3fwmUa?=
 =?us-ascii?Q?9jB+Dw1NcjOGUUJYWCDzEEC0SiIP/IZShVJLTQJZgg2Tk6IpGe3bvassi+1v?=
 =?us-ascii?Q?pauLOM8ewlYXR8DTOjluTS1bx06uR6Nwoz0Omwoy3/+av3BuMbXHNjAgkKNe?=
 =?us-ascii?Q?HmaWHtoipa6JcHvFke7znUHC8X9oFXsAeFHYJ+ObZI4Ql7oirSx6SYw6HMva?=
 =?us-ascii?Q?uwE7Uay8FGlwa/UOjoLiU0fAyIkIXif7WpyPc9aoVsA+3GPiWD8C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99054abb-1f3b-4c7a-c0e8-08df5a9b44a2
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:05:03.0967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QV/+q61GdHV5t+Cz+O03aQLgWd7biv7udxN8p169JGNjqi29BOphbtvXE40DuX4snyzajaP6P/R7XgOMk748tScQsrMG9B23KnRUdH0tgo54rsPqJgDfIx5S5PEEpPq+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB840889

From: Xu Yang <xu.yang_2@nxp.com>

This series fixes a USB3 link recovery failure observed on an i.MX SoC
when the DWC3 host controller loses power during system suspend.

After power is restored, the USB3 port starts in the Disconnected
(RxDetect) state instead of retaining its previous Enabled (U3) state.
Testing on the i.MX SoC shows that the port takes about 2 ms after host
mode is restored to leave RxDetect and enter Polling.

If xHCI is reset while the port is still in RxDetect, the port does not
issue a Warm Reset. Since the USB3 device may still be in U3, the
subsequent LFPS.Polling attempts time out and the controller eventually
reports the device as disconnected.

The first patch adds a DWC3 xHCI resume quirk that waits for the port to
leave RxDetect before xHCI is reset. The second patch enables this quirk
for the affected i.MX8MP platform by setting needs_full_reinit.

With this delay, xHCI is reset after the port can enter Polling, allowing
a Warm Reset to be issued and the USB3 link to recover normally.

Xu Yang (2):
  usb: dwc3: wait for the port to leave RxDetect before xHCI reset
  usb: dwc3: imx8mp: set needs_full_reinit as true

 drivers/usb/dwc3/dwc3-imx8mp.c |  1 +
 drivers/usb/dwc3/host.c        | 10 ++++++++++
 2 files changed, 11 insertions(+)

-- 
2.34.1

