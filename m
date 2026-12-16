Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415174;
	b=heSyEsGidALNWZ2eoAKaUaOLnj8WITfqZMPesPZA36ZfVLVJi3N7PmiiGSecNXxb02Z4
	 eHH1Wfv/qYsXtouityyHV/Nd5+W46jp4147qr29kjNm4kay3rhTLeX0DhFzOrpVd+Phkh
	 hnxOzu2GZozDhUcs5XIGB6YGeo0VXEGugfrzLYqp3mJXM2MZHFCG0iUyAGgDpFCCLK/ut
	 tHp/35Rpdp1q+DAOJX1ofcnAGF+CCxxAodX7sX81laUxO7ZPMGhmJc6GrSeDWmjrUXqo+
	 ChciCDJNctn5UAAJdzWUpzTeMkN/Ncdv8xY6aQWfLbbhKrFEKGSmvbdlB0GPLqjKbQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/69TkAV1xb5oEtv7zO7yoEwURLwJwixW8Us9IeF7pvA=;
	b=q9AZy6Ln2OCDboP56GJp6Kd3a4tF0yLi4ZazBt3mOtAb4fEp7tdp6rBhTYhLp6jjAwhF
	 xFIJk4MgLOUN+PuqPBQaHvI5UHZc1phIejauw2QDRi3Mk5PBTB3YVahTVrs01TIHc424s
	 sK5oeZqZjxj2WVj2pEKp/aBsINEaDVgQwJw0DEKxPlKveK0xz6v1GUR3qbVxRE+NYmsK5
	 fPbE2EVbBsXFJPYW442pJL5UN0Aw0wuutpCvHDegVMt43fMKkd1LOiFLeTfhcXovN6Ac7
	 4zobisoF9LQWrT7bt4qAhcL34lQSIbMtLEM4cVKEjhIepTc1J/5G6uiicBc9k9sVbTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbEl9PxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63844606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbEl9PxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11251F00936;
	Wed, 16 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415174;
	bh=/69TkAV1xb5oEtv7zO7yoEwURLwJwixW8Us9IeF7pvA=;
	h=From:To:Cc:Subject:Date;
	b=HbEl9PxKp4Moy5lT5FV6Imq7d7WbokEtYvz2qAR9Oa1g3kz2yUaskHnCuwhFjiYm0
	 T/VoyZzRLIJ38bDqJq2iFPTfAPKtJA7EHB4uMm3G2aRvp2K3SnYxe8tv85n64DDi5B
	 UlY6A3cpuPzcNhJT8n6f8QLn5yJylZNdBaED1+UZn7PyIpYj/4QKOD7kJYLrakA4Ds
	 p5VQpIaM8IjZKBl/X6GVEP3/Dg9N9Jw5EWPFFmmFvdL5xj7ls+PKZOuzyFP3TCosWF
	 oYDIpoVMEZqroaRPGgkjZ/yW50Gr5g6HEEZGFpMr+1bOk7g5uyHC+Qncos1+4SKeQU
	 Z83Xl9dvPGSpg==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>
Subject: [PATCH net] tcp: limit tcp_min_snd_mss to 65495
Date: Wed, 16 Dec 2026 10:59:29 +0100
Message-ID: <20261216095929.98273-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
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

tcp_min_snd_mss can be set up to 65535. __tcp_mtu_to_mss() uses it as
a floor for the MSS, regardless of the path MTU.

When TCP timestamps are disabled, a value of 65535 gives an MSS of
65535, and TSO packets are sent with gso_size == GSO_BY_FRAGS (0xFFFF),
a value reserved for SCTP. skb_segment() then expects a frag_list that
a TCP skb does not have, and dereferences a NULL list_skb:

