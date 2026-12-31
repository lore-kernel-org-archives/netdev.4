Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751416;
	b=bdzs9eTAv2lZYeQMLtlpzjqP4jVFctP2C71M8IcAS1JmYQac6PFbbefkIeI9GTa4/2W6
	 uZEiujvgNFdc5lAggJAax7QMCUm++DQyYM78UpQSXIS8upUwCuvINZ7QEIlarYnNl8iz7
	 ANU4rwp2NbnN2jOr6LGswPt/aJLcMmefiGAO1GDEM43W4R3QxpwxX6wtz11qPmcJApJO0
	 OEr6xpMRQq2MDOUwlfHYTerQn9l3v3kh+aYgD5sQKsuafVOhZl3WKT2xs31706Np9tmGg
	 kcILTeXMe/rEN6lc/dAOURi9jLasbY9LK7OjLUhN4qt8ZBQ0MrsNablDJKkrxStdtyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751416;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OeB4uNeyyoFOu+2yNB5f2w6q34kOoTrFYIaczS3ARco=;
	b=m5NqZipp7W94N94lkSOIaT7nDJOtEUwIMhm3c61JvOUXOVh4V3KUVFdfo7zJXulbDOop
	 PeRN1/dDh7HAX1/EvWknQgi3KfVsOg51sG1ZfZEOi3CmBtX7GNyc3/LSE4H/HVooC2qnr
	 yIdDo1xdj8+wgqFCbJJeTmtlgf2HW5JcrEQmPfOgXZPaXepadbIVjJX40UE3svra3u9wn
	 JvK20tkOjIclzau6vvC2Qy/Wu58xlKMvwL8gKp2Zyf3+eKa8/Ho7gJmWnPxlszOiN2gxV
	 RCOnWyYMpxHTEjW0KSyHWjAA1TTzYqIFlrMDojZVKcnLYVM2H4yW2UN3nHFQlkM8Akw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=t4t.net;
	spf=pass smtp.mailfrom=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=sJKXErbU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wmEfUbTH;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0258E606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0258E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t4t.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=sJKXErbU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wmEfUbTH
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 3654AEC0260
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:10:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 31 Dec 2026 16:10:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798751415; x=
	1798837815; bh=OeB4uNeyyoFOu+2yNB5f2w6q34kOoTrFYIaczS3ARco=; b=s
	JKXErbUyx+xvIEa3erH6EbJSl3lMdKzdubNEXzBknvlzQ6rMfg5H7mmPxSchayFv
	wpXKChdM2Uqk7VwBJ0DFVIJThtOZ+jUJFOYLMKCKcVS6gP22eIh4/Jany47yN1r4
	xe1aSMrruiDOtYjKgGDi3Lwp9B0/chxnWnrEASDFU4JMVBJapA1S++8+NUod1R40
	rElKYvmBGb2766BCFP8k8WXgEnkq8ILidqF7i5iEhzrhWqnPe/T7vtthFsKKcCpa
	95ztlGE4C7WGPTJVN8J53YarJeEGwhDjIpXDpn6gLmtczN7jbJmPykV9bOVBPRtN
	jlQiHUwLkej4e5SBXWKrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798751415; x=1798837815; bh=O
	eB4uNeyyoFOu+2yNB5f2w6q34kOoTrFYIaczS3ARco=; b=wmEfUbTHa9SEnTmLq
	r8r4k1zOCWDvAnjbuoILYeM7GUGIcJMZqDbMCPmc/TJg5Ins/+93srsfoa3ehI21
	nU1H81zhpnPo4k8hlBTHfTxK8mSLbBsHOummm0jZSsWE/U+GzsY198BW8Zn7m0oX
	KHYDGVgYVSL7nkjxTXqpFUYt1xBb2ncAS76GNDMCBWvw31oOyETjXF3JDSeLCoR/
	NppEoRWWFjqJP3KsNWEBulwjIpq6L1dGnGxxB1fTPhIl/zcTrvAIilXeWWS3WYpP
	Vu18xjjhIUoGHKZwhvmnpOXXJgNo6TgwBZ2IIXohtYpNFVHloX7nn5oUv+GaucSY
	NV5WA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798751415; d=t4t.net;
	mf=PGVsbGllQHQ0dC5uZXQ+; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:D2+1K8dOp+37J8uH6+7td5bgZDZP7vC3f/Uk4FZCeWjBql6
	8k96d7OpTN6j897B7oyb2QB+HDDMRp1rl1/8eGa7eOU9XTGjXvKCDI6zgHEe5WYk
	IAh0CdV5+gcsD8//QL3gPQ1NgxHSEA/hdekLyOlAQqpVeNxBhEZnQaEQkHnVEBBw
	JZKYPjIlBtWi7pggPANoruSlgwzvcznC3Y1ElNRQMEOolxshjH8Ghf/ucNnb61G2
	2vxs43uJabOYq8FGIz7F5R1Yes08g4j5rR8SYrzj7UITtg40TVxdbmBJ/iu+/Ezg
	lOrfMzvNv6wIhHHxbyKMXKizi73txWxQhEA/8tA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+HZp/ZKh9QFsVbezegzB341XYr+EWqz+3kkx0EVKle0=:FyNzwq0scb5M4yTDMcKKGNJ4PiGYEyzPrT16q1bkUSI=;
