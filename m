Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353753;
	b=44Vw4MPBPm7vefHelb4nQq9MQ02tuxx2iHZVoQMxtqphn8QQ2r1sEvW6ctxLAHcCA8oa
	 AKDqmUIUOW6emUYyHk1mWl2ozWVAAMX+jq/g28Hbfkwo+Y7QrxS7OIswhcsE62nehtPj3
	 an3LSxNcpAN8/jbrkoCiyMEAh+tZ9QO54FoPU48O9KpRrnFT0UTb3PhA+DjmkffJg+9Pd
	 4BzPiHwT8Aa8vxS5yk9dwkl18TAbiHLfjwpKQgHKwP2abMbMczIqwrAOGLvvuZtx4ZuoV
	 04qW1kI8d0NNnoYcKRRRrwq036LnyKSjJjj/5CClGzchuCoURJLl/kfvFJqZro+qonQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353753;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BwK11LQ0BKkp1G7Hvn0pVV3i38EPBCOJV4xpVMJNTMw=;
	b=DqhsXHyBCN8R8f+xBXgcO2eE9YwxMW86VY4+Eva2tUABViWh/x/gJsLJgXuySN5E4JCO
	 IY66odSj0g4fhSpAOYPchgaST3h880NKzPQPOT679rF0N0+qb8TbTe5kf1b00O+4s4qh7
	 AErOYW4hTIs9EGEHdh4d1gBltrVsqUeglvHQDc6/+VBVlD2xwsKH56pEsHZ+JrCtMmY/6
	 HgzYueHguKs+n8Wn7IQRHG7F4V+W1FCvs4hZjHwH4h/d+J33miFifIIp1+2t2LZfU7/PE
	 p/ATVk9TIVjtn9G5tUv10cyMN284N3tyowBdWXfs2JVymGQ7N/wswU3HI6vdhl0/A7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D9BMXI9g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.62
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012062.outbound.protection.outlook.com [40.107.200.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6681A606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6681A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D9BMXI9g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HreFlhoRQg812FXYc2xFEdtwpAo2M5wUSqMhZaRB0Z3f6fSNhjfYp734rTum+ySbLjIc/KnyZPsWsaIXQvqeTwRvO4LCzH041ATbfCOYdftXQjxJmJiUENS8BVWOlRChajbv/Fz3gxIn5l+tSGnHAotojB4B2YRPOROCx/Oo5an4Eo+qtGKo3maOEmN4qeomKTucvFWBrCVagDtfklxGls+Ylz/vwAy2Wa0HQhtprKVb/zeEv0a9UzLPQAKjg/xsvLpfVCp376/9LiElVRSeHU7CWC4diWT5r77XgBVBz6zXVi3KYrqdSVQ2x39OlC5zfGEghQaXx5EN8Zsq43Yj3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BwK11LQ0BKkp1G7Hvn0pVV3i38EPBCOJV4xpVMJNTMw=;
 b=BCSBXIUbPy0wFm6WSB1UIk7HX634ZiV4pQU4vcN1bvNqQHm++3WWLR/C6naXe3gmN3ahhiAJF7CBKWYz9qCYcp43zUYwEqRAVzMf9MycaB6uWTVH+odRPIFahK8wfV8+wKCu7fld0r8FI/gfGbOq//laXDlOes1+M3W267ewNFQGwDg4TQP0RjvdztgHJQfV9lnH9vXXlXDmJ7DpfpHOgCAe9SD8Yuq8eiXbycbniffggvYSQGqbLBeClMW+dBYRjFzTSbNs1d5grzDzUVP2g4cI2v4cwYKnfeNIibTUIREhOTEc2zISOlK2uPOb/TElDFSLw9r7TnB/1/r3N4w7PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BwK11LQ0BKkp1G7Hvn0pVV3i38EPBCOJV4xpVMJNTMw=;
 b=D9BMXI9gT2Hf50fOENjL+Ca/7Ff4xzpXYCy+03zzhay5c0ztJkiVB5c0NqNdXxlCN8XaMNr1o5a4QgsW7rk3gxSPWkqVvh1iARTXyDgroawGjMOsSFNbd0GVZL0iUcatQCiH+C1Ahu4yCsf4AyPxZhoGnHhjGZl9mRc2HZkfYhcUCtR6sh86lEmO1WM9hu3+YjqfcmAcLNC2azt9xKnjeOSyHKJoYT7ziX0OLvs67nMGJ4GRWBsld7rXvDv9Z1AIuP6Y6SvE9dB28x7SyKZr5IeiXe2PPgHyQXXJNb6HMFKpcqIDiOHZkBTb6qxE9u9K27fLav3rcPXfPJFvbkUbRg==
Received: from MW4PR04CA0123.namprd04.prod.outlook.com (2603:10b6:303:84::8)
 by IA3PR12MB024753.namprd12.prod.outlook.com (2603:10b6:208:53f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 16:55:47 +0000
Received: from BY1PEPF00026956.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::57) by MW4PR04CA0123.outlook.office365.com
 (2603:10b6:303:84::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:55:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026956.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:55:47 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:19 -0800
Received: from tholeiti.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 08:55:14 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
	Danielle Ratson <danieller@nvidia.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Richard Cochran <richardcochran@gmail.com>,
	<mlxsw@nvidia.com>
Subject: [PATCH net-next 00/10] mlxsw: Clean up error handling in PTP and parsing depth config
Date: Tue, 15 Dec 2026 17:54:46 +0100
Message-ID: <cover.1797352127.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026956:EE_|IA3PR12MB024753:EE_
X-MS-Office365-Filtering-Correlation-Id: d4df94e4-3e2a-4324-8f77-08df5acc440f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|261021121427099003|10067099003|261009223027099003|261102123227099003|261026121527099003|261021123027099003|261021135927099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	zSfA+UynhSvQiqpWbW05bn7XBBIUuK9uU2mDOVLO2cEJYwfPNzhKd22etWYrbjmO3ZrR7o1dwzLZ9XVd1LsiDbAly1Q24JX/nw+7VcBhEPMm/vGlBK0ypOhX0Iff2CBB9LpaA6LA0TSutoxRMv8rCHph5VYCOxhdKlxKVPWtOnjvCub57dDIbklVaojTbnwrp7X66E9tyseODifSyl0lYrOEN1+St3+KTr/nYHTEsBJwK8xSWm+xqnlV7rDODFEgMUbn78FtQOlBaf/TsKOR1iocCKp7A73N9pkGgqqbefF18ZAAqEG4cyt/krpN3mKisIZDx/qVA311SbraLO3bxp3PSEONns/mJTBQvFIQfGC3UD+fR9RhYdKyDh6O09Nx0oRdas+MCQiGRx0AUExkqv8qTOCUGLwfu9iRB/KhmbdkhoIzNcGTpiRtJIDWUCahqIKzbvosCBL4nC9JLF+XhoS1bfVhQ0Mth8uPwwxYzgK85QM9kFZ2INoSjSVkmxGssraXFRQKayzve7QP2ElPNg0uCf6Ws2Q2hMJ+mGt2jHLDAU+Nd8sNUWi441yQcYqRcHh8ZRJQC/hJTNgdLf4E7NpM2Wf+keowLiDC8v/k2faJMow51Bsgbj03YOT45GVqbaahe458ZVAl18BcgQCAhoEcl9wwZPs1D0szDIyjf3flAXBMNEzVnl7wqMvBb7FsolNLxmnIzXYwRAh3c4Rl/w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(261021121427099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PzRFPqT5mieSkzaBJkyyZMAcCMtKY93VythFkuU7f/tuXYRDY31/90BEaM6KFWuq2U0RWGVKMONsGMS/f7R0JcEHU4dqoyftFwM+9rBbAWtph2AAVhG1bqqivcR111QfxfIWoRa7J0RZSBUzO3Txh4rJu8NRgJ/hMeG18Bbedt8WLCOx5KZNPaKQI7e/LNtywcTfddK+2j6cg/TseYBHNJsBZm65A64+Ym/PuRt41Gao+ia1sQHi/rDL+VEnNF8mhfDtLpHNSGumyQKN7FdRDz5OwwcNwWhw1o/f5AOuxY0DsqXyKQuoZuvWA9o8UF5VM23qGbiNxI1P9jZTEDOur8gWrKXTm/k+SNiP1FQXKgq/vxFhp8pp/YMdmjFdVS0mpOcxgTM0YrRYd5RKDOzBsU48joTt//mtvhTB663FnoGHn/WDc8zOra+gg1+PZzyq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:55:47.1232
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d4df94e4-3e2a-4324-8f77-08df5acc440f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026956.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB024753

This series started from an LLM-generated report that
mlxsw_sp1_ptp_mtpppc_update() does not roll back its work when the final
MTPPPC write fails. The enable side of that was fixed by
commit 1dadb4afc18c ("mlxsw: spectrum_ptp: release parsing depth on MTPPPC
write failure"), itself a product of an LLM report. Looking into the rest
of the function turned up that its disable side has the same problem, and
that fixing it properly needs a bit more than a local tweak. Subsequent
reviews of the patches with the Sashiko LLM reviewer, using several
different models, surfaced further issues in the same area, and the series
grew to cover them.

The core of the original issue is that mlxsw_sp1_ptp_mtpppc_update() serves
two kinds of callers with different needs. An ioctl that reconfigures
timestamping comes from a user and can be bounced, so failures should be
rolled back and reported. Port teardown (port split, devlink reload, driver
unload) either cannot be called off in principle, or can be called off in
theory, but practically it is impossible. The patchset recognizes these
different needs, and the main concern is adding a new callback for
deconfiguring PTP in a port-teardown context.

The patchset progresses as follows:

- Patches #1 and #2 address a preexisting race and missed initialization in
  the PTP code.

- Patches #3 to #6 make adjustments that prepare the codebase for the
  following patches and themselves do not change behavior, with the
  exception of #5, which introduces an error message.

- Patches #7 and #8 add a dedicated teardown callback, so that the port
  destruction path does not try to roll anything back: it releases what it
  holds, logs an error about what it could not undo, and clears the port's
  timestamping state so that other ports do not take it into account. This
  also fixes a Spectrum-2 teardown path that could leave a reference
  without an owner.

- Patches #9 and #10 then make the reconfiguration path actually roll back
  when parsing depth or shaper configuration fails, and fail the request.

None of this was hit organically. The error paths in question need a
register write to fail, which does not really happen in practice. The race
and the missing initialization are real but narrow. Both were reproduced on
HW, the race with an artificial delay injected into the window and the
missing initialization with a kernel built with
CONFIG_INIT_STACK_ALL_PATTERN, but neither has been observed organically.
Hence no Fixes: tags anywhere in the series and this is meant for net-next.

The series is not exhaustive. LLM reviews have identified more issues in
the general area, but the line had to be drawn somewhere. Either the
connection to the core story of the patchset was too tenuous, or the fix
looked like it would need more code.

Petr Machata (10):
  mlxsw: spectrum_ptp: Serialize PTP shaper work against hwtstamp_set()
  mlxsw: spectrum_ptp: Zero-initialize new_config on Spectrum-2
  mlxsw: spectrum_ptp: Pass proposed state to
    mlxsw_sp1_ptp_port_shaper_check()
  mlxsw: spectrum: Drop the last parsing depth reference after the write
  mlxsw: spectrum: Add a fallible parsing depth decrease
  mlxsw: spectrum_ptp: Split up mlxsw_sp1_ptp_mtpppc_update()
  mlxsw: spectrum_ptp: Do not roll back during teardown
  mlxsw: spectrum_ptp: Do not roll back during teardown on Spectrum-2
  mlxsw: spectrum_ptp: Roll back failed reconfiguration on Spectrum-1
  mlxsw: spectrum_ptp: Spectrum-1: Roll back on failure to reconfigure
    shaper

 .../net/ethernet/mellanox/mlxsw/spectrum.c    |  34 +++-
 .../net/ethernet/mellanox/mlxsw/spectrum.h    |   3 +
 .../ethernet/mellanox/mlxsw/spectrum_ptp.c    | 189 ++++++++++++++----
 .../ethernet/mellanox/mlxsw/spectrum_ptp.h    |  14 ++
 4 files changed, 193 insertions(+), 47 deletions(-)

-- 
2.56.1

