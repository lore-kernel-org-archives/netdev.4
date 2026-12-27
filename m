Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343175;
	b=fiJDG6CY0cEB5xtTFXNq9Axt3os0KkF8j3wV1qLF5VRr0zozcZS5xRrYw+OMKa2FP3s7
	 YHzmKIRhEqZcmaI//Z+Uycl81KMsIMmKPm2D+AnPDBUtEvoTSv2GxGhagAmpp5GTNLWgt
	 LvyqQoP94rmPeHo/YOvm/W1DowNhMR5NQYOChRKtNfXFpR317+xy2SoXxKYAGFtl2vY8A
	 6T4r2IDPjRSj6Ik6XCBt/+gzYpWPLJwLgaNcGcAsJ03cdLNg6cYWRHpVgzcpL7O2q8tZF
	 ONwzm0ZpquCUXa8c/OjvYWVXSNUx1tj8Y8AseOl7CXJltEiQeYQATwrzxuUcYmyKvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMPRUrn9arr9TogLHJJTtiSnrbMuyagJds4RGZgZNb8=;
	b=EsFSeR5M+fRbsUAc4Df1fEbb1vjx9BYvZy2tHp3qpo5q2n5CWKQu12WI15+nErvm7ftX
	 dwozzQLUXKTRr2Hdp4VkRv+oERX0WfJchXVhzeTLLqEUttFUE/UCsHuDMLTK930CAOZEc
	 VMuYealgK7dXSiF97GoXR6z11ZwItgq6wlRbz5uc9fSXHUAKIrVVDaP0Bv2rkaDD6+SBG
	 Br9KHXHMsf0lqaLWvQaQ2Yhfa6ZsQ8N8anB+o4WLBu1uCox/+RE8MIqM3eWpHO20LxJ8p
	 0zmpNnS8Baitk/SklUBuMmT1ATQAz1yYC4y7ELnuPny+ui3Qq6IGubTVCbaJOh1ULGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJWVw59E;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD86606A323
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD86606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJWVw59E
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so5273722eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343175; x=1798947975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMPRUrn9arr9TogLHJJTtiSnrbMuyagJds4RGZgZNb8=;
        b=kJWVw59E5XEeLzBOXHIG/Chx1HtizkgaYa2GGLacvZZ9Dc0LXPIUQTHXjqUDjCkxhv
         QVEiUUOFSnIGnt9sBzfjlf8Vrrc2bjNGnagQ7UCahDCKLw+yfv4H4mnombX35MVOH5PJ
         zPVOiIR+AuR1K/lUhixer3w8m1v73p1+laOkJ6iBj4gSvGLvB5vaGjuqSW+SOdh0u9kH
         rNt099PDhcwzOOjAbkPdqT91w94HxZYdoTL46Xh00UMwyt21jQwQQuWhuuoQ+TNjC+yR
         SxLd/M+QfWBf4WX/OFGfPiId4ypZ1YBwTl+ap3Dl4+B8rDsXwOsE0AFfuI/L7aTjO4Ys
         6bNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343175; x=1798947975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMPRUrn9arr9TogLHJJTtiSnrbMuyagJds4RGZgZNb8=;
        b=J54FFKatqMcjtJ7aMtlYdTaIb1QtZzEYv+0oeGEGToEOQc7vID3qRiz1ulnjw/iyLZ
         I/FSQYJraYMymuMnK+bIXeKGnBDF8qG/NWLVaGLxJ6sQapk8sDgqckQEO7h5PWasFyK8
         WeoUuiP+xjVWlc0q+oGtaV0iPz1y2I4kG9b8Brm6gn6Rn7vCk20xFMqk5WnmJOFB1NO1
         v1Hx0ijC/JOBu6uVx8iQ3/DQSRLOfa6S2C6bXHUuv4kkuzmYQVVMixLpekLZ+VzQX9ji
         btLnMjg6nxn6h/PF+VA44tMJXRS4KGSIX8woQgerUu5YBg2gN5PF0AEeD2Twk51bPTKU
         WhGw==
X-Forwarded-Encrypted: i=1; AL+hErH3DPDeIa8rXZMqPKREGfOVTRXuQcgyMTVgD6eSdlBJrKkSpFACunCpkQVLMMYZs5dKa7RiKGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt68hlfzBRH/36sTfKiff2o2OarsSWp/AUonB5GE9IIjV/OiTi
	2miHLl62Xy2XGvOLbqM5tf+66zcI5wwKGwfo4NuLkc2wF4bvtZuVsUdr
