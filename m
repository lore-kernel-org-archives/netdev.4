Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.221.207.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498168;
	b=OpViWDKUHdF5ZFE5YhRixwgaw3RmTANhX+HnMhDgP6bd3lQG6fxXUSkyZDrTN/0RPQJX
	 CJPUBNaDwMFntF+DkTFRMw3+sOz9YKl9zEI2IE6XhlJqF4J3xajF0q5F6FMRlfshFSsJ4
	 90bCUjaJEt6fK3dCduv+l3PVJ2V/RDnn7IeES7bYDOfzDfsGuiAZeRzTPNGTAx4YtfD34
	 oAF9G8ZLznwXdA6RYDWkLQKhav60lesihvC59NqF+TUNFxt2/q6XRWOJeC8oqg/C59vH4
	 XX+sbB0FzSYv0MMlsACk3rfM2eu8IMlxHNY0WxNcygCclcQFSwfl2LpjTresN+Yy+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498168;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=SGjaSsHt6TNZXQwbQHSpzTqzTJfWH5gkwzRsdEecAZI=;
	b=fd1kQKzecayhCTiBpCeOO6qyHDBg0E714TchHIlTvYTpx5xJ2y8FDPslhE6Lf5fT0ydT
	 whxHvS9gqBQxYIbY91qFnvQ/C0CN+1I08uSCf64BJEMyyeU6emF5V4rgIYh7esAD3zGic
	 ptVy1TAfSh/8delvwWLR8JnXIV0uRDXiZScaRqE6u5SNWE0zqDpatL2D+fRgnxflcrVfH
	 IHSzK+BQDZlwxCkze944APqB3AhVHlXBsdoGMMB7pEgWgzmGisPztGX/1SfGpBSEZxiDV
	 qEgcUfedB/JyKUDstkVEqQNN40hRvbNjjwtaXQ9K3giI0rGpPuGX45nruCwBPTChLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7el.us;
	spf=pass smtp.mailfrom=7el.us;
	arc=none smtp.remote-ip=162.221.207.43
