Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887837;
	b=j/fqAhM/uX+vjROl0jmOaaBYbsIAlkxVnftz2c0iYtIF+hxteUVeisLv2obxl2RmmQ4k
	 /PNR76LIg2YICn3QPMe7Mv6UQQerd2OLU2yTLDyMNIKxu9Fqsxzkm7QMdUTxF6L9QDW5z
	 7p0EewXL4lCiuS5jyjVKmaqxfHTmZU/a5TeRHhPeZnRYcv3pSWVdx579hWKxHSF8RneSL
	 aTF8ORy9ErAeGIs1x0Qaaxi0TZS0FSiVSEXPpU0dq7ZTAo4ejxg2JszOUcaqTIE3Rv1sf
	 JccgCsAZ8wIjPxGy/RVKdCOG6/1l3Cmyc//3Nb5xLqPe9NjGFYBNhx3lEXqKZp50tAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1D8WwDZIlRbwXOhabQCLvyP4qGjNJ//59CZ7I4vxImU=;
	b=twT807QmWQ0I6RJGatqyELO3SATpWXmA8Wkf5BMWVq/of5s5DuXkvdSTcWetAGBnM5XH
	 IFqFeGkBku4YbO83qUh2gu4/BzX/30BPy4Uxkm7lyrHUaFlAZQsq37xvDfvD2G8S2pMbs
	 OeRjZX+J7ycr6IVu6IqS5qowBkuagmp5M1YsSNUHUIWb/d8ocxtsY7jJhSJM7XrGW8jfY
	 HnO3Ho4V3psZbtrsYJwhGSPgO2WSxpCpjn6OIqpDfCB6Jf+ljCJqO1VG1/Vu73hZetwR5
	 /bPXeUuhdxotqyowe8SXkAbbYU6FtflhcBaACbuPdu1MtijFQsbG3k4n5IxnycK473w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UtWU/K6I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D6A606A696
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtWU/K6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39631F0092B;
	Thu, 10 Dec 2026 07:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887837;
	bh=1D8WwDZIlRbwXOhabQCLvyP4qGjNJ//59CZ7I4vxImU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UtWU/K6ILKWkB00OmhgK17+bEF6Vd09N8ufwZWQwI2rVSsSZwD4E/s9wZ8+mDCNti
	 d+HCOTK2tRyfsDkSxqy5opvoMAYZaEF1DNTMHcLsaB03lsmFZyo82uMXq9c8T7A2Gm
	 5KM9xEzobeXEMr+5ZykUIC41WeRor7XUYACRtr9u6p/xQXtEpHohsEOjWgNs3bzkvx
	 tfmGJGW2HhEz7fUrnjpqBslOOoPQNqJ/9vpGCtdbbVGBiqFlgYg0PwpF9aPxM430u6
	 tJ2UB5yB1z+gUdnLT6jAKJ11prqpEYBjQZ4H5EBVfxxGq5t2FMI2crON7ljOZcaPfM
	 2AydXtnN5EpKA==
From: Mika Westerberg <westeri@kernel.org>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sanath S <Sanath.S@amd.com>,
	Basavaraj.Natikar@amd.com,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v4 1/4] net: thunderbolt: Fix race condition when the link is torn down
Date: Thu, 10 Dec 2026 09:30:26 +0200
Message-ID: <20261210073029.202930-2-westeri@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210073029.202930-1-westeri@kernel.org>
References: <20261210073029.202930-1-westeri@kernel.org>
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

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

When the link is torn down tbnet_tear_down() cancels connected_work
before taking connection_lock, but a ThunderboltIP login from the peer
can queue it again right after. That connected_work can run concurrently
with the teardown and restart the rings after they were stopped and the
buffers released, or run after ndo_stop when the rings are already gone.

