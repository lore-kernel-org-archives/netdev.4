Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752287;
	b=wp7pstfclbqgoY7lWWgc3qoyRqQAUo6h+60ANyZ9okr5mZgcrBbQlLh/xwmPg34OQ8iU
	 hT1cv9ozNYCPMxYimOHhz+HXdQ+Y0qyKJ6XTUcUqZ+QnKrmcQwEwJrLujXmiJkDK0Rczj
	 uOqKQViCNDCXm3y9mXUHgY6whRbYnRWRIgLdpZs4y4JSAOr9sKbP5tKqb4fAqlzCFA8mk
	 raJ9jIdpjoOWAkbCMtNyBX1/i/6hzp8s02kavibewjG2XwLC58pnUaoGVkRnsgLyQvISZ
	 mXkXuCWNtxOQLbsIlH5zJEuM9kXRK1jeukSsocd2cwPFgK9zBoaXXIYnkkBMU5zcKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t5hQi7eJRgSm6kXV8xfBHp9uc0Qles3NAaeOesEEkX0=;
	b=b0aZuTKYbLL7xH/u+pCZiE55KnWQpcnXUVkeaMHg5HJkWecZa/lU+cLZc+bs4A5CvkqY
	 6Gabu9VxFYHUboOJ5urPwfVm9LmbmPLx4AJB4k6cHlUNVqrkkyMkSBXcoyWgz+wCSGydr
	 PwCevw7xuaoR2BVDpi0ldbP84G+5YpVCaMkzG+BefhSz9XKlIsYoUApAZIxaODWTNJTP3
	 GC4ZPd85tG8d0BU4Tj89RIJM0ZN+WWUA/7/7KedC49pZrfdCbQVVXC1x+2OBNYyM1JMsO
	 K+IwPEHOjxuDC1EyCzhfZSI73UNH0vxvug/94JRe89lzPsPkUc1RnYQy5hEIaHAF4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=t4t.net;
	spf=pass smtp.mailfrom=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=YKSTWjFf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AHjYxyZI;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CEB606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t4t.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=YKSTWjFf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AHjYxyZI
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0965514001DC
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:24:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 31 Dec 2026 16:24:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1798752286; x=1798838686; bh=t5hQi7eJRgSm6kXV8xfBH
	p9uc0Qles3NAaeOesEEkX0=; b=YKSTWjFfuOlnsK/pxVsF6d/ooeccaQe1VF0wF
	Ch7GuRaNnwnF0PAdOdynxX5wAhYRGiq+QKMIfdfldE18QXXbRZ0V9LWpR9WEKur6
	wBgZ7ADc6yGJOOB8XVnTIR49iUfpuNEWuup5eahV2VMZWvftcJD89FYSE0+wDgCF
	5OsqTKgNOd7xUwFWIeT9QUQSRVWA7WnEcbrM3+6p2ois/rW3fVLO5FhoMRt1Iy1N
	w6xZBOTRKt8Th2J2/Q8SbGeVspXR7xqAEpheHrT1hoVjSUtAUxmT7eoEDX6uodyf
	A3R3PKtWrKu4ywawevaPKAshM9RWTRKbFM6y4f4OKxfr0QodA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798752286; x=1798838686; bh=t5hQi7eJRgSm6kXV8xfBHp9uc0Qles3NAae
	OesEEkX0=; b=AHjYxyZIsGNClOk4xXcZ8AmWrsBAOBS8IK+4+Vz+2pFJjRcknzJ
	VNRasYlmUHwJ6GIDfR4XZZMSKfbpGh6yCDUd91gQfkorzKyM+BBJiDCeP2MdkE/o
	2tPwkMC4x34Ub9+tIFvfnKsYc99uENLBmdDoccw08ylWYKa7/5T+cA9oPlzU1Vy9
	fpdGTSGc2n9i0ZrwMJMxd+/1oqOEAJ0nVNZLCL7P0FMupj/oeN4QKcY7tMeyuhjM
	YD1nDQdqg/uMRjGQytxKTDBJLQziywT2e9e/ekWw9IEFPTBoQsec5medzFcqn2db
	G+bbf3tOauEpeN78rL1dPnQ+oH4VHMEfLgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798752286; d=t4t.net;
	mf=PGVsbGllQHQ0dC5uZXQ+; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LFfTLr80bcjS47QoyNv+hZt6EO/Mno3npO3fY86mASxABQi
	FxTVmgJACQUFi3xgGPj2uoiYL4lvBa3LTKC8Ff6ytJJEwobj0/D2ldHwVQ6q192j
	zm4HijyjlxXdYV/QJqUu71MwYrblreSJgCEvFaFp5lBzC23d3YU4J1LfpsE0fLBa
	Yl8+xC4IE2klJbWIU8+/IpeZ5QqVrvVvLlWSSGW/PJ/e2c6s5y3RMiv6YV/YaYGz
	3amO1fBUGPv269XFLMG5EbIQ/jx2DyRx7s87my1ZC0LZZoDlgWk89ikM0P8sfRkW
	amU2d1X4jWCskPl61FI2EMvQ0dXSfSy0DugKKdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:anKuOM9rnm0Ek+jSUqFmMvPErl9cfohym8Jv9ZUKVKI=:tZO8Wz0OPOvzIk12ewiOJkLxJ5Ex1jHvOWiFpbME/k8=;
X-ME-Sender: <xms:Hcg2ayYYbZ1m1llt0ucecL35tExRsGd2nzK0ti2didT_6O8ipW9hUQ>
    <xme:Hcg2a74Lm6cQu3NJJm6ApX_Uuz9UVh-bp5LxZ_fXmuEFMTSzOJ1WFu8XZb3gGueuI
    OZ4SrHeJtk8i7x_TkXNnC0P1GgKe4lNEHmExsQH0rpbGtECH_UAO4NB>
