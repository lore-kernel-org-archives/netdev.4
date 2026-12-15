Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364802;
	b=KHBaD5+vjeqXEV4yKyelwhsJyMT0sywjpEgxg7mV01m10V08Wi67Ew7OOugd7eTydJcs
	 x0nZ/uuBfW9/rubT5wrkR7J7p9QIUYnSdkbAADVoTrJVsjduDkZiS6ZOfIL3DyM+CVdJY
	 nwBPx9QScE24VJWvWFLSDExLL48abW9Jihzv4aUMuOZWU6vD/IF3Pe6L+RcyLKlBsWgOm
	 1BivbYQ750ghaG0o+K0r+Fd+K+NFdVmbWDny2TrWfDfMpYf3XFH6pGkk16jNHUlkkmSDs
	 lxKflCrit/CBe+2rZ3/VmEEZR4qQ291ze0aDLxtL+DFQByx7o1/Vjh5nIFuG0qeHZCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364802;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S9fqqwZaUWPUvkqM02k03mu7736fEOiTSOZJriMLJpw=;
	b=tpuvNWobYnEQvoAiMnL/NyLbpca2h3rk3nDWfjfi0fCCSBIFTaDPLoX57z1dOAq3GWll
	 9ZYPhLXCpKtQIwz4QNaYx+7lvsPBZkHUfK6cuzgaNFi8ic7CWUj84oyk6S9TckU5T9f+d
	 hAk02YpH0eEPpQiVZoB/kwJEqko6DP1YQOBIw5QRvj90NY6XmzWPaMztkSB/Ihfp3Nz+b
	 0U/wrzcAV5PAGwhpl+tmm7z8KjQbTcd2p4HBf/6to640aPZN+u6YrUy49ebgczVXLlKXp
	 s8I19MuoauNMLIT0/q+qLU1J5j0iSc6iEJ46e/rNOEmuezudJ+jUajBWmOJIFiOJn9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YR0lA/MW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB17606A339
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YR0lA/MW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797364802;
	b=s5+YCisKyy+r+8Be3LRctlldSzsENPGz2YAzoEQo2FVjbsub9Mg3yq19TMzppspfdx3t
	 MHA9paWrPuffizLgMhnh3fGEQEKCppMpOoMq7uU30TaJv1u7oxm1zqUFHWjSjSAVqAwA4
	 4Jvf3QN9YOUElOTWudoGs+Ku9Jd4ipfBSGVT4/oBxdJ77ZZaWhmTmY7i4X6qttcNVA5a1
	 8rjEDP2nKUyo3LektmM69ETUYT3weNzv7DsAd/mXjCozB/DIFLbTfPnuv2A+ceMMBpXUW
	 r72/vWk88Ztfkeu/pjbFdYi7IJomM2VJT35HADCg4kK3RquvOIQJbJPbF1RKajD9iVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364802;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S9fqqwZaUWPUvkqM02k03mu7736fEOiTSOZJriMLJpw=;
	b=AsYrY2gDn/yt/XwWMX9Q8vBNrq749sYTNmMNJDV7p1/R3Ih8dHTTTT5Hwjo7ozTSH44w
	 MIDJIa022evGBj4cbBFBfUjYBVPvUoUt0cw/BC5YJTD6+LoKmfR4Q6xjT5zxXe2UbY1EL
	 XYEoYbkhtgSM4/1/cjv8/dAN7opSDMcQEA/R6/9P6pUwp6S5z4QYWWU2Ohsn4citn3BH0
	 sCIN1OoBTirmMNF9ebMDcRlxF/JFjJLw5/Q03PD2TWsr41Fm2VjB4Wvp5Bbh1lhk5wFuE
	 D8HUVAbnWMAGxmm5hK6I8QdTQVrVsKyxcAwCLcR+dlbH6mP7JdBOtC4sAotYJoEAyVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F0AF1F00936;
	Tue, 15 Dec 2026 20:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364802;
	bh=S9fqqwZaUWPUvkqM02k03mu7736fEOiTSOZJriMLJpw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YR0lA/MWID0lJDSl3mtnaVZFD9ovshlX2zEMv5x8hfli3fEAqOxYXVHHjwA0ZzEfb
	 +FXNhmbCgz4t7qJYdSaQ57QtD+wlVvyvIsVgYvsjyPTJ90uY0dfrlwaIRvXmz7BUFt
	 a4eQIPrWxenU9OdgbaSs+N9JBo0zYo305scZWFvSrH2OMpCwtyRobqE1Xm/I4wLA9w
	 dszjW31ygNKsB13YAaZ4tlWokKtFabNb3pQ3O2Syc3Zi1FQjFIQgWt3DVzUe5ndI7m
	 yqet9GGEBbFfKgvRxc79dT54OBlf8GLd/s/knWRhGY3Ijl/FmcSO9f3ssq/TuHadez
	 h0USAlMLffRAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54C4A5430E;
	Tue, 15 Dec 2026 20:00:00 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:59:56 -0600