Received: from bc (unknown [162.221.207.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58727606A696
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58727606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7el.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=7el.us
Received: from localhost (localhost [127.0.0.1])
  (uid 1001)
  by bc with local
  id 0000000000040059.000000006B32E777.0026F34C; Mon, 28 Dec 2026 22:49:27 +0000
Date: Mon, 28 Dec 2026 22:49:27 +0000
From: Troy Benjegerdes <troy@7el.us>
To: David Howells <dhowells@redhat.com>,
  Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org, netdev@vger.kernel.org
Subject: [BUG] rxrpc: RXRPC_UPGRADEABLE_SERVICE self-aborts upgraded calls
 with RX_PROTOCOL_ERROR (-5) on INITIAL_PING
Message-ID: <azLndwON40GMvWAD@false>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Summary
=======

Server-side AF_RXRPC service upgrade (setsockopt SOL_RXRPC /
RXRPC_UPGRADEABLE_SERVICE, e.g. VL_SERVICE 52 -> YFS_VL_SERVICE 2503 or
FS_SERVICE 1 -> YFS_FS_SERVICE 2500) self-aborts the first call on a newly
upgraded connection with RX_PROTOCOL_ERROR (-5, rxrpc_eproto_reupgrade)
whenever the server's INITIAL_PING ACK round-trip completes before userspace
sends the first DATA reply packet (100% reproducible on loopback / fast LAN).

Affected Kernels
================

Reproduced on:
- 7.3.8+deb13-amd64 (Debian 7.3.8-1~bpo13+1)
- Also present in current upstream net/rxrpc/call_object.c and net/rxrpc/output.c.

Root Cause Analysis
===================

1. In net/rxrpc/conn_service.c (rxrpc_new_incoming_connection()):

	conn->orig_service_id	= sp->hdr.serviceId;
	conn->service_id	= sp->hdr.serviceId;
	...
	if (sp->hdr.userStatus == RXRPC_USERSTATUS_SERVICE_UPGRADE &&
	    conn->service_id == rx->service_upgrade.from)
		conn->service_id = rx->service_upgrade.to;

   On the first DATA packet with RXRPC_USERSTATUS_SERVICE_UPGRADE, the server
   upgrades conn->service_id (e.g. 0x0034 -> 0x09c7).

2. Immediately afterward, net/rxrpc/call_object.c (rxrpc_incoming_call(),
   line 453) initializes the call's service ID from the incoming wire header
   instead of the upgraded conn->service_id:

	call->dest_srx.srx_service = sp->hdr.serviceId; /* still 0x0034! */

3. Every preallocated service call has RXRPC_CALL_EV_INITIAL_PING set
   (net/rxrpc/call_accept.c:102). Inside krxrpcio, rxrpc_send_initial_ping()
   immediately transmits ACK / PING packets via rxrpc_send_ACK() before
   userspace even replies.

4. net/rxrpc/output.c (rxrpc_fill_out_ack(), line 182) populates whdr->serviceId
   from call->dest_srx.srx_service (0x0034), unlike rxrpc_send_data_packet()
   (line 565) which uses call->conn->service_id (0x09c7):

	whdr->serviceId = htons(call->dest_srx.srx_service); /* sends 0x0034 */

   (Note: rxrpc_send_abort_packet() at output.c:405 also uses
   call->dest_srx.srx_service.)

5. Because the server's ACK and INITIAL_PING carry the pre-upgrade serviceId
   (0x0034), the client has not yet observed the upgrade and replies with a
   PING_RESPONSE ACK carrying serviceId = 0x0034.

6. When the server receives the client's PING_RESPONSE ACK,
   rxrpc_input_packet_on_conn() (net/rxrpc/io_thread.c:340-344) sees
   sp->hdr.serviceId (0x0034) != conn->service_id (0x09c7) with
   RXRPC_CONN_PROBING_FOR_UPGRADE unset, and aborts the connection with
   RX_PROTOCOL_ERROR (-5, rxrpc_eproto_reupgrade):

	if (sp->hdr.serviceId != conn->service_id) {
		if (!test_bit(RXRPC_CONN_PROBING_FOR_UPGRADE, &conn->flags))
			return rxrpc_protocol_error(skb, rxrpc_eproto_reupgrade);
		...
	}

7. Consequently, kAFS's afs_vlserver_probe_result() receives e=-103
   (-ECONNABORTED), ac=-5 (RX_PROTOCOL_ERROR), with call->service_id == 52,
   and misclassifies the YFS server as non-YFS.

Suggested Fix
=============

Initialize call->dest_srx.srx_service from conn->service_id in
rxrpc_incoming_call() (net/rxrpc/call_object.c):

--- a/net/rxrpc/call_object.c
+++ b/net/rxrpc/call_object.c
@@ -450,7 +450,7 @@ void rxrpc_incoming_call(struct rxrpc_sock *rx,
 
 	rcu_assign_pointer(call->socket, rx);
 	call->call_id		= sp->hdr.callNumber;
-	call->dest_srx.srx_service = sp->hdr.serviceId;
+	call->dest_srx.srx_service = conn->service_id;
 	call->cid		= sp->hdr.cid;
 	call->cong_tstamp	= skb->tstamp;

With this change, the server's initial ACK and INITIAL_PING carry the upgraded
serviceId (0x09c7), allowing the client (which has RXRPC_CONN_PROBING_FOR_UPGRADE
set) to upgrade its conn->service_id immediately and send its PING_RESPONSE
with 0x09c7.

(Additionally, rxrpc_fill_out_ack() and rxrpc_send_abort_packet() could use
call->conn->service_id consistently with rxrpc_send_data_packet().)

Reproducer & Ftrace (7.3.8+deb13-amd64)
=======================================

Bind an IPv6 AF_RXRPC server socket on [::]:7003 to service 52 and service 2503,
enable setsockopt(fd, SOL_RXRPC, RXRPC_UPGRADEABLE_SERVICE, &(u16[2]){52, 2503}, 4),
listen(), charge accept slots, and point kAFS at [::1]:7003.

Observed ftrace (rxrpc_tx_packet, rxrpc_rx_packet, afs_vl_probe):

      ls-112   5748287us : afs_vl_probe: vl=00000002 tx ax=0 e=0 ac=0 rtt=0 [::1]:7003
krxrpcio-104   5768691us : rxrpc_tx_packet: c=00000054 ab8660ed:edc00a04:00000001:0034 00000001 00000001 01 07 DATA CallDataNofrag
krxrpcio-109   5769657us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000001 00000001 00 07 DATA
krxrpcio-109   5772880us : rxrpc_tx_packet: c=00000022 ab8660ed:edc00a04:00000001:0034 00000001 00000000 02 20 ACK CallAck
krxrpcio-104   5773347us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000001 00000000 00 20 ACK
krxrpcio-109   5774247us : rxrpc_tx_packet: c=00000022 ab8660ed:edc00a04:00000001:0034 00000002 00000000 02 22 ACK CallAck
krxrpcio-104   5775718us : rxrpc_tx_packet: c=00000054 ab8660ed:edc00a04:00000001:0034 00000002 00000000 02 23 ACK CallAck
krxrpcio-104   5775765us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000002 00000000 00 22 ACK
krxrpcio-104   5775984us : rxrpc_tx_packet: c=00000054 ab8660ed:edc00a04:00000001:0034 00000003 00000000 02 21 ACK CallAck
krxrpcio-109   5776030us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000002 00000000 00 23 ACK
krxrpcio-109   5776869us : rxrpc_tx_packet: c=00000021 ab8660ed:edc00a04:00000001:0034 00000000 00000000 04 00 ABORT Reject
krxrpcio-109   5776936us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000003 00000000 00 21 ACK
krxrpcio-109   5776999us : rxrpc_tx_packet: c=00000021 ab8660ed:edc00a04:00000001:0034 00000000 00000000 04 00 ABORT Reject
krxrpcio-104   5777060us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000000 00000000 00 00 ABORT
krxrpcio-104   5777111us : rxrpc_rx_packet:            ab8660ed:edc00a04:00000001:0034 00000000 00000000 00 00 ABORT
kworker/-32    5783095us : afs_vl_probe: vl=00000002 rx ax=0 e=-103 ac=-5 rtt=19067 [::1]:7003
krxrpcio-109   5792719us : rxrpc_tx_packet: c=00000022 ab8660ed:edc00a04:00000001:09c7 00000003 00000001 01 04 DATA CallDataNofrag