X-ME-Received: <xmr:Hcg2a6--otkkEatEgKTi5zjmN7McmRAkj3ErOM0y9OSjCjwdw12lEg7qsK5r7pndkSHfYyImEPdSp3u8GLZcku_Hb2pRlqCkD8DC4FM0cp7oQ7-qBA>
X-ME-Proxy-Cause: dmFkZTGOJhiB6acec1ai9L68HK5FwAxXm7M8va9+Jd7GirTPPm4DlwMygIh9niDxOozTIY
    Iwtio1kFovTXQQhtCipt3Y5kjHsIVVV4VHWHRYUQTJHtSBGegQ61GZVoxjtkjzdQd3q2Ny
    PN0ZCWDRgEs9btUWEWdEr6mb0VZ16JBrv8fFwpnzgBuqroC7qrf9eWwVgPooyaL3xfUfh0
    miDt1tuMSd2kuCqER/WqNGAxpJ4PwzxpJPQh24P4HN5gyfP4vhz4BH0tqC964bFkbzF6Bh
    cKxHO23uV+u4OK1TUcWV2yImO1Sizcsj/mU416Ivf7WnkvklWKYVTKGpngnTGjCTpi9ylh
    robWsEq+p8KXSBjR8HOG4Ia4lHy7ZbX5UOSXBkiaQEpXeNWJHxU5KcPCN6xPzZBauYM6v5
    mK06+Lwm/zw6bvHTrehwk/X0+ik/4MS/fTmCJYRsP2uJcHxgk8eZDyv7DkVLj2s4V2q/u0
    bv+GcjWYxd36K24SqAq25uXAcOBsLGK8V/fWnwXEAesmpUiqyg6i4tj5z7lYrHfWn7igOd
    luX8YViK1prrRovz7PdOdSVTljR/5guB0Y8Q/Pw4HyjY6QhKML1M8V8wjbLXvEZWDH0xRf
    bEmOC4tOWA6w3dQFQBYS/yRpCzpI5PwGnL5NSn7e2KqHBeZpTaxYSjdG0vVQ
X-ME-Proxy: <xmx:Hcg2a3a2mnpA7s2GSC3Y157ayRkZxoOdBGDR516MPmbgzDGqg5X8mA>
    <xmx:Hcg2az6XgzZ-4ujQAam_YowtvMe3JvjAFd4688DYyopEAb6vjqR0IA>
    <xmx:Hcg2a8kM1z77smgm68Yr-eFY8EckShL8fq4qk32e84DKAXdUiYvOoQ>
    <xmx:Hcg2azFV0NWATw6kFmQ0FtpacHIR5T2bGyM41aiXyCW8plhOzPfraA>
    <xmx:Hsg2a3ihuat3Sy23xBardS6MQeeV9M6Iu-mONSX5sPg_Kx0sSuWoakBs>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:24:44 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net] ice: preserve DOUBLE_VLAN_ENA in ice_lag_set_swid()
Date: Thu, 31 Dec 2026 13:24:36 -0800
Message-ID: <20261231212436.40332-1-ellie@t4t.net>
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

When a secondary PF joins a LAG, ice_lag_set_swid() sends the Set Port
Parameters AQ command (0x0203) with only cmd->swid populated and
cmd->cmd_flags left as 0. Unlike swid and local_fwd_mode, cmd_flags has
no validity bit, so firmware overwrites the port flags and clears
ICE_AQC_SET_P_PARAMS_DOUBLE_VLAN_ENA.

On hardware running in Double VLAN Mode (DVM), this silently flips the
secondary PF into Single VLAN Mode (SVM) while the primary PF remains
in DVM and hw->dvm_ena stays true. In Active-Active SR-IOV VF LAG,
VF VSIs program outer port-VLAN insertion (port_based_outer_vlan), so
VF Tx queues remaining on the primary lport exit properly tagged while
Tx queues moved to the secondary lport skip outer port-VLAN insertion
and escape untagged.

Preserve ICE_AQC_SET_P_PARAMS_DOUBLE_VLAN_ENA in cmd->cmd_flags when
ice_is_dvm_ena() is true, matching ice_aq_set_port_params().

Tested on an E810-XXVDA2 (NVM 5.20, ice_lag DDP 1.3.2.0, switchdev +
802.3ad A/A VF LAG, Linux 6.18.71) with multi-queue VFs on a bridge
port VLAN: before this fix, VF flows hashing onto secondary-lport Tx
queues exited untagged; after this fix, all VF traffic exits tagged on
the configured port VLAN across both active ports.

Fixes: 1e0f9881ef79 ("ice: Flesh out implementation of support for SRIOV on bonded interface")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index dd0c4cf..c945812 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -1517,6 +1517,11 @@ ice_lag_set_swid(u16 primary_swid, struct ice_lag *local_lag,
 	cmd = libie_aq_raw(&desc);
 	ice_fill_dflt_direct_cmd_desc(&desc, ice_aqc_opc_set_port_params);
 
+	/* Set Port Parameters rewrites all port flags; preserve VLAN mode */
+	if (ice_is_dvm_ena(&local_lag->pf->hw))
+		cmd->cmd_flags =
+			cpu_to_le16(ICE_AQC_SET_P_PARAMS_DOUBLE_VLAN_ENA);
+
 	cmd->swid = cpu_to_le16(ICE_AQC_PORT_SWID_VALID | swid);
 	/* If this is happening in reset context, it is possible that the
 	 * primary interface has not finished setting its SWID to SHARED
-- 
2.56.1


base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