X-Gm-Gg: AZFdTZcah9KDSjPggzez0WGafFX+6UFkMN3yyrOVkitGcUh4Fso54dN3kZTFyGF0yKM
	bmjeWTqIk1ERXH7TwrZPRMnPBH4C+cB/goKBXxhqv+p00ixkvF0VEpAlzW52hZKKtkd9SI2W8cO
	q7rezY79/1DEjJ4Iw7Zf2BJLNjUW+/ySWWZrb6qoyStLZyE1BrjtsJ19NsIWO47zytVbwCFwsyY
	fq1VDonOdzaeF+SPx1A2sGi/t7l/a2wCpSIdzBevr0cA+KAM9HEr/SeZr8sRjfb1o+vFTsljTil
	7pwlORacnQduwkeuLem1MNWhjVgvPTmBoCX48zrAspx1BPXP+oaqwTxKSnNCeRIl3cnNI7MxoLi
	jnaL2no4EFTUgxPcTjf2tXPtrGLPWSP7N4gGjSpy1zozczaLDdhI8hts4TfXq04SXDipGuU13F0
	xibTlWvXqDCG5j7Un+pN6TZ32YiyvIEGvbEnrcIQVRGZBezoY5t1Su+Squkq77efxrjTYkfvQwG
	j9SmVAjCNFPhKDPZg4qw6W8qztDKhDUC5XLeOKtlup4Rjs55SScGGi1Y836ENZp8/DBfqhGOxMr
	ZgeXh7q7ozzJnU+dvp+jcpuQd0fLWspLLTfxFkQ7Gbtw1fQKHR4WuVhg9i7DXFbhw/wITrRSZkX
	7vQVPuDjlec3HfIHPAux57nfpTRNqXaESZ6dl0BDT5+o=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr24715146eec.27.1798343174613;
        Sat, 26 Dec 2026 19:46:14 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:14 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 8/8] net: mscc: ocelot: clear the bridge of a port whose bridge join fails
Date: Sat, 26 Dec 2026 19:45:53 -0800
Message-ID: <20261227034553.633508-9-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227034553.633508-1-koralilgun@gmail.com>
References: <20261227034553.633508-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_port_bridge_join() sets the bridge and the bridge number of the
port and applies the forwarding masks before it calls
ocelot_add_vlan_unaware_pvid() for a VLAN-unaware bridge. That call can
fail with -ENOMEM when no other port is a member of the VID of the
bridge yet, or with -ETIMEDOUT when an access to the VLAN table does not
complete. The error then returns, but the port keeps the bridge and the
bridge number.

For an ocelot port, the error path of ocelot_netdevice_bridge_join()
only puts the bridge number. felix calls ocelot_port_bridge_join() from
felix_bridge_join(), and on the error dsa_port_bridge_join() rolls back
with dsa_port_bridge_destroy() only. It sends no
DSA_NOTIFIER_BRIDGE_LEAVE, so felix_bridge_leave() does not run. So
both keep the state, with these effects:

- ocelot_apply_bridge_fwd_mask() keeps the port in the forwarding
  domain of the bridge while its STP state is forwarding, so the switch
  forwards frames between that port and the ports of the bridge,
  although the port is not in the bridge.
- ocelot holds no reference on the bridge. After the bridge is deleted,
  ocelot_single_vlan_aware_bridge() reads freed memory in
  br_vlan_enabled() at the next bridge join or VLAN filtering change of
  an ocelot or felix port.
- For an ocelot port, ocelot_bridge_num_put() still finds the port in
  the bridge, so the bridge number stays in use.

On the error, clear the bridge and the bridge number of the port under
fwd_domain_lock, as ocelot_port_bridge_leave() does, and apply the
forwarding masks again. Before the failed call,
ocelot_port_bridge_join() changes no other state of the port. For felix,
a failed DSA bridge join then leaves the port standalone in ocelot, as
it is in DSA. For an ocelot port, ocelot_bridge_num_put() in the error
path of ocelot_netdevice_bridge_join() no longer finds the port, so it
frees the number when no other ocelot port uses the bridge. When a
later port of a LAG fails, the earlier ports of the LAG still use the
bridge at that point; ocelot_netdevice_lag_join_undo() then makes them
leave, so all ports of the LAG end standalone.

Both statements above about the bridge number need "net: mscc: ocelot:
free the number of a bridge that no port uses". Without it, the number
of a failed join can stay in use, as the number of any bridge does when
its last ocelot port leaves.

Discovered by AI code review agents: a Claude Code review of the source
and the Sashiko review of v5 2/4 of the bridge series "net: bridge:
switchdev: fix the hwdom state of a port that stops the offload". Not
triggered and not reproduced. Compiled only (x86_64, W=1, sparse); no
ocelot or felix hardware. Claude Code wrote the change and this
changelog under my direction; I reviewed both.

Fixes: 54c319846086 ("net: mscc: ocelot: enforce FDB isolation when VLAN-unaware")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 90d57eb6e419..19230d2b35f9 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -2259,7 +2259,19 @@ int ocelot_port_bridge_join(struct ocelot *ocelot, int port,
 	if (br_vlan_enabled(bridge))
 		return 0;
 
-	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
+	err = ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
+	if (err) {
+		mutex_lock(&ocelot->fwd_domain_lock);
+
+		ocelot_port->bridge = NULL;
+		ocelot_port->bridge_num = -1;
+
+		ocelot_apply_bridge_fwd_mask(ocelot, false);
+
+		mutex_unlock(&ocelot->fwd_domain_lock);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL(ocelot_port_bridge_join);
 
-- 
2.43.0