BUG: kernel NULL pointer dereference, address: 0000000000000070
Oops: Oops: 0000 [#1] SMP NOPTI
Call Trace:
 <TASK>
 tcp_gso_segment (net/ipv4/tcp_offload.c:185)
 inet_gso_segment (net/ipv4/af_inet.c:1414)
 skb_mac_gso_segment (net/core/gso.c:53)
 __skb_gso_segment (net/core/gso.c:129)
 validate_xmit_skb (net/core/dev.c:4241)
 __dev_queue_xmit (net/core/dev.c:5090)
 ip_finish_output2 (./include/linux/netdevice.h:3485 ./include/net/neighbour.h:538 ./include/net/neighbour.h:552 net/ipv4/ip_output.c:236)
 ip_output (./include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
 __ip_queue_xmit (net/ipv4/ip_output.c:533)
 __tcp_transmit_skb (net/ipv4/tcp_output.c:1772 (discriminator 5))
 tcp_write_xmit (net/ipv4/tcp_output.c:1790 net/ipv4/tcp_output.c:3131)
 __tcp_push_pending_frames (net/ipv4/tcp_output.c:3314 (discriminator 1))
 tcp_rcv_established (./include/net/tcp.h:2412 (discriminator 1) net/ipv4/tcp_input.c:6208 (discriminator 1) net/ipv4/tcp_input.c:6795 (discriminator 1))
 tcp_v4_do_rcv (net/ipv4/tcp_ipv4.c:1867)
 __release_sock (./include/net/sock.h:1194 (discriminator 5) net/core/sock.c:3349 (discriminator 5))
 release_sock (net/core/sock.c:3946)
 tcp_sendmsg (net/ipv4/tcp.c:1468)
 __sys_sendto (net/socket.c:798 (discriminator 9) net/socket.c:816 (discriminator 9) net/socket.c:2281 (discriminator 9))
 __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284 net/socket.c:2284)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
 </TASK>

The sysctl is per netns, so this can be triggered from an unprivileged
user namespace.

Values between 65496 and 65534 do not hit GSO_BY_FRAGS, but make TCP
build IPv4 segments that do not fit in the 16bit tot_len field.

Limit the sysctl to IP_MAX_MTU - sizeof(struct iphdr) -
sizeof(struct tcphdr) = 65495, the largest MSS an IPv4 packet can
carry. tcp_mtu_probe_floor shares the same upper bound and is limited
the same way.

The issue was reported privately by Manas, with a reproducer. It was
reproduced on an unmodified kernel, in a virtme-ng guest:

  unshare -n sh -c '
    ip link set lo up
    sysctl -wq net.ipv4.tcp_timestamps=0
    sysctl -wq net.ipv4.tcp_min_snd_mss=65535
    <send 131070 bytes over a TCP connection on 127.0.0.1>'

With this patch, the reproducer fails to set the sysctl (-EINVAL for
65535, 65534 and 65496), 65495 is accepted, 131070 bytes are sent and
received over loopback, and the crash is gone.

Fixes: 5f3e2bf008c2 ("tcp: add tcp_min_snd_mss sysctl")
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 Documentation/networking/ip-sysctl.rst | 2 ++
 net/ipv4/sysctl_net_ipv4.c             | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 0c48c29fbeeb70977f8cb1b52cef1b55e8994a02..8bd1ee7fa3e506cc620af2e0646fe75a2e9a6140 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -425,6 +425,8 @@ tcp_min_snd_mss - INTEGER
 	If this ADVMSS option is smaller than tcp_min_snd_mss,
 	it is silently capped to tcp_min_snd_mss.
 
+	Possible values: 48 - 65495
+
 	Default : 48 (at least 8 bytes of payload per segment)
 
 tcp_congestion_control - STRING
diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
index bf193e7ec51684a78387d30c959b5ad235c6865d..d3123d93bea192963c15f9ce76f6769c6343a53e 100644
--- a/net/ipv4/sysctl_net_ipv4.c
+++ b/net/ipv4/sysctl_net_ipv4.c
@@ -28,7 +28,9 @@ static int tcp_adv_win_scale_max = 31;
 static int tcp_app_win_max = 31;
 static int tcp_tso_rtt_log_max = 31;
 static int tcp_min_snd_mss_min = TCP_MIN_SND_MSS;
-static int tcp_min_snd_mss_max = 65535;
+/* Largest MSS fitting in an IPv4 packet, and below GSO_BY_FRAGS. */
+static int tcp_min_snd_mss_max = IP_MAX_MTU - sizeof(struct iphdr) -
+				 sizeof(struct tcphdr);
 static int tcp_rto_max_max = TCP_RTO_MAX_SEC * MSEC_PER_SEC;
 static int ip_privileged_port_min;
 static int ip_privileged_port_max = 65535;
-- 
2.53.0