X-ME-Sender: <xms:t8Q2a6Ij5Dxw90_W1NA5DqYyz1739rBrJKPAXdTnt4ozYDfCXFW-zg>
    <xme:t8Q2a8PCaNMNYF1zFp8sO-d4Eb_LQCwzYT2sxM5-MRVy6tAJ5oZTR5vj_lfNby5gE
    D9oXkZnaRUJoit4mPyQS7AZ_toy7yYItwXbM-fhD-emnmQ_HEMjZGe3>
X-ME-Received: <xmr:t8Q2a_pqBNbGHWHjRsAc5XKUAqbSn66zeTZ5Rc6_BzDthSP4nczWYxigwQO7xItIXSqjn4_o7Fv9azXx2IjfwbslM-IHI7pD5kG-zHMk84lTfYAaVQ>
X-ME-Proxy-Cause: dmFkZTEuF1GILDO7NU1btwEmN1JowPPuJsj+fJRu7hgU8WjD0F72icb/e1Y1vhKOhrXu/a
    d+mmNb7V+tOzUC/jfDJMfDwq+FQBRdZ2GA/GRV5VlOYo75+/IXX25qU8efVsGWV33Qi4/Y
    Mtc7//yFEJhsc6y93OSplwh7uYPEv0ip4In4ywAHRH5jKyWp82nt6PnRGFmp7r6l4Q122m
    Hezo8xCkY9yE3cu/QQLrDxqHndR4hOm4rAvmgd/1chQqpJm9jaAwgpvMo0ZKKtJ7Hp+erM
    F69oQL4PJMO83UHEBlMbKKr0AIPLxM4jSqteVM0GzXxffexWMk2hVJeMmJHyv/f1e9dKDt
    u+ZLA6SBtapxgglqiYux/0CkudaSgBWVJlywDCgZmGKDO6Hs2sNfIMMHs73JhNyAG3ospt
    Ox0Jhas1kpckDIsuCzO2gUIRXirG5gU1oh88jaw4KpWv7MH3Em9NjksWC2jN6600QgGcqI
    RkUM5wIs2KFX9zjjjFO87VTVHYjVAFSDSVOi4cUj2FU3+kXqm1mICYT7m4O8eRuxejojKa
    ajGA1tQciO3L9h9Y63NgVGIJ4slSPbPGdlQaQoM8mC5E/8qUUmR2wLn4ItMj+6oUoag7hE
    lB6oy11CAKhlS7JhXheVVWIyTHp1gW93bOFB0nP5IQfhJ81AjH+jNTjZp9Tw
X-ME-Proxy: <xmx:t8Q2a3ILZPyUW7hKIGWQVUmxcOZMdTjz1AMB_n4hPG0QXn3-yY_gHg>
    <xmx:t8Q2a-0-v19STBOa5jhiGA0IjfXu0npz9YMvh4kZst-8zoWMCsLhPQ>
    <xmx:t8Q2a4UG6ubNKOI-28jmu28e9kjDwGN4cCAMDFopJbkFeDYGd5-Qsg>
    <xmx:t8Q2axyMnBzoxOkBfG_GK9hJUON1KR1eAiGPFxQc2GDGsvDhSvyTNA>
    <xmx:t8Q2aycHSGe6YIB5vVe0sGgl4wvR-ts8bTUG1eZ8-YDS8GUmFp6fYZuj>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:10:13 -0500 (EST)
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
Subject: [PATCH iwl-net 2/2] ice: persist bridge port VLAN across VF resets
Date: Thu, 31 Dec 2026 13:09:28 -0800
Message-ID: <20261231210928.37289-3-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231210928.37289-1-ellie@t4t.net>
References: <20261231210928.37289-1-ellie@t4t.net>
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