Subject: [PATCH net] net: mvpp2: cancel stats_work before freeing the port
 on remove
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-kbug-l2870-v1-1-f77cd00a4b0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIADycIWsC/yWMQQqDMBQFryJv3YBJsBWvIi40/2t/lSiJloJ4d
 6NdzsDMjshBOKLKdgT+SpTZJ9CPDO7d+oGVUGKY3Dy10YUau21QkylfuXKWmLQtybaEFCyBe/n
 dsxqeVzR/Gbfuw269NjiOE7GVyi9zAAAA
X-Change-ID: 20261215-kbug-l2870-c3ded138d3ad
To: Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, netdev@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797364800; l=2187;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=1lgSJCKVAulLL8UBAsKT/CH57Dapd6i5Q1h0oEUMLLY=;
 b=kL0EL1YEqdmtAA7FAOzXolyuiGz1QiBEwPig2qRmNJA2qdBM7sliT9IK+SYXce/Ntg4tjqLVK
 BUMk/mUsSMHCSL5spDEIxkMBvnoTtjk2e9edOC/kgYuX9wLqnn3TkAr
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

mvpp2_ethtool_get_stats() starts the self-rearming stats_work even
when the interface is down, and only mvpp2_stop() cancels it. If the
port is down when the device is removed, mvpp2_port_remove() frees the
net_device, which embeds the port and its stats_work, while the work
is still pending, leading to a use-after-free when it runs.

Cancel the work after unregister_netdev() in mvpp2_port_remove(), and
destroy gather_stats_lock only after that, once it has no users left.

Found by a static analysis tool.

Fixes: e5c500eb298a ("net: mvpp2: fix GOP statistics loop start and stop conditions")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/marvell/mvpp2/mvpp2_main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 35adcee9aa24..d09a7f1e2660 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -7203,6 +7203,8 @@ static void mvpp2_port_remove(struct mvpp2_port *port)
 	int i;
 
 	unregister_netdev(port->dev);
+	cancel_delayed_work_sync(&port->stats_work);
+	mutex_destroy(&port->gather_stats_lock);
 	if (port->phylink)
 		phylink_destroy(port->phylink);
 	free_percpu(port->pcpu);
@@ -7830,10 +7832,8 @@ static void mvpp2_remove(struct platform_device *pdev)
 
 	mvpp2_dbgfs_cleanup(priv);
 
-	for (i = 0; i < priv->port_count; i++) {
-		mutex_destroy(&priv->port_list[i]->gather_stats_lock);
+	for (i = 0; i < priv->port_count; i++)
 		mvpp2_port_remove(priv->port_list[i]);
-	}
 
 	destroy_workqueue(priv->stats_queue);
 

---
base-commit: a6beb9999c18f98613e49465ff52132969d5f5e1
change-id: 20261215-kbug-l2870-c3ded138d3ad

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