Fix this by keeping the works disabled whenever we are not accepting
logins.

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 59 ++++++++++++++++++++++++----------
 1 file changed, 42 insertions(+), 17 deletions(-)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index cf51b9c39f4e..7cda0f70a1f8 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -164,6 +164,7 @@ struct tbnet_ring {
  * @remote_transmit_path: HopID the other end is using to send packets to us
  * @connection_lock: Lock serializing access to @login_sent,
  *		     @login_received and @transmit_path.
+ * @accept_login: Remote login requests are acknowledged
  * @login_retries: Number of login retries currently done
  * @login_work: Worker to send ThunderboltIP login packets
  * @connected_work: Worker that finalizes the ThunderboltIP connection
@@ -193,6 +194,7 @@ struct tbnet {
 	int local_transmit_path;
 	int remote_transmit_path;
 	struct mutex connection_lock;
+	bool accept_login;
 	int login_retries;
 	struct delayed_work login_work;
 	struct work_struct connected_work;
@@ -316,18 +318,15 @@ static void start_login(struct tbnet *net)
 	net->login_received = false;
 	mutex_unlock(&net->connection_lock);
 
+	enable_work(&net->disconnect_work);
+	enable_work(&net->connected_work);
+	enable_delayed_work(&net->login_work);
+	WRITE_ONCE(net->accept_login, true);
+
 	queue_delayed_work(system_long_wq, &net->login_work,
 			   msecs_to_jiffies(1000));
 }
 
-static void stop_login(struct tbnet *net)
-{
-	cancel_delayed_work_sync(&net->login_work);
-	cancel_work_sync(&net->connected_work);
-
-	netdev_dbg(net->dev, "login stopped\n");
-}
-
 static void tbnet_free_buffers(struct tbnet_ring *ring)
 {
 	unsigned int i;
@@ -368,15 +367,23 @@ static void tbnet_free_buffers(struct tbnet_ring *ring)
 
 static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 {
-	netif_carrier_off(net->dev);
-	netif_stop_queue(net->dev);
+	bool connected;
+	int ret;
 
-	stop_login(net);
+	/* The works stay disabled until we accept logins again */
+	WRITE_ONCE(net->accept_login, false);
+	disable_delayed_work_sync(&net->login_work);
+	disable_work_sync(&net->connected_work);
 
 	mutex_lock(&net->connection_lock);
 
+	connected = netif_carrier_ok(net->dev);
+
+	netif_carrier_off(net->dev);
+	netif_stop_queue(net->dev);
+
 	if (net->login_sent && net->login_received) {
-		int ret, retries = TBNET_LOGOUT_RETRIES;
+		int retries = TBNET_LOGOUT_RETRIES;
 
 		while (send_logout && retries-- > 0) {
 			netdev_dbg(net->dev, "sending logout request %u\n",
@@ -385,7 +392,9 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 			if (ret != -ETIMEDOUT)
 				break;
 		}
+	}
 
+	if (connected) {
 		/* Tear the paths down before stopping the rings.  This mirrors
 		 * tbnet_connected_work(), which enables the paths last so the
 		 * Rx ring is primed before packets can arrive.  Stopping a
@@ -451,7 +460,7 @@ static int tbnet_handle_packet(const void *buf, size_t size, void *data)
 	switch (pkg->hdr.type) {
 	case TBIP_LOGIN:
 		netdev_dbg(net->dev, "remote login request received\n");
-		if (!netif_running(net->dev))
+		if (!netif_running(net->dev) || !READ_ONCE(net->accept_login))
 			break;
 
 		ret = tbnet_login_response(net, route, sequence,
@@ -484,7 +493,11 @@ static int tbnet_handle_packet(const void *buf, size_t size, void *data)
 		ret = tbnet_logout_response(net, route, sequence, command_id);
 		if (!ret) {
 			netdev_dbg(net->dev, "remote logout response sent\n");
-			queue_work(system_long_wq, &net->disconnect_work);
+			if (READ_ONCE(net->accept_login)) {
+				WRITE_ONCE(net->accept_login, false);
+				queue_work(system_long_wq,
+					   &net->disconnect_work);
+			}
 		}
 		break;
 
@@ -746,6 +759,10 @@ static void tbnet_disconnect_work(struct work_struct *work)
 	struct tbnet *net = container_of(work, typeof(*net), disconnect_work);
 
 	tbnet_tear_down(net, false);
+
+	enable_work(&net->connected_work);
+	enable_delayed_work(&net->login_work);
+	WRITE_ONCE(net->accept_login, true);
 }
 
 static bool tbnet_check_frame(struct tbnet *net, const struct tbnet_frame *tf,
@@ -1000,7 +1017,7 @@ static int tbnet_stop(struct net_device *dev)
 
 	napi_disable(&net->napi);
 
-	cancel_work_sync(&net->disconnect_work);
+	disable_work_sync(&net->disconnect_work);
 	tbnet_tear_down(net, true);
 
 	tb_ring_free(net->rx_ring.ring);
@@ -1381,6 +1398,9 @@ static int tbnet_probe(struct tb_service *svc)
 	INIT_DELAYED_WORK(&net->login_work, tbnet_login_work);
 	INIT_WORK(&net->connected_work, tbnet_connected_work);
 	INIT_WORK(&net->disconnect_work, tbnet_disconnect_work);
+	disable_delayed_work(&net->login_work);
+	disable_work(&net->connected_work);
+	disable_work(&net->disconnect_work);
 	mutex_init(&net->connection_lock);
 	atomic_set(&net->command_id, 0);
 	atomic_set(&net->frame_id, 0);
@@ -1425,6 +1445,8 @@ static int tbnet_probe(struct tb_service *svc)
 
 	tb_service_set_drvdata(svc, net);
 
+	netif_carrier_off(dev);
+
 	ret = register_netdev(dev);
 	if (ret) {
 		tb_unregister_protocol_handler(&net->handler);
@@ -1446,7 +1468,10 @@ static void tbnet_remove(struct tb_service *svc)
 
 static void tbnet_shutdown(struct tb_service *svc)
 {
-	tbnet_tear_down(tb_service_get_drvdata(svc), true);
+	struct tbnet *net = tb_service_get_drvdata(svc);
+
+	disable_work_sync(&net->disconnect_work);
+	tbnet_tear_down(net, true);
 }
 
 static int tbnet_suspend(struct device *dev)
@@ -1454,9 +1479,9 @@ static int tbnet_suspend(struct device *dev)
 	struct tb_service *svc = tb_to_service(dev);
 	struct tbnet *net = tb_service_get_drvdata(svc);
 
-	stop_login(net);
 	if (netif_running(net->dev)) {
 		netif_device_detach(net->dev);
+		disable_work_sync(&net->disconnect_work);
 		tbnet_tear_down(net, true);
 	}
 
-- 
2.53.0