ice_eswitch_br_set_pvid() programs the VF VSI's port VLAN directly in
hardware and sets port->pvid, but never records the VLAN in
vf->port_vlan_info.

When the VF is subsequently reset (for example via a guest iavf driver
reload, FLR, or host MAC update), ice_vf_vsi_init_vlan_ops() and
ice_vf_rebuild_host_vlan_cfg() consult ice_vf_is_port_vlan_ena(vf).
Because vf->port_vlan_info is still zeroed, the rebuild switches the VF
back to non-port-VLAN mode, clears the hardware port VLAN, and adds
VLAN 0 while port->pvid still claims the bridge PVID is active. VF
traffic then silently escapes the configured VLAN untagged, and a later
ice_eswitch_br_clear_pvid() runs against non-port-VLAN ops.

Record port_vlan in vf->port_vlan_info in ice_eswitch_br_set_pvid() and
clear it in ice_eswitch_br_clear_pvid() under vf->cfg_lock (matching
ice_set_vf_port_vlan()), guarding on port->vsi->type == ICE_VSI_VF
since vsi->vf shares a union with vsi->sf.

Fixes: 2946204b3fa8 ("ice: implement bridge port vlan")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 34 +++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
index 6d07c15..2967d41 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
@@ -611,6 +611,13 @@ ice_eswitch_br_clear_pvid(struct ice_esw_br_port *port)
 {
 	struct ice_vlan port_vlan = ICE_VLAN(ETH_P_8021Q, port->pvid, 0);
 	struct ice_vsi_vlan_ops *vlan_ops;
+	struct ice_vf *vf = NULL;
+
+	if (port->vsi->type == ICE_VSI_VF)
+		vf = port->vsi->vf;
+
+	if (vf)
+		mutex_lock(&vf->cfg_lock);
 
 	vlan_ops = ice_get_compat_vsi_vlan_ops(port->vsi);
 
@@ -619,6 +626,11 @@ ice_eswitch_br_clear_pvid(struct ice_esw_br_port *port)
 
 	ice_vf_vsi_disable_port_vlan(port->vsi);
 
+	if (vf) {
+		vf->port_vlan_info = ICE_VLAN(0, 0, 0);
+		mutex_unlock(&vf->cfg_lock);
+	}
+
 	port->pvid = 0;
 }
 
@@ -658,6 +670,7 @@ ice_eswitch_br_set_pvid(struct ice_esw_br_port *port,
 	struct ice_vlan port_vlan = ICE_VLAN(ETH_P_8021Q, vlan->vid, 0);
 	struct device *dev = ice_pf_to_dev(port->vsi->back);
 	struct ice_vsi_vlan_ops *vlan_ops;
+	struct ice_vf *vf = NULL;
 	int err;
 
 	if (port->pvid == vlan->vid || vlan->vid == 1)
@@ -674,21 +687,38 @@ ice_eswitch_br_set_pvid(struct ice_esw_br_port *port,
 		return -EEXIST;
 	}
 
+	if (port->vsi->type == ICE_VSI_VF)
+		vf = port->vsi->vf;
+
+	if (vf)
+		mutex_lock(&vf->cfg_lock);
+
 	ice_vf_vsi_enable_port_vlan(port->vsi);
 
 	vlan_ops = ice_get_compat_vsi_vlan_ops(port->vsi);
 	err = vlan_ops->set_port_vlan(port->vsi, &port_vlan);
 	if (err)
-		return err;
+		goto err_unlock;
 
 	err = vlan_ops->add_vlan(port->vsi, &port_vlan);
 	if (err)
-		return err;
+		goto err_unlock;
+
+	if (vf) {
+		vf->port_vlan_info = port_vlan;
+		mutex_unlock(&vf->cfg_lock);
+	}
 
 	ice_eswitch_br_port_vlans_flush(port);
 	port->pvid = vlan->vid;
 
 	return 0;
+
+err_unlock:
+	if (vf)
+		mutex_unlock(&vf->cfg_lock);
+
+	return err;
 }
 
 static struct ice_esw_br_vlan *
-- 
2.56.1

